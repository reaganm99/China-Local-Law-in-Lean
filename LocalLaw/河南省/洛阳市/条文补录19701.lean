import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第十九条（节选）　对尚未公布为重点文物保护单位和确有价值的文物古迹，市、县（区）文物行政管理部门可以根据文物保护的法律、法规和本细则的规定，通知有关单位予以保护，不得改变原貌，更不得拆迁和改建。
分句前提与独立选择许可核查
-/
def check_12c9344db151_19 : Rule :=
  ⟨"对尚未公布为重点文物保护单位和确有价值的文物古迹", "市、县（区）文物行政管理部门", "", "根据文物保护的法律、法规和本细则的规定", .choice⟩
theorem rule_12c9344db151_19 (e : Evidence) :
    review check_12c9344db151_19 e = outcome check_12c9344db151_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_12c9344db151_19.context = .yes ∧ e.party check_12c9344db151_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12c9344db151_19.action = .yes ∧ qualification check_12c9344db151_19 e = .yes :=
  review_iff check_12c9344db151_19 e
example : tests check_12c9344db151_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第二十五条（节选）　街道两侧设置的停车泊位，应当有明显标志、界限，由经营或者管理单位负责清扫保洁，车辆应当停放有序。
分句前提与独立义务核查
-/
def check_093afb1bf54f_25 : Rule :=
  ⟨"街道两侧设置的停车泊位，", "本分句依上下文确定的适用主体", "", "有明显标志、界限", .duty⟩
theorem rule_093afb1bf54f_25 (e : Evidence) :
    review check_093afb1bf54f_25 e = outcome check_093afb1bf54f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_093afb1bf54f_25.context = .yes ∧ e.party check_093afb1bf54f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_093afb1bf54f_25.action = .yes ∧ qualification check_093afb1bf54f_25 e = .yes :=
  review_iff check_093afb1bf54f_25 e
example : tests check_093afb1bf54f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e40b848506d
原文节选
第三十七条（节选）　运载垃圾、渣土、砂石等散流体物品的车辆应当加装全密闭装置，密闭装置破损的应当及时维修更换，不得泄漏、遗撒。
分句前提与独立义务核查
-/
def check_093afb1bf54f_37 : Rule :=
  ⟨"运载垃圾、渣土、砂石等散流体物品的车辆", "本分句依上下文确定的适用主体", "", "加装全密闭装置", .duty⟩
theorem rule_093afb1bf54f_37 (e : Evidence) :
    review check_093afb1bf54f_37 e = outcome check_093afb1bf54f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_093afb1bf54f_37.context = .yes ∧ e.party check_093afb1bf54f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_093afb1bf54f_37.action = .yes ∧ qualification check_093afb1bf54f_37 e = .yes :=
  review_iff check_093afb1bf54f_37 e
example : tests check_093afb1bf54f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《洛阳市洛浦公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e41608e7331
原文节选
第十七条（节选）　公园内的水、电、通讯、燃气等市政管网设施应当隐蔽铺设，不得破坏景观，不得危及游人人身、财产安全。
分句前提与独立义务核查
-/
def check_2c8faa8e105d_17 : Rule :=
  ⟨"本条适用范围与共同条件", "公园内的水、电、通讯、燃气等市政管网设施", "", "隐蔽铺设", .duty⟩
theorem rule_2c8faa8e105d_17 (e : Evidence) :
    review check_2c8faa8e105d_17 e = outcome check_2c8faa8e105d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2c8faa8e105d_17.context = .yes ∧ e.party check_2c8faa8e105d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2c8faa8e105d_17.action = .yes ∧ qualification check_2c8faa8e105d_17 e = .yes :=
  review_iff check_2c8faa8e105d_17 e
example : tests check_2c8faa8e105d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
