import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第三十八条（节选）　排放污染物的企业事业单位和其他生产经营者拒不履行市和区、县（市）人民政府或者有关部门作出的责令停业、关闭、停产整治决定，继续违法生产的，市和区、县（市）人民政府可以作出停止或者限制向排放污染物的企业事业单位和其他生产经营者供水、供电、供气的决定，供水、供电、供气单位应当配合。
同句分段核对可选行为与义务
-/
def check_94a8a79196ed_38 : Rule :=
  ⟨⟨"排放污染物的企业事业单位和其他生产经营者拒不履行市和区、县（市）人民政府或者有关部门作出的责令停业、关闭、停产整治决定，继续违法生产的，市和区、县（市）人民政府", .option, "作出停止或者限制向排放污染物的企业事业单位和其他生产经营者供水、供电、供气的决定"⟩, ⟨"供水、供电、供气单位", .duty, "配合"⟩⟩
theorem rule_94a8a79196ed_38 (a b : Evidence) :
    review check_94a8a79196ed_38 a b =
      (interpret check_94a8a79196ed_38.first.mode .yes, interpret check_94a8a79196ed_38.second.mode .yes) ↔
      (a.applies check_94a8a79196ed_38.first = .yes ∧ a.occurrence check_94a8a79196ed_38.first = .yes) ∧
      (b.applies check_94a8a79196ed_38.second = .yes ∧ b.occurrence check_94a8a79196ed_38.second = .yes) :=
  review_iff check_94a8a79196ed_38 a b
example : tests check_94a8a79196ed_38 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
