import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第五条（节选）　市人民政府住房城乡建设主管部门负责住房租赁管理的综合协调、监督管理、指导督促等工作；
直接负责事项
-/
def check_ced654bb83db_5 : Rule := ⟨.direct, "市人民政府住房城乡建设主管部门", "住房租赁管理的综合协调、监督管理、指导督促等工作"⟩
theorem rule_ced654bb83db_5 (x : Record) :
    assess check_ced654bb83db_5 x = .missing ↔
      x.inScope check_ced654bb83db_5.office check_ced654bb83db_5.matter = .yes ∧
      allocation check_ced654bb83db_5 x = .yes ∧ x.performed check_ced654bb83db_5.office check_ced654bb83db_5.matter = .no :=
  missing_iff _ _
example : tests check_ced654bb83db_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第四条（节选）　县级以上人民政府自然资源和规划主管部门负责本规定的组织实施；
直接负责事项
-/
def check_787828abf0e3_4 : Rule := ⟨.direct, "县级以上人民政府自然资源和规划主管部门", "本规定的组织实施"⟩
theorem rule_787828abf0e3_4 (x : Record) :
    assess check_787828abf0e3_4 x = .missing ↔
      x.inScope check_787828abf0e3_4.office check_787828abf0e3_4.matter = .yes ∧
      allocation check_787828abf0e3_4 x = .yes ∧ x.performed check_787828abf0e3_4.office check_787828abf0e3_4.matter = .no :=
  missing_iff _ _
example : tests check_787828abf0e3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第四条（节选）　县级人民政府负责本行政区域内健康医疗大数据应用发展工作。
直接负责事项
-/
def check_704c7a13bc7c_4 : Rule := ⟨.direct, "县级人民政府", "本行政区域内健康医疗大数据应用发展工作"⟩
theorem rule_704c7a13bc7c_4 (x : Record) :
    assess check_704c7a13bc7c_4 x = .missing ↔
      x.inScope check_704c7a13bc7c_4.office check_704c7a13bc7c_4.matter = .yes ∧
      allocation check_704c7a13bc7c_4 x = .yes ∧ x.performed check_704c7a13bc7c_4.office check_704c7a13bc7c_4.matter = .no :=
  missing_iff _ _
example : tests check_704c7a13bc7c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第二十条（节选）　卫生健康、人力资源社会保障、发展改革等主管部门应当按照各自职责，应用健康医疗大数据对卫生健康机构的医疗服务价格、居民医疗负担控制、医保支付、药品耗材使用等实时监测,对健康医疗服务活动全过程监督。
职责分工事项
-/
def check_704c7a13bc7c_20 : Rule := ⟨.allocated, "卫生健康、人力资源社会保障、发展改革等主管部门", "应用健康医疗大数据对卫生健康机构的医疗服务价格、居民医疗负担控制、医保支付、药品耗材使用等实时监测,对健康医疗服务活动全过程监督"⟩
theorem rule_704c7a13bc7c_20 (x : Record) :
    assess check_704c7a13bc7c_20 x = .missing ↔
      x.inScope check_704c7a13bc7c_20.office check_704c7a13bc7c_20.matter = .yes ∧
      allocation check_704c7a13bc7c_20 x = .yes ∧ x.performed check_704c7a13bc7c_20.office check_704c7a13bc7c_20.matter = .no :=
  missing_iff _ _
example : tests check_704c7a13bc7c_20 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第五条（节选）　自然资源和规划主管部门负责农村村民住宅建设的规划、不动产登记、依照职权办理农用地转用报批等有关工作。
直接负责事项
-/
def check_bb6772669a0f_5 : Rule := ⟨.direct, "自然资源和规划主管部门", "农村村民住宅建设的规划、不动产登记、依照职权办理农用地转用报批等有关工作"⟩
theorem rule_bb6772669a0f_5 (x : Record) :
    assess check_bb6772669a0f_5 x = .missing ↔
      x.inScope check_bb6772669a0f_5.office check_bb6772669a0f_5.matter = .yes ∧
      allocation check_bb6772669a0f_5 x = .yes ∧ x.performed check_bb6772669a0f_5.office check_bb6772669a0f_5.matter = .no :=
  missing_iff _ _
example : tests check_bb6772669a0f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第五条（节选）　市容环境卫生主管部门负责农村生活垃圾分类投放、分类收集、分类运输、分类处理的监督管理。
直接负责事项
-/
def check_5d5472d2cef0_5 : Rule := ⟨.direct, "市容环境卫生主管部门", "农村生活垃圾分类投放、分类收集、分类运输、分类处理的监督管理"⟩
theorem rule_5d5472d2cef0_5 (x : Record) :
    assess check_5d5472d2cef0_5 x = .missing ↔
      x.inScope check_5d5472d2cef0_5.office check_5d5472d2cef0_5.matter = .yes ∧
      allocation check_5d5472d2cef0_5 x = .yes ∧ x.performed check_5d5472d2cef0_5.office check_5d5472d2cef0_5.matter = .no :=
  missing_iff _ _
example : tests check_5d5472d2cef0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d
原文节选
第十一条（节选）　村（居）民委员会负责在自然村寨按规范设置分类收集点、分类收集容器。
直接负责事项
-/
def check_5d5472d2cef0_11 : Rule := ⟨.direct, "村（居）民委员会", "在自然村寨按规范设置分类收集点、分类收集容器"⟩
theorem rule_5d5472d2cef0_11 (x : Record) :
    assess check_5d5472d2cef0_11 x = .missing ↔
      x.inScope check_5d5472d2cef0_11.office check_5d5472d2cef0_11.matter = .yes ∧
      allocation check_5d5472d2cef0_11 x = .yes ∧ x.performed check_5d5472d2cef0_11.office check_5d5472d2cef0_11.matter = .no :=
  missing_iff _ _
example : tests check_5d5472d2cef0_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第五条（节选）　县级卫生健康主管部门负责指导和管理本行政区域内的医疗急救工作。
直接负责事项
-/
def check_6f5108229b78_5 : Rule := ⟨.direct, "县级卫生健康主管部门", "指导和管理本行政区域内的医疗急救工作"⟩
theorem rule_6f5108229b78_5 (x : Record) :
    assess check_6f5108229b78_5 x = .missing ↔
      x.inScope check_6f5108229b78_5.office check_6f5108229b78_5.matter = .yes ∧
      allocation check_6f5108229b78_5 x = .yes ∧ x.performed check_6f5108229b78_5.office check_6f5108229b78_5.matter = .no :=
  missing_iff _ _
example : tests check_6f5108229b78_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第六条（节选）　水务主管部门负责南明河流域河道、水利设施的保护管理和水资源开发利用、节约用水、水资源调度、生态流量管控、水土保持的监督管理等工作。
直接负责事项
-/
def check_2ff558437581_6 : Rule := ⟨.direct, "水务主管部门", "南明河流域河道、水利设施的保护管理和水资源开发利用、节约用水、水资源调度、生态流量管控、水土保持的监督管理等工作"⟩
theorem rule_2ff558437581_6 (x : Record) :
    assess check_2ff558437581_6 x = .missing ↔
      x.inScope check_2ff558437581_6.office check_2ff558437581_6.matter = .yes ∧
      allocation check_2ff558437581_6 x = .yes ∧ x.performed check_2ff558437581_6.office check_2ff558437581_6.matter = .no :=
  missing_iff _ _
example : tests check_2ff558437581_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第六条（节选）　自然资源和规划主管部门负责地下空间开发利用规划、用地监督管理和不动产登记工作。
直接负责事项
-/
def check_6af9e89ced0c_6 : Rule := ⟨.direct, "自然资源和规划主管部门", "地下空间开发利用规划、用地监督管理和不动产登记工作"⟩
theorem rule_6af9e89ced0c_6 (x : Record) :
    assess check_6af9e89ced0c_6 x = .missing ↔
      x.inScope check_6af9e89ced0c_6.office check_6af9e89ced0c_6.matter = .yes ∧
      allocation check_6af9e89ced0c_6 x = .yes ∧ x.performed check_6af9e89ced0c_6.office check_6af9e89ced0c_6.matter = .no :=
  missing_iff _ _
example : tests check_6af9e89ced0c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第五条（节选）　生态环境、卫生健康、水务、自然资源和规划、市场监管、发展改革、住房城乡建设等主管部门应当按照各自职责，协同做好城市供水管理工作。
职责分工事项
-/
def check_22bbf3183a68_5 : Rule := ⟨.allocated, "生态环境、卫生健康、水务、自然资源和规划、市场监管、发展改革、住房城乡建设等主管部门", "协同做好城市供水管理工作"⟩
theorem rule_22bbf3183a68_5 (x : Record) :
    assess check_22bbf3183a68_5 x = .missing ↔
      x.inScope check_22bbf3183a68_5.office check_22bbf3183a68_5.matter = .yes ∧
      allocation check_22bbf3183a68_5 x = .yes ∧ x.performed check_22bbf3183a68_5.office check_22bbf3183a68_5.matter = .no :=
  missing_iff _ _
example : tests check_22bbf3183a68_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第十四条（节选）　住房城乡建设部门负责指导、监督物业服务企业参与养犬管理工作。
直接负责事项
-/
def check_36189ff49cb2_14 : Rule := ⟨.direct, "住房城乡建设部门", "指导、监督物业服务企业参与养犬管理工作"⟩
theorem rule_36189ff49cb2_14 (x : Record) :
    assess check_36189ff49cb2_14 x = .missing ↔
      x.inScope check_36189ff49cb2_14.office check_36189ff49cb2_14.matter = .yes ∧
      allocation check_36189ff49cb2_14 x = .yes ∧ x.performed check_36189ff49cb2_14.office check_36189ff49cb2_14.matter = .no :=
  missing_iff _ _
example : tests check_36189ff49cb2_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第五条（节选）　市级公安机关负责开展大数据安全的等级保护、日常巡查、执法检查、信息通报、应急处置等监督管理工作。
直接负责事项
-/
def check_ff4c707c008f_5 : Rule := ⟨.direct, "市级公安机关", "开展大数据安全的等级保护、日常巡查、执法检查、信息通报、应急处置等监督管理工作"⟩
theorem rule_ff4c707c008f_5 (x : Record) :
    assess check_ff4c707c008f_5 x = .missing ↔
      x.inScope check_ff4c707c008f_5.office check_ff4c707c008f_5.matter = .yes ∧
      allocation check_ff4c707c008f_5 x = .yes ∧ x.performed check_ff4c707c008f_5.office check_ff4c707c008f_5.matter = .no :=
  missing_iff _ _
example : tests check_ff4c707c008f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第八条（节选）　市人民政府市政设施管理部门负责全市市政设施管理工作。
直接负责事项
-/
def check_4af20b95db40_8 : Rule := ⟨.direct, "市人民政府市政设施管理部门", "全市市政设施管理工作"⟩
theorem rule_4af20b95db40_8 (x : Record) :
    assess check_4af20b95db40_8 x = .missing ↔
      x.inScope check_4af20b95db40_8.office check_4af20b95db40_8.matter = .yes ∧
      allocation check_4af20b95db40_8 x = .yes ∧ x.performed check_4af20b95db40_8.office check_4af20b95db40_8.matter = .no :=
  missing_iff _ _
example : tests check_4af20b95db40_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第五条（节选）　发展改革、自然资源和规划、工业和信息化、城市管理、市场监管、教育、卫生健康、农业农村、财政等有关主管部门以及乡（镇）人民政府应当按照各自职责，做好建设工程抗震管理的有关工作。
职责分工事项
-/
def check_d8e6ea65a6e3_5 : Rule := ⟨.allocated, "发展改革、自然资源和规划、工业和信息化、城市管理、市场监管、教育、卫生健康、农业农村、财政等有关主管部门以及乡（镇）人民政府", "做好建设工程抗震管理的有关工作"⟩
theorem rule_d8e6ea65a6e3_5 (x : Record) :
    assess check_d8e6ea65a6e3_5 x = .missing ↔
      x.inScope check_d8e6ea65a6e3_5.office check_d8e6ea65a6e3_5.matter = .yes ∧
      allocation check_d8e6ea65a6e3_5 x = .yes ∧ x.performed check_d8e6ea65a6e3_5.office check_d8e6ea65a6e3_5.matter = .no :=
  missing_iff _ _
example : tests check_d8e6ea65a6e3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第六条（节选）　县级以上人民政府生态文明建设主管部门负责本行政区域生态文明建设工作。
直接负责事项
-/
def check_870b444ca203_6 : Rule := ⟨.direct, "县级以上人民政府生态文明建设主管部门", "本行政区域生态文明建设工作"⟩
theorem rule_870b444ca203_6 (x : Record) :
    assess check_870b444ca203_6 x = .missing ↔
      x.inScope check_870b444ca203_6.office check_870b444ca203_6.matter = .yes ∧
      allocation check_870b444ca203_6 x = .yes ∧ x.performed check_870b444ca203_6.office check_870b444ca203_6.matter = .no :=
  missing_iff _ _
example : tests check_870b444ca203_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第四条（节选）　市人民政府住房城乡建设主管部门负责全市维修资金的监督管理工作；
直接负责事项
-/
def check_cc57744a5e67_4 : Rule := ⟨.direct, "市人民政府住房城乡建设主管部门", "全市维修资金的监督管理工作"⟩
theorem rule_cc57744a5e67_4 (x : Record) :
    assess check_cc57744a5e67_4 x = .missing ↔
      x.inScope check_cc57744a5e67_4.office check_cc57744a5e67_4.matter = .yes ∧
      allocation check_cc57744a5e67_4 x = .yes ∧ x.performed check_cc57744a5e67_4.office check_cc57744a5e67_4.matter = .no :=
  missing_iff _ _
example : tests check_cc57744a5e67_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第四条（节选）　县级以上人民政府卫生健康主管部门负责本行政区域内捐献遗体和角膜工作。
直接负责事项
-/
def check_9ac3a00d9317_4 : Rule := ⟨.direct, "县级以上人民政府卫生健康主管部门", "本行政区域内捐献遗体和角膜工作"⟩
theorem rule_9ac3a00d9317_4 (x : Record) :
    assess check_9ac3a00d9317_4 x = .missing ↔
      x.inScope check_9ac3a00d9317_4.office check_9ac3a00d9317_4.matter = .yes ∧
      allocation check_9ac3a00d9317_4 x = .yes ∧ x.performed check_9ac3a00d9317_4.office check_9ac3a00d9317_4.matter = .no :=
  missing_iff _ _
example : tests check_9ac3a00d9317_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第四条（节选）　财政、建设、审计、监察等有关行政管理部门按照各自职责对政府投资项目进行管理和监督。
职责分工事项
-/
def check_de214a59729b_4 : Rule := ⟨.allocated, "财政、建设、审计、监察等有关行政管理部门", "对政府投资项目进行管理和监督"⟩
theorem rule_de214a59729b_4 (x : Record) :
    assess check_de214a59729b_4 x = .missing ↔
      x.inScope check_de214a59729b_4.office check_de214a59729b_4.matter = .yes ∧
      allocation check_de214a59729b_4 x = .yes ∧ x.performed check_de214a59729b_4.office check_de214a59729b_4.matter = .no :=
  missing_iff _ _
example : tests check_de214a59729b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第四条（节选）　市大数据主管部门负责全市政府数据共享开放的监督管理和指导工作。
直接负责事项
-/
def check_d1a988b059d1_4 : Rule := ⟨.direct, "市大数据主管部门", "全市政府数据共享开放的监督管理和指导工作"⟩
theorem rule_d1a988b059d1_4 (x : Record) :
    assess check_d1a988b059d1_4 x = .missing ↔
      x.inScope check_d1a988b059d1_4.office check_d1a988b059d1_4.matter = .yes ∧
      allocation check_d1a988b059d1_4 x = .yes ∧ x.performed check_d1a988b059d1_4.office check_d1a988b059d1_4.matter = .no :=
  missing_iff _ _
example : tests check_d1a988b059d1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第五条（节选）　发展改革部门负责数字经济领域建设项目的审批、核准、备案。
直接负责事项
-/
def check_db32acbd181b_5 : Rule := ⟨.direct, "发展改革部门", "数字经济领域建设项目的审批、核准、备案"⟩
theorem rule_db32acbd181b_5 (x : Record) :
    assess check_db32acbd181b_5 x = .missing ↔
      x.inScope check_db32acbd181b_5.office check_db32acbd181b_5.matter = .yes ∧
      allocation check_db32acbd181b_5 x = .yes ∧ x.performed check_db32acbd181b_5.office check_db32acbd181b_5.matter = .no :=
  missing_iff _ _
example : tests check_db32acbd181b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第三条（节选）　市人民政府住房城乡建设主管部门负责全市民用建筑节能的监督管理工作。
直接负责事项
-/
def check_83ead596ad44_3 : Rule := ⟨.direct, "市人民政府住房城乡建设主管部门", "全市民用建筑节能的监督管理工作"⟩
theorem rule_83ead596ad44_3 (x : Record) :
    assess check_83ead596ad44_3 x = .missing ↔
      x.inScope check_83ead596ad44_3.office check_83ead596ad44_3.matter = .yes ∧
      allocation check_83ead596ad44_3 x = .yes ∧ x.performed check_83ead596ad44_3.office check_83ead596ad44_3.matter = .no :=
  missing_iff _ _
example : tests check_83ead596ad44_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第四条（节选）　县级以上人民政府水行政主管部门负责本辖区内水库的建设、管理和保护工作。
直接负责事项
-/
def check_b13b2f2ff1ec_4 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "本辖区内水库的建设、管理和保护工作"⟩
theorem rule_b13b2f2ff1ec_4 (x : Record) :
    assess check_b13b2f2ff1ec_4 x = .missing ↔
      x.inScope check_b13b2f2ff1ec_4.office check_b13b2f2ff1ec_4.matter = .yes ∧
      allocation check_b13b2f2ff1ec_4 x = .yes ∧ x.performed check_b13b2f2ff1ec_4.office check_b13b2f2ff1ec_4.matter = .no :=
  missing_iff _ _
example : tests check_b13b2f2ff1ec_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第四条（节选）　各级人民政府负责本辖区范围以及市人民政府规定区域内的消防工作。
直接负责事项
-/
def check_cf892b4be120_4 : Rule := ⟨.direct, "各级人民政府", "本辖区范围以及市人民政府规定区域内的消防工作"⟩
theorem rule_cf892b4be120_4 (x : Record) :
    assess check_cf892b4be120_4 x = .missing ↔
      x.inScope check_cf892b4be120_4.office check_cf892b4be120_4.matter = .yes ∧
      allocation check_cf892b4be120_4 x = .yes ∧ x.performed check_cf892b4be120_4.office check_cf892b4be120_4.matter = .no :=
  missing_iff _ _
example : tests check_cf892b4be120_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第八条（节选）　机关事务管理机构负责同级机关集中办公区域的消防安全工作。
直接负责事项
-/
def check_cf892b4be120_8 : Rule := ⟨.direct, "机关事务管理机构", "同级机关集中办公区域的消防安全工作"⟩
theorem rule_cf892b4be120_8 (x : Record) :
    assess check_cf892b4be120_8 x = .missing ↔
      x.inScope check_cf892b4be120_8.office check_cf892b4be120_8.matter = .yes ∧
      allocation check_cf892b4be120_8 x = .yes ∧ x.performed check_cf892b4be120_8.office check_cf892b4be120_8.matter = .no :=
  missing_iff _ _
example : tests check_cf892b4be120_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第五条（节选）　县级以上人民政府湿地公园主管部门负责本行政区域内湿地公园的监督和管理。
直接负责事项
-/
def check_c73f9a51d1e1_5 : Rule := ⟨.direct, "县级以上人民政府湿地公园主管部门", "本行政区域内湿地公园的监督和管理"⟩
theorem rule_c73f9a51d1e1_5 (x : Record) :
    assess check_c73f9a51d1e1_5 x = .missing ↔
      x.inScope check_c73f9a51d1e1_5.office check_c73f9a51d1e1_5.matter = .yes ∧
      allocation check_c73f9a51d1e1_5 x = .yes ∧ x.performed check_c73f9a51d1e1_5.office check_c73f9a51d1e1_5.matter = .no :=
  missing_iff _ _
example : tests check_c73f9a51d1e1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第四条（节选）　应急主管部门负责烟花爆竹生产、储存、销售的安全监督管理工作。
直接负责事项
-/
def check_a840bd639631_4 : Rule := ⟨.direct, "应急主管部门", "烟花爆竹生产、储存、销售的安全监督管理工作"⟩
theorem rule_a840bd639631_4 (x : Record) :
    assess check_a840bd639631_4 x = .missing ↔
      x.inScope check_a840bd639631_4.office check_a840bd639631_4.matter = .yes ∧
      allocation check_a840bd639631_4 x = .yes ∧ x.performed check_a840bd639631_4.office check_a840bd639631_4.matter = .no :=
  missing_iff _ _
example : tests check_a840bd639631_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第三条（节选）　其他区、县（市）人民政府房地产行政主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_749d199b07f2_3 : Rule := ⟨.direct, "其他区、县（市）人民政府房地产行政主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_749d199b07f2_3 (x : Record) :
    assess check_749d199b07f2_3 x = .missing ↔
      x.inScope check_749d199b07f2_3.office check_749d199b07f2_3.matter = .yes ∧
      allocation check_749d199b07f2_3 x = .yes ∧ x.performed check_749d199b07f2_3.office check_749d199b07f2_3.matter = .no :=
  missing_iff _ _
example : tests check_749d199b07f2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第四条（节选）　县级以上人民政府林业主管部门负责本辖区内环城林带的规划、建设、保护、利用、管理工作。
直接负责事项
-/
def check_3fda07564dcd_4 : Rule := ⟨.direct, "县级以上人民政府林业主管部门", "本辖区内环城林带的规划、建设、保护、利用、管理工作"⟩
theorem rule_3fda07564dcd_4 (x : Record) :
    assess check_3fda07564dcd_4 x = .missing ↔
      x.inScope check_3fda07564dcd_4.office check_3fda07564dcd_4.matter = .yes ∧
      allocation check_3fda07564dcd_4 x = .yes ∧ x.performed check_3fda07564dcd_4.office check_3fda07564dcd_4.matter = .no :=
  missing_iff _ _
example : tests check_3fda07564dcd_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第五条（节选）　市人民政府林业主管部门负责本市行政区域内生态公益林的补偿工作。
直接负责事项
-/
def check_171765caf3f5_5 : Rule := ⟨.direct, "市人民政府林业主管部门", "本市行政区域内生态公益林的补偿工作"⟩
theorem rule_171765caf3f5_5 (x : Record) :
    assess check_171765caf3f5_5 x = .missing ↔
      x.inScope check_171765caf3f5_5.office check_171765caf3f5_5.matter = .yes ∧
      allocation check_171765caf3f5_5 x = .yes ∧ x.performed check_171765caf3f5_5.office check_171765caf3f5_5.matter = .no :=
  missing_iff _ _
example : tests check_171765caf3f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第五条（节选）　区（市、县）人民政府负责本区域内社区的管理。
直接负责事项
-/
def check_9eca3a134421_5 : Rule := ⟨.direct, "区（市、县）人民政府", "本区域内社区的管理"⟩
theorem rule_9eca3a134421_5 (x : Record) :
    assess check_9eca3a134421_5 x = .missing ↔
      x.inScope check_9eca3a134421_5.office check_9eca3a134421_5.matter = .yes ∧
      allocation check_9eca3a134421_5 x = .yes ∧ x.performed check_9eca3a134421_5.office check_9eca3a134421_5.matter = .no :=
  missing_iff _ _
example : tests check_9eca3a134421_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第三条（节选）　县级以上人民政府卫生和计划生育行政主管部门负责组织本规定的实施。
直接负责事项
-/
def check_4eca6855f486_3 : Rule := ⟨.direct, "县级以上人民政府卫生和计划生育行政主管部门", "组织本规定的实施"⟩
theorem rule_4eca6855f486_3 (x : Record) :
    assess check_4eca6855f486_3 x = .missing ↔
      x.inScope check_4eca6855f486_3.office check_4eca6855f486_3.matter = .yes ∧
      allocation check_4eca6855f486_3 x = .yes ∧ x.performed check_4eca6855f486_3.office check_4eca6855f486_3.matter = .no :=
  missing_iff _ _
example : tests check_4eca6855f486_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第五条（节选）　科技主管部门负责科技创新促进活动的统筹协调、服务保障、监督管理等工作。
直接负责事项
-/
def check_8cbb6ac70293_5 : Rule := ⟨.direct, "科技主管部门", "科技创新促进活动的统筹协调、服务保障、监督管理等工作"⟩
theorem rule_8cbb6ac70293_5 (x : Record) :
    assess check_8cbb6ac70293_5 x = .missing ↔
      x.inScope check_8cbb6ac70293_5.office check_8cbb6ac70293_5.matter = .yes ∧
      allocation check_8cbb6ac70293_5 x = .yes ∧ x.performed check_8cbb6ac70293_5.office check_8cbb6ac70293_5.matter = .no :=
  missing_iff _ _
example : tests check_8cbb6ac70293_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第五条（节选）　数据主管部门负责统筹协调、指导、推进、督促算力产业发展工作。
直接负责事项
-/
def check_3df7a14eb5b1_5 : Rule := ⟨.direct, "数据主管部门", "统筹协调、指导、推进、督促算力产业发展工作"⟩
theorem rule_3df7a14eb5b1_5 (x : Record) :
    assess check_3df7a14eb5b1_5 x = .missing ↔
      x.inScope check_3df7a14eb5b1_5.office check_3df7a14eb5b1_5.matter = .yes ∧
      allocation check_3df7a14eb5b1_5 x = .yes ∧ x.performed check_3df7a14eb5b1_5.office check_3df7a14eb5b1_5.matter = .no :=
  missing_iff _ _
example : tests check_3df7a14eb5b1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文节选
第三条（节选）　县级以上人民政府统计机构负责本行政区域内统计工作的指导、协调、监督和管理。
直接负责事项
-/
def check_92c84456dc13_3 : Rule := ⟨.direct, "县级以上人民政府统计机构", "本行政区域内统计工作的指导、协调、监督和管理"⟩
theorem rule_92c84456dc13_3 (x : Record) :
    assess check_92c84456dc13_3 x = .missing ↔
      x.inScope check_92c84456dc13_3.office check_92c84456dc13_3.matter = .yes ∧
      allocation check_92c84456dc13_3 x = .yes ∧ x.performed check_92c84456dc13_3.office check_92c84456dc13_3.matter = .no :=
  missing_iff _ _
example : tests check_92c84456dc13_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第四条（节选）　林业主管部门负责本行政区域内林业绿化的规划、建设、保护及其监督管理工作。
直接负责事项
-/
def check_43158a6b936e_4 : Rule := ⟨.direct, "林业主管部门", "本行政区域内林业绿化的规划、建设、保护及其监督管理工作"⟩
theorem rule_43158a6b936e_4 (x : Record) :
    assess check_43158a6b936e_4 x = .missing ↔
      x.inScope check_43158a6b936e_4.office check_43158a6b936e_4.matter = .yes ∧
      allocation check_43158a6b936e_4 x = .yes ∧ x.performed check_43158a6b936e_4.office check_43158a6b936e_4.matter = .no :=
  missing_iff _ _
example : tests check_43158a6b936e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第四条（节选）　综合行政执法部门负责城市规划区、镇规划区内的违法建设查处工作。
直接负责事项
-/
def check_00a22f5ba829_4 : Rule := ⟨.direct, "综合行政执法部门", "城市规划区、镇规划区内的违法建设查处工作"⟩
theorem rule_00a22f5ba829_4 (x : Record) :
    assess check_00a22f5ba829_4 x = .missing ↔
      x.inScope check_00a22f5ba829_4.office check_00a22f5ba829_4.matter = .yes ∧
      allocation check_00a22f5ba829_4 x = .yes ∧ x.performed check_00a22f5ba829_4.office check_00a22f5ba829_4.matter = .no :=
  missing_iff _ _
example : tests check_00a22f5ba829_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第五条（节选）　市人民政府公安交通主管部门负责全市道路交通安全管理工作。
直接负责事项
-/
def check_ff29260a9f8b_5 : Rule := ⟨.direct, "市人民政府公安交通主管部门", "全市道路交通安全管理工作"⟩
theorem rule_ff29260a9f8b_5 (x : Record) :
    assess check_ff29260a9f8b_5 x = .missing ↔
      x.inScope check_ff29260a9f8b_5.office check_ff29260a9f8b_5.matter = .yes ∧
      allocation check_ff29260a9f8b_5 x = .yes ∧ x.performed check_ff29260a9f8b_5.office check_ff29260a9f8b_5.matter = .no :=
  missing_iff _ _
example : tests check_ff29260a9f8b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第五条（节选）　水务主管部门负责阿哈水库流域河道、水利设施的保护管理和水资源开发利用、水资源调度、生态流量管控、水土保持的监督管理等工作。
直接负责事项
-/
def check_97601d8be6a2_5 : Rule := ⟨.direct, "水务主管部门", "阿哈水库流域河道、水利设施的保护管理和水资源开发利用、水资源调度、生态流量管控、水土保持的监督管理等工作"⟩
theorem rule_97601d8be6a2_5 (x : Record) :
    assess check_97601d8be6a2_5 x = .missing ↔
      x.inScope check_97601d8be6a2_5.office check_97601d8be6a2_5.matter = .yes ∧
      allocation check_97601d8be6a2_5 x = .yes ∧ x.performed check_97601d8be6a2_5.office check_97601d8be6a2_5.matter = .no :=
  missing_iff _ _
example : tests check_97601d8be6a2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
