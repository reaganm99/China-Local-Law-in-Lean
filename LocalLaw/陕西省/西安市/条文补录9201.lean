import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第三条（节选）　本条例所称住房公积金，是指国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工按照职工工资收入一定比例逐月缴存的具有保障性、互助性的长期住房储金。
术语与末尾属类同一对象核对
-/
def check_aa3fb0c3dd9d_3 : Rule :=
  ⟨"住房公积金", "国家机关、国有企业、城镇集体企业、外商投资企业、城镇私营企业及其他城镇企业、事业单位、民办非企业单位、社会团体（以下统称单位）及其在职职工按照职工工资收入一定比例逐月缴存的具有保障性、互助性", "长期住房储金", none⟩
theorem rule_aa3fb0c3dd9d_3 (e : Evidence) :
    positive (review check_aa3fb0c3dd9d_3 e) ↔ confirmed check_aa3fb0c3dd9d_3 e :=
  positive_iff check_aa3fb0c3dd9d_3 e
example : tests check_aa3fb0c3dd9d_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第二条（节选）　本条例所称古树，是指树龄100年以上的树木；
术语与末尾属类同一对象核对
-/
def check_61d81efdf0f2_2 : Rule :=
  ⟨"古树", "树龄100年以上", "树木", none⟩
theorem rule_61d81efdf0f2_2 (e : Evidence) :
    positive (review check_61d81efdf0f2_2 e) ↔ confirmed check_61d81efdf0f2_2 e :=
  positive_iff check_61d81efdf0f2_2 e
example : tests check_61d81efdf0f2_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三条（节选）　本条例所称城乡建设档案，是指在城乡规划、建设、管理活动中直接形成的具有保存价值的文字、图纸、图表、声像、电子文件、实物等各种形式和载体的历史记录。
术语与末尾属类同一对象核对
-/
def check_9c186aef0df5_3 : Rule :=
  ⟨"城乡建设档案", "在城乡规划、建设、管理活动中直接形成的具有保存价值的文字、图纸、图表、声像、电子文件、实物等各种形式和载体", "历史记录", none⟩
theorem rule_9c186aef0df5_3 (e : Evidence) :
    positive (review check_9c186aef0df5_3 e) ↔ confirmed check_9c186aef0df5_3 e :=
  positive_iff check_9c186aef0df5_3 e
example : tests check_9c186aef0df5_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第三十条（节选）　房屋转租，是指房屋承租人将承租的房屋再出租的行为。
术语与末尾属类同一对象核对
-/
def check_43c3ff0b4ddb_30 : Rule :=
  ⟨"房屋转租", "房屋承租人将承租的房屋再出租", "行为", none⟩
theorem rule_43c3ff0b4ddb_30 (e : Evidence) :
    positive (review check_43c3ff0b4ddb_30 e) ↔ confirmed check_43c3ff0b4ddb_30 e :=
  positive_iff check_43c3ff0b4ddb_30 e
example : tests check_43c3ff0b4ddb_30 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第三条（节选）　本条例所称建筑装饰装修，是指为了保护建筑物的主体结构、完善建筑物的使用功能和美化建筑物，建设单位、房屋建筑使用者采用装饰装修材料或者饰物，对建筑物的内外表面以及空间进行处理的活动，包括公共建筑装饰装修和住宅装饰装修。
释义及其明列示例核对
-/
def check_f4013dba9c85_3 : Rule :=
  ⟨"建筑装饰装修", "为了保护建筑物的主体结构、完善建筑物的使用功能和美化建筑物，建设单位、房屋建筑使用者采用装饰装修材料或者饰物，对建筑物的内外表面以及空间进行处理", "活动", some "公共建筑装饰装修和住宅装饰装修"⟩
theorem rule_f4013dba9c85_3 (e : Evidence) :
    positive (review check_f4013dba9c85_3 e) ↔ confirmed check_f4013dba9c85_3 e :=
  positive_iff check_f4013dba9c85_3 e
example : tests check_f4013dba9c85_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二条（节选）　本条例所称户外广告设置，是指利用建筑物、构筑物、城市道路、交通工具、户外场地等城市空间，采取安装、悬挂、张贴、绘制、放送、投映、列队巡游等形式，设立户外电子显示屏、灯箱、霓虹灯、展示牌、招贴栏、实物模型、充气装置、广告彩旗、布幔、横幅等设施用于发布商业广告和公益广告的行为。
术语与末尾属类同一对象核对
-/
def check_99a294d7202d_2 : Rule :=
  ⟨"户外广告设置", "利用建筑物、构筑物、城市道路、交通工具、户外场地等城市空间，采取安装、悬挂、张贴、绘制、放送、投映、列队巡游等形式，设立户外电子显示屏、灯箱、霓虹灯、展示牌、招贴栏、实物模型、充气装置、广告彩旗、布幔、横幅等设施用于发布商业广告和公益广告", "行为", none⟩
theorem rule_99a294d7202d_2 (e : Evidence) :
    positive (review check_99a294d7202d_2 e) ↔ confirmed check_99a294d7202d_2 e :=
  positive_iff check_99a294d7202d_2 e
example : tests check_99a294d7202d_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第二条（节选）　本条例所称预拌混凝土，是指由水泥、集料、水以及所需的外加剂和掺合料等，在生产场所按一定比例计量、拌制后，通过专用设备运输、使用的拌合物。
术语与末尾属类同一对象核对
-/
def check_dda4074896c1_2 : Rule :=
  ⟨"预拌混凝土", "由水泥、集料、水以及所需的外加剂和掺合料等，在生产场所按一定比例计量、拌制后，通过专用设备运输、使用", "拌合物", none⟩
theorem rule_dda4074896c1_2 (e : Evidence) :
    positive (review check_dda4074896c1_2 e) ↔ confirmed check_dda4074896c1_2 e :=
  positive_iff check_dda4074896c1_2 e
example : tests check_dda4074896c1_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第三条（节选）　本条例所称机动车和非道路移动机械排气污染，是指由排气管、曲轴箱和燃油燃气系统向大气排放、蒸发污染物所造成的污染。
术语与末尾属类同一对象核对
-/
def check_ae33cec9d551_3 : Rule :=
  ⟨"机动车和非道路移动机械排气污染", "由排气管、曲轴箱和燃油燃气系统向大气排放、蒸发污染物所造成", "污染", none⟩
theorem rule_ae33cec9d551_3 (e : Evidence) :
    positive (review check_ae33cec9d551_3 e) ↔ confirmed check_ae33cec9d551_3 e :=
  positive_iff check_ae33cec9d551_3 e
example : tests check_ae33cec9d551_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第二条（节选）　本条例所称流动人口是指离开户籍所在地，跨区、县以上行政区域流动，在本市居住时间三十日以上的育龄人口。
术语与末尾属类同一对象核对
-/
def check_4c967de3368c_2 : Rule :=
  ⟨"流动人口", "离开户籍所在地，跨区、县以上行政区域流动，在本市居住时间三十日以上", "育龄人口", none⟩
theorem rule_4c967de3368c_2 (e : Evidence) :
    positive (review check_4c967de3368c_2 e) ↔ confirmed check_4c967de3368c_2 e :=
  positive_iff check_4c967de3368c_2 e
example : tests check_4c967de3368c_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第三条（节选）　本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气、人工煤气等。
释义及其明列示例核对
-/
def check_4e370f67cd8c_3 : Rule :=
  ⟨"燃气", "作为燃料使用并符合一定要求", "气体燃料", some "天然气（含煤层气）、液化石油气、人工煤气等"⟩
theorem rule_4e370f67cd8c_3 (e : Evidence) :
    positive (review check_4e370f67cd8c_3 e) ↔ confirmed check_4e370f67cd8c_3 e :=
  positive_iff check_4e370f67cd8c_3 e
example : tests check_4e370f67cd8c_3 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
