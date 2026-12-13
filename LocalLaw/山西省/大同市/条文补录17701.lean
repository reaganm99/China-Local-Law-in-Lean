import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《大同市城市供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
原文节选
第三十八条（节选）　使用、产生有毒、有害物质的单位内部用水管网，应当采用间接方式取用自来水，不得与城市供水管道直接连通。
相邻行为分别核对义务与禁止
-/
def check_5134dad0058b_38 : Rule :=
  ⟨⟨"使用、产生有毒、有害物质的单位内部用水管网，", .duty, "采用间接方式取用自来水"⟩, ⟨"", .ban, "与城市供水管道直接连通"⟩⟩
theorem rule_5134dad0058b_38 (a b : Evidence) :
    review check_5134dad0058b_38 a b =
      (interpret check_5134dad0058b_38.first.mode .yes, interpret check_5134dad0058b_38.second.mode .yes) ↔
      (a.applies check_5134dad0058b_38.first = .yes ∧ a.occurrence check_5134dad0058b_38.first = .yes) ∧
      (b.applies check_5134dad0058b_38.second = .yes ∧ b.occurrence check_5134dad0058b_38.second = .yes) :=
  review_iff check_5134dad0058b_38 a b
example : tests check_5134dad0058b_38 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第二十条（节选）　学校应当建立与公安派出所定期联系制度和学校法制辅导员制度，并可以聘任兼职法制副校长。
相邻行为分别核对义务与可选行为
-/
def check_ad8cd816021b_20 : Rule :=
  ⟨⟨"学校", .duty, "建立与公安派出所定期联系制度和学校法制辅导员制度"⟩, ⟨"并", .option, "聘任兼职法制副校长"⟩⟩
theorem rule_ad8cd816021b_20 (a b : Evidence) :
    review check_ad8cd816021b_20 a b =
      (interpret check_ad8cd816021b_20.first.mode .yes, interpret check_ad8cd816021b_20.second.mode .yes) ↔
      (a.applies check_ad8cd816021b_20.first = .yes ∧ a.occurrence check_ad8cd816021b_20.first = .yes) ∧
      (b.applies check_ad8cd816021b_20.second = .yes ∧ b.occurrence check_ad8cd816021b_20.second = .yes) :=
  review_iff check_ad8cd816021b_20 a b
example : tests check_ad8cd816021b_20 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第三十四条（节选）　公民、法人或者其他组织对行政执法机关及执法人员的违法行为，有权向有关机关控告、举报，有关机关应当认真核实查证控告、举报内容，依照法定程序及时处理，并为控告、举报人保密。
相邻行为分别核对权利与义务
-/
def check_5fe93e8bc769_34 : Rule :=
  ⟨⟨"公民、法人或者其他组织对行政执法机关及执法人员的违法行为，", .right, "向有关机关控告、举报"⟩, ⟨"有关机关", .duty, "认真核实查证控告、举报内容，依照法定程序及时处理，并为控告、举报人保密"⟩⟩
theorem rule_5fe93e8bc769_34 (a b : Evidence) :
    review check_5fe93e8bc769_34 a b =
      (interpret check_5fe93e8bc769_34.first.mode .yes, interpret check_5fe93e8bc769_34.second.mode .yes) ↔
      (a.applies check_5fe93e8bc769_34.first = .yes ∧ a.occurrence check_5fe93e8bc769_34.first = .yes) ∧
      (b.applies check_5fe93e8bc769_34.second = .yes ∧ b.occurrence check_5fe93e8bc769_34.second = .yes) :=
  review_iff check_5fe93e8bc769_34 a b
example : tests check_5fe93e8bc769_34 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
