import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第三十二条（节选）　任何单位和个人有权劝阻、制止不文明行为或者向有关部门投诉、举报，有关部门应当依法依规及时处理。
同句分段核对权利与义务
-/
def check_3a5fdf284e94_32 : Rule :=
  ⟨⟨"任何单位和个人", .right, "劝阻、制止不文明行为或者向有关部门投诉、举报"⟩, ⟨"有关部门", .duty, "依法依规及时处理"⟩⟩
theorem rule_3a5fdf284e94_32 (a b : Evidence) :
    review check_3a5fdf284e94_32 a b =
      (interpret check_3a5fdf284e94_32.first.mode .yes, interpret check_3a5fdf284e94_32.second.mode .yes) ↔
      (a.applies check_3a5fdf284e94_32.first = .yes ∧ a.occurrence check_3a5fdf284e94_32.first = .yes) ∧
      (b.applies check_3a5fdf284e94_32.second = .yes ∧ b.occurrence check_3a5fdf284e94_32.second = .yes) :=
  review_iff check_3a5fdf284e94_32 a b
example : tests check_3a5fdf284e94_32 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
