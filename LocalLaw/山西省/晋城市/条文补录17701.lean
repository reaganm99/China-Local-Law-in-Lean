import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第十三条（节选）　在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的法规进行部分修改或者补充，但不得同该法规的基本原则相抵触。
相邻行为分别核对可选行为与禁止
-/
def check_a4984693d1e8_13 : Rule :=
  ⟨⟨"在市人民代表大会闭会期间，市人民代表大会常务委员会", .option, "对市人民代表大会制定的法规进行部分修改或者补充"⟩, ⟨"但", .ban, "同该法规的基本原则相抵触"⟩⟩
theorem rule_a4984693d1e8_13 (a b : Evidence) :
    review check_a4984693d1e8_13 a b =
      (interpret check_a4984693d1e8_13.first.mode .yes, interpret check_a4984693d1e8_13.second.mode .yes) ↔
      (a.applies check_a4984693d1e8_13.first = .yes ∧ a.occurrence check_a4984693d1e8_13.first = .yes) ∧
      (b.applies check_a4984693d1e8_13.second = .yes ∧ b.occurrence check_a4984693d1e8_13.second = .yes) :=
  review_iff check_a4984693d1e8_13 a b
example : tests check_a4984693d1e8_13 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第十七条（节选）　市、县（市、区）人民政府应当利用市内公园、广场等公共场所和设施建立爱心公园、荣誉墙等，作为道德荣誉发布、展示和道德宣传教育活动基地，并可以通过树碑刻名等形式，表彰和纪念慈善公益人士、见义勇为人员、遗体或者人体组织器官捐献者等文明行为模范人物。
相邻行为分别核对义务与可选行为
-/
def check_e810d1c5a589_17 : Rule :=
  ⟨⟨"市、县（市、区）人民政府", .duty, "利用市内公园、广场等公共场所和设施建立爱心公园、荣誉墙等，作为道德荣誉发布、展示和道德宣传教育活动基地"⟩, ⟨"并", .option, "通过树碑刻名等形式，表彰和纪念慈善公益人士、见义勇为人员、遗体或者人体组织器官捐献者等文明行为模范人物"⟩⟩
theorem rule_e810d1c5a589_17 (a b : Evidence) :
    review check_e810d1c5a589_17 a b =
      (interpret check_e810d1c5a589_17.first.mode .yes, interpret check_e810d1c5a589_17.second.mode .yes) ↔
      (a.applies check_e810d1c5a589_17.first = .yes ∧ a.occurrence check_e810d1c5a589_17.first = .yes) ∧
      (b.applies check_e810d1c5a589_17.second = .yes ∧ b.occurrence check_e810d1c5a589_17.second = .yes) :=
  review_iff check_e810d1c5a589_17 a b
example : tests check_e810d1c5a589_17 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
