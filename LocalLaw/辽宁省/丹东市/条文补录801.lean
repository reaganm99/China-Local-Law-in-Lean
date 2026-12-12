import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文节选
第五条（节选）　发展改革、财政、自然资源、住房城乡建设、市场监督管理、文化和旅游、教育、工业和信息化、数据、司法行政、公安、应急管理等部门按照各自职责，做好养老服务相关工作。
职责分工事项
-/
def check_76b65bc62918_5 : Rule := ⟨.allocated, "发展改革、财政、自然资源、住房城乡建设、市场监督管理、文化和旅游、教育、工业和信息化、数据、司法行政、公安、应急管理等部门", "做好养老服务相关工作"⟩
theorem rule_76b65bc62918_5 (x : Record) :
    assess check_76b65bc62918_5 x = .missing ↔
      x.inScope check_76b65bc62918_5.office check_76b65bc62918_5.matter = .yes ∧
      allocation check_76b65bc62918_5 x = .yes ∧ x.performed check_76b65bc62918_5.office check_76b65bc62918_5.matter = .no :=
  missing_iff _ _
example : tests check_76b65bc62918_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第四条（节选）　市、县（市、区）城乡建设行政主管部门负责本行政区内农村垃圾管理工作的综合协调、检查指导、监督管理。
直接负责事项
-/
def check_78f27b9850b9_4 : Rule := ⟨.direct, "市、县（市、区）城乡建设行政主管部门", "本行政区内农村垃圾管理工作的综合协调、检查指导、监督管理"⟩
theorem rule_78f27b9850b9_4 (x : Record) :
    assess check_78f27b9850b9_4 x = .missing ↔
      x.inScope check_78f27b9850b9_4.office check_78f27b9850b9_4.matter = .yes ∧
      allocation check_78f27b9850b9_4 x = .yes ∧ x.performed check_78f27b9850b9_4.office check_78f27b9850b9_4.matter = .no :=
  missing_iff _ _
example : tests check_78f27b9850b9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第四条（节选）　市城乡规划主管部门负责本市的城乡规划管理工作。
直接负责事项
-/
def check_afed4ad3c930_4 : Rule := ⟨.direct, "市城乡规划主管部门", "本市的城乡规划管理工作"⟩
theorem rule_afed4ad3c930_4 (x : Record) :
    assess check_afed4ad3c930_4 x = .missing ↔
      x.inScope check_afed4ad3c930_4.office check_afed4ad3c930_4.matter = .yes ∧
      allocation check_afed4ad3c930_4 x = .yes ∧ x.performed check_afed4ad3c930_4.office check_afed4ad3c930_4.matter = .no :=
  missing_iff _ _
example : tests check_afed4ad3c930_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第四条（节选）　市供热行政主管部门及其所属的供热管理机构负责指导、协调和监督各县区供热管理工作。
直接负责事项
-/
def check_428261599381_4 : Rule := ⟨.direct, "市供热行政主管部门及其所属的供热管理机构", "指导、协调和监督各县区供热管理工作"⟩
theorem rule_428261599381_4 (x : Record) :
    assess check_428261599381_4 x = .missing ↔
      x.inScope check_428261599381_4.office check_428261599381_4.matter = .yes ∧
      allocation check_428261599381_4 x = .yes ∧ x.performed check_428261599381_4.office check_428261599381_4.matter = .no :=
  missing_iff _ _
example : tests check_428261599381_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第五条（节选）　县（市）区住建和城市管理综合行政执法部门按照各自职责，做好机动车停放管理相关工作。
职责分工事项
-/
def check_29cafb5215a4_5 : Rule := ⟨.allocated, "县（市）区住建和城市管理综合行政执法部门", "做好机动车停放管理相关工作"⟩
theorem rule_29cafb5215a4_5 (x : Record) :
    assess check_29cafb5215a4_5 x = .missing ↔
      x.inScope check_29cafb5215a4_5.office check_29cafb5215a4_5.matter = .yes ∧
      allocation check_29cafb5215a4_5 x = .yes ∧ x.performed check_29cafb5215a4_5.office check_29cafb5215a4_5.matter = .no :=
  missing_iff _ _
example : tests check_29cafb5215a4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第二十四条（节选）　市场监督管理行政主管部门负责对机动车停放服务收费行为进行监督管理。
直接负责事项
-/
def check_29cafb5215a4_24 : Rule := ⟨.direct, "市场监督管理行政主管部门", "对机动车停放服务收费行为进行监督管理"⟩
theorem rule_29cafb5215a4_24 (x : Record) :
    assess check_29cafb5215a4_24 x = .missing ↔
      x.inScope check_29cafb5215a4_24.office check_29cafb5215a4_24.matter = .yes ∧
      allocation check_29cafb5215a4_24 x = .yes ∧ x.performed check_29cafb5215a4_24.office check_29cafb5215a4_24.matter = .no :=
  missing_iff _ _
example : tests check_29cafb5215a4_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文节选
第六条（节选）　市、县（市）气象主管机构负责本行政区域内气象灾害防御、气候资源保护开发利用的管理、服务、监督。
直接负责事项
-/
def check_a57559c58517_6 : Rule := ⟨.direct, "市、县（市）气象主管机构", "本行政区域内气象灾害防御、气候资源保护开发利用的管理、服务、监督"⟩
theorem rule_a57559c58517_6 (x : Record) :
    assess check_a57559c58517_6 x = .missing ↔
      x.inScope check_a57559c58517_6.office check_a57559c58517_6.matter = .yes ∧
      allocation check_a57559c58517_6 x = .yes ∧ x.performed check_a57559c58517_6.office check_a57559c58517_6.matter = .no :=
  missing_iff _ _
example : tests check_a57559c58517_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第六条（节选）　发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、文旅广电、林业草原等部门以及海事管理机构按照各自职责，做好河道管理有关工作。
职责分工事项
-/
def check_094012389146_6 : Rule := ⟨.allocated, "发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、文旅广电、林业草原等部门以及海事管理机构", "做好河道管理有关工作"⟩
theorem rule_094012389146_6 (x : Record) :
    assess check_094012389146_6 x = .missing ↔
      x.inScope check_094012389146_6.office check_094012389146_6.matter = .yes ∧
      allocation check_094012389146_6 x = .yes ∧ x.performed check_094012389146_6.office check_094012389146_6.matter = .no :=
  missing_iff _ _
example : tests check_094012389146_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十六条（节选）　生态环境行政主管部门负责对企业事业单位和其他生产经营者入河排污口的水污染物排放实施监督管理；
直接负责事项
-/
def check_094012389146_16 : Rule := ⟨.direct, "生态环境行政主管部门", "对企业事业单位和其他生产经营者入河排污口的水污染物排放实施监督管理"⟩
theorem rule_094012389146_16 (x : Record) :
    assess check_094012389146_16 x = .missing ↔
      x.inScope check_094012389146_16.office check_094012389146_16.matter = .yes ∧
      allocation check_094012389146_16 x = .yes ∧ x.performed check_094012389146_16.office check_094012389146_16.matter = .no :=
  missing_iff _ _
example : tests check_094012389146_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文节选
第六条（节选）　退役军人事务主管部门负责本行政区域内烈士纪念设施类红色资源的保护利用以及烈士褒扬等工作。
直接负责事项
-/
def check_c4f8dae6f95c_6 : Rule := ⟨.direct, "退役军人事务主管部门", "本行政区域内烈士纪念设施类红色资源的保护利用以及烈士褒扬等工作"⟩
theorem rule_c4f8dae6f95c_6 (x : Record) :
    assess check_c4f8dae6f95c_6 x = .missing ↔
      x.inScope check_c4f8dae6f95c_6.office check_c4f8dae6f95c_6.matter = .yes ∧
      allocation check_c4f8dae6f95c_6 x = .yes ∧ x.performed check_c4f8dae6f95c_6.office check_c4f8dae6f95c_6.matter = .no :=
  missing_iff _ _
example : tests check_c4f8dae6f95c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
