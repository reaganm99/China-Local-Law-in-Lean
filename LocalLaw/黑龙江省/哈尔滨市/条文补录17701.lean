import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第四十七条（节选）　学校发现有前款规定情况的，应当立即向文化广电和旅游、市场监督管理、城市管理等部门报告，有关部门应当按照职责依法及时处理。
相邻行为分别核对义务与义务
-/
def check_a8eb9c3d8121_47 : Rule :=
  ⟨⟨"学校发现有前款规定情况的，", .duty, "立即向文化广电和旅游、市场监督管理、城市管理等部门报告"⟩, ⟨"有关部门", .duty, "按照职责依法及时处理"⟩⟩
theorem rule_a8eb9c3d8121_47 (a b : Evidence) :
    review check_a8eb9c3d8121_47 a b =
      (interpret check_a8eb9c3d8121_47.first.mode .yes, interpret check_a8eb9c3d8121_47.second.mode .yes) ↔
      (a.applies check_a8eb9c3d8121_47.first = .yes ∧ a.occurrence check_a8eb9c3d8121_47.first = .yes) ∧
      (b.applies check_a8eb9c3d8121_47.second = .yes ∧ b.occurrence check_a8eb9c3d8121_47.second = .yes) :=
  review_iff check_a8eb9c3d8121_47 a b
example : tests check_a8eb9c3d8121_47 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
