import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文节选
第八条（节选）　人大街道工委每季度至少召开一次会议，会议由人大街道工委主任召集，主任因故不能召集会议时可以委托副主任召集。
可选委托、授权及邀请
-/
def check_0a8363e350aa_8 : Rule := ⟨"人大街道工委每季度至少召开一次会议，会议由人大街道工委主任召集，主任因故不能召集会议时", none, none, .entrust, "委托", "副主任召集"⟩
theorem rule_0a8363e350aa_8 (e : Evidence) (c : Claim) :
    review check_0a8363e350aa_8 e c = .supported ↔ supported check_0a8363e350aa_8 e c :=
  supported_iff check_0a8363e350aa_8 e c
example : tests check_0a8363e350aa_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第三十条（节选）　专利行政主管部门处理专利侵权纠纷案件，可以根据当事人的申请或者案情需要，组织专家进行咨询论证或者委托有关单位进行技术鉴定。
可选组织及规划
-/
def check_917fbf72c0e2_30 : Rule := ⟨"专利行政主管部门处理专利侵权纠纷案件，", none, some "根据当事人的申请或者案情需要", .organization, "组织", "专家进行咨询论证或者委托有关单位进行技术鉴定"⟩
theorem rule_917fbf72c0e2_30 (e : Evidence) (c : Claim) :
    review check_917fbf72c0e2_30 e c = .supported ↔ supported check_917fbf72c0e2_30 e c :=
  supported_iff check_917fbf72c0e2_30 e c
example : tests check_917fbf72c0e2_30 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第八条（节选）　遇有特殊情况，主席团可以决定适当提前或者推迟召开会议。
可选决策程序
-/
def check_adb3eff7335a_8 : Rule := ⟨"遇有特殊情况，主席团", none, none, .decision, "决定", "适当提前或者推迟召开会议"⟩
theorem rule_adb3eff7335a_8 (e : Evidence) (c : Claim) :
    review check_adb3eff7335a_8 e c = .supported ↔ supported check_adb3eff7335a_8 e c :=
  supported_iff check_adb3eff7335a_8 e c
example : tests check_adb3eff7335a_8 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第十二条（节选）　乡镇人民代表大会会议举行时，根据需要，可以设立议案审查委员会、预算审查委员会，
可选组织及规划
-/
def check_adb3eff7335a_12 : Rule := ⟨"乡镇人民代表大会会议举行时，根据需要，", some "根据需要", none, .organization, "设立", "议案审查委员会、预算审查委员会"⟩
theorem rule_adb3eff7335a_12 (e : Evidence) (c : Claim) :
    review check_adb3eff7335a_12 e c = .supported ↔ supported check_adb3eff7335a_12 e c :=
  supported_iff check_adb3eff7335a_12 e c
example : tests check_adb3eff7335a_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第十七条（节选）　乡镇人民代表大会举行会议的时候，主席团和乡镇人民政府可以提出属于乡镇人民代表大会职权范围内的议案，
可选申请及提议
-/
def check_adb3eff7335a_17 : Rule := ⟨"乡镇人民代表大会举行会议的时候，主席团和乡镇人民政府", none, none, .request, "提出", "属于乡镇人民代表大会职权范围内的议案"⟩
theorem rule_adb3eff7335a_17 (e : Evidence) (c : Claim) :
    review check_adb3eff7335a_17 e c = .supported ↔ supported check_adb3eff7335a_17 e c :=
  supported_iff check_adb3eff7335a_17 e c
example : tests check_adb3eff7335a_17 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第二十二条（节选）　有关专门委员会审议或者议案审查委员会审查列入会议议程的议案时，可以邀请提议案代表列席会议，
可选委托、授权及邀请
-/
def check_fdab52b8d9b8_22 : Rule := ⟨"有关专门委员会审议或者议案审查委员会审查列入会议议程的议案时，", none, none, .entrust, "邀请", "提议案代表列席会议"⟩
theorem rule_fdab52b8d9b8_22 (e : Evidence) (c : Claim) :
    review check_fdab52b8d9b8_22 e c = .supported ↔ supported check_fdab52b8d9b8_22 e c :=
  supported_iff check_fdab52b8d9b8_22 e c
example : tests check_fdab52b8d9b8_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第二十六条（节选）　审议时可以邀请提议案代表列席会议，
可选委托、授权及邀请
-/
def check_fdab52b8d9b8_26 : Rule := ⟨"审议时", none, none, .entrust, "邀请", "提议案代表列席会议"⟩
theorem rule_fdab52b8d9b8_26 (e : Evidence) (c : Claim) :
    review check_fdab52b8d9b8_26 e c = .supported ↔ supported check_fdab52b8d9b8_26 e c :=
  supported_iff check_fdab52b8d9b8_26 e c
example : tests check_fdab52b8d9b8_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二十条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_091aa65d4696_20 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_091aa65d4696_20 (e : Evidence) (c : Claim) :
    review check_091aa65d4696_20 e c = .supported ↔ supported check_091aa65d4696_20 e c :=
  supported_iff check_091aa65d4696_20 e c
example : tests check_091aa65d4696_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三十五条（节选）　常务委员会和专门委员会组织的视察、调查活动，可以邀请全国人民代表大会代表和省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_091aa65d4696_35 : Rule := ⟨"常务委员会和专门委员会组织的视察、调查活动，", none, none, .entrust, "邀请", "全国人民代表大会代表和省人民代表大会代表参加"⟩
theorem rule_091aa65d4696_35 (e : Evidence) (c : Claim) :
    review check_091aa65d4696_35 e c = .supported ↔ supported check_091aa65d4696_35 e c :=
  supported_iff check_091aa65d4696_35 e c
example : tests check_091aa65d4696_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第三十九条（节选）　常务委员会主任可以定期召集省人民政府、省高级人民法院、省人民检察院负责人联席会议，
可选议事与提交程序
-/
def check_091aa65d4696_39 : Rule := ⟨"常务委员会主任", none, some "定期", .convene, "召集", "省人民政府、省高级人民法院、省人民检察院负责人联席会议"⟩
theorem rule_091aa65d4696_39 (e : Evidence) (c : Claim) :
    review check_091aa65d4696_39 e c = .supported ↔ supported check_091aa65d4696_39 e c :=
  supported_iff check_091aa65d4696_39 e c
example : tests check_091aa65d4696_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第十二条（节选）　根据会议议程草案，经主任会议决定，可以邀请有关部门、单位负责人列席会议。
可选委托、授权及邀请
-/
def check_b7c33371cae0_12 : Rule := ⟨"根据会议议程草案，经主任会议决定，", some "经主任会议决定", none, .entrust, "邀请", "有关部门、单位负责人列席会议"⟩
theorem rule_b7c33371cae0_12 (e : Evidence) (c : Claim) :
    review check_b7c33371cae0_12 e c = .supported ↔ supported check_b7c33371cae0_12 e c :=
  supported_iff check_b7c33371cae0_12 e c
example : tests check_b7c33371cae0_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第十三条（节选）　常务委员会举行会议时，经主任会议同意，可以邀请有关方面的人士旁听会议。
可选委托、授权及邀请
-/
def check_b7c33371cae0_13 : Rule := ⟨"常务委员会举行会议时，经主任会议同意，", some "经主任会议同意", none, .entrust, "邀请", "有关方面的人士旁听会议"⟩
theorem rule_b7c33371cae0_13 (e : Evidence) (c : Claim) :
    review check_b7c33371cae0_13 e c = .supported ↔ supported check_b7c33371cae0_13 e c :=
  supported_iff check_b7c33371cae0_13 e c
example : tests check_b7c33371cae0_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十五条（节选）　常务委员会全体会议听取提案人关于议案的说明，内容相关联的议案可以合并说明。
可选办理方式
-/
def check_b7c33371cae0_25 : Rule := ⟨"常务委员会全体会议听取提案人关于议案的说明，内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_b7c33371cae0_25 (e : Evidence) (c : Claim) :
    review check_b7c33371cae0_25 e c = .supported ↔ supported check_b7c33371cae0_25 e c :=
  supported_iff check_b7c33371cae0_25 e c
example : tests check_b7c33371cae0_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十五条（节选）　因特殊情况，主要负责人可以委托其他负责人到会报告；
可选委托、授权及邀请
-/
def check_b7c33371cae0_35 : Rule := ⟨"因特殊情况，主要负责人", none, none, .entrust, "委托", "其他负责人到会报告"⟩
theorem rule_b7c33371cae0_35 (e : Evidence) (c : Claim) :
    review check_b7c33371cae0_35 e c = .supported ↔ supported check_b7c33371cae0_35 e c :=
  supported_iff check_b7c33371cae0_35 e c
example : tests check_b7c33371cae0_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十七条（节选）　常务委员会组成人员对审议的报告不满意意见较多时，主任会议可以决定有关机关在本次或者以后的常务委员会会议上重新或者补充报告。
可选决策程序
-/
def check_b7c33371cae0_37 : Rule := ⟨"常务委员会组成人员对审议的报告不满意意见较多时，主任会议", none, none, .decision, "决定", "有关机关在本次或者以后的常务委员会会议上重新或者补充报告"⟩
theorem rule_b7c33371cae0_37 (e : Evidence) (c : Claim) :
    review check_b7c33371cae0_37 e c = .supported ↔ supported check_b7c33371cae0_37 e c :=
  supported_iff check_b7c33371cae0_37 e c
example : tests check_b7c33371cae0_37 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十一条（节选）　常务委员会围绕关系全省改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，可以召开联组会议进行专题询问。
可选议事与提交程序
-/
def check_b7c33371cae0_41 : Rule := ⟨"常务委员会围绕关系全省改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "联组会议进行专题询问"⟩
theorem rule_b7c33371cae0_41 (e : Evidence) (c : Claim) :
    review check_b7c33371cae0_41 e c = .supported ↔ supported check_b7c33371cae0_41 e c :=
  supported_iff check_b7c33371cae0_41 e c
example : tests check_b7c33371cae0_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十九条（节选）　秘书处可以设立若干工作机构。
可选组织及规划
-/
def check_0e2a86c0d302_19 : Rule := ⟨"秘书处", none, none, .organization, "设立", "若干工作机构"⟩
theorem rule_0e2a86c0d302_19 (e : Evidence) (c : Claim) :
    review check_0e2a86c0d302_19 e c = .supported ↔ supported check_0e2a86c0d302_19 e c :=
  supported_iff check_0e2a86c0d302_19 e c
example : tests check_0e2a86c0d302_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第二十三条（节选）　协商未达成一致意见或者出现不可预见情形，经协商双方同意，可以中止协商。
可选决策程序
-/
def check_fa111cf5f5b2_23 : Rule := ⟨"协商未达成一致意见或者出现不可预见情形，经协商双方同意，", some "经协商双方同意", none, .decision, "中止", "协商"⟩
theorem rule_fa111cf5f5b2_23 (e : Evidence) (c : Claim) :
    review check_fa111cf5f5b2_23 e c = .supported ↔ supported check_fa111cf5f5b2_23 e c :=
  supported_iff check_fa111cf5f5b2_23 e c
example : tests check_fa111cf5f5b2_23 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第三十五条（节选）　因履行集体合同发生争议，经协商无法解决的，当事人可以依法申请仲裁、提起诉讼。
可选申请及提议
-/
def check_fa111cf5f5b2_35 : Rule := ⟨"因履行集体合同发生争议，经协商无法解决的，当事人", none, some "依法", .request, "申请", "仲裁、提起诉讼"⟩
theorem rule_fa111cf5f5b2_35 (e : Evidence) (c : Claim) :
    review check_fa111cf5f5b2_35 e c = .supported ↔ supported check_fa111cf5f5b2_35 e c :=
  supported_iff check_fa111cf5f5b2_35 e c
example : tests check_fa111cf5f5b2_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第十九条（节选）　班组（科、室）、工段、项目管理体及人数较少的商业网点等，可以建立民主管理会（小组）。
可选组织及规划
-/
def check_eae9ad3893a9_19 : Rule := ⟨"班组（科、室）、工段、项目管理体及人数较少的商业网点等，", none, none, .organization, "建立", "民主管理会（小组）"⟩
theorem rule_eae9ad3893a9_19 (e : Evidence) (c : Claim) :
    review check_eae9ad3893a9_19 e c = .supported ↔ supported check_eae9ad3893a9_19 e c :=
  supported_iff check_eae9ad3893a9_19 e c
example : tests check_eae9ad3893a9_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第二十六条（节选）　在职工（代表）大会闭会期间，企业工会可以组织召开职工代表团（组）长和专门委员会（小组）负责人联席会议，
可选议事与提交程序
-/
def check_eae9ad3893a9_26 : Rule := ⟨"在职工（代表）大会闭会期间，企业工会", none, none, .convene, "组织召开", "职工代表团（组）长和专门委员会（小组）负责人联席会议"⟩
theorem rule_eae9ad3893a9_26 (e : Evidence) (c : Claim) :
    review check_eae9ad3893a9_26 e c = .supported ↔ supported check_eae9ad3893a9_26 e c :=
  supported_iff check_eae9ad3893a9_26 e c
example : tests check_eae9ad3893a9_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第十六条（节选）　集体协商未达成一致或出现事先未预料到的情况时，经双方同意可以中止协商。
可选决策程序
-/
def check_ba35a0ef2261_16 : Rule := ⟨"集体协商未达成一致或出现事先未预料到的情况时，经双方同意", some "经双方同意", none, .decision, "中止", "协商"⟩
theorem rule_ba35a0ef2261_16 (e : Evidence) (c : Claim) :
    review check_ba35a0ef2261_16 e c = .supported ↔ supported check_ba35a0ef2261_16 e c :=
  supported_iff check_ba35a0ef2261_16 e c
example : tests check_ba35a0ef2261_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二十五条（节选）　县级以上人民政府建立科技成果转化风险投资制度，可以设立风险补偿金，
可选组织及规划
-/
def check_fdba6997c789_25 : Rule := ⟨"县级以上人民政府建立科技成果转化风险投资制度，", none, none, .organization, "设立", "风险补偿金"⟩
theorem rule_fdba6997c789_25 (e : Evidence) (c : Claim) :
    review check_fdba6997c789_25 e c = .supported ↔ supported check_fdba6997c789_25 e c :=
  supported_iff check_fdba6997c789_25 e c
example : tests check_fdba6997c789_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第四条（节选）　农民工可以依法参加工会。
可选议事与提交程序
-/
def check_18d161dd8ce5_4 : Rule := ⟨"农民工", none, some "依法", .convene, "参加", "工会"⟩
theorem rule_18d161dd8ce5_4 (e : Evidence) (c : Claim) :
    review check_18d161dd8ce5_4 e c = .supported ↔ supported check_18d161dd8ce5_4 e c :=
  supported_iff check_18d161dd8ce5_4 e c
example : tests check_18d161dd8ce5_4 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第九条（节选）　用人单位与劳动者协商一致可以订立固定期限劳动合同、无固定期限劳动合同或者以完成一定工作任务为期限的劳动合同。
可选办理方式
-/
def check_7eb5d47f2ead_9 : Rule := ⟨"用人单位与劳动者协商一致", none, none, .method, "订立", "固定期限劳动合同、无固定期限劳动合同或者以完成一定工作任务为期限的劳动合同"⟩
theorem rule_7eb5d47f2ead_9 (e : Evidence) (c : Claim) :
    review check_7eb5d47f2ead_9 e c = .supported ↔ supported check_7eb5d47f2ead_9 e c :=
  supported_iff check_7eb5d47f2ead_9 e c
example : tests check_7eb5d47f2ead_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第十五条（节选）　用人单位与劳动者可以使用人力资源和社会保障部门制定的劳动合同文本，
可选办理方式
-/
def check_7eb5d47f2ead_15 : Rule := ⟨"用人单位与劳动者", none, none, .method, "使用", "人力资源和社会保障部门制定的劳动合同文本"⟩
theorem rule_7eb5d47f2ead_15 (e : Evidence) (c : Claim) :
    review check_7eb5d47f2ead_15 e c = .supported ↔ supported check_7eb5d47f2ead_15 e c :=
  supported_iff check_7eb5d47f2ead_15 e c
example : tests check_7eb5d47f2ead_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第三十六条（节选）　实施非全日制用工形式的，可以订立书面劳动合同，
可选办理方式
-/
def check_7eb5d47f2ead_36 : Rule := ⟨"实施非全日制用工形式的，", none, none, .method, "订立", "书面劳动合同"⟩
theorem rule_7eb5d47f2ead_36 (e : Evidence) (c : Claim) :
    review check_7eb5d47f2ead_36 e c = .supported ↔ supported check_7eb5d47f2ead_36 e c :=
  supported_iff check_7eb5d47f2ead_36 e c
example : tests check_7eb5d47f2ead_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省各级人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2
原文节选
第九条（节选）　专题询问会议在常务委员会会议听取和审议相关工作报告后举行，由常务委员会主任或者副主任主持，出席、列席常务委员会会议的人员参加，可以邀请公民旁听。
可选委托、授权及邀请
-/
def check_a3aa5fcbd6a6_9 : Rule := ⟨"专题询问会议在常务委员会会议听取和审议相关工作报告后举行，由常务委员会主任或者副主任主持，出席、列席常务委员会会议的人员参加，", none, none, .entrust, "邀请", "公民旁听"⟩
theorem rule_a3aa5fcbd6a6_9 (e : Evidence) (c : Claim) :
    review check_a3aa5fcbd6a6_9 e c = .supported ↔ supported check_a3aa5fcbd6a6_9 e c :=
  supported_iff check_a3aa5fcbd6a6_9 e c
example : tests check_a3aa5fcbd6a6_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第十条（节选）　常务委员会针对司法工作的突出问题，可以进行专题询问，
可选办理方式
-/
def check_2645c4bd67ee_10 : Rule := ⟨"常务委员会针对司法工作的突出问题，", none, none, .method, "进行", "专题询问"⟩
theorem rule_2645c4bd67ee_10 (e : Evidence) (c : Claim) :
    review check_2645c4bd67ee_10 e c = .supported ↔ supported check_2645c4bd67ee_10 e c :=
  supported_iff check_2645c4bd67ee_10 e c
example : tests check_2645c4bd67ee_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第十九条（节选）　需要免去或者撤销职务的，通报其主管部门依法按照人事管理权限和程序办理，必要时可以依法提出罢免案。
可选申请及提议
-/
def check_2645c4bd67ee_19 : Rule := ⟨"需要免去或者撤销职务的，通报其主管部门依法按照人事管理权限和程序办理，必要时", some "必要时", some "依法", .request, "提出", "罢免案"⟩
theorem rule_2645c4bd67ee_19 (e : Evidence) (c : Claim) :
    review check_2645c4bd67ee_19 e c = .supported ↔ supported check_2645c4bd67ee_19 e c :=
  supported_iff check_2645c4bd67ee_19 e c
example : tests check_2645c4bd67ee_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十条（节选）　列入省人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_5801dd930fe3_30 : Rule := ⟨"列入省人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_5801dd930fe3_30 (e : Evidence) (c : Claim) :
    review check_5801dd930fe3_30 e c = .supported ↔ supported check_5801dd930fe3_30 e c :=
  supported_iff check_5801dd930fe3_30 e c
example : tests check_5801dd930fe3_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十九条（节选）　专门委员会审议或者常务委员会工作机构研究时，可以邀请其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，
可选委托、授权及邀请
-/
def check_5801dd930fe3_39 : Rule := ⟨"专门委员会审议或者常务委员会工作机构研究时，", none, none, .entrust, "邀请", "其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议"⟩
theorem rule_5801dd930fe3_39 (e : Evidence) (c : Claim) :
    review check_5801dd930fe3_39 e c = .supported ↔ supported check_5801dd930fe3_39 e c :=
  supported_iff check_5801dd930fe3_39 e c
example : tests check_5801dd930fe3_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第四十八条（节选）　常务委员会在审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_5801dd930fe3_48 : Rule := ⟨"常务委员会在审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_5801dd930fe3_48 (e : Evidence) (c : Claim) :
    review check_5801dd930fe3_48 e c = .supported ↔ supported check_5801dd930fe3_48 e c :=
  supported_iff check_5801dd930fe3_48 e c
example : tests check_5801dd930fe3_48 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_5801dd930fe3_59 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_5801dd930fe3_59 (e : Evidence) (c : Claim) :
    review check_5801dd930fe3_59 e c = .supported ↔ supported check_5801dd930fe3_59 e c :=
  supported_iff check_5801dd930fe3_59 e c
example : tests check_5801dd930fe3_59 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第二十一条（节选）　排污单位可以委托具有相应能力的第三方治理机构代其运营大气污染防治设施或者实施大气污染治理，
可选委托、授权及邀请
-/
def check_224eedd27f0b_21 : Rule := ⟨"排污单位", none, none, .entrust, "委托", "具有相应能力的第三方治理机构代其运营大气污染防治设施或者实施大气污染治理"⟩
theorem rule_224eedd27f0b_21 (e : Evidence) (c : Claim) :
    review check_224eedd27f0b_21 e c = .supported ↔ supported check_224eedd27f0b_21 e c :=
  supported_iff check_224eedd27f0b_21 e c
example : tests check_224eedd27f0b_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第四十七条（节选）　当事人可以通过协商、调解的方式解决学校安全事故纠纷，
可选办理方式
-/
def check_e27fb7a7b4a1_47 : Rule := ⟨"当事人", none, none, .method, "通过", "协商、调解的方式解决学校安全事故纠纷"⟩
theorem rule_e27fb7a7b4a1_47 (e : Evidence) (c : Claim) :
    review check_e27fb7a7b4a1_47 e c = .supported ↔ supported check_e27fb7a7b4a1_47 e c :=
  supported_iff check_e27fb7a7b4a1_47 e c
example : tests check_e27fb7a7b4a1_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第三十一条（节选）　代表联络站（点）在组织常规接待的基础上，可以组织主题接待。
可选组织及规划
-/
def check_7c3410b654ad_31 : Rule := ⟨"代表联络站（点）在组织常规接待的基础上，", none, none, .organization, "组织", "主题接待"⟩
theorem rule_7c3410b654ad_31 (e : Evidence) (c : Claim) :
    review check_7c3410b654ad_31 e c = .supported ↔ supported check_7c3410b654ad_31 e c :=
  supported_iff check_7c3410b654ad_31 e c
example : tests check_7c3410b654ad_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第二十一条（节选）　不宜采取家庭承包方式的农村土地，可以直接通过招标、拍卖、公开协商等方式实行承包经营，
可选办理方式
-/
def check_75338733373c_21 : Rule := ⟨"不宜采取家庭承包方式的农村土地，", none, some "直接", .method, "通过", "招标、拍卖、公开协商等方式实行承包经营"⟩
theorem rule_75338733373c_21 (e : Evidence) (c : Claim) :
    review check_75338733373c_21 e c = .supported ↔ supported check_75338733373c_21 e c :=
  supported_iff check_75338733373c_21 e c
example : tests check_75338733373c_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第十五条（节选）　常务委员会可以选择关系经济社会发展大局和群众切身利益、社会普遍关注的重大建设项目，
可选办理方式
-/
def check_3b4db355cb08_15 : Rule := ⟨"常务委员会", none, none, .method, "选择", "关系经济社会发展大局和群众切身利益、社会普遍关注的重大建设项目"⟩
theorem rule_3b4db355cb08_15 (e : Evidence) (c : Claim) :
    review check_3b4db355cb08_15 e c = .supported ↔ supported check_3b4db355cb08_15 e c :=
  supported_iff check_3b4db355cb08_15 e c
example : tests check_3b4db355cb08_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第二十三条（节选）　执法检查组可以采取听取汇报、召开座谈会、个别走访、抽样调查、实地考察等形式全面了解执法情况。
可选办理方式
-/
def check_3b4db355cb08_23 : Rule := ⟨"执法检查组", none, none, .method, "采取", "听取汇报、召开座谈会、个别走访、抽样调查、实地考察等形式全面了解执法情况"⟩
theorem rule_3b4db355cb08_23 (e : Evidence) (c : Claim) :
    review check_3b4db355cb08_23 e c = .supported ↔ supported check_3b4db355cb08_23 e c :=
  supported_iff check_3b4db355cb08_23 e c
example : tests check_3b4db355cb08_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
原文节选
第四十五条（节选）　常务委员会举行会议时，可以邀请公民旁听，
可选委托、授权及邀请
-/
def check_3b4db355cb08_45 : Rule := ⟨"常务委员会举行会议时，", none, none, .entrust, "邀请", "公民旁听"⟩
theorem rule_3b4db355cb08_45 (e : Evidence) (c : Claim) :
    review check_3b4db355cb08_45 e c = .supported ↔ supported check_3b4db355cb08_45 e c :=
  supported_iff check_3b4db355cb08_45 e c
example : tests check_3b4db355cb08_45 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第十三条（节选）　企业职工人数较多的乡镇、街道，可以建立基层工会的联合会。
可选组织及规划
-/
def check_d71271ee31c6_13 : Rule := ⟨"企业职工人数较多的乡镇、街道，", none, none, .organization, "建立", "基层工会的联合会"⟩
theorem rule_d71271ee31c6_13 (e : Evidence) (c : Claim) :
    review check_d71271ee31c6_13 e c = .supported ↔ supported check_d71271ee31c6_13 e c :=
  supported_iff check_d71271ee31c6_13 e c
example : tests check_d71271ee31c6_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第二十八条（节选）　社会力量兴办的公益性养老机构与政府兴办的养老机构享有相同的土地使用政策，可以依法使用国有划拨土地或者农民集体所有的土地。
可选办理方式
-/
def check_d192356ce639_28 : Rule := ⟨"社会力量兴办的公益性养老机构与政府兴办的养老机构享有相同的土地使用政策，", none, some "依法", .method, "使用", "国有划拨土地或者农民集体所有的土地"⟩
theorem rule_d192356ce639_28 (e : Evidence) (c : Claim) :
    review check_d192356ce639_28 e c = .supported ↔ supported check_d192356ce639_28 e c :=
  supported_iff check_d192356ce639_28 e c
example : tests check_d192356ce639_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
原文节选
第二十条（节选）　公共就业服务机构可以根据用人单位或者劳动者的需求，提供人力资源和社会保障事务代理服务。
可选办理方式
-/
def check_6a0607183667_20 : Rule := ⟨"公共就业服务机构", none, some "根据用人单位或者劳动者的需求", .method, "提供", "人力资源和社会保障事务代理服务"⟩
theorem rule_6a0607183667_20 (e : Evidence) (c : Claim) :
    review check_6a0607183667_20 e c = .supported ↔ supported check_6a0607183667_20 e c :=
  supported_iff check_6a0607183667_20 e c
example : tests check_6a0607183667_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第八条（节选）　律师协会是依法设立的律师的自律性组织，省设立地方律师协会，设区的市根据需要可以设立律师协会。
可选组织及规划
-/
def check_772230c88c82_8 : Rule := ⟨"律师协会是依法设立的律师的自律性组织，省设立地方律师协会，设区的市根据需要", none, none, .organization, "设立", "律师协会"⟩
theorem rule_772230c88c82_8 (e : Evidence) (c : Claim) :
    review check_772230c88c82_8 e c = .supported ↔ supported check_772230c88c82_8 e c :=
  supported_iff check_772230c88c82_8 e c
example : tests check_772230c88c82_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省律师执业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7
原文节选
第二十四条（节选）　律师代理申诉，可以查阅案卷，
可选办理方式
-/
def check_772230c88c82_24 : Rule := ⟨"律师代理申诉，", none, none, .method, "查阅", "案卷"⟩
theorem rule_772230c88c82_24 (e : Evidence) (c : Claim) :
    review check_772230c88c82_24 e c = .supported ↔ supported check_772230c88c82_24 e c :=
  supported_iff check_772230c88c82_24 e c
example : tests check_772230c88c82_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第十九条（节选）　举办大型赛会或者其他大型社会活动需要志愿服务的，举办者可以委托志愿服务组织招募志愿者，
可选委托、授权及邀请
-/
def check_ff656b7e3f30_19 : Rule := ⟨"举办大型赛会或者其他大型社会活动需要志愿服务的，举办者", none, none, .entrust, "委托", "志愿服务组织招募志愿者"⟩
theorem rule_ff656b7e3f30_19 (e : Evidence) (c : Claim) :
    review check_ff656b7e3f30_19 e c = .supported ↔ supported check_ff656b7e3f30_19 e c :=
  supported_iff check_ff656b7e3f30_19 e c
example : tests check_ff656b7e3f30_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第三十八条（节选）　外商投资旅行社和外省（市、区）旅行社可以组织国内外旅游团队直接到本省进行旅游活动。
可选组织及规划
-/
def check_d1eefdaebe9d_38 : Rule := ⟨"外商投资旅行社和外省（市、区）旅行社", none, none, .organization, "组织", "国内外旅游团队直接到本省进行旅游活动"⟩
theorem rule_d1eefdaebe9d_38 (e : Evidence) (c : Claim) :
    review check_d1eefdaebe9d_38 e c = .supported ↔ supported check_d1eefdaebe9d_38 e c :=
  supported_iff check_d1eefdaebe9d_38 e c
example : tests check_d1eefdaebe9d_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三十二条（节选）　村民小组距离选举大会会场较远的，经村民会议或者村民代表会议决定，可以设立投票站。
可选组织及规划
-/
def check_f0dd1ae32a6b_32 : Rule := ⟨"村民小组距离选举大会会场较远的，经村民会议或者村民代表会议决定，", none, none, .organization, "设立", "投票站"⟩
theorem rule_f0dd1ae32a6b_32 (e : Evidence) (c : Claim) :
    review check_f0dd1ae32a6b_32 e c = .supported ↔ supported check_f0dd1ae32a6b_32 e c :=
  supported_iff check_f0dd1ae32a6b_32 e c
example : tests check_f0dd1ae32a6b_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第三十三条（节选）　建设项目重点污染物排放总量实行等量或者倍量置换，余量可以进行交易。
可选办理方式
-/
def check_56943767deaf_33 : Rule := ⟨"建设项目重点污染物排放总量实行等量或者倍量置换，余量", none, none, .method, "进行", "交易"⟩
theorem rule_56943767deaf_33 (e : Evidence) (c : Claim) :
    review check_56943767deaf_33 e c = .supported ↔ supported check_56943767deaf_33 e c :=
  supported_iff check_56943767deaf_33 e c
example : tests check_56943767deaf_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省知识产权保护工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827
原文节选
第二十五条（节选）　负责知识产权保护的部门可以聘请专家作为技术调查官，
可选委托、授权及邀请
-/
def check_89a4654f3225_25 : Rule := ⟨"负责知识产权保护的部门", none, none, .entrust, "聘请", "专家作为技术调查官"⟩
theorem rule_89a4654f3225_25 (e : Evidence) (c : Claim) :
    review check_89a4654f3225_25 e c = .supported ↔ supported check_89a4654f3225_25 e c :=
  supported_iff check_89a4654f3225_25 e c
example : tests check_89a4654f3225_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第二十五条（节选）　中型以上矿山企业领取采矿许可证满三年，小型矿山企业或个体采矿者领取采矿许可证满一年，无正当理由不进行生产或者建设的，原发证机关可以终止其采矿权，
可选决策程序
-/
def check_d758c040305c_25 : Rule := ⟨"中型以上矿山企业领取采矿许可证满三年，小型矿山企业或个体采矿者领取采矿许可证满一年，无正当理由不进行生产或者建设的，原发证机关", none, none, .decision, "终止", "其采矿权"⟩
theorem rule_d758c040305c_25 (e : Evidence) (c : Claim) :
    review check_d758c040305c_25 e c = .supported ↔ supported check_d758c040305c_25 e c :=
  supported_iff check_d758c040305c_25 e c
example : tests check_d758c040305c_25 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa
原文节选
第二十七条（节选）　对国家和本省国民经济发展具有重要价值的矿产资源，省人民政府可以设立矿产资源重点保护区。
可选组织及规划
-/
def check_d758c040305c_27 : Rule := ⟨"对国家和本省国民经济发展具有重要价值的矿产资源，省人民政府", none, none, .organization, "设立", "矿产资源重点保护区"⟩
theorem rule_d758c040305c_27 (e : Evidence) (c : Claim) :
    review check_d758c040305c_27 e c = .supported ↔ supported check_d758c040305c_27 e c :=
  supported_iff check_d758c040305c_27 e c
example : tests check_d758c040305c_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第二十九条（节选）　省人民政府可以依照法律、法规或者国家有关规定，制定本省失信惩戒措施补充清单，
可选组织及规划
-/
def check_6a9c7b1d79ed_29 : Rule := ⟨"省人民政府", none, some "依照法律、法规或者国家有关规定", .organization, "制定", "本省失信惩戒措施补充清单"⟩
theorem rule_6a9c7b1d79ed_29 (e : Evidence) (c : Claim) :
    review check_6a9c7b1d79ed_29 e c = .supported ↔ supported check_6a9c7b1d79ed_29 e c :=
  supported_iff check_6a9c7b1d79ed_29 e c
example : tests check_6a9c7b1d79ed_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省私营企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656
原文节选
第二十三条（节选）　私营企业工会主席可以列席企业董事会研究企业长远发展规划和涉及职工切身利益等重大问题的会议，
可选议事与提交程序
-/
def check_8ebf19f43179_23 : Rule := ⟨"私营企业工会主席", none, none, .convene, "列席", "企业董事会研究企业长远发展规划和涉及职工切身利益等重大问题的会议"⟩
theorem rule_8ebf19f43179_23 (e : Evidence) (c : Claim) :
    review check_8ebf19f43179_23 e c = .supported ↔ supported check_8ebf19f43179_23 e c :=
  supported_iff check_8ebf19f43179_23 e c
example : tests check_8ebf19f43179_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第八条（节选）　企业可以通过人才和项目相结合、公开招标、设立省外研发机构等方式引进科技创新人才，
可选办理方式
-/
def check_e0be0ffad8fe_8 : Rule := ⟨"企业", none, none, .method, "通过", "人才和项目相结合、公开招标、设立省外研发机构等方式引进科技创新人才"⟩
theorem rule_e0be0ffad8fe_8 (e : Evidence) (c : Claim) :
    review check_e0be0ffad8fe_8 e c = .supported ↔ supported check_e0be0ffad8fe_8 e c :=
  supported_iff check_e0be0ffad8fe_8 e c
example : tests check_e0be0ffad8fe_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第二十一条（节选）　科技项目承担单位可以建立科研财务助理制度，
可选组织及规划
-/
def check_e0be0ffad8fe_21 : Rule := ⟨"科技项目承担单位", none, none, .organization, "建立", "科研财务助理制度"⟩
theorem rule_e0be0ffad8fe_21 (e : Evidence) (c : Claim) :
    review check_e0be0ffad8fe_21 e c = .supported ↔ supported check_e0be0ffad8fe_21 e c :=
  supported_iff check_e0be0ffad8fe_21 e c
example : tests check_e0be0ffad8fe_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第二十八条（节选）　政府设立的高等学校、研究开发机构的主要负责人作为科技成果的主要完成人或者对科技成果转化作出重要贡献的，可以依法获得现金奖励。
可选办理方式
-/
def check_e0be0ffad8fe_28 : Rule := ⟨"政府设立的高等学校、研究开发机构的主要负责人作为科技成果的主要完成人或者对科技成果转化作出重要贡献的，", none, some "依法", .method, "获得", "现金奖励"⟩
theorem rule_e0be0ffad8fe_28 (e : Evidence) (c : Claim) :
    review check_e0be0ffad8fe_28 e c = .supported ↔ supported check_e0be0ffad8fe_28 e c :=
  supported_iff check_e0be0ffad8fe_28 e c
example : tests check_e0be0ffad8fe_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第二十七条（节选）　县级以上人民政府应急指挥机构根据突发事件应对工作需要，可以要求有关通信服务单位提供突发事件求助人的相关信息，
可选申请及提议
-/
def check_3b529a425401_27 : Rule := ⟨"县级以上人民政府应急指挥机构根据突发事件应对工作需要，", none, none, .request, "要求", "有关通信服务单位提供突发事件求助人的相关信息"⟩
theorem rule_3b529a425401_27 (e : Evidence) (c : Claim) :
    review check_3b529a425401_27 e c = .supported ↔ supported check_3b529a425401_27 e c :=
  supported_iff check_3b529a425401_27 e c
example : tests check_3b529a425401_27 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第二十二条（节选）　县级以上红十字会可以依法设立红十字基金会或者专项基金，
可选组织及规划
-/
def check_ff18f64d3188_22 : Rule := ⟨"县级以上红十字会", none, some "依法", .organization, "设立", "红十字基金会或者专项基金"⟩
theorem rule_ff18f64d3188_22 (e : Evidence) (c : Claim) :
    review check_ff18f64d3188_22 e c = .supported ↔ supported check_ff18f64d3188_22 e c :=
  supported_iff check_ff18f64d3188_22 e c
example : tests check_ff18f64d3188_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第十一条（节选）　行政执法机关在其法定职权范围内，依照法律、法规、规章的规定，可以委托符合法定条件的其他行政执法机关或者组织行使行政执法职权。
可选委托、授权及邀请
-/
def check_c7eb78371378_11 : Rule := ⟨"行政执法机关在其法定职权范围内，依照法律、法规、规章的规定，", none, none, .entrust, "委托", "符合法定条件的其他行政执法机关或者组织行使行政执法职权"⟩
theorem rule_c7eb78371378_11 (e : Evidence) (c : Claim) :
    review check_c7eb78371378_11 e c = .supported ↔ supported check_c7eb78371378_11 e c :=
  supported_iff check_c7eb78371378_11 e c
example : tests check_c7eb78371378_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第九条（节选）　县级以上人民代表大会常务委员会有关工作机构开展预算审查监督工作，可以成立预算审查监督咨询专家组、引入第三方机构等为预算审查监督工作提供服务。
可选组织及规划
-/
def check_b4b156ea0d40_9 : Rule := ⟨"县级以上人民代表大会常务委员会有关工作机构开展预算审查监督工作，", none, none, .organization, "成立", "预算审查监督咨询专家组、引入第三方机构等为预算审查监督工作提供服务"⟩
theorem rule_b4b156ea0d40_9 (e : Evidence) (c : Claim) :
    review check_b4b156ea0d40_9 e c = .supported ↔ supported check_b4b156ea0d40_9 e c :=
  supported_iff check_b4b156ea0d40_9 e c
example : tests check_b4b156ea0d40_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十九条（节选）　县级以上人民代表大会常务委员会有关工作机构可以委托第三方机构对本级人民政府重点支出、重大投资项目和部门预算的资金，
可选委托、授权及邀请
-/
def check_b4b156ea0d40_29 : Rule := ⟨"县级以上人民代表大会常务委员会有关工作机构", none, none, .entrust, "委托", "第三方机构对本级人民政府重点支出、重大投资项目和部门预算的资金"⟩
theorem rule_b4b156ea0d40_29 (e : Evidence) (c : Claim) :
    review check_b4b156ea0d40_29 e c = .supported ↔ supported check_b4b156ea0d40_29 e c :=
  supported_iff check_b4b156ea0d40_29 e c
example : tests check_b4b156ea0d40_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第四十三条（节选）　县级以上人民代表大会有关专门委员会或者常务委员会有关工作机构认为必要，经常务委员会主任会议研究同意，可以要求被审计单位负责人列席常务委员会会议，
可选申请及提议
-/
def check_b4b156ea0d40_43 : Rule := ⟨"县级以上人民代表大会有关专门委员会或者常务委员会有关工作机构认为必要，经常务委员会主任会议研究同意，", some "经常务委员会主任会议研究同意", none, .request, "要求", "被审计单位负责人列席常务委员会会议"⟩
theorem rule_b4b156ea0d40_43 (e : Evidence) (c : Claim) :
    review check_b4b156ea0d40_43 e c = .supported ↔ supported check_b4b156ea0d40_43 e c :=
  supported_iff check_b4b156ea0d40_43 e c
example : tests check_b4b156ea0d40_43 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
