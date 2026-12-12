import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第五十四条（节选）　市、县（区）人民政府审计机关应当依法对政府投资举办或者接受政府补贴资金的养老服务组织进行审计监督。
依法履行事项核对
-/
def check_2a31c16b0e0b_54 : Rule := ⟨"", "市、县（区）人民政府审计机关", .duty, "对政府投资举办或者接受政府补贴资金的养老服务组织进行审计监督"⟩
theorem rule_2a31c16b0e0b_54 (e : Evidence) :
    review check_2a31c16b0e0b_54 e = .confirmed ↔ verified check_2a31c16b0e0b_54 e :=
  verified_iff check_2a31c16b0e0b_54 e
example : tests check_2a31c16b0e0b_54 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第十五条（节选）　相关专业技术人员应当依法取得相应的执业资格。
依法履行事项核对
-/
def check_d4a65dce4aa6_15 : Rule := ⟨"", "相关专业技术人员", .duty, "取得相应的执业资格"⟩
theorem rule_d4a65dce4aa6_15 (e : Evidence) :
    review check_d4a65dce4aa6_15 e = .confirmed ↔ verified check_d4a65dce4aa6_15 e :=
  verified_iff check_d4a65dce4aa6_15 e
example : tests check_d4a65dce4aa6_15 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
