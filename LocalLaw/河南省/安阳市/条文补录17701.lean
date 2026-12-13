import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
原文节选
第二十条（节选）　对违反餐厨垃圾管理规定的行为，任何单位和个人有权向城市管理部门以及其他有关部门投诉、举报，有关部门应当依法处理，并对投诉、举报人的相关信息进行保密。
相邻行为分别核对权利与义务
-/
def check_e2ec6d5a174b_20 : Rule :=
  ⟨⟨"对违反餐厨垃圾管理规定的行为，任何单位和个人", .right, "向城市管理部门以及其他有关部门投诉、举报"⟩, ⟨"有关部门", .duty, "依法处理，并对投诉、举报人的相关信息进行保密"⟩⟩
theorem rule_e2ec6d5a174b_20 (a b : Evidence) :
    review check_e2ec6d5a174b_20 a b =
      (interpret check_e2ec6d5a174b_20.first.mode .yes, interpret check_e2ec6d5a174b_20.second.mode .yes) ↔
      (a.applies check_e2ec6d5a174b_20.first = .yes ∧ a.occurrence check_e2ec6d5a174b_20.first = .yes) ∧
      (b.applies check_e2ec6d5a174b_20.second = .yes ∧ b.occurrence check_e2ec6d5a174b_20.second = .yes) :=
  review_iff check_e2ec6d5a174b_20 a b
example : tests check_e2ec6d5a174b_20 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
