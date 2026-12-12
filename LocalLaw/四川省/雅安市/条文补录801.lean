import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第三条（节选）　农业农村部门负责易腐烂垃圾肥料化处理或者沼气发酵等资源化利用的技术指导和培训。
直接负责事项
-/
def check_e2921eecb814_3 : Rule := ⟨.direct, "农业农村部门", "易腐烂垃圾肥料化处理或者沼气发酵等资源化利用的技术指导和培训"⟩
theorem rule_e2921eecb814_3 (x : Record) :
    assess check_e2921eecb814_3 x = .missing ↔
      x.inScope check_e2921eecb814_3.office check_e2921eecb814_3.matter = .yes ∧
      allocation check_e2921eecb814_3 x = .yes ∧ x.performed check_e2921eecb814_3.office check_e2921eecb814_3.matter = .no :=
  missing_iff _ _
example : tests check_e2921eecb814_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第三条（节选）　市、县（区）人民政府有关部门按照各自的职责负责有关的自然灾害应急避险工作。
职责分工事项
-/
def check_fadea460627b_3 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "负责有关的自然灾害应急避险工作"⟩
theorem rule_fadea460627b_3 (x : Record) :
    assess check_fadea460627b_3 x = .missing ↔
      x.inScope check_fadea460627b_3.office check_fadea460627b_3.matter = .yes ∧
      allocation check_fadea460627b_3 x = .yes ∧ x.performed check_fadea460627b_3.office check_fadea460627b_3.matter = .no :=
  missing_iff _ _
example : tests check_fadea460627b_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《雅安市蒙顶山茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad
原文节选
第四条（节选）　市、县（区）人民政府文化主管部门负责本行政区域内蒙顶山茶文化保护工作。
直接负责事项
-/
def check_38cd5cd7c107_4 : Rule := ⟨.direct, "市、县（区）人民政府文化主管部门", "本行政区域内蒙顶山茶文化保护工作"⟩
theorem rule_38cd5cd7c107_4 (x : Record) :
    assess check_38cd5cd7c107_4 x = .missing ↔
      x.inScope check_38cd5cd7c107_4.office check_38cd5cd7c107_4.matter = .yes ∧
      allocation check_38cd5cd7c107_4 x = .yes ∧ x.performed check_38cd5cd7c107_4.office check_38cd5cd7c107_4.matter = .no :=
  missing_iff _ _
example : tests check_38cd5cd7c107_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
