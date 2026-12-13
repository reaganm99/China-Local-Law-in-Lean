import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十六条（节选）　中介机构提供有偿服务应当遵循合法、自愿有偿、委托人付费的原则，不得依托国家机关或者以国家机关的名义强制服务并收费。
同句分段核对义务与禁止
-/
def check_236e3f1c5b66_16 : Rule :=
  ⟨⟨"中介机构提供有偿服务", .duty, "遵循合法、自愿有偿、委托人付费的原则"⟩, ⟨"", .ban, "依托国家机关或者以国家机关的名义强制服务并收费"⟩⟩
theorem rule_236e3f1c5b66_16 (a b : Evidence) :
    review check_236e3f1c5b66_16 a b =
      (interpret check_236e3f1c5b66_16.first.mode .yes, interpret check_236e3f1c5b66_16.second.mode .yes) ↔
      (a.applies check_236e3f1c5b66_16.first = .yes ∧ a.occurrence check_236e3f1c5b66_16.first = .yes) ∧
      (b.applies check_236e3f1c5b66_16.second = .yes ∧ b.occurrence check_236e3f1c5b66_16.second = .yes) :=
  review_iff check_236e3f1c5b66_16 a b
example : tests check_236e3f1c5b66_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第九条（节选）　区（市）、森林防火重点镇人民政府（街道办事处）应当按照有关规定组织建立森林防火队伍，森林防火重点村（社区）应当建立森林扑火预备队伍。
同句分段核对义务与义务
-/
def check_2dab0be2905e_9 : Rule :=
  ⟨⟨"区（市）、森林防火重点镇人民政府（街道办事处）", .duty, "按照有关规定组织建立森林防火队伍"⟩, ⟨"森林防火重点村（社区）", .duty, "建立森林扑火预备队伍"⟩⟩
theorem rule_2dab0be2905e_9 (a b : Evidence) :
    review check_2dab0be2905e_9 a b =
      (interpret check_2dab0be2905e_9.first.mode .yes, interpret check_2dab0be2905e_9.second.mode .yes) ↔
      (a.applies check_2dab0be2905e_9.first = .yes ∧ a.occurrence check_2dab0be2905e_9.first = .yes) ∧
      (b.applies check_2dab0be2905e_9.second = .yes ∧ b.occurrence check_2dab0be2905e_9.second = .yes) :=
  review_iff check_2dab0be2905e_9 a b
example : tests check_2dab0be2905e_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第二十三条（节选）　被检查单位应当积极配合，不得阻挠、妨碍检查活动。
同句分段核对义务与禁止
-/
def check_2dab0be2905e_23 : Rule :=
  ⟨⟨"被检查单位", .duty, "积极配合"⟩, ⟨"", .ban, "阻挠、妨碍检查活动"⟩⟩
theorem rule_2dab0be2905e_23 (a b : Evidence) :
    review check_2dab0be2905e_23 a b =
      (interpret check_2dab0be2905e_23.first.mode .yes, interpret check_2dab0be2905e_23.second.mode .yes) ↔
      (a.applies check_2dab0be2905e_23.first = .yes ∧ a.occurrence check_2dab0be2905e_23.first = .yes) ∧
      (b.applies check_2dab0be2905e_23.second = .yes ∧ b.occurrence check_2dab0be2905e_23.second = .yes) :=
  review_iff check_2dab0be2905e_23 a b
example : tests check_2dab0be2905e_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第三十条（节选）　车站、车辆的广告设置应当合法、规范，不得影响服务标志的识别、服务设施的使用和运营安全。
同句分段核对义务与禁止
-/
def check_b80a31a8a63a_30 : Rule :=
  ⟨⟨"车站、车辆的广告设置", .duty, "合法、规范"⟩, ⟨"", .ban, "影响服务标志的识别、服务设施的使用和运营安全"⟩⟩
theorem rule_b80a31a8a63a_30 (a b : Evidence) :
    review check_b80a31a8a63a_30 a b =
      (interpret check_b80a31a8a63a_30.first.mode .yes, interpret check_b80a31a8a63a_30.second.mode .yes) ↔
      (a.applies check_b80a31a8a63a_30.first = .yes ∧ a.occurrence check_b80a31a8a63a_30.first = .yes) ∧
      (b.applies check_b80a31a8a63a_30.second = .yes ∧ b.occurrence check_b80a31a8a63a_30.second = .yes) :=
  review_iff check_b80a31a8a63a_30 a b
example : tests check_b80a31a8a63a_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
