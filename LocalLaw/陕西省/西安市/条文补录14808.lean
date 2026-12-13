import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十九条（节选）　城市道路、桥涵上应当设置车辆限重、限高、限速等标志，机动车应当按照标志规定行驶。
同句分段核对义务与义务
-/
def check_138cc67b1861_29 : Rule :=
  ⟨⟨"城市道路、桥涵上", .duty, "设置车辆限重、限高、限速等标志"⟩, ⟨"机动车", .duty, "按照标志规定行驶"⟩⟩
theorem rule_138cc67b1861_29 (a b : Evidence) :
    review check_138cc67b1861_29 a b =
      (interpret check_138cc67b1861_29.first.mode .yes, interpret check_138cc67b1861_29.second.mode .yes) ↔
      (a.applies check_138cc67b1861_29.first = .yes ∧ a.occurrence check_138cc67b1861_29.first = .yes) ∧
      (b.applies check_138cc67b1861_29.second = .yes ∧ b.occurrence check_138cc67b1861_29.second = .yes) :=
  review_iff check_138cc67b1861_29 a b
example : tests check_138cc67b1861_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第二十六条（节选）　现居住地镇人民政府、街道办事处进行生育登记时，应当向户籍所在地镇人民政府、街道办事处核实有关情况，登记后应当及时将办理情况向户籍所在地通报。
同句分段核对义务与义务
-/
def check_4c967de3368c_26 : Rule :=
  ⟨⟨"现居住地镇人民政府、街道办事处进行生育登记时，", .duty, "向户籍所在地镇人民政府、街道办事处核实有关情况"⟩, ⟨"登记后", .duty, "及时将办理情况向户籍所在地通报"⟩⟩
theorem rule_4c967de3368c_26 (a b : Evidence) :
    review check_4c967de3368c_26 a b =
      (interpret check_4c967de3368c_26.first.mode .yes, interpret check_4c967de3368c_26.second.mode .yes) ↔
      (a.applies check_4c967de3368c_26.first = .yes ∧ a.occurrence check_4c967de3368c_26.first = .yes) ∧
      (b.applies check_4c967de3368c_26.second = .yes ∧ b.occurrence check_4c967de3368c_26.second = .yes) :=
  review_iff check_4c967de3368c_26 a b
example : tests check_4c967de3368c_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
