import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《汕头市人民代表大会常务委员会立法听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb
原文节选
第二十八条（节选）　主持人可以向陈述人询问；经主持人同意，其他听证人也可以向陈述人询问。
同句分段核对可选行为与可选行为
-/
def check_273e78f1c4f8_28 : Rule :=
  ⟨⟨"主持人", .option, "向陈述人询问"⟩, ⟨"经主持人同意，其他听证人也", .option, "向陈述人询问"⟩⟩
theorem rule_273e78f1c4f8_28 (a b : Evidence) :
    review check_273e78f1c4f8_28 a b =
      (interpret check_273e78f1c4f8_28.first.mode .yes, interpret check_273e78f1c4f8_28.second.mode .yes) ↔
      (a.applies check_273e78f1c4f8_28.first = .yes ∧ a.occurrence check_273e78f1c4f8_28.first = .yes) ∧
      (b.applies check_273e78f1c4f8_28.second = .yes ∧ b.occurrence check_273e78f1c4f8_28.second = .yes) :=
  review_iff check_273e78f1c4f8_28 a b
example : tests check_273e78f1c4f8_28 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第十六条（节选）　学杂费、借读费及其他收入应当全部用于基础教育，其中杂费应当专门用于补充学校公用经费的不足。
同句分段核对义务与义务
-/
def check_807c81afc841_16 : Rule :=
  ⟨⟨"学杂费、借读费及其他收入", .duty, "全部用于基础教育"⟩, ⟨"其中杂费", .duty, "专门用于补充学校公用经费的不足"⟩⟩
theorem rule_807c81afc841_16 (a b : Evidence) :
    review check_807c81afc841_16 a b =
      (interpret check_807c81afc841_16.first.mode .yes, interpret check_807c81afc841_16.second.mode .yes) ↔
      (a.applies check_807c81afc841_16.first = .yes ∧ a.occurrence check_807c81afc841_16.first = .yes) ∧
      (b.applies check_807c81afc841_16.second = .yes ∧ b.occurrence check_807c81afc841_16.second = .yes) :=
  review_iff check_807c81afc841_16 a b
example : tests check_807c81afc841_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
