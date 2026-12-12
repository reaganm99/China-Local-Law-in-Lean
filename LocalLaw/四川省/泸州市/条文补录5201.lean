import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第十五条（节选）　纳入山体保护专项规划的山体，属于自然保护区、风景名胜区、森林公园等的，按照相关法律法规的规定，进行严格保护。
两类引用要求核对
-/
def check_351d3dfb8959_15 : Rule :=
  ⟨"纳入山体保护专项规划的山体，属于自然保护区、风景名胜区、森林公园等的，", "按照相关法律法规的规定", .laws, (some .regulations), "进行严格保护"⟩
theorem rule_351d3dfb8959_15 (e : Evidence) :
    review check_351d3dfb8959_15 e = .conforms ↔ aligned check_351d3dfb8959_15 e :=
  aligned_iff check_351d3dfb8959_15 e
example : tests check_351d3dfb8959_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十二条（节选）　无法实施原址保护，必须迁移异地保护或者拆除的，应当报原核定公布的人民政府依照有关法律、法规规定批准。
两类引用要求核对
-/
def check_4236045c0ac9_22 : Rule :=
  ⟨"无法实施原址保护，必须迁移异地保护或者拆除的，应当报原核定公布的人民政府", "依照有关法律、法规规定", .laws, (some .regulations), "批准"⟩
theorem rule_4236045c0ac9_22 (e : Evidence) :
    review check_4236045c0ac9_22 e = .conforms ↔ aligned check_4236045c0ac9_22 e :=
  aligned_iff check_4236045c0ac9_22 e
example : tests check_4236045c0ac9_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
