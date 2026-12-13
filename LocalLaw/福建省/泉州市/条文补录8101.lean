import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
原文节选
第五十条（节选）　常务委员会法制工作委员会可以对具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_b81f696610d8_50 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_b81f696610d8_50 (e : Evidence) :
    review check_b81f696610d8_50 e = .matched ↔ confirmed check_b81f696610d8_50 e :=
  matched_iff check_b81f696610d8_50 e
example : tests check_b81f696610d8_50 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《泉州市市区内沟河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185529f1c304a
原文节选
第十一条（节选）　市、区内沟河行政主管部门应当在内沟河管理范围内设立界桩和公告牌。
在字限定与同案行为核对
-/
def check_e0bd56d29013_11 : Rule :=
  ⟨"市、区内沟河行政主管部门", false, .setting, "内沟河管理范围内", "设立", "界桩和公告牌"⟩
theorem rule_e0bd56d29013_11 (e : Evidence) :
    review check_e0bd56d29013_11 e = .matched ↔ confirmed check_e0bd56d29013_11 e :=
  matched_iff check_e0bd56d29013_11 e
example : tests check_e0bd56d29013_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
