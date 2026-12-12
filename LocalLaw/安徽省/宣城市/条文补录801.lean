import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第五条（节选）　市、县（市、区）人民政府自然资源和规划主管部门负责对传统村落保护发展规划工作的监督、指导。
直接负责事项
-/
def check_e9ff96859dd0_5 : Rule := ⟨.direct, "市、县（市、区）人民政府自然资源和规划主管部门", "对传统村落保护发展规划工作的监督、指导"⟩
theorem rule_e9ff96859dd0_5 (x : Record) :
    assess check_e9ff96859dd0_5 x = .missing ↔
      x.inScope check_e9ff96859dd0_5.office check_e9ff96859dd0_5.matter = .yes ∧
      allocation check_e9ff96859dd0_5 x = .yes ∧ x.performed check_e9ff96859dd0_5.office check_e9ff96859dd0_5.matter = .no :=
  missing_iff _ _
example : tests check_e9ff96859dd0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第七条（节选）　市、县（市、区）人民政府建设、公安、司法、民政、应急管理、环保、规划、城市管理、人防、价格、市场监管、经济信息化等行政主管部门按照各自职责，做好相关行政执法和监督管理工作。
职责分工事项
-/
def check_dab41733de86_7 : Rule := ⟨.allocated, "市、县（市、区）人民政府建设、公安、司法、民政、应急管理、环保、规划、城市管理、人防、价格、市场监管、经济信息化等行政主管部门", "做好相关行政执法和监督管理工作"⟩
theorem rule_dab41733de86_7 (x : Record) :
    assess check_dab41733de86_7 x = .missing ↔
      x.inScope check_dab41733de86_7.office check_dab41733de86_7.matter = .yes ∧
      allocation check_dab41733de86_7 x = .yes ∧ x.performed check_dab41733de86_7.office check_dab41733de86_7.matter = .no :=
  missing_iff _ _
example : tests check_dab41733de86_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三十三条（节选）　各级人民政府负责城市公厕规划、建设、维护和管理工作。
直接负责事项
-/
def check_48202f8019e7_33 : Rule := ⟨.direct, "各级人民政府", "城市公厕规划、建设、维护和管理工作"⟩
theorem rule_48202f8019e7_33 (x : Record) :
    assess check_48202f8019e7_33 x = .missing ↔
      x.inScope check_48202f8019e7_33.office check_48202f8019e7_33.matter = .yes ∧
      allocation check_48202f8019e7_33 x = .yes ∧ x.performed check_48202f8019e7_33.office check_48202f8019e7_33.matter = .no :=
  missing_iff _ _
example : tests check_48202f8019e7_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三十六条（节选）　县级以上公安机关负责对营业性棋牌室消防、治安状况的监督管理。
直接负责事项
-/
def check_48202f8019e7_36 : Rule := ⟨.direct, "县级以上公安机关", "对营业性棋牌室消防、治安状况的监督管理"⟩
theorem rule_48202f8019e7_36 (x : Record) :
    assess check_48202f8019e7_36 x = .missing ↔
      x.inScope check_48202f8019e7_36.office check_48202f8019e7_36.matter = .yes ∧
      allocation check_48202f8019e7_36 x = .yes ∧ x.performed check_48202f8019e7_36.office check_48202f8019e7_36.matter = .no :=
  missing_iff _ _
example : tests check_48202f8019e7_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第六条（节选）　卫生健康部门负责推进医养结合和老年健康服务工作。
直接负责事项
-/
def check_045075261cb0_6 : Rule := ⟨.direct, "卫生健康部门", "推进医养结合和老年健康服务工作"⟩
theorem rule_045075261cb0_6 (x : Record) :
    assess check_045075261cb0_6 x = .missing ↔
      x.inScope check_045075261cb0_6.office check_045075261cb0_6.matter = .yes ∧
      allocation check_045075261cb0_6 x = .yes ∧ x.performed check_045075261cb0_6.office check_045075261cb0_6.matter = .no :=
  missing_iff _ _
example : tests check_045075261cb0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第五条（节选）　市、县（市、区）精神文明建设工作机构负责文明行为促进工作的统筹规划、指导协调、督促检查和测评评估等工作。
直接负责事项
-/
def check_ee2f43aacf4d_5 : Rule := ⟨.direct, "市、县（市、区）精神文明建设工作机构", "文明行为促进工作的统筹规划、指导协调、督促检查和测评评估等工作"⟩
theorem rule_ee2f43aacf4d_5 (x : Record) :
    assess check_ee2f43aacf4d_5 x = .missing ↔
      x.inScope check_ee2f43aacf4d_5.office check_ee2f43aacf4d_5.matter = .yes ∧
      allocation check_ee2f43aacf4d_5 x = .yes ∧ x.performed check_ee2f43aacf4d_5.office check_ee2f43aacf4d_5.matter = .no :=
  missing_iff _ _
example : tests check_ee2f43aacf4d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宣城市民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b2251dc65e0
原文节选
第六条（节选）　发展和改革、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、商务、应急管理等有关部门应当按照各自职责，做好民宿促进相关工作。
职责分工事项
-/
def check_ceaa559ef4f6_6 : Rule := ⟨.allocated, "发展和改革、财政、人力资源和社会保障、自然资源和规划、生态环境、住房和城乡建设、交通运输、水利、商务、应急管理等有关部门", "做好民宿促进相关工作"⟩
theorem rule_ceaa559ef4f6_6 (x : Record) :
    assess check_ceaa559ef4f6_6 x = .missing ↔
      x.inScope check_ceaa559ef4f6_6.office check_ceaa559ef4f6_6.matter = .yes ∧
      allocation check_ceaa559ef4f6_6 x = .yes ∧ x.performed check_ceaa559ef4f6_6.office check_ceaa559ef4f6_6.matter = .no :=
  missing_iff _ _
example : tests check_ceaa559ef4f6_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宣城市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e700f33130b93
原文节选
第十条（节选）　城管执法部门负责依法查处燃放烟花爆竹影响市容环境卫生的行为。
直接负责事项
-/
def check_28623019e2ca_10 : Rule := ⟨.direct, "城管执法部门", "依法查处燃放烟花爆竹影响市容环境卫生的行为"⟩
theorem rule_28623019e2ca_10 (x : Record) :
    assess check_28623019e2ca_10 x = .missing ↔
      x.inScope check_28623019e2ca_10.office check_28623019e2ca_10.matter = .yes ∧
      allocation check_28623019e2ca_10 x = .yes ∧ x.performed check_28623019e2ca_10.office check_28623019e2ca_10.matter = .no :=
  missing_iff _ _
example : tests check_28623019e2ca_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宣城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba08333c74eed
原文节选
第四条（节选）　市场监督管理部门负责电梯安全监督管理工作。
直接负责事项
-/
def check_4bb4480c8135_4 : Rule := ⟨.direct, "市场监督管理部门", "电梯安全监督管理工作"⟩
theorem rule_4bb4480c8135_4 (x : Record) :
    assess check_4bb4480c8135_4 x = .missing ↔
      x.inScope check_4bb4480c8135_4.office check_4bb4480c8135_4.matter = .yes ∧
      allocation check_4bb4480c8135_4 x = .yes ∧ x.performed check_4bb4480c8135_4.office check_4bb4480c8135_4.matter = .no :=
  missing_iff _ _
example : tests check_4bb4480c8135_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第四条（节选）　市水行政主管部门负责灌区水资源的统一管理和监督工作。
直接负责事项
-/
def check_0ce4f9a2b610_4 : Rule := ⟨.direct, "市水行政主管部门", "灌区水资源的统一管理和监督工作"⟩
theorem rule_0ce4f9a2b610_4 (x : Record) :
    assess check_0ce4f9a2b610_4 x = .missing ↔
      x.inScope check_0ce4f9a2b610_4.office check_0ce4f9a2b610_4.matter = .yes ∧
      allocation check_0ce4f9a2b610_4 x = .yes ∧ x.performed check_0ce4f9a2b610_4.office check_0ce4f9a2b610_4.matter = .no :=
  missing_iff _ _
example : tests check_0ce4f9a2b610_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第九条（节选）　泾县人民政府质量技术监督主管部门负责宣纸生产者申请使用地理标志产品专用标志的受理及初审工作。
直接负责事项
-/
def check_408092141103_9 : Rule := ⟨.direct, "泾县人民政府质量技术监督主管部门", "宣纸生产者申请使用地理标志产品专用标志的受理及初审工作"⟩
theorem rule_408092141103_9 (x : Record) :
    assess check_408092141103_9 x = .missing ↔
      x.inScope check_408092141103_9.office check_408092141103_9.matter = .yes ∧
      allocation check_408092141103_9 x = .yes ∧ x.performed check_408092141103_9.office check_408092141103_9.matter = .no :=
  missing_iff _ _
example : tests check_408092141103_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
