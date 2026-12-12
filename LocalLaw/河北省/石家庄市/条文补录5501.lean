import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《石家庄市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196185ca1b465bf
原文节选
第四十一条（节选）　取用地表水或者地下水的单位或者个人应当依法缴纳水资源税。
依法履行事项核对
-/
def check_c434f227a4e4_41 : Rule := ⟨"", "取用地表水或者地下水的单位或者个人", .duty, "缴纳水资源税"⟩
theorem rule_c434f227a4e4_41 (e : Evidence) :
    review check_c434f227a4e4_41 e = .confirmed ↔ verified check_c434f227a4e4_41 e :=
  verified_iff check_c434f227a4e4_41 e
example : tests check_c434f227a4e4_41 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第三十条（节选）　未列入乡镇综合行政执法范围的，由相关职能部门依法处理。
依法办理主体核对
-/
def check_529e4f948d9e_30 : Rule := ⟨"未列入乡镇综合行政执法范围的，", "相关职能部门", .assigned, "处理"⟩
theorem rule_529e4f948d9e_30 (e : Evidence) :
    review check_529e4f948d9e_30 e = .confirmed ↔ verified check_529e4f948d9e_30 e :=
  verified_iff check_529e4f948d9e_30 e
example : tests check_529e4f948d9e_30 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
