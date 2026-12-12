import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第七十八条（节选）　公职人员在物业管理工作中存在滥用职权、玩忽职守、徇私舞弊等失职渎职行为的，由相关部门对直接负责的主管人员和其他直接责任人员依法给予处理。
依法办理主体核对
-/
def check_f8d46ccd85fa_78 : Rule := ⟨"公职人员在物业管理工作中存在滥用职权、玩忽职守、徇私舞弊等失职渎职行为的，", "相关部门对直接负责的主管人员和其他直接责任人员", .assigned, "给予处理"⟩
theorem rule_f8d46ccd85fa_78 (e : Evidence) :
    review check_f8d46ccd85fa_78 e = .confirmed ↔ verified check_f8d46ccd85fa_78 e :=
  verified_iff check_f8d46ccd85fa_78 e
example : tests check_f8d46ccd85fa_78 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
