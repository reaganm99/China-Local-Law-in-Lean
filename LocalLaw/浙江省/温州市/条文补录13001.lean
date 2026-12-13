import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第十条（节选）　教育设施布局专项规划应当根据本行政区域内残疾学龄人口分布状况、残疾类别等，合理规划设置特殊教育学校，其他学校及幼儿园的规划条件设置应当充分考虑残疾学龄人口的学位需求，保障残疾人的受教育权。
同句分段核对义务与义务
-/
def check_3a601538e98a_10 : Rule :=
  ⟨⟨"教育设施布局专项规划", .duty, "根据本行政区域内残疾学龄人口分布状况、残疾类别等，合理规划设置特殊教育学校"⟩, ⟨"其他学校及幼儿园的规划条件设置", .duty, "充分考虑残疾学龄人口的学位需求，保障残疾人的受教育权"⟩⟩
theorem rule_3a601538e98a_10 (a b : Evidence) :
    review check_3a601538e98a_10 a b =
      (interpret check_3a601538e98a_10.first.mode .yes, interpret check_3a601538e98a_10.second.mode .yes) ↔
      (a.applies check_3a601538e98a_10.first = .yes ∧ a.occurrence check_3a601538e98a_10.first = .yes) ∧
      (b.applies check_3a601538e98a_10.second = .yes ∧ b.occurrence check_3a601538e98a_10.second = .yes) :=
  review_iff check_3a601538e98a_10 a b
example : tests check_3a601538e98a_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
