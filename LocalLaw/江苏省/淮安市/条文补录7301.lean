import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《淮安市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2
原文节选
第三条（节选）　本条例所称农贸市场，是指由市场开办者提供商位、设施、物业服务和其他服务，场内经营者以零售或者批发食用农产品为主的交易场所。
定义的属类与限定语核对
-/
def check_be9b66173cfc_3 : Rule :=
  ⟨"农贸市场", "由市场开办者提供商位、设施、物业服务和其他服务，场内经营者以零售或者批发食用农产品为主", "交易场所", []⟩
theorem rule_be9b66173cfc_3 (e : Evidence) :
    review check_be9b66173cfc_3 e = .matched ↔ fits check_be9b66173cfc_3 e :=
  matched_iff check_be9b66173cfc_3 e
example : tests check_be9b66173cfc_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
