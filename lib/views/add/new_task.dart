import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kan_ban/models/task.dart';
import 'package:kan_ban/widgets/shadow_container.dart';
import '../../common/app_colors.dart';
import '../../common/app_globals.dart';
import '../../common/app_text_styles.dart';
import '../../common/custom_functions.dart';
import '../../common/custom_validators.dart';
import '../../controllers/task_controller.dart';
import '../../widgets/country_code_picker.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_drop_down.dart';
import '../../widgets/custom_tag.dart';
import '../../widgets/custom_text_field.dart';

class NewTask extends StatefulWidget {
  TaskData? taskData;

  NewTask({
    Key? key,
    this.taskData,
  }) : super(key: key);

  @override
  State<NewTask> createState() => _NewTaskState();
}

class _NewTaskState extends State<NewTask> {
  final taskController = Get.find<TaskController>();
  GlobalKey<FormState> key = GlobalKey<FormState>();
  TextEditingController titleController = TextEditingController();
  FocusNode titleFocusNode = FocusNode();
  TextEditingController notesController = TextEditingController();
  String? selectedStatus;
  TextEditingController tagController = TextEditingController();
  List<String> tagsList = [];
  TextEditingController nameController = TextEditingController();
  TextEditingController countryNameCodeController = TextEditingController();
  TextEditingController countryCodeController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  TextEditingController companyController = TextEditingController();
  bool isEdit = false;

  setData() {
    Future.microtask(() async {
      isEdit = widget.taskData?.createdAt != null;
      if (isEdit) {
        titleController.text = widget.taskData?.title ?? "";
        notesController.text = widget.taskData?.notes ?? "";
        selectedStatus = widget.taskData?.status ?? "To Do";
        tagController.text = "";
        tagsList = widget.taskData?.tags ?? [];
        nameController.text = widget.taskData?.name ?? "";
        countryNameCodeController.text =
            widget.taskData?.isoCountryNameCode ?? "";
        countryCodeController.text = widget.taskData?.isoCode ?? "";
        phoneNumberController.text = widget.taskData?.phoneNumber ?? "";
        emailController.text = widget.taskData?.email ?? "";
        addressController.text = widget.taskData?.address ?? "";
        companyController.text = widget.taskData?.company ?? "";
      } else {
        titleController.text = "";
        notesController.text = "";
        selectedStatus = "To Do";
        tagController.text = "";
        tagsList = [];
        nameController.text = "";
        countryNameCodeController.text = "";
        countryCodeController.text = "";
        phoneNumberController.text = "";
        emailController.text = "";
        addressController.text = "";
        companyController.text = "";
      }
      titleFocusNode.requestFocus();
      setState(() {});
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.instance.scaffoldColor,
      body: Form(
        key: key,
        child: SafeArea(
          bottom: false,
          child: Container(
            padding: AppGlobals.instance.screensPadding,
            child: Column(
              children: [
                SizedBox(
                  height: 5,
                ),
                topBar(),
                SizedBox(
                  height: 15,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        SizedBox(
                          height: 15,
                        ),
                        taskInfo(),
                        SizedBox(
                          height: 30,
                        ),
                        contactInfo(),
                        SizedBox(
                          height: 15,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                CustomButton(
                  buttonText: (isEdit ? "Update" : 'Add').toUpperCase(),
                  onPressed: () async {
                    var funcTag = "onTap";
                    CustomFunctions.instance.unFocusField();
                    String phoneNumber =
                        phoneNumberController.text.replaceAll("-", "");
                    phoneNumber = phoneNumber.replaceAll(" ", "");
                    if (key.currentState!.validate()) {
                      if (selectedStatus == null) {
                        CustomFunctions.instance.showGetSnackBar(
                          "assets/icons/alert.png",
                          "Alert",
                          "Kindly select the task status.",
                          "assets/icons/alert_cancel.png",
                        );
                        return;
                      } else if (tagsList.isEmpty) {
                        CustomFunctions.instance.showGetSnackBar(
                          "assets/icons/alert.png",
                          "Alert",
                          "Kindly add at least one relevant tag.",
                          "assets/icons/alert_cancel.png",
                        );
                        return;
                      } else {
                        TaskData task = TaskData(
                          id: widget.taskData?.id,
                          title: titleController.text.trim().nullIfEmpty,
                          notes: notesController.text.trim().nullIfEmpty,
                          status: selectedStatus,
                          tags: tagsList,
                          name: nameController.text.trim().nullIfEmpty,
                          isoCountryNameCode:
                              countryNameCodeController.text.trim().nullIfEmpty,
                          isoCode:
                              countryCodeController.text.trim().nullIfEmpty,
                          phoneNumber: phoneNumber,
                          email: emailController.text.trim().nullIfEmpty,
                          address: addressController.text.trim().nullIfEmpty,
                          company: companyController.text.trim().nullIfEmpty,
                          createdAt: widget.taskData?.createdAt ??
                              CustomFunctions.instance.timeStamp(),
                          updatedAt: isEdit
                              ? CustomFunctions.instance.timeStamp()
                              : null,
                        );
                        if (isEdit) {
                          taskController.undoTaskData = widget.taskData;
                          taskController.updateTask(task);
                        } else {
                          taskController.createTask(task);
                        }
                      }
                    }
                  },
                  buttonHeight: 56,
                  buttonRadius: 100.0,
                  buttonColor: AppColors.instance.primaryColor,
                  textColor: AppColors.instance.whiteColor,
                  isEnable: true,
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  topBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ShadowContainer(
            height: 30,
            width: 30,
            radius: 100,
            bgColor: AppColors.instance.primaryColor,
            child: Icon(
              Icons.close,
              size: 22,
              color: AppColors.instance.whiteColor,
            ),
            onTap: () {
              CustomFunctions.instance.hapticFeedback();
              Get.back();
            },
          ),
          Expanded(
            child: Text(
              (isEdit ? "Edit Task" : "New Task").toUpperCase(),
              style: AppTextStyles.instance.w700S22(),
              textAlign: TextAlign.center,
            ),
          ),
          Container(
            height: 30,
            width: 30,
          ),
        ],
      ),
    );
  }

  taskInfo() {
    return Column(
      children: [
        CustomTextField(
          validator: (value) =>
              CustomValidator.instance.isNotEmpty(context, value),
          suffixIcon: "",
          keyboardType: TextInputType.text,
          controller: titleController,
          focusNode: titleFocusNode,
          hintText: "Title",
          inputFormatters: [CustomFunctions.instance.autoCapitalFirstLetter()],
        ),
        SizedBox(
          height: 15,
        ),
        CustomTextField(
          validator: (value) =>
              CustomValidator.instance.isNotEmpty(context, value),
          suffixIcon: "",
          keyboardType: TextInputType.text,
          controller: notesController,
          hintText: "Notes",
          textCapitalization: TextCapitalization.sentences,
          inputFormatters: [CustomFunctions.instance.autoCapitalFirstLetter()],
          maxLines: 5,
          radius: 15,
        ),
        SizedBox(
          height: 15,
        ),
        CustomDropDown(
          hintText: 'Status',
          alignCenter: false,
          itemsList: AppGlobals.instance.statusList,
          selectedItem: selectedStatus,
          onChanged: (value) {
            if (value != null) {
              selectedStatus = value;
              setState(() {});
            }
          },
        ),
        SizedBox(
          height: 15,
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: CustomTextField(
                suffixIcon: "",
                keyboardType: TextInputType.text,
                controller: tagController,
                hintText: "Tag",
                inputFormatters: [
                  CustomFunctions.instance.autoCapitalFirstLetter()
                ],
              ),
            ),
            SizedBox(
              width: 15,
            ),
            Container(
              padding: EdgeInsets.all(2),
              child: ShadowContainer(
                height: 40,
                width: 40,
                radius: 100,
                bgColor: AppColors.instance.primaryColor,
                child: Icon(
                  Icons.add,
                  size: 25,
                  color: AppColors.instance.whiteColor,
                ),
                onTap: () {
                  if (tagController.text.isEmpty) return;
                  tagsList.add(tagController.text);
                  tagController.text = "";
                  setState(() {});
                },
              ),
            ),
          ],
        ),
        SizedBox(
          height: 15,
        ),
        tagsWidget(),
      ],
    );
  }

  contactInfo() {
    return Column(
      children: [
        Text(
          "Contact Information".toUpperCase(),
          style: AppTextStyles.instance.w700S22(),
          textAlign: TextAlign.center,
        ),
        SizedBox(
          height: 15,
        ),
        CustomTextField(
          validator: (value) =>
              CustomValidator.instance.isEmptyFullName(context, value),
          suffixIcon: "",
          keyboardType: TextInputType.name,
          controller: nameController,
          hintText: "Name",
          inputFormatters: [CustomFunctions.instance.autoCapitalFirstLetter()],
        ),
        SizedBox(
          height: 15,
        ),
        CountryCodePicker(
          initialCountryController: countryNameCodeController,
          countryCodeController: countryCodeController,
          phoneNumberController: phoneNumberController,
          onFieldSubmitted: () {},
        ),
        SizedBox(
          height: 15,
        ),
        CustomTextField(
          validator: (value) => CustomValidator.instance.email(context, value),
          suffixIcon: "",
          keyboardType: TextInputType.emailAddress,
          controller: emailController,
          hintText: "Email",
        ),
        SizedBox(
          height: 15,
        ),
        CustomTextField(
          validator: (value) =>
              CustomValidator.instance.isNotEmpty(context, value),
          suffixIcon: "",
          keyboardType: TextInputType.text,
          controller: addressController,
          hintText: "Address",
          inputFormatters: [CustomFunctions.instance.autoCapitalFirstLetter()],
          maxLines: 2,
          radius: 15,
        ),
        SizedBox(
          height: 15,
        ),
        CustomTextField(
          // validator: (value) =>
          //     CustomValidator.instance.isNotEmpty(context, value),
          suffixIcon: "",
          keyboardType: TextInputType.text,
          controller: companyController,
          hintText: "Company",
          inputFormatters: [CustomFunctions.instance.autoCapitalFirstLetter()],
        ),
      ],
    );
  }

  tagsWidget() {
    return Visibility(
      visible: tagsList.isNotEmpty,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            child: Wrap(
              children: tagsList
                  .map(
                    (tag) => CustomTag(
                      title: tag,
                      onPressedCross: () {
                        tagsList.removeWhere((i) => i == tag);
                        setState(() {});
                      },
                    ),
                  )
                  .toList(),
            ),
          ),
          SizedBox(
            height: 15,
          ),
        ],
      ),
    );
  }
}
