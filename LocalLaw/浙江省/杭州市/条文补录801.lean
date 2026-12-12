import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第六条（节选）　发展和改革、网信、经济和信息化、公安、国家安全、市场监督管理、国有资产监督管理、财政、审计等部门按照各自职责，协同推进城市大脑赋能城市治理工作。
职责分工事项
-/
def check_83e7f351f0e9_6 : Rule := ⟨.allocated, "发展和改革、网信、经济和信息化、公安、国家安全、市场监督管理、国有资产监督管理、财政、审计等部门", "协同推进城市大脑赋能城市治理工作"⟩
theorem rule_83e7f351f0e9_6 (x : Record) :
    assess check_83e7f351f0e9_6 x = .missing ↔
      x.inScope check_83e7f351f0e9_6.office check_83e7f351f0e9_6.matter = .yes ∧
      allocation check_83e7f351f0e9_6 x = .yes ∧ x.performed check_83e7f351f0e9_6.office check_83e7f351f0e9_6.matter = .no :=
  missing_iff _ _
example : tests check_83e7f351f0e9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第四条（节选）　市人民政府管理专利工作的部门负责全市范围内的专利管理工作。
直接负责事项
-/
def check_515045575a24_4 : Rule := ⟨.direct, "市人民政府管理专利工作的部门", "全市范围内的专利管理工作"⟩
theorem rule_515045575a24_4 (x : Record) :
    assess check_515045575a24_4 x = .missing ↔
      x.inScope check_515045575a24_4.office check_515045575a24_4.matter = .yes ∧
      allocation check_515045575a24_4 x = .yes ∧ x.performed check_515045575a24_4.office check_515045575a24_4.matter = .no :=
  missing_iff _ _
example : tests check_515045575a24_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第五条（节选）　市城乡建设主管部门负责全市乡村建设的综合监督管理、指导、协调等工作。
直接负责事项
-/
def check_b5495c42a799_5 : Rule := ⟨.direct, "市城乡建设主管部门", "全市乡村建设的综合监督管理、指导、协调等工作"⟩
theorem rule_b5495c42a799_5 (x : Record) :
    assess check_b5495c42a799_5 x = .missing ↔
      x.inScope check_b5495c42a799_5.office check_b5495c42a799_5.matter = .yes ∧
      allocation check_b5495c42a799_5 x = .yes ∧ x.performed check_b5495c42a799_5.office check_b5495c42a799_5.matter = .no :=
  missing_iff _ _
example : tests check_b5495c42a799_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市交通建设工程监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944a92fb2f7886
原文节选
第三条（节选）　发展和改革、建设、财政、国土资源、城乡规划、水利、审计、环保、质监、安全监管等部门按照各自职责，依法做好交通建设工程监督管理的相关工作。
职责分工事项
-/
def check_80fadcb6927e_3 : Rule := ⟨.allocated, "发展和改革、建设、财政、国土资源、城乡规划、水利、审计、环保、质监、安全监管等部门", "依法做好交通建设工程监督管理的相关工作"⟩
theorem rule_80fadcb6927e_3 (x : Record) :
    assess check_80fadcb6927e_3 x = .missing ↔
      x.inScope check_80fadcb6927e_3.office check_80fadcb6927e_3.matter = .yes ∧
      allocation check_80fadcb6927e_3 x = .yes ∧ x.performed check_80fadcb6927e_3.office check_80fadcb6927e_3.matter = .no :=
  missing_iff _ _
example : tests check_80fadcb6927e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文节选
第六条（节选）　市发展和改革主管部门负责编制并推动实施具身智能机器人相关产业发展规划。
直接负责事项
-/
def check_abe2750c26eb_6 : Rule := ⟨.direct, "市发展和改革主管部门", "编制并推动实施具身智能机器人相关产业发展规划"⟩
theorem rule_abe2750c26eb_6 (x : Record) :
    assess check_abe2750c26eb_6 x = .missing ↔
      x.inScope check_abe2750c26eb_6.office check_abe2750c26eb_6.matter = .yes ∧
      allocation check_abe2750c26eb_6 x = .yes ∧ x.performed check_abe2750c26eb_6.office check_abe2750c26eb_6.matter = .no :=
  missing_iff _ _
example : tests check_abe2750c26eb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第五条（节选）　其他有关部门按照各自职责做好健康促进工作。
职责分工事项
-/
def check_f7979d994ea1_5 : Rule := ⟨.allocated, "其他有关部门", "做好健康促进工作"⟩
theorem rule_f7979d994ea1_5 (x : Record) :
    assess check_f7979d994ea1_5 x = .missing ↔
      x.inScope check_f7979d994ea1_5.office check_f7979d994ea1_5.matter = .yes ∧
      allocation check_f7979d994ea1_5 x = .yes ∧ x.performed check_f7979d994ea1_5.office check_f7979d994ea1_5.matter = .no :=
  missing_iff _ _
example : tests check_f7979d994ea1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第四条（节选）　机构编制、财政、人力资源和社会保障、退役军人事务等部门在各自职责范围内做好警务辅助人员管理和保障等相关工作。
职责分工事项
-/
def check_b9024af08017_4 : Rule := ⟨.allocated, "机构编制、财政、人力资源和社会保障、退役军人事务等部门", "做好警务辅助人员管理和保障等相关工作"⟩
theorem rule_b9024af08017_4 (x : Record) :
    assess check_b9024af08017_4 x = .missing ↔
      x.inScope check_b9024af08017_4.office check_b9024af08017_4.matter = .yes ∧
      allocation check_b9024af08017_4 x = .yes ∧ x.performed check_b9024af08017_4.office check_b9024af08017_4.matter = .no :=
  missing_iff _ _
example : tests check_b9024af08017_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第五条（节选）　区、县（市）交通运输主管部门负责本行政区域内农村公路规划、建设、养护、运营和管理等工作。
直接负责事项
-/
def check_70255d153d62_5 : Rule := ⟨.direct, "区、县（市）交通运输主管部门", "本行政区域内农村公路规划、建设、养护、运营和管理等工作"⟩
theorem rule_70255d153d62_5 (x : Record) :
    assess check_70255d153d62_5 x = .missing ↔
      x.inScope check_70255d153d62_5.office check_70255d153d62_5.matter = .yes ∧
      allocation check_70255d153d62_5 x = .yes ∧ x.performed check_70255d153d62_5.office check_70255d153d62_5.matter = .no :=
  missing_iff _ _
example : tests check_70255d153d62_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第二十三条（节选）　市交通运输主管部门负责公路基础数据库中本市农村公路数据的审核工作。
直接负责事项
-/
def check_70255d153d62_23 : Rule := ⟨.direct, "市交通运输主管部门", "公路基础数据库中本市农村公路数据的审核工作"⟩
theorem rule_70255d153d62_23 (x : Record) :
    assess check_70255d153d62_23 x = .missing ↔
      x.inScope check_70255d153d62_23.office check_70255d153d62_23.matter = .yes ∧
      allocation check_70255d153d62_23 x = .yes ∧ x.performed check_70255d153d62_23.office check_70255d153d62_23.matter = .no :=
  missing_iff _ _
example : tests check_70255d153d62_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文节选
第四条（节选）　市和区、县（市）农业农村主管部门负责对农村集体经济组织财务管理工作实施业务指导、服务和监督。
直接负责事项
-/
def check_e52333f8db5c_4 : Rule := ⟨.direct, "市和区、县（市）农业农村主管部门", "对农村集体经济组织财务管理工作实施业务指导、服务和监督"⟩
theorem rule_e52333f8db5c_4 (x : Record) :
    assess check_e52333f8db5c_4 x = .missing ↔
      x.inScope check_e52333f8db5c_4.office check_e52333f8db5c_4.matter = .yes ∧
      allocation check_e52333f8db5c_4 x = .yes ∧ x.performed check_e52333f8db5c_4.office check_e52333f8db5c_4.matter = .no :=
  missing_iff _ _
example : tests check_e52333f8db5c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第三条（节选）　市人民政府负责跨区、县（市）行政区域以及市人民政府确定的其他建设活动涉及的房屋征收与补偿工作。
直接负责事项
-/
def check_054605e2efb7_3 : Rule := ⟨.direct, "市人民政府", "跨区、县（市）行政区域以及市人民政府确定的其他建设活动涉及的房屋征收与补偿工作"⟩
theorem rule_054605e2efb7_3 (x : Record) :
    assess check_054605e2efb7_3 x = .missing ↔
      x.inScope check_054605e2efb7_3.office check_054605e2efb7_3.matter = .yes ∧
      allocation check_054605e2efb7_3 x = .yes ∧ x.performed check_054605e2efb7_3.office check_054605e2efb7_3.matter = .no :=
  missing_iff _ _
example : tests check_054605e2efb7_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第三条（节选）　市土地行政主管部门负责全市的土地管理和监督工作。
直接负责事项
-/
def check_05bb26118c4f_3 : Rule := ⟨.direct, "市土地行政主管部门", "全市的土地管理和监督工作"⟩
theorem rule_05bb26118c4f_3 (x : Record) :
    assess check_05bb26118c4f_3 x = .missing ↔
      x.inScope check_05bb26118c4f_3.office check_05bb26118c4f_3.matter = .yes ∧
      allocation check_05bb26118c4f_3 x = .yes ∧ x.performed check_05bb26118c4f_3.office check_05bb26118c4f_3.matter = .no :=
  missing_iff _ _
example : tests check_05bb26118c4f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第五条（节选）　市、县（市）规划行政主管部门负责做好城市建设用地近期规划区域内的详细规划。
直接负责事项
-/
def check_05bb26118c4f_5 : Rule := ⟨.direct, "市、县（市）规划行政主管部门", "做好城市建设用地近期规划区域内的详细规划"⟩
theorem rule_05bb26118c4f_5 (x : Record) :
    assess check_05bb26118c4f_5 x = .missing ↔
      x.inScope check_05bb26118c4f_5.office check_05bb26118c4f_5.matter = .yes ∧
      allocation check_05bb26118c4f_5 x = .yes ∧ x.performed check_05bb26118c4f_5.office check_05bb26118c4f_5.matter = .no :=
  missing_iff _ _
example : tests check_05bb26118c4f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第四条（节选）　区、县（市）人民政府民政部门负责本辖区内的地名管理工作。
直接负责事项
-/
def check_de0b118bafec_4 : Rule := ⟨.direct, "区、县（市）人民政府民政部门", "本辖区内的地名管理工作"⟩
theorem rule_de0b118bafec_4 (x : Record) :
    assess check_de0b118bafec_4 x = .missing ↔
      x.inScope check_de0b118bafec_4.office check_de0b118bafec_4.matter = .yes ∧
      allocation check_de0b118bafec_4 x = .yes ∧ x.performed check_de0b118bafec_4.office check_de0b118bafec_4.matter = .no :=
  missing_iff _ _
example : tests check_de0b118bafec_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文节选
第七条（节选）　县级以上人民政府城乡规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_6e1d1f706004_7 : Rule := ⟨.direct, "县级以上人民政府城乡规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_6e1d1f706004_7 (x : Record) :
    assess check_6e1d1f706004_7 x = .missing ↔
      x.inScope check_6e1d1f706004_7.office check_6e1d1f706004_7.matter = .yes ∧
      allocation check_6e1d1f706004_7 x = .yes ∧ x.performed check_6e1d1f706004_7.office check_6e1d1f706004_7.matter = .no :=
  missing_iff _ _
example : tests check_6e1d1f706004_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文节选
第四条（节选）　杭州市人民政府城市供水行政主管部门负责全市城市供水管理工作。
直接负责事项
-/
def check_0d59ff57251f_4 : Rule := ⟨.direct, "杭州市人民政府城市供水行政主管部门", "全市城市供水管理工作"⟩
theorem rule_0d59ff57251f_4 (x : Record) :
    assess check_0d59ff57251f_4 x = .missing ↔
      x.inScope check_0d59ff57251f_4.office check_0d59ff57251f_4.matter = .yes ∧
      allocation check_0d59ff57251f_4 x = .yes ∧ x.performed check_0d59ff57251f_4.office check_0d59ff57251f_4.matter = .no :=
  missing_iff _ _
example : tests check_0d59ff57251f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文节选
第五条（节选）　规划和自然资源主管部门负责城市地下管线的规划管理工作。
直接负责事项
-/
def check_1173fc86e5ae_5 : Rule := ⟨.direct, "规划和自然资源主管部门", "城市地下管线的规划管理工作"⟩
theorem rule_1173fc86e5ae_5 (x : Record) :
    assess check_1173fc86e5ae_5 x = .missing ↔
      x.inScope check_1173fc86e5ae_5.office check_1173fc86e5ae_5.matter = .yes ∧
      allocation check_1173fc86e5ae_5 x = .yes ∧ x.performed check_1173fc86e5ae_5.office check_1173fc86e5ae_5.matter = .no :=
  missing_iff _ _
example : tests check_1173fc86e5ae_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文节选
第三条（节选）　市建设主管部门负责全市房地产开发的管理工作；
直接负责事项
-/
def check_77ddcffda703_3 : Rule := ⟨.direct, "市建设主管部门", "全市房地产开发的管理工作"⟩
theorem rule_77ddcffda703_3 (x : Record) :
    assess check_77ddcffda703_3 x = .missing ↔
      x.inScope check_77ddcffda703_3.office check_77ddcffda703_3.matter = .yes ∧
      allocation check_77ddcffda703_3 x = .yes ∧ x.performed check_77ddcffda703_3.office check_77ddcffda703_3.matter = .no :=
  missing_iff _ _
example : tests check_77ddcffda703_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文节选
第三条（节选）　市城市绿化行政主管部门负责本市的城市绿化管理工作。
直接负责事项
-/
def check_1b4dd39acc1e_3 : Rule := ⟨.direct, "市城市绿化行政主管部门", "本市的城市绿化管理工作"⟩
theorem rule_1b4dd39acc1e_3 (x : Record) :
    assess check_1b4dd39acc1e_3 x = .missing ↔
      x.inScope check_1b4dd39acc1e_3.office check_1b4dd39acc1e_3.matter = .yes ∧
      allocation check_1b4dd39acc1e_3 x = .yes ∧ x.performed check_1b4dd39acc1e_3.office check_1b4dd39acc1e_3.matter = .no :=
  missing_iff _ _
example : tests check_1b4dd39acc1e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第七条（节选）　文物主管部门负责大运河遗产的文物保护工作。
直接负责事项
-/
def check_51c721a75d5f_7 : Rule := ⟨.direct, "文物主管部门", "大运河遗产的文物保护工作"⟩
theorem rule_51c721a75d5f_7 (x : Record) :
    assess check_51c721a75d5f_7 x = .missing ↔
      x.inScope check_51c721a75d5f_7.office check_51c721a75d5f_7.matter = .yes ∧
      allocation check_51c721a75d5f_7 x = .yes ∧ x.performed check_51c721a75d5f_7.office check_51c721a75d5f_7.matter = .no :=
  missing_iff _ _
example : tests check_51c721a75d5f_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第四条（节选）　学前教育实行政府负责、分级管理、部门合作的管理体制。
直接负责事项
-/
def check_6414920be96c_4 : Rule := ⟨.direct, "学前教育实行政府", "、分级管理、部门合作的管理体制"⟩
theorem rule_6414920be96c_4 (x : Record) :
    assess check_6414920be96c_4 x = .missing ↔
      x.inScope check_6414920be96c_4.office check_6414920be96c_4.matter = .yes ∧
      allocation check_6414920be96c_4 x = .yes ∧ x.performed check_6414920be96c_4.office check_6414920be96c_4.matter = .no :=
  missing_iff _ _
example : tests check_6414920be96c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文节选
第四十二条（节选）　相关职能部门负责学前教育机构其他工作人员的业务培训。
直接负责事项
-/
def check_6414920be96c_42 : Rule := ⟨.direct, "相关职能部门", "学前教育机构其他工作人员的业务培训"⟩
theorem rule_6414920be96c_42 (x : Record) :
    assess check_6414920be96c_42 x = .missing ↔
      x.inScope check_6414920be96c_42.office check_6414920be96c_42.matter = .yes ∧
      allocation check_6414920be96c_42 x = .yes ∧ x.performed check_6414920be96c_42.office check_6414920be96c_42.matter = .no :=
  missing_iff _ _
example : tests check_6414920be96c_42 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文节选
第七条（节选）　市、区、县（市）人民政府公安、建设、国土资源、交通、质监、农业、水利、劳动保障、城市管理、房管等负有安全生产监督管理职责的部门在各自职责范围内依法对安全生产工作实施专项监督管理。
职责分工事项
-/
def check_818fff0eb814_7 : Rule := ⟨.allocated, "市、区、县（市）人民政府公安、建设、国土资源、交通、质监、农业、水利、劳动保障、城市管理、房管等负有安全生产监督管理职责的部门", "依法对安全生产工作实施专项监督管理"⟩
theorem rule_818fff0eb814_7 (x : Record) :
    assess check_818fff0eb814_7 x = .missing ↔
      x.inScope check_818fff0eb814_7.office check_818fff0eb814_7.matter = .yes ∧
      allocation check_818fff0eb814_7 x = .yes ∧ x.performed check_818fff0eb814_7.office check_818fff0eb814_7.matter = .no :=
  missing_iff _ _
example : tests check_818fff0eb814_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第四条（节选）　各级民政机关负责对《中华人民共和国城市居民委员会组织》和本办法的实施情况进行督促、检查。
直接负责事项
-/
def check_ce621314ae84_4 : Rule := ⟨.direct, "各级民政机关", "对《中华人民共和国城市居民委员会组织》和本办法的实施情况进行督促、检查"⟩
theorem rule_ce621314ae84_4 (x : Record) :
    assess check_ce621314ae84_4 x = .missing ↔
      x.inScope check_ce621314ae84_4.office check_ce621314ae84_4.matter = .yes ∧
      allocation check_ce621314ae84_4 x = .yes ∧ x.performed check_ce621314ae84_4.office check_ce621314ae84_4.matter = .no :=
  missing_iff _ _
example : tests check_ce621314ae84_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文节选
第五条（节选）　市和富阳区文物行政部门负责古城墙保护的业务指导和监督管理工作。
直接负责事项
-/
def check_310a62bb0129_5 : Rule := ⟨.direct, "市和富阳区文物行政部门", "古城墙保护的业务指导和监督管理工作"⟩
theorem rule_310a62bb0129_5 (x : Record) :
    assess check_310a62bb0129_5 x = .missing ↔
      x.inScope check_310a62bb0129_5.office check_310a62bb0129_5.matter = .yes ∧
      allocation check_310a62bb0129_5 x = .yes ∧ x.performed check_310a62bb0129_5.office check_310a62bb0129_5.matter = .no :=
  missing_iff _ _
example : tests check_310a62bb0129_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市居住区配套设施建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd87a2d9d
原文节选
第四条（节选）　各县（市）人民政府建设行政主管部门负责本辖区居住区配套设施建设的管理工作。
直接负责事项
-/
def check_19a52761a995_4 : Rule := ⟨.direct, "各县（市）人民政府建设行政主管部门", "本辖区居住区配套设施建设的管理工作"⟩
theorem rule_19a52761a995_4 (x : Record) :
    assess check_19a52761a995_4 x = .missing ↔
      x.inScope check_19a52761a995_4.office check_19a52761a995_4.matter = .yes ∧
      allocation check_19a52761a995_4 x = .yes ∧ x.performed check_19a52761a995_4.office check_19a52761a995_4.matter = .no :=
  missing_iff _ _
example : tests check_19a52761a995_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第四条（节选）　规划和自然资源、城乡建设、公安、交通运输、水利、市场监督管理、生态环境、绿化、市容环卫等部门按照各自职责做好市政设施管理工作。
职责分工事项
-/
def check_8afb9d0ad596_4 : Rule := ⟨.allocated, "规划和自然资源、城乡建设、公安、交通运输、水利、市场监督管理、生态环境、绿化、市容环卫等部门", "做好市政设施管理工作"⟩
theorem rule_8afb9d0ad596_4 (x : Record) :
    assess check_8afb9d0ad596_4 x = .missing ↔
      x.inScope check_8afb9d0ad596_4.office check_8afb9d0ad596_4.matter = .yes ∧
      allocation check_8afb9d0ad596_4 x = .yes ∧ x.performed check_8afb9d0ad596_4.office check_8afb9d0ad596_4.matter = .no :=
  missing_iff _ _
example : tests check_8afb9d0ad596_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第五条（节选）　交通运输主管部门负责依法对建筑垃圾运输违反道路（水路）运输管理相关规定的行为进行处理。
直接负责事项
-/
def check_e93747391600_5 : Rule := ⟨.direct, "交通运输主管部门", "依法对建筑垃圾运输违反道路（水路）运输管理相关规定的行为进行处理"⟩
theorem rule_e93747391600_5 (x : Record) :
    assess check_e93747391600_5 x = .missing ↔
      x.inScope check_e93747391600_5.office check_e93747391600_5.matter = .yes ∧
      allocation check_e93747391600_5 x = .yes ∧ x.performed check_e93747391600_5.office check_e93747391600_5.matter = .no :=
  missing_iff _ _
example : tests check_e93747391600_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda6142d62
原文节选
第二十七条（节选）　建设、交通、公安、安全生产监督等部门应当按照各自职责，监督建设单位、施工单位和运输单位落实运输安全责任制。
职责分工事项
-/
def check_9068ab1e158f_27 : Rule := ⟨.allocated, "建设、交通、公安、安全生产监督等部门", "监督建设单位、施工单位和运输单位落实运输安全责任制"⟩
theorem rule_9068ab1e158f_27 (x : Record) :
    assess check_9068ab1e158f_27 x = .missing ↔
      x.inScope check_9068ab1e158f_27.office check_9068ab1e158f_27.matter = .yes ∧
      allocation check_9068ab1e158f_27 x = .yes ∧ x.performed check_9068ab1e158f_27.office check_9068ab1e158f_27.matter = .no :=
  missing_iff _ _
example : tests check_9068ab1e158f_27 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第三条（节选）　发展和改革、国土资源、城乡建设、质量技术监督、安全生产监督管理等部门按照各自职责做好相关工作。
职责分工事项
-/
def check_6c3ca6275f7b_3 : Rule := ⟨.allocated, "发展和改革、国土资源、城乡建设、质量技术监督、安全生产监督管理等部门", "做好相关工作"⟩
theorem rule_6c3ca6275f7b_3 (x : Record) :
    assess check_6c3ca6275f7b_3 x = .missing ↔
      x.inScope check_6c3ca6275f7b_3.office check_6c3ca6275f7b_3.matter = .yes ∧
      allocation check_6c3ca6275f7b_3 x = .yes ∧ x.performed check_6c3ca6275f7b_3.office check_6c3ca6275f7b_3.matter = .no :=
  missing_iff _ _
example : tests check_6c3ca6275f7b_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文节选
第三条（节选）　市辖各区国土资源管理部门负责本区内征地房屋补偿管理的实施工作。
直接负责事项
-/
def check_ba0a3112b7a6_3 : Rule := ⟨.direct, "市辖各区国土资源管理部门", "本区内征地房屋补偿管理的实施工作"⟩
theorem rule_ba0a3112b7a6_3 (x : Record) :
    assess check_ba0a3112b7a6_3 x = .missing ↔
      x.inScope check_ba0a3112b7a6_3.office check_ba0a3112b7a6_3.matter = .yes ∧
      allocation check_ba0a3112b7a6_3 x = .yes ∧ x.performed check_ba0a3112b7a6_3.office check_ba0a3112b7a6_3.matter = .no :=
  missing_iff _ _
example : tests check_ba0a3112b7a6_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第四条（节选）　各区市容环卫主管部门负责本辖区内户外广告设施和招牌、指示牌设置的监督管理工作。
直接负责事项
-/
def check_614877fca674_4 : Rule := ⟨.direct, "各区市容环卫主管部门", "本辖区内户外广告设施和招牌、指示牌设置的监督管理工作"⟩
theorem rule_614877fca674_4 (x : Record) :
    assess check_614877fca674_4 x = .missing ↔
      x.inScope check_614877fca674_4.office check_614877fca674_4.matter = .yes ∧
      allocation check_614877fca674_4 x = .yes ∧ x.performed check_614877fca674_4.office check_614877fca674_4.matter = .no :=
  missing_iff _ _
example : tests check_614877fca674_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第五条（节选）　市房产主管部门负责全市房屋使用安全监督管理工作。
直接负责事项
-/
def check_f55caa1537d5_5 : Rule := ⟨.direct, "市房产主管部门", "全市房屋使用安全监督管理工作"⟩
theorem rule_f55caa1537d5_5 (x : Record) :
    assess check_f55caa1537d5_5 x = .missing ↔
      x.inScope check_f55caa1537d5_5.office check_f55caa1537d5_5.matter = .yes ∧
      allocation check_f55caa1537d5_5 x = .yes ∧ x.performed check_f55caa1537d5_5.office check_f55caa1537d5_5.matter = .no :=
  missing_iff _ _
example : tests check_f55caa1537d5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十六条（节选）　市房产主管部门负责监督管理全市住宅房屋装修行为。
直接负责事项
-/
def check_f55caa1537d5_16 : Rule := ⟨.direct, "市房产主管部门", "监督管理全市住宅房屋装修行为"⟩
theorem rule_f55caa1537d5_16 (x : Record) :
    assess check_f55caa1537d5_16 x = .missing ↔
      x.inScope check_f55caa1537d5_16.office check_f55caa1537d5_16.matter = .yes ∧
      allocation check_f55caa1537d5_16 x = .yes ∧ x.performed check_f55caa1537d5_16.office check_f55caa1537d5_16.matter = .no :=
  missing_iff _ _
example : tests check_f55caa1537d5_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第五条（节选）　市和区、县（市）商务主管部门负责推进、协调、督促本行政区域内的数字贸易发展工作。
直接负责事项
-/
def check_eb661f87f076_5 : Rule := ⟨.direct, "市和区、县（市）商务主管部门", "推进、协调、督促本行政区域内的数字贸易发展工作"⟩
theorem rule_eb661f87f076_5 (x : Record) :
    assess check_eb661f87f076_5 x = .missing ↔
      x.inScope check_eb661f87f076_5.office check_eb661f87f076_5.matter = .yes ∧
      allocation check_eb661f87f076_5 x = .yes ∧ x.performed check_eb661f87f076_5.office check_eb661f87f076_5.matter = .no :=
  missing_iff _ _
example : tests check_eb661f87f076_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第二十七条（节选）　市商务、网信等主管部门按照各自职责依法协助做好数据出境安全评估等工作。
职责分工事项
-/
def check_eb661f87f076_27 : Rule := ⟨.allocated, "市商务、网信等主管部门", "依法协助做好数据出境安全评估等工作"⟩
theorem rule_eb661f87f076_27 (x : Record) :
    assess check_eb661f87f076_27 x = .missing ↔
      x.inScope check_eb661f87f076_27.office check_eb661f87f076_27.matter = .yes ∧
      allocation check_eb661f87f076_27 x = .yes ∧ x.performed check_eb661f87f076_27.office check_eb661f87f076_27.matter = .no :=
  missing_iff _ _
example : tests check_eb661f87f076_27 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第五条（节选）　市交通运输、规划和自然资源、城乡建设、城市管理、发展和改革、财政、科技、网信、数据资源管理、市场监督管理等部门按照各自职责，共同做好智能网联车辆道路测试、创新应用监督管理工作。
职责分工事项
-/
def check_c16ee67cd9bd_5 : Rule := ⟨.allocated, "市交通运输、规划和自然资源、城乡建设、城市管理、发展和改革、财政、科技、网信、数据资源管理、市场监督管理等部门", "共同做好智能网联车辆道路测试、创新应用监督管理工作"⟩
theorem rule_c16ee67cd9bd_5 (x : Record) :
    assess check_c16ee67cd9bd_5 x = .missing ↔
      x.inScope check_c16ee67cd9bd_5.office check_c16ee67cd9bd_5.matter = .yes ∧
      allocation check_c16ee67cd9bd_5 x = .yes ∧ x.performed check_c16ee67cd9bd_5.office check_c16ee67cd9bd_5.matter = .no :=
  missing_iff _ _
example : tests check_c16ee67cd9bd_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第三条（节选）　市交通运输主管部门负责组织领导全市机动车驾驶员培训管理工作。
直接负责事项
-/
def check_fd259e612740_3 : Rule := ⟨.direct, "市交通运输主管部门", "组织领导全市机动车驾驶员培训管理工作"⟩
theorem rule_fd259e612740_3 (x : Record) :
    assess check_fd259e612740_3 x = .missing ↔
      x.inScope check_fd259e612740_3.office check_fd259e612740_3.matter = .yes ∧
      allocation check_fd259e612740_3 x = .yes ∧ x.performed check_fd259e612740_3.office check_fd259e612740_3.matter = .no :=
  missing_iff _ _
example : tests check_fd259e612740_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第五条（节选）　市交通运输主管部门负责全市港口、航道等水上交通基础设施和内河通航水域的水路运输活动的监督管理工作。
直接负责事项
-/
def check_c5fc6d525c75_5 : Rule := ⟨.direct, "市交通运输主管部门", "全市港口、航道等水上交通基础设施和内河通航水域的水路运输活动的监督管理工作"⟩
theorem rule_c5fc6d525c75_5 (x : Record) :
    assess check_c5fc6d525c75_5 x = .missing ↔
      x.inScope check_c5fc6d525c75_5.office check_c5fc6d525c75_5.matter = .yes ∧
      allocation check_c5fc6d525c75_5 x = .yes ∧ x.performed check_c5fc6d525c75_5.office check_c5fc6d525c75_5.matter = .no :=
  missing_iff _ _
example : tests check_c5fc6d525c75_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第十三条（节选）　市交通运输主管部门负责编制停靠点布点规划。
直接负责事项
-/
def check_c5fc6d525c75_13 : Rule := ⟨.direct, "市交通运输主管部门", "编制停靠点布点规划"⟩
theorem rule_c5fc6d525c75_13 (x : Record) :
    assess check_c5fc6d525c75_13 x = .missing ↔
      x.inScope check_c5fc6d525c75_13.office check_c5fc6d525c75_13.matter = .yes ∧
      allocation check_c5fc6d525c75_13 x = .yes ∧ x.performed check_c5fc6d525c75_13.office check_c5fc6d525c75_13.matter = .no :=
  missing_iff _ _
example : tests check_c5fc6d525c75_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第六条（节选）　市建设主管部门负责全市城市河道的建设管理。
直接负责事项
-/
def check_71edcb100373_6 : Rule := ⟨.direct, "市建设主管部门", "全市城市河道的建设管理"⟩
theorem rule_71edcb100373_6 (x : Record) :
    assess check_71edcb100373_6 x = .missing ↔
      x.inScope check_71edcb100373_6.office check_71edcb100373_6.matter = .yes ∧
      allocation check_71edcb100373_6 x = .yes ∧ x.performed check_71edcb100373_6.office check_71edcb100373_6.matter = .no :=
  missing_iff _ _
example : tests check_71edcb100373_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第五条（节选）　市、区人民政府流动人口服务管理委员会负责组织、协调、督促、指导本行政区域流动人口服务管理工作。
直接负责事项
-/
def check_d2bfdacd0b66_5 : Rule := ⟨.direct, "市、区人民政府流动人口服务管理委员会", "组织、协调、督促、指导本行政区域流动人口服务管理工作"⟩
theorem rule_d2bfdacd0b66_5 (x : Record) :
    assess check_d2bfdacd0b66_5 x = .missing ↔
      x.inScope check_d2bfdacd0b66_5.office check_d2bfdacd0b66_5.matter = .yes ∧
      allocation check_d2bfdacd0b66_5 x = .yes ∧ x.performed check_d2bfdacd0b66_5.office check_d2bfdacd0b66_5.matter = .no :=
  missing_iff _ _
example : tests check_d2bfdacd0b66_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第六条（节选）　公安机关负责流动人口的居住登记和居住证管理工作。
直接负责事项
-/
def check_d2bfdacd0b66_6 : Rule := ⟨.direct, "公安机关", "流动人口的居住登记和居住证管理工作"⟩
theorem rule_d2bfdacd0b66_6 (x : Record) :
    assess check_d2bfdacd0b66_6 x = .missing ↔
      x.inScope check_d2bfdacd0b66_6.office check_d2bfdacd0b66_6.matter = .yes ∧
      allocation check_d2bfdacd0b66_6 x = .yes ∧ x.performed check_d2bfdacd0b66_6.office check_d2bfdacd0b66_6.matter = .no :=
  missing_iff _ _
example : tests check_d2bfdacd0b66_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第五条（节选）　市和区、县（市）林业主管部门负责本行政区域内湿地资源和湿地开发利用的监督管理、湿地生态修复等工作；
直接负责事项
-/
def check_c2bb5514f5c1_5 : Rule := ⟨.direct, "市和区、县（市）林业主管部门", "本行政区域内湿地资源和湿地开发利用的监督管理、湿地生态修复等工作"⟩
theorem rule_c2bb5514f5c1_5 (x : Record) :
    assess check_c2bb5514f5c1_5 x = .missing ↔
      x.inScope check_c2bb5514f5c1_5.office check_c2bb5514f5c1_5.matter = .yes ∧
      allocation check_c2bb5514f5c1_5 x = .yes ∧ x.performed check_c2bb5514f5c1_5.office check_c2bb5514f5c1_5.matter = .no :=
  missing_iff _ _
example : tests check_c2bb5514f5c1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第二十九条（节选）　市城市管理主管部门负责全市燃气管理工作。
直接负责事项
-/
def check_3538b5e4481e_29 : Rule := ⟨.direct, "市城市管理主管部门", "全市燃气管理工作"⟩
theorem rule_3538b5e4481e_29 (x : Record) :
    assess check_3538b5e4481e_29 x = .missing ↔
      x.inScope check_3538b5e4481e_29.office check_3538b5e4481e_29.matter = .yes ∧
      allocation check_3538b5e4481e_29 x = .yes ∧ x.performed check_3538b5e4481e_29.office check_3538b5e4481e_29.matter = .no :=
  missing_iff _ _
example : tests check_3538b5e4481e_29 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三十三条（节选）　消防救援机构负责依法监督燃气经营场站、使用燃气的经营性场所及燃气储存场所等落实消防安全职责。
直接负责事项
-/
def check_3538b5e4481e_33 : Rule := ⟨.direct, "消防救援机构", "依法监督燃气经营场站、使用燃气的经营性场所及燃气储存场所等落实消防安全职责"⟩
theorem rule_3538b5e4481e_33 (x : Record) :
    assess check_3538b5e4481e_33 x = .missing ↔
      x.inScope check_3538b5e4481e_33.office check_3538b5e4481e_33.matter = .yes ∧
      allocation check_3538b5e4481e_33 x = .yes ∧ x.performed check_3538b5e4481e_33.office check_3538b5e4481e_33.matter = .no :=
  missing_iff _ _
example : tests check_3538b5e4481e_33 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三十七条（节选）　城乡建设主管部门负责牵头组织实施燃气设施建设；
直接负责事项
-/
def check_3538b5e4481e_37 : Rule := ⟨.direct, "城乡建设主管部门", "牵头组织实施燃气设施建设"⟩
theorem rule_3538b5e4481e_37 (x : Record) :
    assess check_3538b5e4481e_37 x = .missing ↔
      x.inScope check_3538b5e4481e_37.office check_3538b5e4481e_37.matter = .yes ∧
      allocation check_3538b5e4481e_37 x = .yes ∧ x.performed check_3538b5e4481e_37.office check_3538b5e4481e_37.matter = .no :=
  missing_iff _ _
example : tests check_3538b5e4481e_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四条（节选）　审判机关、检察机关按照各自职责，依法做好生态文明之都建设相关审判、检察工作。
职责分工事项
-/
def check_f0b4232fc984_4 : Rule := ⟨.allocated, "审判机关、检察机关", "依法做好生态文明之都建设相关审判、检察工作"⟩
theorem rule_f0b4232fc984_4 (x : Record) :
    assess check_f0b4232fc984_4 x = .missing ↔
      x.inScope check_f0b4232fc984_4.office check_f0b4232fc984_4.matter = .yes ∧
      allocation check_f0b4232fc984_4 x = .yes ∧ x.performed check_f0b4232fc984_4.office check_f0b4232fc984_4.matter = .no :=
  missing_iff _ _
example : tests check_f0b4232fc984_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五条（节选）　区、县（市）人民政府负责组织、协调、实施本行政区域内的生态文明建设工作。
直接负责事项
-/
def check_f0b4232fc984_5 : Rule := ⟨.direct, "区、县（市）人民政府", "组织、协调、实施本行政区域内的生态文明建设工作"⟩
theorem rule_f0b4232fc984_5 (x : Record) :
    assess check_f0b4232fc984_5 x = .missing ↔
      x.inScope check_f0b4232fc984_5.office check_f0b4232fc984_5.matter = .yes ∧
      allocation check_f0b4232fc984_5 x = .yes ∧ x.performed check_f0b4232fc984_5.office check_f0b4232fc984_5.matter = .no :=
  missing_iff _ _
example : tests check_f0b4232fc984_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第四条（节选）　市市场监督管理部门负责全市电梯安全监督管理工作；
直接负责事项
-/
def check_def53be66664_4 : Rule := ⟨.direct, "市市场监督管理部门", "全市电梯安全监督管理工作"⟩
theorem rule_def53be66664_4 (x : Record) :
    assess check_def53be66664_4 x = .missing ↔
      x.inScope check_def53be66664_4.office check_def53be66664_4.matter = .yes ∧
      allocation check_def53be66664_4 x = .yes ∧ x.performed check_def53be66664_4.office check_def53be66664_4.matter = .no :=
  missing_iff _ _
example : tests check_def53be66664_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第五条（节选）　农业农村、林业、园林等部门按照各自职责依法承担植物新品种保护和促进的具体工作。
职责分工事项
-/
def check_4b9eec68d12d_5 : Rule := ⟨.allocated, "农业农村、林业、园林等部门", "依法承担植物新品种保护和促进的具体工作"⟩
theorem rule_4b9eec68d12d_5 (x : Record) :
    assess check_4b9eec68d12d_5 x = .missing ↔
      x.inScope check_4b9eec68d12d_5.office check_4b9eec68d12d_5.matter = .yes ∧
      allocation check_4b9eec68d12d_5 x = .yes ∧ x.performed check_4b9eec68d12d_5.office check_4b9eec68d12d_5.matter = .no :=
  missing_iff _ _
example : tests check_4b9eec68d12d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第八条（节选）　市和区、县（市）科学技术行政部门负责本行政区域内科普工作的统筹协调、督促检查和统计调查。
直接负责事项
-/
def check_beb278225c00_8 : Rule := ⟨.direct, "市和区、县（市）科学技术行政部门", "本行政区域内科普工作的统筹协调、督促检查和统计调查"⟩
theorem rule_beb278225c00_8 (x : Record) :
    assess check_beb278225c00_8 x = .missing ↔
      x.inScope check_beb278225c00_8.office check_beb278225c00_8.matter = .yes ∧
      allocation check_beb278225c00_8 x = .yes ∧ x.performed check_beb278225c00_8.office check_beb278225c00_8.matter = .no :=
  missing_iff _ _
example : tests check_beb278225c00_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第十五条（节选）　卫生计生、环保、国土资源、安全生产监督、体育、气象、地震、质监、市场监管、商务、旅游等部门应当按照各自职责，开展相应主题的科普活动。
职责分工事项
-/
def check_beb278225c00_15 : Rule := ⟨.allocated, "卫生计生、环保、国土资源、安全生产监督、体育、气象、地震、质监、市场监管、商务、旅游等部门", "开展相应主题的科普活动"⟩
theorem rule_beb278225c00_15 (x : Record) :
    assess check_beb278225c00_15 x = .missing ↔
      x.inScope check_beb278225c00_15.office check_beb278225c00_15.matter = .yes ∧
      allocation check_beb278225c00_15 x = .yes ∧ x.performed check_beb278225c00_15.office check_beb278225c00_15.matter = .no :=
  missing_iff _ _
example : tests check_beb278225c00_15 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第三十二条（节选）　区、县（市）人民政府负责本辖区科学技术进步工作目标责任制的实施、检查和考核工作。
直接负责事项
-/
def check_36a13ff6c870_32 : Rule := ⟨.direct, "区、县（市）人民政府", "本辖区科学技术进步工作目标责任制的实施、检查和考核工作"⟩
theorem rule_36a13ff6c870_32 (x : Record) :
    assess check_36a13ff6c870_32 x = .missing ↔
      x.inScope check_36a13ff6c870_32.office check_36a13ff6c870_32.matter = .yes ∧
      allocation check_36a13ff6c870_32 x = .yes ∧ x.performed check_36a13ff6c870_32.office check_36a13ff6c870_32.matter = .no :=
  missing_iff _ _
example : tests check_36a13ff6c870_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第七条（节选）　市水行政主管部门负责千岛湖配水工程建设与工程设施运行的监督管理工作。
直接负责事项
-/
def check_85b8c9d86de7_7 : Rule := ⟨.direct, "市水行政主管部门", "千岛湖配水工程建设与工程设施运行的监督管理工作"⟩
theorem rule_85b8c9d86de7_7 (x : Record) :
    assess check_85b8c9d86de7_7 x = .missing ↔
      x.inScope check_85b8c9d86de7_7.office check_85b8c9d86de7_7.matter = .yes ∧
      allocation check_85b8c9d86de7_7 x = .yes ∧ x.performed check_85b8c9d86de7_7.office check_85b8c9d86de7_7.matter = .no :=
  missing_iff _ _
example : tests check_85b8c9d86de7_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第三十一条（节选）　市卫生健康主管部门负责对闲林水库至市区的供水分支管线水质进行监测。
直接负责事项
-/
def check_85b8c9d86de7_31 : Rule := ⟨.direct, "市卫生健康主管部门", "对闲林水库至市区的供水分支管线水质进行监测"⟩
theorem rule_85b8c9d86de7_31 (x : Record) :
    assess check_85b8c9d86de7_31 x = .missing ↔
      x.inScope check_85b8c9d86de7_31.office check_85b8c9d86de7_31.matter = .yes ∧
      allocation check_85b8c9d86de7_31 x = .yes ∧ x.performed check_85b8c9d86de7_31.office check_85b8c9d86de7_31.matter = .no :=
  missing_iff _ _
example : tests check_85b8c9d86de7_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第六条（节选）　市文物行政部门负责监督和指导良渚古城遗址的保护、管理和监测工作。
直接负责事项
-/
def check_89cebb83f849_6 : Rule := ⟨.direct, "市文物行政部门", "监督和指导良渚古城遗址的保护、管理和监测工作"⟩
theorem rule_89cebb83f849_6 (x : Record) :
    assess check_89cebb83f849_6 x = .missing ↔
      x.inScope check_89cebb83f849_6.office check_89cebb83f849_6.matter = .yes ∧
      allocation check_89cebb83f849_6 x = .yes ∧ x.performed check_89cebb83f849_6.office check_89cebb83f849_6.matter = .no :=
  missing_iff _ _
example : tests check_89cebb83f849_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文节选
第三条（节选）　西湖上游的当地人民政府负责对西湖上游水域及其沿岸的保护和管理。
直接负责事项
-/
def check_e397102dc86f_3 : Rule := ⟨.direct, "西湖上游的当地人民政府", "对西湖上游水域及其沿岸的保护和管理"⟩
theorem rule_e397102dc86f_3 (x : Record) :
    assess check_e397102dc86f_3 x = .missing ↔
      x.inScope check_e397102dc86f_3.office check_e397102dc86f_3.matter = .yes ∧
      allocation check_e397102dc86f_3 x = .yes ∧ x.performed check_e397102dc86f_3.office check_e397102dc86f_3.matter = .no :=
  missing_iff _ _
example : tests check_e397102dc86f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第六条（节选）　市农业农村主管部门负责本市西湖龙井茶保护和管理工作；
直接负责事项
-/
def check_102a912afffd_6 : Rule := ⟨.direct, "市农业农村主管部门", "本市西湖龙井茶保护和管理工作"⟩
theorem rule_102a912afffd_6 (x : Record) :
    assess check_102a912afffd_6 x = .missing ↔
      x.inScope check_102a912afffd_6.office check_102a912afffd_6.matter = .yes ∧
      allocation check_102a912afffd_6 x = .yes ∧ x.performed check_102a912afffd_6.office check_102a912afffd_6.matter = .no :=
  missing_iff _ _
example : tests check_102a912afffd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文节选
第十一条（节选）　各级文化广电旅游主管部门负责西湖龙井茶相关非物质文化遗产本级代表性项目、代表性传承人的推荐及认定工作。
直接负责事项
-/
def check_102a912afffd_11 : Rule := ⟨.direct, "各级文化广电旅游主管部门", "西湖龙井茶相关非物质文化遗产本级代表性项目、代表性传承人的推荐及认定工作"⟩
theorem rule_102a912afffd_11 (x : Record) :
    assess check_102a912afffd_11 x = .missing ↔
      x.inScope check_102a912afffd_11.office check_102a912afffd_11.matter = .yes ∧
      allocation check_102a912afffd_11 x = .yes ∧ x.performed check_102a912afffd_11.office check_102a912afffd_11.matter = .no :=
  missing_iff _ _
example : tests check_102a912afffd_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四条（节选）　市和区、县（市）人民政府公安机关交通管理部门以及相当于县一级的公安机关交通管理部门负责本辖区内的道路交通安全管理工作。
直接负责事项
-/
def check_77762c64847f_4 : Rule := ⟨.direct, "市和区、县（市）人民政府公安机关交通管理部门以及相当于县一级的公安机关交通管理部门", "本辖区内的道路交通安全管理工作"⟩
theorem rule_77762c64847f_4 (x : Record) :
    assess check_77762c64847f_4 x = .missing ↔
      x.inScope check_77762c64847f_4.office check_77762c64847f_4.matter = .yes ∧
      allocation check_77762c64847f_4 x = .yes ∧ x.performed check_77762c64847f_4.office check_77762c64847f_4.matter = .no :=
  missing_iff _ _
example : tests check_77762c64847f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第四条（节选）　市人民政府负责钱塘江综合保护与发展工作的统一领导。
直接负责事项
-/
def check_151e28daca59_4 : Rule := ⟨.direct, "市人民政府", "钱塘江综合保护与发展工作的统一领导"⟩
theorem rule_151e28daca59_4 (x : Record) :
    assess check_151e28daca59_4 x = .missing ↔
      x.inScope check_151e28daca59_4.office check_151e28daca59_4.matter = .yes ∧
      allocation check_151e28daca59_4 x = .yes ∧ x.performed check_151e28daca59_4.office check_151e28daca59_4.matter = .no :=
  missing_iff _ _
example : tests check_151e28daca59_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第三十一条（节选）　市钱塘江综合保护与发展部门负责年度考核的具体工作。
直接负责事项
-/
def check_151e28daca59_31 : Rule := ⟨.direct, "市钱塘江综合保护与发展部门", "年度考核的具体工作"⟩
theorem rule_151e28daca59_31 (x : Record) :
    assess check_151e28daca59_31 x = .missing ↔
      x.inScope check_151e28daca59_31.office check_151e28daca59_31.matter = .yes ∧
      allocation check_151e28daca59_31 x = .yes ∧ x.performed check_151e28daca59_31.office check_151e28daca59_31.matter = .no :=
  missing_iff _ _
example : tests check_151e28daca59_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第三条（节选）　市和区、县（市）卫生健康主管部门负责实施本行政区域内院前医疗急救体系建设。
直接负责事项
-/
def check_599f0ad5879f_3 : Rule := ⟨.direct, "市和区、县（市）卫生健康主管部门", "实施本行政区域内院前医疗急救体系建设"⟩
theorem rule_599f0ad5879f_3 (x : Record) :
    assess check_599f0ad5879f_3 x = .missing ↔
      x.inScope check_599f0ad5879f_3.office check_599f0ad5879f_3.matter = .yes ∧
      allocation check_599f0ad5879f_3 x = .yes ∧ x.performed check_599f0ad5879f_3.office check_599f0ad5879f_3.matter = .no :=
  missing_iff _ _
example : tests check_599f0ad5879f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第五条（节选）　卫生健康主管部门负责组织、协调、指导和监督管理院前医疗急救工作。
直接负责事项
-/
def check_599f0ad5879f_5 : Rule := ⟨.direct, "卫生健康主管部门", "组织、协调、指导和监督管理院前医疗急救工作"⟩
theorem rule_599f0ad5879f_5 (x : Record) :
    assess check_599f0ad5879f_5 x = .missing ↔
      x.inScope check_599f0ad5879f_5.office check_599f0ad5879f_5.matter = .yes ∧
      allocation check_599f0ad5879f_5 x = .yes ∧ x.performed check_599f0ad5879f_5.office check_599f0ad5879f_5.matter = .no :=
  missing_iff _ _
example : tests check_599f0ad5879f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第二十六条（节选）　规划和自然资源、城乡建设、卫生健康等行政主管部门应当按照各自职责具体实施相关规划。
职责分工事项
-/
def check_599f0ad5879f_26 : Rule := ⟨.allocated, "规划和自然资源、城乡建设、卫生健康等行政主管部门", "具体实施相关规划"⟩
theorem rule_599f0ad5879f_26 (x : Record) :
    assess check_599f0ad5879f_26 x = .missing ↔
      x.inScope check_599f0ad5879f_26.office check_599f0ad5879f_26.matter = .yes ∧
      allocation check_599f0ad5879f_26 x = .yes ∧ x.performed check_599f0ad5879f_26.office check_599f0ad5879f_26.matter = .no :=
  missing_iff _ _
example : tests check_599f0ad5879f_26 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州市非道路移动机械排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7ddf9243004
原文节选
第五条（节选）　市场监督管理部门负责非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂生产、销售的监督管理。
直接负责事项
-/
def check_3e7d1a287ad5_5 : Rule := ⟨.direct, "市场监督管理部门", "非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂生产、销售的监督管理"⟩
theorem rule_3e7d1a287ad5_5 (x : Record) :
    assess check_3e7d1a287ad5_5 x = .missing ↔
      x.inScope check_3e7d1a287ad5_5.office check_3e7d1a287ad5_5.matter = .yes ∧
      allocation check_3e7d1a287ad5_5 x = .yes ∧ x.performed check_3e7d1a287ad5_5.office check_3e7d1a287ad5_5.matter = .no :=
  missing_iff _ _
example : tests check_3e7d1a287ad5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文节选
第四条（节选）　市商务主管部门负责全市杭州老字号管理工作。
直接负责事项
-/
def check_c161619ed6b6_4 : Rule := ⟨.direct, "市商务主管部门", "全市杭州老字号管理工作"⟩
theorem rule_c161619ed6b6_4 (x : Record) :
    assess check_c161619ed6b6_4 x = .missing ↔
      x.inScope check_c161619ed6b6_4.office check_c161619ed6b6_4.matter = .yes ∧
      allocation check_c161619ed6b6_4 x = .yes ∧ x.performed check_c161619ed6b6_4.office check_c161619ed6b6_4.matter = .no :=
  missing_iff _ _
example : tests check_c161619ed6b6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第四条（节选）　城乡规划、建设、国土资源、财政、旅游、公安、宗教、文物、园林、房管、农业、交通运输、工商、文化、环保、气象等有关主管部门按照各自职责，协同做好西湖文化景观的保护管理工作。
职责分工事项
-/
def check_e0a9b96423fb_4 : Rule := ⟨.allocated, "城乡规划、建设、国土资源、财政、旅游、公安、宗教、文物、园林、房管、农业、交通运输、工商、文化、环保、气象等有关主管部门", "协同做好西湖文化景观的保护管理工作"⟩
theorem rule_e0a9b96423fb_4 (x : Record) :
    assess check_e0a9b96423fb_4 x = .missing ↔
      x.inScope check_e0a9b96423fb_4.office check_e0a9b96423fb_4.matter = .yes ∧
      allocation check_e0a9b96423fb_4 x = .yes ∧ x.performed check_e0a9b96423fb_4.office check_e0a9b96423fb_4.matter = .no :=
  missing_iff _ _
example : tests check_e0a9b96423fb_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第六条（节选）　市人民政府交通、宗教、公安、税务、工商、质量技术监督等有关行政主管部门或其派驻风景区的分支机构、派出机构应当按照各自职责，协同做好风景区的保护和管理工作。
职责分工事项
-/
def check_c7039608f55f_6 : Rule := ⟨.allocated, "市人民政府交通、宗教、公安、税务、工商、质量技术监督等有关行政主管部门或其派驻风景区的分支机构、派出机构", "协同做好风景区的保护和管理工作"⟩
theorem rule_c7039608f55f_6 (x : Record) :
    assess check_c7039608f55f_6 x = .missing ↔
      x.inScope check_c7039608f55f_6.office check_c7039608f55f_6.matter = .yes ∧
      allocation check_c7039608f55f_6 x = .yes ∧ x.performed check_c7039608f55f_6.office check_c7039608f55f_6.matter = .no :=
  missing_iff _ _
example : tests check_c7039608f55f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
