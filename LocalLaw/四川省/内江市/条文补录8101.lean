import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《内江市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42
原文节选
第十六条（节选）　市、县（市、区）人民政府住房城乡建设主管部门及其委托的建设工程质量监督机构应当将海绵城市建设施工等相关内容纳入监督，
将字限定与同案行为核对
-/
def check_d9e259300634_16 : Rule :=
  ⟨"市、县（市、区）人民政府住房城乡建设主管部门及其委托的建设工程质量监督机构", false, .object, "海绵城市建设施工等相关内容", "纳入", "监督"⟩
theorem rule_d9e259300634_16 (e : Evidence) :
    review check_d9e259300634_16 e = .matched ↔ confirmed check_d9e259300634_16 e :=
  matched_iff check_d9e259300634_16 e
example : tests check_d9e259300634_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
