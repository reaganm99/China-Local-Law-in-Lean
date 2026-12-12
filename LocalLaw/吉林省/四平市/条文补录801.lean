import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第四条（节选）　公安、农业农村等相关行政管理部门按照各自职责，做好养犬管理相关工作。
职责分工事项
-/
def check_039b165116c3_4 : Rule := ⟨.allocated, "公安、农业农村等相关行政管理部门", "做好养犬管理相关工作"⟩
theorem rule_039b165116c3_4 (x : Record) :
    assess check_039b165116c3_4 x = .missing ↔
      x.inScope check_039b165116c3_4.office check_039b165116c3_4.matter = .yes ∧
      allocation check_039b165116c3_4 x = .yes ∧ x.performed check_039b165116c3_4.office check_039b165116c3_4.matter = .no :=
  missing_iff _ _
example : tests check_039b165116c3_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第五条（节选）　其他有关部门应当按照各自职责，做好城市供热相关工作。
职责分工事项
-/
def check_efd72403a056_5 : Rule := ⟨.allocated, "其他有关部门", "做好城市供热相关工作"⟩
theorem rule_efd72403a056_5 (x : Record) :
    assess check_efd72403a056_5 x = .missing ↔
      x.inScope check_efd72403a056_5.office check_efd72403a056_5.matter = .yes ∧
      allocation check_efd72403a056_5 x = .yes ∧ x.performed check_efd72403a056_5.office check_efd72403a056_5.matter = .no :=
  missing_iff _ _
example : tests check_efd72403a056_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第四条（节选）　自然资源部门负责相关停车场规划审批、规划核实与交通影响评价。
直接负责事项
-/
def check_c5f4d9d4e108_4 : Rule := ⟨.direct, "自然资源部门", "相关停车场规划审批、规划核实与交通影响评价"⟩
theorem rule_c5f4d9d4e108_4 (x : Record) :
    assess check_c5f4d9d4e108_4 x = .missing ↔
      x.inScope check_c5f4d9d4e108_4.office check_c5f4d9d4e108_4.matter = .yes ∧
      allocation check_c5f4d9d4e108_4 x = .yes ∧ x.performed check_c5f4d9d4e108_4.office check_c5f4d9d4e108_4.matter = .no :=
  missing_iff _ _
example : tests check_c5f4d9d4e108_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
