import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第七条（节选）　县级以上人民政府人事行政主管部门负责本行政区域内继续教育的综合管理、指导和监督工作；
直接负责事项
-/
def check_b2caf5d37421_7 : Rule := ⟨.direct, "县级以上人民政府人事行政主管部门", "本行政区域内继续教育的综合管理、指导和监督工作"⟩
theorem rule_b2caf5d37421_7 (x : Record) :
    assess check_b2caf5d37421_7 x = .missing ↔
      x.inScope check_b2caf5d37421_7.office check_b2caf5d37421_7.matter = .yes ∧
      allocation check_b2caf5d37421_7 x = .yes ∧ x.performed check_b2caf5d37421_7.office check_b2caf5d37421_7.matter = .no :=
  missing_iff _ _
example : tests check_b2caf5d37421_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三十四条（节选）　县级以上人民政府教育行政部门负责校长的聘任、培训、考核、交流等管理工作。
直接负责事项
-/
def check_98ff8c4e68c3_34 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "校长的聘任、培训、考核、交流等管理工作"⟩
theorem rule_98ff8c4e68c3_34 (x : Record) :
    assess check_98ff8c4e68c3_34 x = .missing ↔
      x.inScope check_98ff8c4e68c3_34.office check_98ff8c4e68c3_34.matter = .yes ∧
      allocation check_98ff8c4e68c3_34 x = .yes ∧ x.performed check_98ff8c4e68c3_34.office check_98ff8c4e68c3_34.matter = .no :=
  missing_iff _ _
example : tests check_98ff8c4e68c3_34 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第五条（节选）　县级以上人民政府人力资源社会保障部门负责本行政区域内人力资源市场的服务和管理工作。
直接负责事项
-/
def check_f5bceec54f28_5 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障部门", "本行政区域内人力资源市场的服务和管理工作"⟩
theorem rule_f5bceec54f28_5 (x : Record) :
    assess check_f5bceec54f28_5 x = .missing ↔
      x.inScope check_f5bceec54f28_5.office check_f5bceec54f28_5.matter = .yes ∧
      allocation check_f5bceec54f28_5 x = .yes ∧ x.performed check_f5bceec54f28_5.office check_f5bceec54f28_5.matter = .no :=
  missing_iff _ _
example : tests check_f5bceec54f28_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第五条（节选）　其他有关部门按照各自职责做好有关人才工作。
职责分工事项
-/
def check_1322f8e03c76_5 : Rule := ⟨.allocated, "其他有关部门", "做好有关人才工作"⟩
theorem rule_1322f8e03c76_5 (x : Record) :
    assess check_1322f8e03c76_5 x = .missing ↔
      x.inScope check_1322f8e03c76_5.office check_1322f8e03c76_5.matter = .yes ∧
      allocation check_1322f8e03c76_5 x = .yes ∧ x.performed check_1322f8e03c76_5.office check_1322f8e03c76_5.matter = .no :=
  missing_iff _ _
example : tests check_1322f8e03c76_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第五条（节选）　县级以上人民政府经济和信息化主管部门负责本行政区域内企业技术改造的指导、协调、服务和管理工作。
直接负责事项
-/
def check_c5d6378a7c8d_5 : Rule := ⟨.direct, "县级以上人民政府经济和信息化主管部门", "本行政区域内企业技术改造的指导、协调、服务和管理工作"⟩
theorem rule_c5d6378a7c8d_5 (x : Record) :
    assess check_c5d6378a7c8d_5 x = .missing ↔
      x.inScope check_c5d6378a7c8d_5.office check_c5d6378a7c8d_5.matter = .yes ∧
      allocation check_c5d6378a7c8d_5 x = .yes ∧ x.performed check_c5d6378a7c8d_5.office check_c5d6378a7c8d_5.matter = .no :=
  missing_iff _ _
example : tests check_c5d6378a7c8d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第五条（节选）　县级以上人民政府经济和信息化主管部门负责组织协调本行政区域内企业权益保护工作。
直接负责事项
-/
def check_369c706ad985_5 : Rule := ⟨.direct, "县级以上人民政府经济和信息化主管部门", "组织协调本行政区域内企业权益保护工作"⟩
theorem rule_369c706ad985_5 (x : Record) :
    assess check_369c706ad985_5 x = .missing ↔
      x.inScope check_369c706ad985_5.office check_369c706ad985_5.matter = .yes ∧
      allocation check_369c706ad985_5 x = .yes ∧ x.performed check_369c706ad985_5.office check_369c706ad985_5.matter = .no :=
  missing_iff _ _
example : tests check_369c706ad985_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第六条（节选）　其他部门按照各自职责，做好科技成果转化相关工作。
职责分工事项
-/
def check_e048484a5eee_6 : Rule := ⟨.allocated, "其他部门", "做好科技成果转化相关工作"⟩
theorem rule_e048484a5eee_6 (x : Record) :
    assess check_e048484a5eee_6 x = .missing ↔
      x.inScope check_e048484a5eee_6.office check_e048484a5eee_6.matter = .yes ∧
      allocation check_e048484a5eee_6 x = .yes ∧ x.performed check_e048484a5eee_6.office check_e048484a5eee_6.matter = .no :=
  missing_iff _ _
example : tests check_e048484a5eee_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第五条（节选）　县级以上人民政府信息化主管部门负责本行政区域内信息化的指导、协调、管理和监督工作。
直接负责事项
-/
def check_e32593167a61_5 : Rule := ⟨.direct, "县级以上人民政府信息化主管部门", "本行政区域内信息化的指导、协调、管理和监督工作"⟩
theorem rule_e32593167a61_5 (x : Record) :
    assess check_e32593167a61_5 x = .missing ↔
      x.inScope check_e32593167a61_5.office check_e32593167a61_5.matter = .yes ∧
      allocation check_e32593167a61_5 x = .yes ∧ x.performed check_e32593167a61_5.office check_e32593167a61_5.matter = .no :=
  missing_iff _ _
example : tests check_e32593167a61_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第六条（节选）　其他有关部门在各自职责范围内做好公共法律服务工作。
职责分工事项
-/
def check_ff516fa19743_6 : Rule := ⟨.allocated, "其他有关部门", "做好公共法律服务工作"⟩
theorem rule_ff516fa19743_6 (x : Record) :
    assess check_ff516fa19743_6 x = .missing ↔
      x.inScope check_ff516fa19743_6.office check_ff516fa19743_6.matter = .yes ∧
      allocation check_ff516fa19743_6 x = .yes ∧ x.performed check_ff516fa19743_6.office check_ff516fa19743_6.matter = .no :=
  missing_iff _ _
example : tests check_ff516fa19743_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c345700a101d
原文节选
第五条（节选）　县级以上人民政府公安机关负责警务辅助人员的招录、使用和监督管理等工作。
直接负责事项
-/
def check_0ee12b4ac75d_5 : Rule := ⟨.direct, "县级以上人民政府公安机关", "警务辅助人员的招录、使用和监督管理等工作"⟩
theorem rule_0ee12b4ac75d_5 (x : Record) :
    assess check_0ee12b4ac75d_5 x = .missing ↔
      x.inScope check_0ee12b4ac75d_5.office check_0ee12b4ac75d_5.matter = .yes ∧
      allocation check_0ee12b4ac75d_5 x = .yes ∧ x.performed check_0ee12b4ac75d_5.office check_0ee12b4ac75d_5.matter = .no :=
  missing_iff _ _
example : tests check_0ee12b4ac75d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第五条（节选）　县级以上人民政府卫生健康部门负责统筹推进医养结合和老年人健康服务工作；
直接负责事项
-/
def check_04240c5e77a3_5 : Rule := ⟨.direct, "县级以上人民政府卫生健康部门", "统筹推进医养结合和老年人健康服务工作"⟩
theorem rule_04240c5e77a3_5 (x : Record) :
    assess check_04240c5e77a3_5 x = .missing ↔
      x.inScope check_04240c5e77a3_5.office check_04240c5e77a3_5.matter = .yes ∧
      allocation check_04240c5e77a3_5 x = .yes ∧ x.performed check_04240c5e77a3_5.office check_04240c5e77a3_5.matter = .no :=
  missing_iff _ _
example : tests check_04240c5e77a3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第五条（节选）　县级以上人民政府农业机械化主管部门负责本行政区域内的农业机械化促进工作。
直接负责事项
-/
def check_5717aae8232a_5 : Rule := ⟨.direct, "县级以上人民政府农业机械化主管部门", "本行政区域内的农业机械化促进工作"⟩
theorem rule_5717aae8232a_5 (x : Record) :
    assess check_5717aae8232a_5 x = .missing ↔
      x.inScope check_5717aae8232a_5.office check_5717aae8232a_5.matter = .yes ∧
      allocation check_5717aae8232a_5 x = .yes ∧ x.performed check_5717aae8232a_5.office check_5717aae8232a_5.matter = .no :=
  missing_iff _ _
example : tests check_5717aae8232a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责本行政区域内农村供水监督管理工作。
直接负责事项
-/
def check_dc4831d2befc_5 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本行政区域内农村供水监督管理工作"⟩
theorem rule_dc4831d2befc_5 (x : Record) :
    assess check_dc4831d2befc_5 x = .missing ↔
      x.inScope check_dc4831d2befc_5.office check_dc4831d2befc_5.matter = .yes ∧
      allocation check_dc4831d2befc_5 x = .yes ∧ x.performed check_dc4831d2befc_5.office check_dc4831d2befc_5.matter = .no :=
  missing_iff _ _
example : tests check_dc4831d2befc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第五条（节选）　省和设区的市人民政府交通运输主管部门负责本行政区域内农村公路建设、养护、管理工作的监督和指导。
直接负责事项
-/
def check_c8ff79c0c7bf_5 : Rule := ⟨.direct, "省和设区的市人民政府交通运输主管部门", "本行政区域内农村公路建设、养护、管理工作的监督和指导"⟩
theorem rule_c8ff79c0c7bf_5 (x : Record) :
    assess check_c8ff79c0c7bf_5 x = .missing ↔
      x.inScope check_c8ff79c0c7bf_5.office check_c8ff79c0c7bf_5.matter = .yes ∧
      allocation check_c8ff79c0c7bf_5 x = .yes ∧ x.performed check_c8ff79c0c7bf_5.office check_c8ff79c0c7bf_5.matter = .no :=
  missing_iff _ _
example : tests check_c8ff79c0c7bf_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第六条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农村可再生能源开发利用的管理工作。
直接负责事项
-/
def check_32692cda7987_6 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内农村可再生能源开发利用的管理工作"⟩
theorem rule_32692cda7987_6 (x : Record) :
    assess check_32692cda7987_6 x = .missing ↔
      x.inScope check_32692cda7987_6.office check_32692cda7987_6.matter = .yes ∧
      allocation check_32692cda7987_6 x = .yes ∧ x.performed check_32692cda7987_6.office check_32692cda7987_6.matter = .no :=
  missing_iff _ _
example : tests check_32692cda7987_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第五条（节选）　县级以上人民政府农业行政主管部门和乡（镇）人民政府负责本行政区域内农村集体资产管理工作的统一指导和监督。
直接负责事项
-/
def check_d4b877a29718_5 : Rule := ⟨.direct, "县级以上人民政府农业行政主管部门和乡（镇）人民政府", "本行政区域内农村集体资产管理工作的统一指导和监督"⟩
theorem rule_d4b877a29718_5 (x : Record) :
    assess check_d4b877a29718_5 x = .missing ↔
      x.inScope check_d4b877a29718_5.office check_d4b877a29718_5.matter = .yes ∧
      allocation check_d4b877a29718_5 x = .yes ∧ x.performed check_d4b877a29718_5.office check_d4b877a29718_5.matter = .no :=
  missing_iff _ _
example : tests check_d4b877a29718_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第六条（节选）　省水行政主管部门负责南水北调工作的监督、指导和水资源管理；
直接负责事项
-/
def check_fc34e37477a7_6 : Rule := ⟨.direct, "省水行政主管部门", "南水北调工作的监督、指导和水资源管理"⟩
theorem rule_fc34e37477a7_6 (x : Record) :
    assess check_fc34e37477a7_6 x = .missing ↔
      x.inScope check_fc34e37477a7_6.office check_fc34e37477a7_6.matter = .yes ∧
      allocation check_fc34e37477a7_6 x = .yes ∧ x.performed check_fc34e37477a7_6.office check_fc34e37477a7_6.matter = .no :=
  missing_iff _ _
example : tests check_fc34e37477a7_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第五条（节选）　省住房城乡建设主管部门负责全省的商品房销售管理工作。
直接负责事项
-/
def check_7ee3cbba4920_5 : Rule := ⟨.direct, "省住房城乡建设主管部门", "全省的商品房销售管理工作"⟩
theorem rule_7ee3cbba4920_5 (x : Record) :
    assess check_7ee3cbba4920_5 x = .missing ↔
      x.inScope check_7ee3cbba4920_5.office check_7ee3cbba4920_5.matter = .yes ∧
      allocation check_7ee3cbba4920_5 x = .yes ∧ x.performed check_7ee3cbba4920_5.office check_7ee3cbba4920_5.matter = .no :=
  missing_iff _ _
example : tests check_7ee3cbba4920_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第四条（节选）　市、县级人民政府负责本行政区域内国有土地上房屋征收与补偿工作。
直接负责事项
-/
def check_344b89e5164a_4 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内国有土地上房屋征收与补偿工作"⟩
theorem rule_344b89e5164a_4 (x : Record) :
    assess check_344b89e5164a_4 x = .missing ↔
      x.inScope check_344b89e5164a_4.office check_344b89e5164a_4.matter = .yes ∧
      allocation check_344b89e5164a_4 x = .yes ∧ x.performed check_344b89e5164a_4.office check_344b89e5164a_4.matter = .no :=
  missing_iff _ _
example : tests check_344b89e5164a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第五条（节选）　县级以上人民政府发展改革、财政、农业、水利、林业、交通运输、住房城乡建设、城乡规划、环境保护、审计等部门应当按照各自职责，做好土地整治的相关工作。
职责分工事项
-/
def check_e93f5c3223c4_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、财政、农业、水利、林业、交通运输、住房城乡建设、城乡规划、环境保护、审计等部门", "做好土地整治的相关工作"⟩
theorem rule_e93f5c3223c4_5 (x : Record) :
    assess check_e93f5c3223c4_5 x = .missing ↔
      x.inScope check_e93f5c3223c4_5.office check_e93f5c3223c4_5.matter = .yes ∧
      allocation check_e93f5c3223c4_5 x = .yes ∧ x.performed check_e93f5c3223c4_5.office check_e93f5c3223c4_5.matter = .no :=
  missing_iff _ _
example : tests check_e93f5c3223c4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第六条（节选）　县级以上人民政府地震行政主管部门负责本行政区域内的地震监测设施与地震观测环境的保护管理和监督检查工作。
直接负责事项
-/
def check_ea48909bb21a_6 : Rule := ⟨.direct, "县级以上人民政府地震行政主管部门", "本行政区域内的地震监测设施与地震观测环境的保护管理和监督检查工作"⟩
theorem rule_ea48909bb21a_6 (x : Record) :
    assess check_ea48909bb21a_6 x = .missing ↔
      x.inScope check_ea48909bb21a_6.office check_ea48909bb21a_6.matter = .yes ∧
      allocation check_ea48909bb21a_6 x = .yes ∧ x.performed check_ea48909bb21a_6.office check_ea48909bb21a_6.matter = .no :=
  missing_iff _ _
example : tests check_ea48909bb21a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第七条（节选）　省城乡规划主管部门负责全省城乡规划管理工作。
直接负责事项
-/
def check_7633544400d9_7 : Rule := ⟨.direct, "省城乡规划主管部门", "全省城乡规划管理工作"⟩
theorem rule_7633544400d9_7 (x : Record) :
    assess check_7633544400d9_7 x = .missing ↔
      x.inScope check_7633544400d9_7.office check_7633544400d9_7.matter = .yes ∧
      allocation check_7633544400d9_7 x = .yes ∧ x.performed check_7633544400d9_7.office check_7633544400d9_7.matter = .no :=
  missing_iff _ _
example : tests check_7633544400d9_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第七条（节选）　公安、财政、自然资源、生态环境、交通运输、水行政、卫生健康、市场监督管理、能源、通信等部门按照各自的职责分工，做好城市建设的有关管理工作。
职责分工事项
-/
def check_64e2ab4459f9_7 : Rule := ⟨.allocated, "公安、财政、自然资源、生态环境、交通运输、水行政、卫生健康、市场监督管理、能源、通信等部门", "做好城市建设的有关管理工作"⟩
theorem rule_64e2ab4459f9_7 (x : Record) :
    assess check_64e2ab4459f9_7 x = .missing ↔
      x.inScope check_64e2ab4459f9_7.office check_64e2ab4459f9_7.matter = .yes ∧
      allocation check_64e2ab4459f9_7 x = .yes ∧ x.performed check_64e2ab4459f9_7.office check_64e2ab4459f9_7.matter = .no :=
  missing_iff _ _
example : tests check_64e2ab4459f9_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第七条（节选）　省人民政府住房城乡建设主管部门负责全省的房地产开发经营管理工作。
直接负责事项
-/
def check_3bf4cc48da8f_7 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省的房地产开发经营管理工作"⟩
theorem rule_3bf4cc48da8f_7 (x : Record) :
    assess check_3bf4cc48da8f_7 x = .missing ↔
      x.inScope check_3bf4cc48da8f_7.office check_3bf4cc48da8f_7.matter = .yes ∧
      allocation check_3bf4cc48da8f_7 x = .yes ∧ x.performed check_3bf4cc48da8f_7.office check_3bf4cc48da8f_7.matter = .no :=
  missing_iff _ _
example : tests check_3bf4cc48da8f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、公安、财政、住房城乡建设、交通运输、农业农村等部门按照各自职责做好大气污染防治的监督管理工作。
职责分工事项
-/
def check_3a96df763123_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、公安、财政、住房城乡建设、交通运输、农业农村等部门", "做好大气污染防治的监督管理工作"⟩
theorem rule_3a96df763123_5 (x : Record) :
    assess check_3a96df763123_5 x = .missing ↔
      x.inScope check_3a96df763123_5.office check_3a96df763123_5.matter = .yes ∧
      allocation check_3a96df763123_5 x = .yes ∧ x.performed check_3a96df763123_5.office check_3a96df763123_5.matter = .no :=
  missing_iff _ _
example : tests check_3a96df763123_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第六条（节选）　县级以上人民政府公安、生态环境、住房城乡建设、交通运输、卫生健康、应急管理、市场监督管理、广播电视、城市管理等部门按照各自职责做好学校安全工作。
职责分工事项
-/
def check_a9a199b748f7_6 : Rule := ⟨.allocated, "县级以上人民政府公安、生态环境、住房城乡建设、交通运输、卫生健康、应急管理、市场监督管理、广播电视、城市管理等部门", "做好学校安全工作"⟩
theorem rule_a9a199b748f7_6 (x : Record) :
    assess check_a9a199b748f7_6 x = .missing ↔
      x.inScope check_a9a199b748f7_6.office check_a9a199b748f7_6.matter = .yes ∧
      allocation check_a9a199b748f7_6 x = .yes ∧ x.performed check_a9a199b748f7_6.office check_a9a199b748f7_6.matter = .no :=
  missing_iff _ _
example : tests check_a9a199b748f7_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第六条（节选）　其他负有安全生产监督管理职责的部门在各自职责范围内，依法对有关行业、领域的安全生产工作实施监督管理。
职责分工事项
-/
def check_f2944509df6c_6 : Rule := ⟨.allocated, "其他负有安全生产监督管理职责的部门", "依法对有关行业、领域的安全生产工作实施监督管理"⟩
theorem rule_f2944509df6c_6 (x : Record) :
    assess check_f2944509df6c_6 x = .missing ↔
      x.inScope check_f2944509df6c_6.office check_f2944509df6c_6.matter = .yes ∧
      allocation check_f2944509df6c_6 x = .yes ∧ x.performed check_f2944509df6c_6.office check_f2944509df6c_6.matter = .no :=
  missing_iff _ _
example : tests check_f2944509df6c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第四十三条（节选）　县级以上的地方各级人民代表大会常务委员会代表工作委员会和有关办事机构负责本级代表活动经费的使用和管理。
直接负责事项
-/
def check_23bea56af515_43 : Rule := ⟨.direct, "县级以上的地方各级人民代表大会常务委员会代表工作委员会和有关办事机构", "本级代表活动经费的使用和管理"⟩
theorem rule_23bea56af515_43 (x : Record) :
    assess check_23bea56af515_43 x = .missing ↔
      x.inScope check_23bea56af515_43.office check_23bea56af515_43.matter = .yes ∧
      allocation check_23bea56af515_43 x = .yes ∧ x.performed check_23bea56af515_43.office check_23bea56af515_43.matter = .no :=
  missing_iff _ _
example : tests check_23bea56af515_43 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第三条（节选）　县级以上人民政府农业农村、林业等主管部门按照各自职责，负责本行政区域内农村土地承包经营以及承包经营合同管理。
职责分工事项
-/
def check_8d42223c7d3d_3 : Rule := ⟨.allocated, "县级以上人民政府农业农村、林业等主管部门", "负责本行政区域内农村土地承包经营以及承包经营合同管理"⟩
theorem rule_8d42223c7d3d_3 (x : Record) :
    assess check_8d42223c7d3d_3 x = .missing ↔
      x.inScope check_8d42223c7d3d_3.office check_8d42223c7d3d_3.matter = .yes ∧
      allocation check_8d42223c7d3d_3 x = .yes ∧ x.performed check_8d42223c7d3d_3.office check_8d42223c7d3d_3.matter = .no :=
  missing_iff _ _
example : tests check_8d42223c7d3d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第十五条（节选）　省级人民政府语言文字工作部门负责组织实施普通话师资培训工作。
直接负责事项
-/
def check_2bb3173de388_15 : Rule := ⟨.direct, "省级人民政府语言文字工作部门", "组织实施普通话师资培训工作"⟩
theorem rule_2bb3173de388_15 (x : Record) :
    assess check_2bb3173de388_15 x = .missing ↔
      x.inScope check_2bb3173de388_15.office check_2bb3173de388_15.matter = .yes ∧
      allocation check_2bb3173de388_15 x = .yes ∧ x.performed check_2bb3173de388_15.office check_2bb3173de388_15.matter = .no :=
  missing_iff _ _
example : tests check_2bb3173de388_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第五条（节选）　县级以上人民政府公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_f8d99323e4e3_5 : Rule := ⟨.direct, "县级以上人民政府公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_f8d99323e4e3_5 (x : Record) :
    assess check_f8d99323e4e3_5 x = .missing ↔
      x.inScope check_f8d99323e4e3_5.office check_f8d99323e4e3_5.matter = .yes ∧
      allocation check_f8d99323e4e3_5 x = .yes ∧ x.performed check_f8d99323e4e3_5.office check_f8d99323e4e3_5.matter = .no :=
  missing_iff _ _
example : tests check_f8d99323e4e3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第九条（节选）　县级以上人民政府人力资源社会保障部门负责本行政区域内的促进就业工作。
直接负责事项
-/
def check_b44000a27e24_9 : Rule := ⟨.direct, "县级以上人民政府人力资源社会保障部门", "本行政区域内的促进就业工作"⟩
theorem rule_b44000a27e24_9 (x : Record) :
    assess check_b44000a27e24_9 x = .missing ↔
      x.inScope check_b44000a27e24_9.office check_b44000a27e24_9.matter = .yes ∧
      allocation check_b44000a27e24_9 x = .yes ∧ x.performed check_b44000a27e24_9.office check_b44000a27e24_9.matter = .no :=
  missing_iff _ _
example : tests check_b44000a27e24_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第五条（节选）　省住房城乡建设主管部门负责全省建设工程勘察设计活动的监督管理工作。
直接负责事项
-/
def check_a1f0a083c243_5 : Rule := ⟨.direct, "省住房城乡建设主管部门", "全省建设工程勘察设计活动的监督管理工作"⟩
theorem rule_a1f0a083c243_5 (x : Record) :
    assess check_a1f0a083c243_5 x = .missing ↔
      x.inScope check_a1f0a083c243_5.office check_a1f0a083c243_5.matter = .yes ∧
      allocation check_a1f0a083c243_5 x = .yes ∧ x.performed check_a1f0a083c243_5.office check_a1f0a083c243_5.matter = .no :=
  missing_iff _ _
example : tests check_a1f0a083c243_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第五条（节选）　县级以上人民政府商务主管部门负责本行政区域内经济技术开发区、经济开发区的指导、协调和服务工作；
直接负责事项
-/
def check_18d6218f977b_5 : Rule := ⟨.direct, "县级以上人民政府商务主管部门", "本行政区域内经济技术开发区、经济开发区的指导、协调和服务工作"⟩
theorem rule_18d6218f977b_5 (x : Record) :
    assess check_18d6218f977b_5 x = .missing ↔
      x.inScope check_18d6218f977b_5.office check_18d6218f977b_5.matter = .yes ∧
      allocation check_18d6218f977b_5 x = .yes ∧ x.performed check_18d6218f977b_5.office check_18d6218f977b_5.matter = .no :=
  missing_iff _ _
example : tests check_18d6218f977b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门负责技术市场的监督管理工作。
直接负责事项
-/
def check_65ecae6791f3_5 : Rule := ⟨.direct, "县级以上人民政府科学技术行政部门", "技术市场的监督管理工作"⟩
theorem rule_65ecae6791f3_5 (x : Record) :
    assess check_65ecae6791f3_5 x = .missing ↔
      x.inScope check_65ecae6791f3_5.office check_65ecae6791f3_5.matter = .yes ∧
      allocation check_65ecae6791f3_5 x = .yes ∧ x.performed check_65ecae6791f3_5.office check_65ecae6791f3_5.matter = .no :=
  missing_iff _ _
example : tests check_65ecae6791f3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第五条（节选）　其他有关部门按照各自职责，做好促进数字经济发展相关工作。
职责分工事项
-/
def check_81e5af9cff7a_5 : Rule := ⟨.allocated, "其他有关部门", "做好促进数字经济发展相关工作"⟩
theorem rule_81e5af9cff7a_5 (x : Record) :
    assess check_81e5af9cff7a_5 x = .missing ↔
      x.inScope check_81e5af9cff7a_5.office check_81e5af9cff7a_5.matter = .yes ∧
      allocation check_81e5af9cff7a_5 x = .yes ∧ x.performed check_81e5af9cff7a_5.office check_81e5af9cff7a_5.matter = .no :=
  missing_iff _ _
example : tests check_81e5af9cff7a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第七条（节选）　县级以上人民政府文物行政部门负责对本行政区域内的文物保护实施监督管理。
直接负责事项
-/
def check_bf4fbe9dcf81_7 : Rule := ⟨.direct, "县级以上人民政府文物行政部门", "对本行政区域内的文物保护实施监督管理"⟩
theorem rule_bf4fbe9dcf81_7 (x : Record) :
    assess check_bf4fbe9dcf81_7 x = .missing ↔
      x.inScope check_bf4fbe9dcf81_7.office check_bf4fbe9dcf81_7.matter = .yes ∧
      allocation check_bf4fbe9dcf81_7 x = .yes ∧ x.performed check_bf4fbe9dcf81_7.office check_bf4fbe9dcf81_7.matter = .no :=
  missing_iff _ _
example : tests check_bf4fbe9dcf81_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第三十条（节选）　县级以上人民政府文物行政部门负责对本行政区域内的考古调查、勘探、发掘工作依法进行管理和监督。
直接负责事项
-/
def check_bf4fbe9dcf81_30 : Rule := ⟨.direct, "县级以上人民政府文物行政部门", "对本行政区域内的考古调查、勘探、发掘工作依法进行管理和监督"⟩
theorem rule_bf4fbe9dcf81_30 (x : Record) :
    assess check_bf4fbe9dcf81_30 x = .missing ↔
      x.inScope check_bf4fbe9dcf81_30.office check_bf4fbe9dcf81_30.matter = .yes ∧
      allocation check_bf4fbe9dcf81_30 x = .yes ∧ x.performed check_bf4fbe9dcf81_30.office check_bf4fbe9dcf81_30.matter = .no :=
  missing_iff _ _
example : tests check_bf4fbe9dcf81_30 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第三十九条（节选）　网信部门负责统筹协调本行政区域内的未成年人网络保护和相关监督管理工作。
直接负责事项
-/
def check_bb709dcc5de3_39 : Rule := ⟨.direct, "网信部门", "统筹协调本行政区域内的未成年人网络保护和相关监督管理工作"⟩
theorem rule_bb709dcc5de3_39 (x : Record) :
    assess check_bb709dcc5de3_39 x = .missing ↔
      x.inScope check_bb709dcc5de3_39.office check_bb709dcc5de3_39.matter = .yes ∧
      allocation check_bb709dcc5de3_39 x = .yes ∧ x.performed check_bb709dcc5de3_39.office check_bb709dcc5de3_39.matter = .no :=
  missing_iff _ _
example : tests check_bb709dcc5de3_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第五条（节选）　县级以上人民政府民政部门负责本行政区域内村务公开工作的组织协调和监督。
直接负责事项
-/
def check_73c4da83116c_5 : Rule := ⟨.direct, "县级以上人民政府民政部门", "本行政区域内村务公开工作的组织协调和监督"⟩
theorem rule_73c4da83116c_5 (x : Record) :
    assess check_73c4da83116c_5 x = .missing ↔
      x.inScope check_73c4da83116c_5.office check_73c4da83116c_5.matter = .yes ∧
      allocation check_73c4da83116c_5 x = .yes ∧ x.performed check_73c4da83116c_5.office check_73c4da83116c_5.matter = .no :=
  missing_iff _ _
example : tests check_73c4da83116c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十一条（节选）　省人民政府标准化行政主管部门负责地方标准的制定；
直接负责事项
-/
def check_9a2c971c9263_11 : Rule := ⟨.direct, "省人民政府标准化行政主管部门", "地方标准的制定"⟩
theorem rule_9a2c971c9263_11 (x : Record) :
    assess check_9a2c971c9263_11 x = .missing ↔
      x.inScope check_9a2c971c9263_11.office check_9a2c971c9263_11.matter = .yes ∧
      allocation check_9a2c971c9263_11 x = .yes ∧ x.performed check_9a2c971c9263_11.office check_9a2c971c9263_11.matter = .no :=
  missing_iff _ _
example : tests check_9a2c971c9263_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十五条（节选）　省、设区的市人民政府标准化行政主管部门负责标准化技术委员会的规划、管理和监督。
直接负责事项
-/
def check_9a2c971c9263_15 : Rule := ⟨.direct, "省、设区的市人民政府标准化行政主管部门", "标准化技术委员会的规划、管理和监督"⟩
theorem rule_9a2c971c9263_15 (x : Record) :
    assess check_9a2c971c9263_15 x = .missing ↔
      x.inScope check_9a2c971c9263_15.office check_9a2c971c9263_15.matter = .yes ∧
      allocation check_9a2c971c9263_15 x = .yes ∧ x.performed check_9a2c971c9263_15.office check_9a2c971c9263_15.matter = .no :=
  missing_iff _ _
example : tests check_9a2c971c9263_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第四条（节选）　县级以上人民政府住房城乡建设主管部门负责本行政区域内建筑节能监督管理工作。
直接负责事项
-/
def check_0962f592862f_4 : Rule := ⟨.direct, "县级以上人民政府住房城乡建设主管部门", "本行政区域内建筑节能监督管理工作"⟩
theorem rule_0962f592862f_4 (x : Record) :
    assess check_0962f592862f_4 x = .missing ↔
      x.inScope check_0962f592862f_4.office check_0962f592862f_4.matter = .yes ∧
      allocation check_0962f592862f_4 x = .yes ∧ x.performed check_0962f592862f_4.office check_0962f592862f_4.matter = .no :=
  missing_iff _ _
example : tests check_0962f592862f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第十二条（节选）　市场监督管理部门负责受理对违反公平竞争审查制度政策措施的举报并依法处理。
直接负责事项
-/
def check_84990a8038d7_12 : Rule := ⟨.direct, "市场监督管理部门", "受理对违反公平竞争审查制度政策措施的举报并依法处理"⟩
theorem rule_84990a8038d7_12 (x : Record) :
    assess check_84990a8038d7_12 x = .missing ↔
      x.inScope check_84990a8038d7_12.office check_84990a8038d7_12.matter = .yes ∧
      allocation check_84990a8038d7_12 x = .yes ∧ x.performed check_84990a8038d7_12.office check_84990a8038d7_12.matter = .no :=
  missing_iff _ _
example : tests check_84990a8038d7_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第五条（节选）　县级以上人民政府发展改革、工业和信息化、财政、生态环境、农业农村、自然资源、住房城乡建设、交通运输、文化和旅游等部门按照各自职责，做好有关的水土保持工作。
职责分工事项
-/
def check_30cb59a90895_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、工业和信息化、财政、生态环境、农业农村、自然资源、住房城乡建设、交通运输、文化和旅游等部门", "做好有关的水土保持工作"⟩
theorem rule_30cb59a90895_5 (x : Record) :
    assess check_30cb59a90895_5 x = .missing ↔
      x.inScope check_30cb59a90895_5.office check_30cb59a90895_5.matter = .yes ∧
      allocation check_30cb59a90895_5 x = .yes ∧ x.performed check_30cb59a90895_5.office check_30cb59a90895_5.matter = .no :=
  missing_iff _ _
example : tests check_30cb59a90895_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门负责本辖区内的水路交通管理工作。
直接负责事项
-/
def check_be691cf34257_5 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本辖区内的水路交通管理工作"⟩
theorem rule_be691cf34257_5 (x : Record) :
    assess check_be691cf34257_5 x = .missing ↔
      x.inScope check_be691cf34257_5.office check_be691cf34257_5.matter = .yes ∧
      allocation check_be691cf34257_5 x = .yes ∧ x.performed check_be691cf34257_5.office check_be691cf34257_5.matter = .no :=
  missing_iff _ _
example : tests check_be691cf34257_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第五条（节选）　海洋与渔业、交通运输、海事、海关等部门在各自职责范围内配合做好沿海船舶边防治安管理工作。
职责分工事项
-/
def check_a3551adf0959_5 : Rule := ⟨.allocated, "海洋与渔业、交通运输、海事、海关等部门", "配合做好沿海船舶边防治安管理工作"⟩
theorem rule_a3551adf0959_5 (x : Record) :
    assess check_a3551adf0959_5 x = .missing ↔
      x.inScope check_a3551adf0959_5.office check_a3551adf0959_5.matter = .yes ∧
      allocation check_a3551adf0959_5 x = .yes ∧ x.performed check_a3551adf0959_5.office check_a3551adf0959_5.matter = .no :=
  missing_iff _ _
example : tests check_a3551adf0959_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内测绘地理信息工作的统一监督管理；
直接负责事项
-/
def check_c01ec17fe3ce_4 : Rule := ⟨.direct, "县级以上人民政府自然资源主管部门", "本行政区域内测绘地理信息工作的统一监督管理"⟩
theorem rule_c01ec17fe3ce_4 (x : Record) :
    assess check_c01ec17fe3ce_4 x = .missing ↔
      x.inScope check_c01ec17fe3ce_4.office check_c01ec17fe3ce_4.matter = .yes ∧
      allocation check_c01ec17fe3ce_4 x = .yes ∧ x.performed check_c01ec17fe3ce_4.office check_c01ec17fe3ce_4.matter = .no :=
  missing_iff _ _
example : tests check_c01ec17fe3ce_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第五条（节选）　县级以上人民政府海洋行政主管部门负责本行政区毗邻海域使用的监督管理工作；
直接负责事项
-/
def check_26f07fd0c6c7_5 : Rule := ⟨.direct, "县级以上人民政府海洋行政主管部门", "本行政区毗邻海域使用的监督管理工作"⟩
theorem rule_26f07fd0c6c7_5 (x : Record) :
    assess check_26f07fd0c6c7_5 x = .missing ↔
      x.inScope check_26f07fd0c6c7_5.office check_26f07fd0c6c7_5.matter = .yes ∧
      allocation check_26f07fd0c6c7_5 x = .yes ∧ x.performed check_26f07fd0c6c7_5.office check_26f07fd0c6c7_5.matter = .no :=
  missing_iff _ _
example : tests check_26f07fd0c6c7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四条（节选）　其他有关部门在各自的职责范围内，依法做好消防工作。
职责分工事项
-/
def check_ca9dd422bfcd_4 : Rule := ⟨.allocated, "其他有关部门", "依法做好消防工作"⟩
theorem rule_ca9dd422bfcd_4 (x : Record) :
    assess check_ca9dd422bfcd_4 x = .missing ↔
      x.inScope check_ca9dd422bfcd_4.office check_ca9dd422bfcd_4.matter = .yes ∧
      allocation check_ca9dd422bfcd_4 x = .yes ∧ x.performed check_ca9dd422bfcd_4.office check_ca9dd422bfcd_4.matter = .no :=
  missing_iff _ _
example : tests check_ca9dd422bfcd_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第四条（节选）　县级以上人民政府价格主管部门负责本行政区域内涉案财物价格认定的监督管理工作。
直接负责事项
-/
def check_34e1f9b0d3fe_4 : Rule := ⟨.direct, "县级以上人民政府价格主管部门", "本行政区域内涉案财物价格认定的监督管理工作"⟩
theorem rule_34e1f9b0d3fe_4 (x : Record) :
    assess check_34e1f9b0d3fe_4 x = .missing ↔
      x.inScope check_34e1f9b0d3fe_4.office check_34e1f9b0d3fe_4.matter = .yes ∧
      allocation check_34e1f9b0d3fe_4 x = .yes ∧ x.performed check_34e1f9b0d3fe_4.office check_34e1f9b0d3fe_4.matter = .no :=
  missing_iff _ _
example : tests check_34e1f9b0d3fe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第六条（节选）　县级以上人民政府水行政主管部门负责河湖长制组织实施的具体工作。
直接负责事项
-/
def check_b88a6d440bb4_6 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "河湖长制组织实施的具体工作"⟩
theorem rule_b88a6d440bb4_6 (x : Record) :
    assess check_b88a6d440bb4_6 x = .missing ↔
      x.inScope check_b88a6d440bb4_6.office check_b88a6d440bb4_6.matter = .yes ∧
      allocation check_b88a6d440bb4_6 x = .yes ∧ x.performed check_b88a6d440bb4_6.office check_b88a6d440bb4_6.matter = .no :=
  missing_iff _ _
example : tests check_b88a6d440bb4_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第六条（节选）　县级以上人民政府林业主管部门负责本行政区域内湿地资源的监督管理。
直接负责事项
-/
def check_e416b85a7b66_6 : Rule := ⟨.direct, "县级以上人民政府林业主管部门", "本行政区域内湿地资源的监督管理"⟩
theorem rule_e416b85a7b66_6 (x : Record) :
    assess check_e416b85a7b66_6 x = .missing ↔
      x.inScope check_e416b85a7b66_6.office check_e416b85a7b66_6.matter = .yes ∧
      allocation check_e416b85a7b66_6 x = .yes ∧ x.performed check_e416b85a7b66_6.office check_e416b85a7b66_6.matter = .no :=
  missing_iff _ _
example : tests check_e416b85a7b66_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门负责全省物业管理活动的监督管理工作。
直接负责事项
-/
def check_4a45af942e52_5 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省物业管理活动的监督管理工作"⟩
theorem rule_4a45af942e52_5 (x : Record) :
    assess check_4a45af942e52_5 x = .missing ↔
      x.inScope check_4a45af942e52_5.office check_4a45af942e52_5.matter = .yes ∧
      allocation check_4a45af942e52_5 x = .yes ∧ x.performed check_4a45af942e52_5.office check_4a45af942e52_5.matter = .no :=
  missing_iff _ _
example : tests check_4a45af942e52_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门负责全省生活垃圾管理工作的统筹协调和指导监督。
直接负责事项
-/
def check_199caf521fb5_5 : Rule := ⟨.direct, "省人民政府住房城乡建设主管部门", "全省生活垃圾管理工作的统筹协调和指导监督"⟩
theorem rule_199caf521fb5_5 (x : Record) :
    assess check_199caf521fb5_5 x = .missing ↔
      x.inScope check_199caf521fb5_5.office check_199caf521fb5_5.matter = .yes ∧
      allocation check_199caf521fb5_5 x = .yes ∧ x.performed check_199caf521fb5_5.office check_199caf521fb5_5.matter = .no :=
  missing_iff _ _
example : tests check_199caf521fb5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第六条（节选）　沿海县级以上人民政府海洋主管部门负责职责范围内海底电力电缆的保护工作。
直接负责事项
-/
def check_eb386d22c9e8_6 : Rule := ⟨.direct, "沿海县级以上人民政府海洋主管部门", "职责范围内海底电力电缆的保护工作"⟩
theorem rule_eb386d22c9e8_6 (x : Record) :
    assess check_eb386d22c9e8_6 x = .missing ↔
      x.inScope check_eb386d22c9e8_6.office check_eb386d22c9e8_6.matter = .yes ∧
      allocation check_eb386d22c9e8_6 x = .yes ∧ x.performed check_eb386d22c9e8_6.office check_eb386d22c9e8_6.matter = .no :=
  missing_iff _ _
example : tests check_eb386d22c9e8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省省级预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814aa985549
原文节选
第三条（节选）　省审计部门负责对省级预算执行情况和省级各预算部门、单位的预算执行、决算的审计监督。
直接负责事项
-/
def check_effea198ecce_3 : Rule := ⟨.direct, "省审计部门", "对省级预算执行情况和省级各预算部门、单位的预算执行、决算的审计监督"⟩
theorem rule_effea198ecce_3 (x : Record) :
    assess check_effea198ecce_3 x = .missing ↔
      x.inScope check_effea198ecce_3.office check_effea198ecce_3.matter = .yes ∧
      allocation check_effea198ecce_3 x = .yes ∧ x.performed check_effea198ecce_3.office check_effea198ecce_3.matter = .no :=
  missing_iff _ _
example : tests check_effea198ecce_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第五条（节选）　县级以上人民政府发展改革部门负责本行政区域内社会信用工作的综合协调和监督管理。
直接负责事项
-/
def check_f9a29fdd18d4_5 : Rule := ⟨.direct, "县级以上人民政府发展改革部门", "本行政区域内社会信用工作的综合协调和监督管理"⟩
theorem rule_f9a29fdd18d4_5 (x : Record) :
    assess check_f9a29fdd18d4_5 x = .missing ↔
      x.inScope check_f9a29fdd18d4_5.office check_f9a29fdd18d4_5.matter = .yes ∧
      allocation check_f9a29fdd18d4_5 x = .yes ∧ x.performed check_f9a29fdd18d4_5.office check_f9a29fdd18d4_5.matter = .no :=
  missing_iff _ _
example : tests check_f9a29fdd18d4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第八条（节选）　省、设区的市、县（市、区）社区矫正机构负责社区矫正工作的实施。
直接负责事项
-/
def check_510e976a94a3_8 : Rule := ⟨.direct, "省、设区的市、县（市、区）社区矫正机构", "社区矫正工作的实施"⟩
theorem rule_510e976a94a3_8 (x : Record) :
    assess check_510e976a94a3_8 x = .missing ↔
      x.inScope check_510e976a94a3_8.office check_510e976a94a3_8.matter = .yes ∧
      allocation check_510e976a94a3_8 x = .yes ∧ x.performed check_510e976a94a3_8.office check_510e976a94a3_8.matter = .no :=
  missing_iff _ _
example : tests check_510e976a94a3_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第五条（节选）　县级以上人民政府其他有关部门按照各自职责范围，负责做好有关的科普工作。
职责分工事项
-/
def check_26cb8dfb4534_5 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "负责做好有关的科普工作"⟩
theorem rule_26cb8dfb4534_5 (x : Record) :
    assess check_26cb8dfb4534_5 x = .missing ↔
      x.inScope check_26cb8dfb4534_5.office check_26cb8dfb4534_5.matter = .yes ∧
      allocation check_26cb8dfb4534_5 x = .yes ∧ x.performed check_26cb8dfb4534_5.office check_26cb8dfb4534_5.matter = .no :=
  missing_iff _ _
example : tests check_26cb8dfb4534_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门负责本行政区域科学技术进步工作的统筹协调、服务保障和监督管理；
直接负责事项
-/
def check_4b91f803c4ce_5 : Rule := ⟨.direct, "县级以上人民政府科学技术行政部门", "本行政区域科学技术进步工作的统筹协调、服务保障和监督管理"⟩
theorem rule_4b91f803c4ce_5 (x : Record) :
    assess check_4b91f803c4ce_5 x = .missing ↔
      x.inScope check_4b91f803c4ce_5.office check_4b91f803c4ce_5.matter = .yes ∧
      allocation check_4b91f803c4ce_5 x = .yes ∧ x.performed check_4b91f803c4ce_5.office check_4b91f803c4ce_5.matter = .no :=
  missing_iff _ _
example : tests check_4b91f803c4ce_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省税收保障条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d10096786cab
原文节选
第十九条（节选）　公安机关、网信等部门应当按照各自职责，依法及时处理寻衅滋事、散布谣言等严重影响税收管理秩序的行为。
职责分工事项
-/
def check_9dc624140249_19 : Rule := ⟨.allocated, "公安机关、网信等部门", "依法及时处理寻衅滋事、散布谣言等严重影响税收管理秩序的行为"⟩
theorem rule_9dc624140249_19 (x : Record) :
    assess check_9dc624140249_19 x = .missing ↔
      x.inScope check_9dc624140249_19.office check_9dc624140249_19.matter = .yes ∧
      allocation check_9dc624140249_19 x = .yes ∧ x.performed check_9dc624140249_19.office check_9dc624140249_19.matter = .no :=
  missing_iff _ _
example : tests check_9dc624140249_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第五条（节选）　县级以上人民政府文化和旅游主管部门、退役军人工作主管部门按照各自职责，负责红色文化保护传承的具体工作。
职责分工事项
-/
def check_da4d6a09815e_5 : Rule := ⟨.allocated, "县级以上人民政府文化和旅游主管部门、退役军人工作主管部门", "负责红色文化保护传承的具体工作"⟩
theorem rule_da4d6a09815e_5 (x : Record) :
    assess check_da4d6a09815e_5 x = .missing ↔
      x.inScope check_da4d6a09815e_5.office check_da4d6a09815e_5.matter = .yes ∧
      allocation check_da4d6a09815e_5 x = .yes ∧ x.performed check_da4d6a09815e_5.office check_da4d6a09815e_5.matter = .no :=
  missing_iff _ _
example : tests check_da4d6a09815e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第六条（节选）　县级以上人民政府教育行政部门负责老年教育工作的统筹规划、综合协调、宏观管理。
直接负责事项
-/
def check_eee2441a15a0_6 : Rule := ⟨.direct, "县级以上人民政府教育行政部门", "老年教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_eee2441a15a0_6 (x : Record) :
    assess check_eee2441a15a0_6 x = .missing ↔
      x.inScope check_eee2441a15a0_6.office check_eee2441a15a0_6.matter = .yes ∧
      allocation check_eee2441a15a0_6 x = .yes ∧ x.performed check_eee2441a15a0_6.office check_eee2441a15a0_6.matter = .no :=
  missing_iff _ _
example : tests check_eee2441a15a0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第六条（节选）　省人民政府教育行政部门负责全省职业教育工作的统筹规划、综合协调、宏观管理；
直接负责事项
-/
def check_e10d17b81038_6 : Rule := ⟨.direct, "省人民政府教育行政部门", "全省职业教育工作的统筹规划、综合协调、宏观管理"⟩
theorem rule_e10d17b81038_6 (x : Record) :
    assess check_e10d17b81038_6 x = .missing ↔
      x.inScope check_e10d17b81038_6.office check_e10d17b81038_6.matter = .yes ∧
      allocation check_e10d17b81038_6 x = .yes ∧ x.performed check_e10d17b81038_6.office check_e10d17b81038_6.matter = .no :=
  missing_iff _ _
example : tests check_e10d17b81038_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第五条（节选）　县级以上卫生行政部门负责本行政区域内的职业病防治监督管理工作。
直接负责事项
-/
def check_35c975c35eb8_5 : Rule := ⟨.direct, "县级以上卫生行政部门", "本行政区域内的职业病防治监督管理工作"⟩
theorem rule_35c975c35eb8_5 (x : Record) :
    assess check_35c975c35eb8_5 x = .missing ↔
      x.inScope check_35c975c35eb8_5.office check_35c975c35eb8_5.matter = .yes ∧
      allocation check_35c975c35eb8_5 x = .yes ∧ x.performed check_35c975c35eb8_5.office check_35c975c35eb8_5.matter = .no :=
  missing_iff _ _
example : tests check_35c975c35eb8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第七条（节选）　县级以上人民政府节能主管部门负责本行政区域的节能监督管理工作。
直接负责事项
-/
def check_62624f09fc8b_7 : Rule := ⟨.direct, "县级以上人民政府节能主管部门", "本行政区域的节能监督管理工作"⟩
theorem rule_62624f09fc8b_7 (x : Record) :
    assess check_62624f09fc8b_7 x = .missing ↔
      x.inScope check_62624f09fc8b_7.office check_62624f09fc8b_7.matter = .yes ∧
      allocation check_62624f09fc8b_7 x = .yes ∧ x.performed check_62624f09fc8b_7.office check_62624f09fc8b_7.matter = .no :=
  missing_iff _ _
example : tests check_62624f09fc8b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三条（节选）　设区的市著作权行政管理部门和县级人民政府负责著作权行政管理的部门主管本行政区域内的著作权管理工作。
直接负责事项
-/
def check_db26ec271489_3 : Rule := ⟨.direct, "设区的市著作权行政管理部门和县级人民政府", "著作权行政管理的部门主管本行政区域内的著作权管理工作"⟩
theorem rule_db26ec271489_3 (x : Record) :
    assess check_db26ec271489_3 x = .missing ↔
      x.inScope check_db26ec271489_3.office check_db26ec271489_3.matter = .yes ∧
      allocation check_db26ec271489_3 x = .yes ∧ x.performed check_db26ec271489_3.office check_db26ec271489_3.matter = .no :=
  missing_iff _ _
example : tests check_db26ec271489_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c765f80840
原文节选
第五条（节选）　人民法院、人民检察院和公安、民政、财政、人力资源社会保障、教育、卫生、司法行政、工商、税务等部门按照各自职责，做好见义勇为人员奖励和保护的相关工作。
职责分工事项
-/
def check_0e08a8f891a9_5 : Rule := ⟨.allocated, "人民法院、人民检察院和公安、民政、财政、人力资源社会保障、教育、卫生、司法行政、工商、税务等部门", "做好见义勇为人员奖励和保护的相关工作"⟩
theorem rule_0e08a8f891a9_5 (x : Record) :
    assess check_0e08a8f891a9_5 x = .missing ↔
      x.inScope check_0e08a8f891a9_5.office check_0e08a8f891a9_5.matter = .yes ∧
      allocation check_0e08a8f891a9_5 x = .yes ∧ x.performed check_0e08a8f891a9_5.office check_0e08a8f891a9_5.matter = .no :=
  missing_iff _ _
example : tests check_0e08a8f891a9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第四条（节选）　卫生健康、住房城乡建设、生态环境等部门应当按照各自职责，配合市场监督管理部门做好有关的计量监督管理工作。
职责分工事项
-/
def check_aa7b921a7565_4 : Rule := ⟨.allocated, "卫生健康、住房城乡建设、生态环境等部门", "配合市场监督管理部门做好有关的计量监督管理工作"⟩
theorem rule_aa7b921a7565_4 (x : Record) :
    assess check_aa7b921a7565_4 x = .missing ↔
      x.inScope check_aa7b921a7565_4.office check_aa7b921a7565_4.matter = .yes ∧
      allocation check_aa7b921a7565_4 x = .yes ∧ x.performed check_aa7b921a7565_4.office check_aa7b921a7565_4.matter = .no :=
  missing_iff _ _
example : tests check_aa7b921a7565_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第五条（节选）　县级以上人民政府的计划、科技、财政、公安、国土资源、建设、水利、农业、税务、环保、工商等部门应当在各自的职责范围内做好有关资源综合利用管理工作。
职责分工事项
-/
def check_6f95209abc2d_5 : Rule := ⟨.allocated, "县级以上人民政府的计划、科技、财政、公安、国土资源、建设、水利、农业、税务、环保、工商等部门", "做好有关资源综合利用管理工作"⟩
theorem rule_6f95209abc2d_5 (x : Record) :
    assess check_6f95209abc2d_5 x = .missing ↔
      x.inScope check_6f95209abc2d_5.office check_6f95209abc2d_5.matter = .yes ∧
      allocation check_6f95209abc2d_5 x = .yes ∧ x.performed check_6f95209abc2d_5.office check_6f95209abc2d_5.matter = .no :=
  missing_iff _ _
example : tests check_6f95209abc2d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第七条（节选）　县级以上人民政府退役军人工作主管部门负责本行政区域的退役军人保障工作。
直接负责事项
-/
def check_264d51e8f2ad_7 : Rule := ⟨.direct, "县级以上人民政府退役军人工作主管部门", "本行政区域的退役军人保障工作"⟩
theorem rule_264d51e8f2ad_7 (x : Record) :
    assess check_264d51e8f2ad_7 x = .missing ↔
      x.inScope check_264d51e8f2ad_7.office check_264d51e8f2ad_7.matter = .yes ∧
      allocation check_264d51e8f2ad_7 x = .yes ∧ x.performed check_264d51e8f2ad_7.office check_264d51e8f2ad_7.matter = .no :=
  missing_iff _ _
example : tests check_264d51e8f2ad_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第六条（节选）　县级以上人民政府交通运输主管部门负责本行政区域内的道路运输管理工作。
直接负责事项
-/
def check_9086c9792e3b_6 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门", "本行政区域内的道路运输管理工作"⟩
theorem rule_9086c9792e3b_6 (x : Record) :
    assess check_9086c9792e3b_6 x = .missing ↔
      x.inScope check_9086c9792e3b_6.office check_9086c9792e3b_6.matter = .yes ∧
      allocation check_9086c9792e3b_6 x = .yes ∧ x.performed check_9086c9792e3b_6.office check_9086c9792e3b_6.matter = .no :=
  missing_iff _ _
example : tests check_9086c9792e3b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第七条（节选）　接到报告或者举报的单位和部门应当根据各自职责及时作出处理。
职责分工事项
-/
def check_643007594580_7 : Rule := ⟨.allocated, "接到报告或者举报的单位和部门", "及时作出处理"⟩
theorem rule_643007594580_7 (x : Record) :
    assess check_643007594580_7 x = .missing ↔
      x.inScope check_643007594580_7.office check_643007594580_7.matter = .yes ∧
      allocation check_643007594580_7 x = .yes ∧ x.performed check_643007594580_7.office check_643007594580_7.matter = .no :=
  missing_iff _ _
example : tests check_643007594580_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第二十七条（节选）　县级以上人民政府地震工作主管部门负责地震安全性评价工作的监督管理。
直接负责事项
-/
def check_b9015641e74c_27 : Rule := ⟨.direct, "县级以上人民政府地震工作主管部门", "地震安全性评价工作的监督管理"⟩
theorem rule_b9015641e74c_27 (x : Record) :
    assess check_b9015641e74c_27 x = .missing ↔
      x.inScope check_b9015641e74c_27.office check_b9015641e74c_27.matter = .yes ∧
      allocation check_b9015641e74c_27 x = .yes ∧ x.performed check_b9015641e74c_27.office check_b9015641e74c_27.matter = .no :=
  missing_iff _ _
example : tests check_b9015641e74c_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第五条（节选）　省住房城乡建设主管部门负责全省风景名胜区的监督管理工作。
直接负责事项
-/
def check_9e65b85b63f3_5 : Rule := ⟨.direct, "省住房城乡建设主管部门", "全省风景名胜区的监督管理工作"⟩
theorem rule_9e65b85b63f3_5 (x : Record) :
    assess check_9e65b85b63f3_5 x = .missing ↔
      x.inScope check_9e65b85b63f3_5.office check_9e65b85b63f3_5.matter = .yes ∧
      allocation check_9e65b85b63f3_5 x = .yes ∧ x.performed check_9e65b85b63f3_5.office check_9e65b85b63f3_5.matter = .no :=
  missing_iff _ _
example : tests check_9e65b85b63f3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第六条（节选）　县级以上人民政府食品安全监督管理部门负责本行政区域食品生产经营活动的监督管理工作。
直接负责事项
-/
def check_715ec9a2c2e1_6 : Rule := ⟨.direct, "县级以上人民政府食品安全监督管理部门", "本行政区域食品生产经营活动的监督管理工作"⟩
theorem rule_715ec9a2c2e1_6 (x : Record) :
    assess check_715ec9a2c2e1_6 x = .missing ↔
      x.inScope check_715ec9a2c2e1_6.office check_715ec9a2c2e1_6.matter = .yes ∧
      allocation check_715ec9a2c2e1_6 x = .yes ∧ x.performed check_715ec9a2c2e1_6.office check_715ec9a2c2e1_6.matter = .no :=
  missing_iff _ _
example : tests check_715ec9a2c2e1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第四条（节选）　县级以上人民政府自然资源、住房城乡建设、交通运输、水行政、海洋渔业、林业等有关部门在各自的职责范围内，配合黄河河道主管机关做好相关的黄河河道管理工作。
职责分工事项
-/
def check_538932b88f87_4 : Rule := ⟨.allocated, "县级以上人民政府自然资源、住房城乡建设、交通运输、水行政、海洋渔业、林业等有关部门", "配合黄河河道主管机关做好相关的黄河河道管理工作"⟩
theorem rule_538932b88f87_4 (x : Record) :
    assess check_538932b88f87_4 x = .missing ↔
      x.inScope check_538932b88f87_4.office check_538932b88f87_4.matter = .yes ∧
      allocation check_538932b88f87_4 x = .yes ∧ x.performed check_538932b88f87_4.office check_538932b88f87_4.matter = .no :=
  missing_iff _ _
example : tests check_538932b88f87_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第七条（节选）　各级防汛指挥机构的成员单位以及有关部门应当按照各自的职责分工，负责有关的黄河防汛工作。
职责分工事项
-/
def check_cf0311615987_7 : Rule := ⟨.allocated, "各级防汛指挥机构的成员单位以及有关部门", "负责有关的黄河防汛工作"⟩
theorem rule_cf0311615987_7 (x : Record) :
    assess check_cf0311615987_7 x = .missing ↔
      x.inScope check_cf0311615987_7.office check_cf0311615987_7.matter = .yes ∧
      allocation check_cf0311615987_7 x = .yes ∧ x.performed check_cf0311615987_7.office check_cf0311615987_7.matter = .no :=
  missing_iff _ _
example : tests check_cf0311615987_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第五条（节选）　发展改革、教育、公安、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、应急管理等部门按照各自职责，做好齐长城保护的相关工作。
职责分工事项
-/
def check_9b110b0239be_5 : Rule := ⟨.allocated, "发展改革、教育、公安、财政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、应急管理等部门", "做好齐长城保护的相关工作"⟩
theorem rule_9b110b0239be_5 (x : Record) :
    assess check_9b110b0239be_5 x = .missing ↔
      x.inScope check_9b110b0239be_5.office check_9b110b0239be_5.matter = .yes ∧
      allocation check_9b110b0239be_5 x = .yes ∧ x.performed check_9b110b0239be_5.office check_9b110b0239be_5.matter = .no :=
  missing_iff _ _
example : tests check_9b110b0239be_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第五条（节选）　省人民政府其他有关部门按照各自职责，共同做好泰山风景名胜区有关监督管理工作。
职责分工事项
-/
def check_d05e811d8f05_5 : Rule := ⟨.allocated, "省人民政府其他有关部门", "共同做好泰山风景名胜区有关监督管理工作"⟩
theorem rule_d05e811d8f05_5 (x : Record) :
    assess check_d05e811d8f05_5 x = .missing ↔
      x.inScope check_d05e811d8f05_5.office check_d05e811d8f05_5.matter = .yes ∧
      allocation check_d05e811d8f05_5 x = .yes ∧ x.performed check_d05e811d8f05_5.office check_d05e811d8f05_5.matter = .no :=
  missing_iff _ _
example : tests check_d05e811d8f05_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
