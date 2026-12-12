import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_661ebb005e7d_18 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_661ebb005e7d_18 (e : Evidence) (c : Claim) :
    review check_661ebb005e7d_18 e c = .supported ↔ supported check_661ebb005e7d_18 e c :=
  supported_iff check_661ebb005e7d_18 e c
example : tests check_661ebb005e7d_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第二十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_661ebb005e7d_20 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_661ebb005e7d_20 (e : Evidence) (c : Claim) :
    review check_661ebb005e7d_20 e c = .supported ↔ supported check_661ebb005e7d_20 e c :=
  supported_iff check_661ebb005e7d_20 e c
example : tests check_661ebb005e7d_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第三十八条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构可以组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选组织及规划
-/
def check_661ebb005e7d_38 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", none, none, .organization, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_661ebb005e7d_38 (e : Evidence) (c : Claim) :
    review check_661ebb005e7d_38 e c = .supported ↔ supported check_661ebb005e7d_38 e c :=
  supported_iff check_661ebb005e7d_38 e c
example : tests check_661ebb005e7d_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第四十一条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_661ebb005e7d_41 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_661ebb005e7d_41 (e : Evidence) (c : Claim) :
    review check_661ebb005e7d_41 e c = .supported ↔ supported check_661ebb005e7d_41 e c :=
  supported_iff check_661ebb005e7d_41 e c
example : tests check_661ebb005e7d_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第四十八条（节选）　既有住宅小区内，经业主大会或者业主大会授权的业主委员会同意，可以通过改造、加装等方式建设车辆充电设施，
可选办理方式
-/
def check_e2d60c21cc54_48 : Rule := ⟨"既有住宅小区内，经业主大会或者业主大会授权的业主委员会同意，", none, none, .method, "通过", "改造、加装等方式建设车辆充电设施"⟩
theorem rule_e2d60c21cc54_48 (e : Evidence) (c : Claim) :
    review check_e2d60c21cc54_48 e c = .supported ↔ supported check_e2d60c21cc54_48 e c :=
  supported_iff check_e2d60c21cc54_48 e c
example : tests check_e2d60c21cc54_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第二十六条（节选）　针对本章所列重点治理的不文明行为，县级以上人民政府可以组织专项整治行动。
可选组织及规划
-/
def check_ac409b269bea_26 : Rule := ⟨"针对本章所列重点治理的不文明行为，县级以上人民政府", none, none, .organization, "组织", "专项整治行动"⟩
theorem rule_ac409b269bea_26 (e : Evidence) (c : Claim) :
    review check_ac409b269bea_26 e c = .supported ↔ supported check_ac409b269bea_26 e c :=
  supported_iff check_ac409b269bea_26 e c
example : tests check_ac409b269bea_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第十五条（节选）　对非物质文化遗产资源丰富、传统文化积淀深厚的传统村镇、街区、少数民族聚集区等特定区域，县级以上人民政府可以依法设立本级文化生态保护区，
可选组织及规划
-/
def check_66c0ca4d7260_15 : Rule := ⟨"对非物质文化遗产资源丰富、传统文化积淀深厚的传统村镇、街区、少数民族聚集区等特定区域，县级以上人民政府", none, some "依法", .organization, "设立", "本级文化生态保护区"⟩
theorem rule_66c0ca4d7260_15 (e : Evidence) (c : Claim) :
    review check_66c0ca4d7260_15 e c = .supported ↔ supported check_66c0ca4d7260_15 e c :=
  supported_iff check_66c0ca4d7260_15 e c
example : tests check_66c0ca4d7260_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
