import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第六条（节选）　任何单位和个人都应当爱护园林绿化，有权劝止、投诉和举报破坏园林绿化的行为。
相邻行为分别核对义务与权利
-/
def check_29311054c9b5_6 : Rule :=
  ⟨⟨"任何单位和个人都", .duty, "爱护园林绿化"⟩, ⟨"", .right, "劝止、投诉和举报破坏园林绿化的行为"⟩⟩
theorem rule_29311054c9b5_6 (a b : Evidence) :
    review check_29311054c9b5_6 a b =
      (interpret check_29311054c9b5_6.first.mode .yes, interpret check_29311054c9b5_6.second.mode .yes) ↔
      (a.applies check_29311054c9b5_6.first = .yes ∧ a.occurrence check_29311054c9b5_6.first = .yes) ∧
      (b.applies check_29311054c9b5_6.second = .yes ∧ b.occurrence check_29311054c9b5_6.second = .yes) :=
  review_iff check_29311054c9b5_6 a b
example : tests check_29311054c9b5_6 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第二十二条（节选）　职务科学技术成果实施转化的，科学技术成果完成单位与成果完成人可以根据不同的转化方式，按照国家和省、市有关规定，约定成果完成人应当获得的股权、收益或者奖励。
相邻行为分别核对可选行为与义务
-/
def check_22c06a0b0122_22 : Rule :=
  ⟨⟨"职务科学技术成果实施转化的，科学技术成果完成单位与成果完成人", .option, "根据不同的转化方式，按照国家和省、市有关规定"⟩, ⟨"约定成果完成人", .duty, "获得的股权、收益或者奖励"⟩⟩
theorem rule_22c06a0b0122_22 (a b : Evidence) :
    review check_22c06a0b0122_22 a b =
      (interpret check_22c06a0b0122_22.first.mode .yes, interpret check_22c06a0b0122_22.second.mode .yes) ↔
      (a.applies check_22c06a0b0122_22.first = .yes ∧ a.occurrence check_22c06a0b0122_22.first = .yes) ∧
      (b.applies check_22c06a0b0122_22.second = .yes ∧ b.occurrence check_22c06a0b0122_22.second = .yes) :=
  review_iff check_22c06a0b0122_22 a b
example : tests check_22c06a0b0122_22 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
