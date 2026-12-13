import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第五十三条（节选）　任何单位和个人有权对违反城市更新有关规定的行为向市、旗县区人民政府城市更新主管部门投诉、举报，市、旗县区人民政府城市更新主管部门应当按照规定及时核实处理，并将处理情况反馈投诉、举报人。
相邻行为分别核对权利与义务
-/
def check_ece0151f5db6_53 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对违反城市更新有关规定的行为向市、旗县区人民政府城市更新主管部门投诉、举报"⟩, ⟨"市、旗县区人民政府城市更新主管部门", .duty, "按照规定及时核实处理，并将处理情况反馈投诉、举报人"⟩⟩
theorem rule_ece0151f5db6_53 (a b : Evidence) :
    review check_ece0151f5db6_53 a b =
      (interpret check_ece0151f5db6_53.first.mode .yes, interpret check_ece0151f5db6_53.second.mode .yes) ↔
      (a.applies check_ece0151f5db6_53.first = .yes ∧ a.occurrence check_ece0151f5db6_53.first = .yes) ∧
      (b.applies check_ece0151f5db6_53.second = .yes ∧ b.occurrence check_ece0151f5db6_53.second = .yes) :=
  review_iff check_ece0151f5db6_53 a b
example : tests check_ece0151f5db6_53 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
