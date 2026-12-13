import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第六条（节选）　一切单位和个人必须遵守本条例，并有权对违反本条例的行为进行举报、控告和制止。
相邻行为分别核对义务与权利
-/
def check_86ca08137400_6 : Rule :=
  ⟨⟨"一切单位和个人", .duty, "遵守本条例"⟩, ⟨"并", .right, "对违反本条例的行为进行举报、控告和制止"⟩⟩
theorem rule_86ca08137400_6 (a b : Evidence) :
    review check_86ca08137400_6 a b =
      (interpret check_86ca08137400_6.first.mode .yes, interpret check_86ca08137400_6.second.mode .yes) ↔
      (a.applies check_86ca08137400_6.first = .yes ∧ a.occurrence check_86ca08137400_6.first = .yes) ∧
      (b.applies check_86ca08137400_6.second = .yes ∧ b.occurrence check_86ca08137400_6.second = .yes) :=
  review_iff check_86ca08137400_6 a b
example : tests check_86ca08137400_6 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十七条（节选）　船舶发生内河交通事故，存在沉没可能时，应当尽可能地关闭所有液货舱或者油舱（柜）管系的阀门，堵塞相关通气孔，防止溢漏，并且应当在事故报告中，说明存油或者液货的品名、数量以及通气孔的位置。
相邻行为分别核对义务与义务
-/
def check_633b3e8c3d07_37 : Rule :=
  ⟨⟨"船舶发生内河交通事故，存在沉没可能时，", .duty, "尽可能地关闭所有液货舱或者油舱（柜）管系的阀门，堵塞相关通气孔，防止溢漏"⟩, ⟨"并且", .duty, "在事故报告中，说明存油或者液货的品名、数量以及通气孔的位置"⟩⟩
theorem rule_633b3e8c3d07_37 (a b : Evidence) :
    review check_633b3e8c3d07_37 a b =
      (interpret check_633b3e8c3d07_37.first.mode .yes, interpret check_633b3e8c3d07_37.second.mode .yes) ↔
      (a.applies check_633b3e8c3d07_37.first = .yes ∧ a.occurrence check_633b3e8c3d07_37.first = .yes) ∧
      (b.applies check_633b3e8c3d07_37.second = .yes ∧ b.occurrence check_633b3e8c3d07_37.second = .yes) :=
  review_iff check_633b3e8c3d07_37 a b
example : tests check_633b3e8c3d07_37 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
