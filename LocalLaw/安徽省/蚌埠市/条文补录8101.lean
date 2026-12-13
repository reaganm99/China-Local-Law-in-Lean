import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第六条（节选）　起草小组应当对法规的调整范围、涉及的主要矛盾和解决措施、权利义务关系等问题进行调查研究和论证，
对字限定与同案行为核对
-/
def check_8ec3d3110e81_6 : Rule :=
  ⟨"起草小组", false, .regarding, "法规的调整范围、涉及的主要矛盾和解决措施、权利义务关系等问题", "进行", "调查研究和论证"⟩
theorem rule_8ec3d3110e81_6 (e : Evidence) :
    review check_8ec3d3110e81_6 e = .matched ↔ confirmed check_8ec3d3110e81_6 e :=
  matched_iff check_8ec3d3110e81_6 e
example : tests check_8ec3d3110e81_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《蚌埠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d510d01413
原文节选
第三十四条（节选）　法制工作委员会可以对有关法规具体问题的询问给予答复，
对字限定与同案行为核对
-/
def check_8ec3d3110e81_34 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "给予", "答复"⟩
theorem rule_8ec3d3110e81_34 (e : Evidence) :
    review check_8ec3d3110e81_34 e = .matched ↔ confirmed check_8ec3d3110e81_34 e :=
  matched_iff check_8ec3d3110e81_34 e
example : tests check_8ec3d3110e81_34 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第二十八条（节选）　市、县（区）人民政府应当与人民法院建立健全企业破产处置协调联动机制，
与字限定与同案行为核对
-/
def check_5888c4d61225_28 : Rule :=
  ⟨"市、县（区）人民政府", false, .withParty, "人民法院", "建立", "健全企业破产处置协调联动机制"⟩
theorem rule_5888c4d61225_28 (e : Evidence) :
    review check_5888c4d61225_28 e = .matched ↔ confirmed check_5888c4d61225_28 e :=
  matched_iff check_5888c4d61225_28 e
example : tests check_5888c4d61225_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第十三条（节选）　市、县、区人民政府文化和旅游部门、大遗址专门管理机构应当对拍摄活动进行监督。
对字限定与同案行为核对
-/
def check_6d5f6a366d15_13 : Rule :=
  ⟨"市、县、区人民政府文化和旅游部门、大遗址专门管理机构", false, .regarding, "拍摄活动", "进行", "监督"⟩
theorem rule_6d5f6a366d15_13 (e : Evidence) :
    review check_6d5f6a366d15_13 e = .matched ↔ confirmed check_6d5f6a366d15_13 e :=
  matched_iff check_6d5f6a366d15_13 e
example : tests check_6d5f6a366d15_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第八条（节选）　建设单位对电梯的选型配置应当与建筑结构、使用需求相适应，
与字限定与同案行为核对
-/
def check_ec22b26bd359_8 : Rule :=
  ⟨"建设单位对电梯的选型配置", false, .withParty, "建筑结构、使用需求", "相适应", ""⟩
theorem rule_ec22b26bd359_8 (e : Evidence) :
    review check_ec22b26bd359_8 e = .matched ↔ confirmed check_ec22b26bd359_8 e :=
  matched_iff check_ec22b26bd359_8 e
example : tests check_ec22b26bd359_8 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
