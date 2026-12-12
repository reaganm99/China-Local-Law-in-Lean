import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第六条（节选）　市和旗县区人民政府林业和草原行政主管部门负责义务植树的具体组织实施、协调指导、监督管理工作。
直接负责事项
-/
def check_f22c9cd98c73_6 : Rule := ⟨.direct, "市和旗县区人民政府林业和草原行政主管部门", "义务植树的具体组织实施、协调指导、监督管理工作"⟩
theorem rule_f22c9cd98c73_6 (x : Record) :
    assess check_f22c9cd98c73_6 x = .missing ↔
      x.inScope check_f22c9cd98c73_6.office check_f22c9cd98c73_6.matter = .yes ∧
      allocation check_f22c9cd98c73_6 x = .yes ∧ x.performed check_f22c9cd98c73_6.office check_f22c9cd98c73_6.matter = .no :=
  missing_iff _ _
example : tests check_f22c9cd98c73_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第四条（节选）　市宗教事务部门负责五当召保护的监督管理工作。
直接负责事项
-/
def check_4028106d266e_4 : Rule := ⟨.direct, "市宗教事务部门", "五当召保护的监督管理工作"⟩
theorem rule_4028106d266e_4 (x : Record) :
    assess check_4028106d266e_4 x = .missing ↔
      x.inScope check_4028106d266e_4.office check_4028106d266e_4.matter = .yes ∧
      allocation check_4028106d266e_4 x = .yes ∧ x.performed check_4028106d266e_4.office check_4028106d266e_4.matter = .no :=
  missing_iff _ _
example : tests check_4028106d266e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市人力资源市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e8361848
原文节选
第四条（节选）　市人民政府劳动和社会保障、人事行政主管部门负责本行政区域内人力资源市场的管理和监督工作。
直接负责事项
-/
def check_114b03176ccc_4 : Rule := ⟨.direct, "市人民政府劳动和社会保障、人事行政主管部门", "本行政区域内人力资源市场的管理和监督工作"⟩
theorem rule_114b03176ccc_4 (x : Record) :
    assess check_114b03176ccc_4 x = .missing ↔
      x.inScope check_114b03176ccc_4.office check_114b03176ccc_4.matter = .yes ∧
      allocation check_114b03176ccc_4 x = .yes ∧ x.performed check_114b03176ccc_4.office check_114b03176ccc_4.matter = .no :=
  missing_iff _ _
example : tests check_114b03176ccc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第十条（节选）　市人民政府法制工作机构负责向政府部门征集立法建议项目。
直接负责事项
-/
def check_3cb1c0258161_10 : Rule := ⟨.direct, "市人民政府法制工作机构", "向政府部门征集立法建议项目"⟩
theorem rule_3cb1c0258161_10 (x : Record) :
    assess check_3cb1c0258161_10 x = .missing ↔
      x.inScope check_3cb1c0258161_10.office check_3cb1c0258161_10.matter = .yes ∧
      allocation check_3cb1c0258161_10 x = .yes ∧ x.performed check_3cb1c0258161_10.office check_3cb1c0258161_10.matter = .no :=
  missing_iff _ _
example : tests check_3cb1c0258161_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第五条（节选）　市、旗县区人民政府优化营商环境工作主管部门负责本行政区域内优化营商环境工作的统筹推动、组织协调和监督指导。
直接负责事项
-/
def check_bdab6769688f_5 : Rule := ⟨.direct, "市、旗县区人民政府优化营商环境工作主管部门", "本行政区域内优化营商环境工作的统筹推动、组织协调和监督指导"⟩
theorem rule_bdab6769688f_5 (x : Record) :
    assess check_bdab6769688f_5 x = .missing ↔
      x.inScope check_bdab6769688f_5.office check_bdab6769688f_5.matter = .yes ∧
      allocation check_bdab6769688f_5 x = .yes ∧ x.performed check_bdab6769688f_5.office check_bdab6769688f_5.matter = .no :=
  missing_iff _ _
example : tests check_bdab6769688f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第四条（节选）　市人民政府供热行政主管部门负责本市行政区域内的供热管理工作。
直接负责事项
-/
def check_62d4cfe243e5_4 : Rule := ⟨.direct, "市人民政府供热行政主管部门", "本市行政区域内的供热管理工作"⟩
theorem rule_62d4cfe243e5_4 (x : Record) :
    assess check_62d4cfe243e5_4 x = .missing ↔
      x.inScope check_62d4cfe243e5_4.office check_62d4cfe243e5_4.matter = .yes ∧
      allocation check_62d4cfe243e5_4 x = .yes ∧ x.performed check_62d4cfe243e5_4.office check_62d4cfe243e5_4.matter = .no :=
  missing_iff _ _
example : tests check_62d4cfe243e5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市再生水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
原文节选
第三条（节选）　市、旗县区人民政府水行政主管部门负责再生水用水权的配置、确权和交易监管等工作。
直接负责事项
-/
def check_17accc1d7e15_3 : Rule := ⟨.direct, "市、旗县区人民政府水行政主管部门", "再生水用水权的配置、确权和交易监管等工作"⟩
theorem rule_17accc1d7e15_3 (x : Record) :
    assess check_17accc1d7e15_3 x = .missing ↔
      x.inScope check_17accc1d7e15_3.office check_17accc1d7e15_3.matter = .yes ∧
      allocation check_17accc1d7e15_3 x = .yes ∧ x.performed check_17accc1d7e15_3.office check_17accc1d7e15_3.matter = .no :=
  missing_iff _ _
example : tests check_17accc1d7e15_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第五条（节选）　旗县级以上人民政府劳动保障行政部门负责本行政区域内用人单位工资支付的监督管理工作。
直接负责事项
-/
def check_14d503fd401a_5 : Rule := ⟨.direct, "旗县级以上人民政府劳动保障行政部门", "本行政区域内用人单位工资支付的监督管理工作"⟩
theorem rule_14d503fd401a_5 (x : Record) :
    assess check_14d503fd401a_5 x = .missing ↔
      x.inScope check_14d503fd401a_5.office check_14d503fd401a_5.matter = .yes ∧
      allocation check_14d503fd401a_5 x = .yes ∧ x.performed check_14d503fd401a_5.office check_14d503fd401a_5.matter = .no :=
  missing_iff _ _
example : tests check_14d503fd401a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第六条（节选）　市人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水务、农牧、文化旅游广电等有关部门应当在各自职责范围内负责湿地保护、修复、管理相关工作。
职责分工事项
-/
def check_f60b14a063bb_6 : Rule := ⟨.allocated, "市人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水务、农牧、文化旅游广电等有关部门", "负责湿地保护、修复、管理相关工作"⟩
theorem rule_f60b14a063bb_6 (x : Record) :
    assess check_f60b14a063bb_6 x = .missing ↔
      x.inScope check_f60b14a063bb_6.office check_f60b14a063bb_6.matter = .yes ∧
      allocation check_f60b14a063bb_6 x = .yes ∧ x.performed check_f60b14a063bb_6.office check_f60b14a063bb_6.matter = .no :=
  missing_iff _ _
example : tests check_f60b14a063bb_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第五条（节选）　白云鄂博矿区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府城市公共交通主管部门负责本行政区域内的城市公共汽车客运管理工作。
直接负责事项
-/
def check_843d252c2bb0_5 : Rule := ⟨.direct, "白云鄂博矿区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府城市公共交通主管部门", "本行政区域内的城市公共汽车客运管理工作"⟩
theorem rule_843d252c2bb0_5 (x : Record) :
    assess check_843d252c2bb0_5 x = .missing ↔
      x.inScope check_843d252c2bb0_5.office check_843d252c2bb0_5.matter = .yes ∧
      allocation check_843d252c2bb0_5 x = .yes ∧ x.performed check_843d252c2bb0_5.office check_843d252c2bb0_5.matter = .no :=
  missing_iff _ _
example : tests check_843d252c2bb0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第四条（节选）　市房产行政主管部门负责本市城市房地产开发经营活动的监督管理工作。
直接负责事项
-/
def check_8b7e46a3ca14_4 : Rule := ⟨.direct, "市房产行政主管部门", "本市城市房地产开发经营活动的监督管理工作"⟩
theorem rule_8b7e46a3ca14_4 (x : Record) :
    assess check_8b7e46a3ca14_4 x = .missing ↔
      x.inScope check_8b7e46a3ca14_4.office check_8b7e46a3ca14_4.matter = .yes ∧
      allocation check_8b7e46a3ca14_4 x = .yes ∧ x.performed check_8b7e46a3ca14_4.office check_8b7e46a3ca14_4.matter = .no :=
  missing_iff _ _
example : tests check_8b7e46a3ca14_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第五条（节选）　市、旗县区人民政府城市更新主管部门负责城市更新活动的综合协调、指导和监督管理。
直接负责事项
-/
def check_ece0151f5db6_5 : Rule := ⟨.direct, "市、旗县区人民政府城市更新主管部门", "城市更新活动的综合协调、指导和监督管理"⟩
theorem rule_ece0151f5db6_5 (x : Record) :
    assess check_ece0151f5db6_5 x = .missing ↔
      x.inScope check_ece0151f5db6_5.office check_ece0151f5db6_5.matter = .yes ∧
      allocation check_ece0151f5db6_5 x = .yes ∧ x.performed check_ece0151f5db6_5.office check_ece0151f5db6_5.matter = .no :=
  missing_iff _ _
example : tests check_ece0151f5db6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第六条（节选）　市、区人民政府发展改革、科学技术、财政、自然资源、生态环境、住房和城乡建设、交通运输、水务、文化旅游广电、林业和草原等部门在各自职责范围内，做好城市绿化相关工作。
职责分工事项
-/
def check_fb6ea4ccd338_6 : Rule := ⟨.allocated, "市、区人民政府发展改革、科学技术、财政、自然资源、生态环境、住房和城乡建设、交通运输、水务、文化旅游广电、林业和草原等部门", "做好城市绿化相关工作"⟩
theorem rule_fb6ea4ccd338_6 (x : Record) :
    assess check_fb6ea4ccd338_6 x = .missing ↔
      x.inScope check_fb6ea4ccd338_6.office check_fb6ea4ccd338_6.matter = .yes ∧
      allocation check_fb6ea4ccd338_6 x = .yes ∧ x.performed check_fb6ea4ccd338_6.office check_fb6ea4ccd338_6.matter = .no :=
  missing_iff _ _
example : tests check_fb6ea4ccd338_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市城镇开发边界管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee998e0147ab4
原文节选
第五条（节选）　市和石拐区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府自然资源主管部门负责城镇开发边界的具体管理工作。
直接负责事项
-/
def check_6b6085fcc2d8_5 : Rule := ⟨.direct, "市和石拐区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府自然资源主管部门", "城镇开发边界的具体管理工作"⟩
theorem rule_6b6085fcc2d8_5 (x : Record) :
    assess check_6b6085fcc2d8_5 x = .missing ↔
      x.inScope check_6b6085fcc2d8_5.office check_6b6085fcc2d8_5.matter = .yes ∧
      allocation check_6b6085fcc2d8_5 x = .yes ∧ x.performed check_6b6085fcc2d8_5.office check_6b6085fcc2d8_5.matter = .no :=
  missing_iff _ _
example : tests check_6b6085fcc2d8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第五条（节选）　市人民政府市政设施主管部门负责全市的市政设施管理工作；
直接负责事项
-/
def check_2adbdcce9b70_5 : Rule := ⟨.direct, "市人民政府市政设施主管部门", "全市的市政设施管理工作"⟩
theorem rule_2adbdcce9b70_5 (x : Record) :
    assess check_2adbdcce9b70_5 x = .missing ↔
      x.inScope check_2adbdcce9b70_5.office check_2adbdcce9b70_5.matter = .yes ∧
      allocation check_2adbdcce9b70_5 x = .yes ∧ x.performed check_2adbdcce9b70_5.office check_2adbdcce9b70_5.matter = .no :=
  missing_iff _ _
example : tests check_2adbdcce9b70_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056dae1fc34ea
原文节选
第三条（节选）　市人民政府市容环境卫生主管部门负责本市建筑垃圾监督管理工作。
直接负责事项
-/
def check_93474a5f59a9_3 : Rule := ⟨.direct, "市人民政府市容环境卫生主管部门", "本市建筑垃圾监督管理工作"⟩
theorem rule_93474a5f59a9_3 (x : Record) :
    assess check_93474a5f59a9_3 x = .missing ↔
      x.inScope check_93474a5f59a9_3.office check_93474a5f59a9_3.matter = .yes ∧
      allocation check_93474a5f59a9_3 x = .yes ∧ x.performed check_93474a5f59a9_3.office check_93474a5f59a9_3.matter = .no :=
  missing_iff _ _
example : tests check_93474a5f59a9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第三条（节选）　包头稀土高新技术产业开发区管理机构负责其区域内的志愿服务工作。
直接负责事项
-/
def check_194f17f0e88d_3 : Rule := ⟨.direct, "包头稀土高新技术产业开发区管理机构", "其区域内的志愿服务工作"⟩
theorem rule_194f17f0e88d_3 (x : Record) :
    assess check_194f17f0e88d_3 x = .missing ↔
      x.inScope check_194f17f0e88d_3.office check_194f17f0e88d_3.matter = .yes ∧
      allocation check_194f17f0e88d_3 x = .yes ∧ x.performed check_194f17f0e88d_3.office check_194f17f0e88d_3.matter = .no :=
  missing_iff _ _
example : tests check_194f17f0e88d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第五条（节选）　民政、财政、卫生、人口和计划生育、教育、劳动和社会保障、人事、地税、体育、城乡建设、广播电视、司法行政等有关行政管理部门应当按照各自的职责，共同做好残疾人工作。
职责分工事项
-/
def check_b020486b7c59_5 : Rule := ⟨.allocated, "民政、财政、卫生、人口和计划生育、教育、劳动和社会保障、人事、地税、体育、城乡建设、广播电视、司法行政等有关行政管理部门", "共同做好残疾人工作"⟩
theorem rule_b020486b7c59_5 (x : Record) :
    assess check_b020486b7c59_5 x = .missing ↔
      x.inScope check_b020486b7c59_5.office check_b020486b7c59_5.matter = .yes ∧
      allocation check_b020486b7c59_5 x = .yes ∧ x.performed check_b020486b7c59_5.office check_b020486b7c59_5.matter = .no :=
  missing_iff _ _
example : tests check_b020486b7c59_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第六条（节选）　发展改革、工业和信息化、财政、自然资源、生态环境、住房城乡建设、城市管理、交通运输、农牧、林业草原等部门按照各自职责做好水土保持相关工作。
职责分工事项
-/
def check_c36a0377ffda_6 : Rule := ⟨.allocated, "发展改革、工业和信息化、财政、自然资源、生态环境、住房城乡建设、城市管理、交通运输、农牧、林业草原等部门", "做好水土保持相关工作"⟩
theorem rule_c36a0377ffda_6 (x : Record) :
    assess check_c36a0377ffda_6 x = .missing ↔
      x.inScope check_c36a0377ffda_6.office check_c36a0377ffda_6.matter = .yes ∧
      allocation check_c36a0377ffda_6 x = .yes ∧ x.performed check_c36a0377ffda_6.office check_c36a0377ffda_6.matter = .no :=
  missing_iff _ _
example : tests check_c36a0377ffda_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc1f7676d6
原文节选
第五条（节选）　市和旗县区人民政府水行政主管部门负责本行政区域内水资源统一管理和监督工作。
直接负责事项
-/
def check_58721e56d333_5 : Rule := ⟨.direct, "市和旗县区人民政府水行政主管部门", "本行政区域内水资源统一管理和监督工作"⟩
theorem rule_58721e56d333_5 (x : Record) :
    assess check_58721e56d333_5 x = .missing ↔
      x.inScope check_58721e56d333_5.office check_58721e56d333_5.matter = .yes ∧
      allocation check_58721e56d333_5 x = .yes ∧ x.performed check_58721e56d333_5.office check_58721e56d333_5.matter = .no :=
  missing_iff _ _
example : tests check_58721e56d333_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市治理货物运输超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
原文节选
第五条（节选）　市和旗县区人民政府发展改革、工业和信息化、财政、应急管理、市场监督管理、城市管理等有关部门按照各自职责做好货物运输超限超载治理相关工作。
职责分工事项
-/
def check_9192bddd54e8_5 : Rule := ⟨.allocated, "市和旗县区人民政府发展改革、工业和信息化、财政、应急管理、市场监督管理、城市管理等有关部门", "做好货物运输超限超载治理相关工作"⟩
theorem rule_9192bddd54e8_5 (x : Record) :
    assess check_9192bddd54e8_5 x = .missing ↔
      x.inScope check_9192bddd54e8_5.office check_9192bddd54e8_5.matter = .yes ∧
      allocation check_9192bddd54e8_5 x = .yes ∧ x.performed check_9192bddd54e8_5.office check_9192bddd54e8_5.matter = .no :=
  missing_iff _ _
example : tests check_9192bddd54e8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第十五条（节选）　市林业主管部门负责组织全市湿地资源日常调查和定期普查工作；
直接负责事项
-/
def check_3a11f916d54c_15 : Rule := ⟨.direct, "市林业主管部门", "组织全市湿地资源日常调查和定期普查工作"⟩
theorem rule_3a11f916d54c_15 (x : Record) :
    assess check_3a11f916d54c_15 x = .missing ↔
      x.inScope check_3a11f916d54c_15.office check_3a11f916d54c_15.matter = .yes ∧
      allocation check_3a11f916d54c_15 x = .yes ∧ x.performed check_3a11f916d54c_15.office check_3a11f916d54c_15.matter = .no :=
  missing_iff _ _
example : tests check_3a11f916d54c_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第四条（节选）　市人民政府燃气主管部门负责本市行政区域内的燃气管理工作。
直接负责事项
-/
def check_7ab5320e6888_4 : Rule := ⟨.direct, "市人民政府燃气主管部门", "本市行政区域内的燃气管理工作"⟩
theorem rule_7ab5320e6888_4 (x : Record) :
    assess check_7ab5320e6888_4 x = .missing ↔
      x.inScope check_7ab5320e6888_4.office check_7ab5320e6888_4.matter = .yes ∧
      allocation check_7ab5320e6888_4 x = .yes ∧ x.performed check_7ab5320e6888_4.office check_7ab5320e6888_4.matter = .no :=
  missing_iff _ _
example : tests check_7ab5320e6888_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第四条（节选）　市和旗县区人民政府负责本行政区域内的爱国卫生工作。
直接负责事项
-/
def check_a9f5e7c9cad1_4 : Rule := ⟨.direct, "市和旗县区人民政府", "本行政区域内的爱国卫生工作"⟩
theorem rule_a9f5e7c9cad1_4 (x : Record) :
    assess check_a9f5e7c9cad1_4 x = .missing ↔
      x.inScope check_a9f5e7c9cad1_4.office check_a9f5e7c9cad1_4.matter = .yes ∧
      allocation check_a9f5e7c9cad1_4 x = .yes ∧ x.performed check_a9f5e7c9cad1_4.office check_a9f5e7c9cad1_4.matter = .no :=
  missing_iff _ _
example : tests check_a9f5e7c9cad1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第五条（节选）　市和旗县区人民政府相关部门按照各自职责做好禁牧、休牧相关管理工作。
职责分工事项
-/
def check_c10702ffd8f8_5 : Rule := ⟨.allocated, "市和旗县区人民政府相关部门", "做好禁牧、休牧相关管理工作"⟩
theorem rule_c10702ffd8f8_5 (x : Record) :
    assess check_c10702ffd8f8_5 x = .missing ↔
      x.inScope check_c10702ffd8f8_5.office check_c10702ffd8f8_5.matter = .yes ∧
      allocation check_c10702ffd8f8_5 x = .yes ∧ x.performed check_c10702ffd8f8_5.office check_c10702ffd8f8_5.matter = .no :=
  missing_iff _ _
example : tests check_c10702ffd8f8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第七条（节选）　其他行政部门按照各自的职责范围，负责有关的科普工作。
职责分工事项
-/
def check_db1eac3e8e24_7 : Rule := ⟨.allocated, "其他行政部门", "负责有关的科普工作"⟩
theorem rule_db1eac3e8e24_7 (x : Record) :
    assess check_db1eac3e8e24_7 x = .missing ↔
      x.inScope check_db1eac3e8e24_7.office check_db1eac3e8e24_7.matter = .yes ∧
      allocation check_db1eac3e8e24_7 x = .yes ∧ x.performed check_db1eac3e8e24_7.office check_db1eac3e8e24_7.matter = .no :=
  missing_iff _ _
example : tests check_db1eac3e8e24_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十条（节选）　开发区人事劳动部门负责区内人事劳动的调配、工资总额的审批、岗位培训和上岗证的审核发放等项工作。
直接负责事项
-/
def check_5fef78e1f209_20 : Rule := ⟨.direct, "开发区人事劳动部门", "区内人事劳动的调配、工资总额的审批、岗位培训和上岗证的审核发放等项工作"⟩
theorem rule_5fef78e1f209_20 (x : Record) :
    assess check_5fef78e1f209_20 x = .missing ↔
      x.inScope check_5fef78e1f209_20.office check_5fef78e1f209_20.matter = .yes ∧
      allocation check_5fef78e1f209_20 x = .yes ∧ x.performed check_5fef78e1f209_20.office check_5fef78e1f209_20.matter = .no :=
  missing_iff _ _
example : tests check_5fef78e1f209_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第四条（节选）　城中草原行政主管部门负责城中草原的监督管理工作。
直接负责事项
-/
def check_36e36358ffd1_4 : Rule := ⟨.direct, "城中草原行政主管部门", "城中草原的监督管理工作"⟩
theorem rule_36e36358ffd1_4 (x : Record) :
    assess check_36e36358ffd1_4 x = .missing ↔
      x.inScope check_36e36358ffd1_4.office check_36e36358ffd1_4.matter = .yes ∧
      allocation check_36e36358ffd1_4 x = .yes ∧ x.performed check_36e36358ffd1_4.office check_36e36358ffd1_4.matter = .no :=
  missing_iff _ _
example : tests check_36e36358ffd1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《包头市长城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282edc807245
原文节选
第六条（节选）　市人民政府文物主管部门负责全市长城保护工作的统一管理和监督、指导。
直接负责事项
-/
def check_ba4ec63e8bdc_6 : Rule := ⟨.direct, "市人民政府文物主管部门", "全市长城保护工作的统一管理和监督、指导"⟩
theorem rule_ba4ec63e8bdc_6 (x : Record) :
    assess check_ba4ec63e8bdc_6 x = .missing ↔
      x.inScope check_ba4ec63e8bdc_6.office check_ba4ec63e8bdc_6.matter = .yes ∧
      allocation check_ba4ec63e8bdc_6 x = .yes ∧ x.performed check_ba4ec63e8bdc_6.office check_ba4ec63e8bdc_6.matter = .no :=
  missing_iff _ _
example : tests check_ba4ec63e8bdc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
