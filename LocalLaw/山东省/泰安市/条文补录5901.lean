import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第三条（节选）　本市停车管理遵循政府主导、统筹规划、社会共治、便民高效的原则。
多项原则分项复核
-/
def check_7604100afbcc_3 : Rule :=
  ⟨"本市停车管理", "遵循", "政府主导", "统筹规划", ["社会共治", "便民高效"]⟩
theorem rule_7604100afbcc_3 (e : Evidence) :
    review check_7604100afbcc_3 e = .met ↔ confirmed check_7604100afbcc_3 e :=
  met_iff check_7604100afbcc_3 e
example : tests check_7604100afbcc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第八条（节选）　本市开展大气污染防治监管工作，按照属地管理、分级负责、责权分明、全面覆盖的原则，
多项原则分项复核
-/
def check_0e8a7e200f7a_8 : Rule :=
  ⟨"本市开展大气污染防治监管工作，", "按照", "属地管理", "分级负责", ["责权分明", "全面覆盖"]⟩
theorem rule_0e8a7e200f7a_8 (e : Evidence) :
    review check_0e8a7e200f7a_8 e = .met ↔ confirmed check_0e8a7e200f7a_8 e :=
  met_iff check_0e8a7e200f7a_8 e
example : tests check_0e8a7e200f7a_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第二十四条（节选）　大汶口文化遗址的利用，应当符合遗址保护要求，遵循合理、适度、可持续的原则，
多项原则分项复核
-/
def check_99aad82d84eb_24 : Rule :=
  ⟨"大汶口文化遗址的利用，应当符合遗址保护要求，", "遵循", "合理", "适度", ["可持续"]⟩
theorem rule_99aad82d84eb_24 (e : Evidence) :
    review check_99aad82d84eb_24 e = .met ↔ confirmed check_99aad82d84eb_24 e :=
  met_iff check_99aad82d84eb_24 e
example : tests check_99aad82d84eb_24 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第三条（节选）　大运河文化遗产保护工作遵循保护优先、科学规划、分级管理、活化传承、有效利用的原则，
多项原则分项复核
-/
def check_ac8b46ac042b_3 : Rule :=
  ⟨"大运河文化遗产保护工作", "遵循", "保护优先", "科学规划", ["分级管理", "活化传承", "有效利用"]⟩
theorem rule_ac8b46ac042b_3 (e : Evidence) :
    review check_ac8b46ac042b_3 e = .met ↔ confirmed check_ac8b46ac042b_3 e :=
  met_iff check_ac8b46ac042b_3 e
example : tests check_ac8b46ac042b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
原文节选
第三条（节选）　文明行为促进工作坚持政府组织实施、部门协同配合、各级分工负责、社会全面促进、全民共同参与的推进机制，按照以人为本、德法并举、倡导为主、奖惩结合的原则，
多项原则分项复核
-/
def check_b547e52de0d2_3 : Rule :=
  ⟨"文明行为促进工作坚持政府组织实施、部门协同配合、各级分工负责、社会全面促进、全民共同参与的推进机制，", "按照", "以人为本", "德法并举", ["倡导为主", "奖惩结合"]⟩
theorem rule_b547e52de0d2_3 (e : Evidence) :
    review check_b547e52de0d2_3 e = .met ↔ confirmed check_b547e52de0d2_3 e :=
  met_iff check_b547e52de0d2_3 e
example : tests check_b547e52de0d2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
原文节选
第四条（节选）　促进新型工业化，应当坚持中国共产党领导，遵循市场主导、政府引导、协同发展、创新驱动、绿色低碳、安全可控的原则。
多项原则分项复核
-/
def check_54774c10cd03_4 : Rule :=
  ⟨"促进新型工业化，应当坚持中国共产党领导，", "遵循", "市场主导", "政府引导", ["协同发展", "创新驱动", "绿色低碳", "安全可控"]⟩
theorem rule_54774c10cd03_4 (e : Evidence) :
    review check_54774c10cd03_4 e = .met ↔ confirmed check_54774c10cd03_4 e :=
  met_iff check_54774c10cd03_4 e
example : tests check_54774c10cd03_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第三条（节选）　暴雨灾害预警与响应应当坚持以人为本、统筹规划、以防为主、防抗救结合的原则，
多项原则分项复核
-/
def check_64e73dee8304_3 : Rule :=
  ⟨"暴雨灾害预警与响应应当", "坚持", "以人为本", "统筹规划", ["以防为主", "防抗救结合"]⟩
theorem rule_64e73dee8304_3 (e : Evidence) :
    review check_64e73dee8304_3 e = .met ↔ confirmed check_64e73dee8304_3 e :=
  met_iff check_64e73dee8304_3 e
example : tests check_64e73dee8304_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第三条（节选）　献血工作坚持政府领导、社会提倡、多方协同、公民自愿的原则。
多项原则分项复核
-/
def check_9d554cd35a04_3 : Rule :=
  ⟨"献血工作", "坚持", "政府领导", "社会提倡", ["多方协同", "公民自愿"]⟩
theorem rule_9d554cd35a04_3 (e : Evidence) :
    review check_9d554cd35a04_3 e = .met ↔ confirmed check_9d554cd35a04_3 e :=
  met_iff check_9d554cd35a04_3 e
example : tests check_9d554cd35a04_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
