import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十九条（节选）　畜禽养殖场（户）对周边村庄人居环境造成污染的，依照有关法律、法规的规定处理。
两类引用要求核对
-/
def check_7695cffe7983_19 : Rule :=
  ⟨"畜禽养殖场（户）对周边村庄人居环境造成污染的，", "依照有关法律、法规的规定", .laws, (some .regulations), "处理"⟩
theorem rule_7695cffe7983_19 (e : Evidence) :
    review check_7695cffe7983_19 e = .conforms ↔ aligned check_7695cffe7983_19 e :=
  aligned_iff check_7695cffe7983_19 e
example : tests check_7695cffe7983_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
