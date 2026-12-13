import LocalLaw.PublicClauses

/- 对原文并列的个人与单位或组织分别核对。类型依原文确定，不在本模型中推定两类集体主体可以互相替代。
“擅自”“非法”等限定随行为整体核实。适用范围、其他分句、例外、资格及时间分别取证。
权利或许可不要求实际行使。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicClauses

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第九条（节选）　任何单位和个人不得在禁止生产区生产、捕捞、采集特定农产品。
并列主体禁令核对
-/
def check_a962fe5dc407_9 : Rule := ⟨"任何单位和个人不得", .unit, .ban, "在禁止生产区生产、捕捞、采集特定农产品"⟩
theorem rule_a962fe5dc407_9 (e : Evidence) (p : Party) :
    review check_a962fe5dc407_9 e p = .excepted ↔ named check_a962fe5dc407_9 p ∧
      (e check_a962fe5dc407_9).scope = .yes ∧ (e check_a962fe5dc407_9).exception p = .yes :=
  exception_iff check_a962fe5dc407_9 e p
example : tests check_a962fe5dc407_9 =
    [.forbidden, .avoided, .differentParty, .pending, .avoided, .outside, .pending, .excepted, .pending, .notApplicable, .pending] := by rfl

end LocalLaw.Supplement
