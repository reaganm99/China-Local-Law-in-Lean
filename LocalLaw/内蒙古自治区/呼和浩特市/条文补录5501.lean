import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十八条（节选）　侵占中小学、幼儿园规划用地的，由规划行政主管部门依法处罚。
依法办理主体核对
-/
def check_c2c3829f3f39_18 : Rule := ⟨"侵占中小学、幼儿园规划用地的，", "规划行政主管部门", .assigned, "处罚"⟩
theorem rule_c2c3829f3f39_18 (e : Evidence) :
    review check_c2c3829f3f39_18 e = .confirmed ↔ verified check_c2c3829f3f39_18 e :=
  verified_iff check_c2c3829f3f39_18 e
example : tests check_c2c3829f3f39_18 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第二十条（节选）　经批准征用、占用的基本菜田，闲置一年以上的，由国土资源行政主管部门依法向用地单位收取土地闲置费；
依法办理主体核对
-/
def check_e87c20c9ba9e_20 : Rule := ⟨"经批准征用、占用的基本菜田，闲置一年以上的，", "国土资源行政主管部门", .assigned, "向用地单位收取土地闲置费"⟩
theorem rule_e87c20c9ba9e_20 (e : Evidence) :
    review check_e87c20c9ba9e_20 e = .confirmed ↔ verified check_e87c20c9ba9e_20 e :=
  verified_iff check_e87c20c9ba9e_20 e
example : tests check_e87c20c9ba9e_20 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
