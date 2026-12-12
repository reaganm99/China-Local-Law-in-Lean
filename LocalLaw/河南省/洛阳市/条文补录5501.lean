import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第八条（节选）　偃师区人民政府应当依法在保护范围和建设控制地带设置保护标志和界桩。
依法履行事项核对
-/
def check_025ef944d995_8 : Rule := ⟨"", "偃师区人民政府", .duty, "在保护范围和建设控制地带设置保护标志和界桩"⟩
theorem rule_025ef944d995_8 (e : Evidence) :
    review check_025ef944d995_8 e = .confirmed ↔ verified check_025ef944d995_8 e :=
  verified_iff check_025ef944d995_8 e
example : tests check_025ef944d995_8 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四十七条（节选）　热经营企业、代收热费的单位未执行政府制定的供热价格、收取额外费用或者设置限制条件的，由价格行政主管部门依法进行处罚。
依法办理主体核对
-/
def check_1a591a385af0_47 : Rule := ⟨"热经营企业、代收热费的单位未执行政府制定的供热价格、收取额外费用或者设置限制条件的，", "价格行政主管部门", .assigned, "进行处罚"⟩
theorem rule_1a591a385af0_47 (e : Evidence) :
    review check_1a591a385af0_47 e = .confirmed ↔ verified check_1a591a385af0_47 e :=
  verified_iff check_1a591a385af0_47 e
example : tests check_1a591a385af0_47 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
