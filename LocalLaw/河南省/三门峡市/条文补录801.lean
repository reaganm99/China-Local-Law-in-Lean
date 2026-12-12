import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第五条（节选）　发展改革、公安、财政、自然资源和规划、生态环境、农业农村、文化广电和旅游、林业、消防救援等有关部门和机构按照各自职责，做好传统村落保护相关工作。
职责分工事项
-/
def check_f9f1e2a64f0d_5 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源和规划、生态环境、农业农村、文化广电和旅游、林业、消防救援等有关部门和机构", "做好传统村落保护相关工作"⟩
theorem rule_f9f1e2a64f0d_5 (x : Record) :
    assess check_f9f1e2a64f0d_5 x = .missing ↔
      x.inScope check_f9f1e2a64f0d_5.office check_f9f1e2a64f0d_5.matter = .yes ∧
      allocation check_f9f1e2a64f0d_5 x = .yes ∧ x.performed check_f9f1e2a64f0d_5.office check_f9f1e2a64f0d_5.matter = .no :=
  missing_iff _ _
example : tests check_f9f1e2a64f0d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第六条（节选）　林业部门负责城市化管理区域外古树名木的保护管理；
直接负责事项
-/
def check_14725648f1b8_6 : Rule := ⟨.direct, "林业部门", "城市化管理区域外古树名木的保护管理"⟩
theorem rule_14725648f1b8_6 (x : Record) :
    assess check_14725648f1b8_6 x = .missing ↔
      x.inScope check_14725648f1b8_6.office check_14725648f1b8_6.matter = .yes ∧
      allocation check_14725648f1b8_6 x = .yes ∧ x.performed check_14725648f1b8_6.office check_14725648f1b8_6.matter = .no :=
  missing_iff _ _
example : tests check_14725648f1b8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第五条（节选）　市、县（市）、区人民政府民政部门负责本行政区域内居家社区养老服务工作的指导、管理和监督工作。
直接负责事项
-/
def check_5af196fa6a08_5 : Rule := ⟨.direct, "市、县（市）、区人民政府民政部门", "本行政区域内居家社区养老服务工作的指导、管理和监督工作"⟩
theorem rule_5af196fa6a08_5 (x : Record) :
    assess check_5af196fa6a08_5 x = .missing ↔
      x.inScope check_5af196fa6a08_5.office check_5af196fa6a08_5.matter = .yes ∧
      allocation check_5af196fa6a08_5 x = .yes ∧ x.performed check_5af196fa6a08_5.office check_5af196fa6a08_5.matter = .no :=
  missing_iff _ _
example : tests check_5af196fa6a08_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第五条（节选）　市、县（市）、区人民政府特种设备安全监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_15acfa3d6f96_5 : Rule := ⟨.direct, "市、县（市）、区人民政府特种设备安全监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_15acfa3d6f96_5 (x : Record) :
    assess check_15acfa3d6f96_5 x = .missing ↔
      x.inScope check_15acfa3d6f96_5.office check_15acfa3d6f96_5.matter = .yes ∧
      allocation check_15acfa3d6f96_5 x = .yes ∧ x.performed check_15acfa3d6f96_5.office check_15acfa3d6f96_5.matter = .no :=
  missing_iff _ _
example : tests check_15acfa3d6f96_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第七条（节选）　市、县（市）、区人民政府文化广电和旅游主管部门负责红色资源保护利用工作。
直接负责事项
-/
def check_481235dcac19_7 : Rule := ⟨.direct, "市、县（市）、区人民政府文化广电和旅游主管部门", "红色资源保护利用工作"⟩
theorem rule_481235dcac19_7 (x : Record) :
    assess check_481235dcac19_7 x = .missing ↔
      x.inScope check_481235dcac19_7.office check_481235dcac19_7.matter = .yes ∧
      allocation check_481235dcac19_7 x = .yes ∧ x.performed check_481235dcac19_7.office check_481235dcac19_7.matter = .no :=
  missing_iff _ _
example : tests check_481235dcac19_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
