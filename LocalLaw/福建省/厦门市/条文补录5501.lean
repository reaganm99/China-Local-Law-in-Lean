import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十一条（节选）　建设单位应当依法对市政工程设施建设项目的勘察、设计、施工、工程监理以及与工程建设有关的重要设备、材料等的采购进行招标。
依法履行事项核对
-/
def check_18b1a9e58074_11 : Rule := ⟨"", "建设单位", .duty, "对市政工程设施建设项目的勘察、设计、施工、工程监理以及与工程建设有关的重要设备、材料等的采购进行招标"⟩
theorem rule_18b1a9e58074_11 (e : Evidence) :
    review check_18b1a9e58074_11 e = .confirmed ↔ verified check_18b1a9e58074_11 e :=
  verified_iff check_18b1a9e58074_11 e
example : tests check_18b1a9e58074_11 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第十七条（节选）　已批准使用的海域，海域使用者超过一年未开发利用的，由市海洋行政主管部门依法责令其开发利用；
依法办理主体核对
-/
def check_f2cb1e6fbf80_17 : Rule := ⟨"已批准使用的海域，海域使用者超过一年未开发利用的，", "市海洋行政主管部门", .assigned, "责令其开发利用"⟩
theorem rule_f2cb1e6fbf80_17 (e : Evidence) :
    review check_f2cb1e6fbf80_17 e = .confirmed ↔ verified check_f2cb1e6fbf80_17 e :=
  verified_iff check_f2cb1e6fbf80_17 e
example : tests check_f2cb1e6fbf80_17 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《厦门市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08c59c561c61
原文节选
第四十八条（节选）　违反本规定第三十一条规定，泄露业主资料，给业主造成损失的，业主可以依法要求赔偿。
依法许可事项核对
-/
def check_19c266686d9d_48 : Rule := ⟨"违反本规定第三十一条规定，泄露业主资料，给业主造成损失的，", "业主", .permission, "要求赔偿"⟩
theorem rule_19c266686d9d_48 (e : Evidence) :
    review check_19c266686d9d_48 e = .confirmed ↔ verified check_19c266686d9d_48 e :=
  verified_iff check_19c266686d9d_48 e
example : tests check_19c266686d9d_48 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
