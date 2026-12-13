import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十八条（节选）　失业保险基金按照国家规定免征税、费。
单类引用要求核对
-/
def check_fe251720b6fc_18 : Rule :=
  ⟨"失业保险基金", "按照国家规定", .national, none, "免征税、费"⟩
theorem rule_fe251720b6fc_18 (e : Evidence) :
    review check_fe251720b6fc_18 e = .conforms ↔ aligned check_fe251720b6fc_18 e :=
  aligned_iff check_fe251720b6fc_18 e
example : tests check_fe251720b6fc_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第五条（节选）　审计机关依照法律规定独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉。
单类引用要求核对
-/
def check_b8b5bce993c6_5 : Rule :=
  ⟨"审计机关", "依照法律规定", .laws, none, "独立行使审计监督权，不受其他行政机关、社会团体和个人的干涉"⟩
theorem rule_b8b5bce993c6_5 (e : Evidence) :
    review check_b8b5bce993c6_5 e = .conforms ↔ aligned check_b8b5bce993c6_5 e :=
  aligned_iff check_b8b5bce993c6_5 e
example : tests check_b8b5bce993c6_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第十五条（节选）　民族乡应按照国家规定，合理开发和利用本地资源。
单类引用要求核对
-/
def check_8d80eb2d91e9_15 : Rule :=
  ⟨"民族乡应", "按照国家规定", .national, none, "合理开发和利用本地资源"⟩
theorem rule_8d80eb2d91e9_15 (e : Evidence) :
    review check_8d80eb2d91e9_15 e = .conforms ↔ aligned check_8d80eb2d91e9_15 e :=
  aligned_iff check_8d80eb2d91e9_15 e
example : tests check_8d80eb2d91e9_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
