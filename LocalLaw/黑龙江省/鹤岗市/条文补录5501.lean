import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第五十八条（节选）　在城市、镇规划区内，违反规划管理的建设行为由城市管理综合执法部门依法处理。
依法办理主体核对
-/
def check_f83da281729f_58 : Rule := ⟨"在城市、镇规划区内，违反规划管理的建设行为", "城市管理综合执法部门", .assigned, "处理"⟩
theorem rule_f83da281729f_58 (e : Evidence) :
    review check_f83da281729f_58 e = .confirmed ↔ verified check_f83da281729f_58 e :=
  verified_iff check_f83da281729f_58 e
example : tests check_f83da281729f_58 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第十二条（节选）　国家机关及其工作人员在文明祭祀管理工作中不作为、滥用职权、徇私舞弊的，由其所在单位或有关部门依法依规处理。
依法办理主体核对
-/
def check_c876273e193c_12 : Rule := ⟨"国家机关及其工作人员在文明祭祀管理工作中不作为、滥用职权、徇私舞弊的，", "其所在单位或有关部门", .assigned, "依规处理"⟩
theorem rule_c876273e193c_12 (e : Evidence) :
    review check_c876273e193c_12 e = .confirmed ↔ verified check_c876273e193c_12 e :=
  verified_iff check_c876273e193c_12 e
example : tests check_c876273e193c_12 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
