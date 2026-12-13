import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第七条（节选）　在城市轨道交通站点、地面公共交通枢纽、游客集散地等可以实现自驾车辆与公共交通换乘的地段，停车场主管部门应当规划建设公共停车场。
同句分段核对可选行为与义务
-/
def check_c803c10c221d_7 : Rule :=
  ⟨⟨"在城市轨道交通站点、地面公共交通枢纽、游客集散地等", .option, "实现自驾车辆与公共交通换乘的地段"⟩, ⟨"停车场主管部门", .duty, "规划建设公共停车场"⟩⟩
theorem rule_c803c10c221d_7 (a b : Evidence) :
    review check_c803c10c221d_7 a b =
      (interpret check_c803c10c221d_7.first.mode .yes, interpret check_c803c10c221d_7.second.mode .yes) ↔
      (a.applies check_c803c10c221d_7.first = .yes ∧ a.occurrence check_c803c10c221d_7.first = .yes) ∧
      (b.applies check_c803c10c221d_7.second = .yes ∧ b.occurrence check_c803c10c221d_7.second = .yes) :=
  review_iff check_c803c10c221d_7 a b
example : tests check_c803c10c221d_7 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
