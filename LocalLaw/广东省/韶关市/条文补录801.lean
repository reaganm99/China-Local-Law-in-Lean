import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第五条（节选）　市、县（市、区）自然资源主管部门负责将经依法批准的传统村落保护发展规划的空间信息纳入同级国土空间基础信息平台。
直接负责事项
-/
def check_da5f5b2408cd_5 : Rule := ⟨.direct, "市、县（市、区）自然资源主管部门", "将经依法批准的传统村落保护发展规划的空间信息纳入同级国土空间基础信息平台"⟩
theorem rule_da5f5b2408cd_5 (x : Record) :
    assess check_da5f5b2408cd_5 x = .missing ↔
      x.inScope check_da5f5b2408cd_5.office check_da5f5b2408cd_5.matter = .yes ∧
      allocation check_da5f5b2408cd_5 x = .yes ∧ x.performed check_da5f5b2408cd_5.office check_da5f5b2408cd_5.matter = .no :=
  missing_iff _ _
example : tests check_da5f5b2408cd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第四条（节选）　镇、民族乡人民政府负责本行政区域内村庄规划的编制及农村住房建设工程质量、安全生产的监督管理。
直接负责事项
-/
def check_3b9c2e28eaf3_4 : Rule := ⟨.direct, "镇、民族乡人民政府", "本行政区域内村庄规划的编制及农村住房建设工程质量、安全生产的监督管理"⟩
theorem rule_3b9c2e28eaf3_4 (x : Record) :
    assess check_3b9c2e28eaf3_4 x = .missing ↔
      x.inScope check_3b9c2e28eaf3_4.office check_3b9c2e28eaf3_4.matter = .yes ∧
      allocation check_3b9c2e28eaf3_4 x = .yes ∧ x.performed check_3b9c2e28eaf3_4.office check_3b9c2e28eaf3_4.matter = .no :=
  missing_iff _ _
example : tests check_3b9c2e28eaf3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第五条（节选）　市、县（市、区）人民政府自然资源主管部门负责本行政区域内国土空间规划编制和村庄规划的管理工作。
直接负责事项
-/
def check_3b9c2e28eaf3_5 : Rule := ⟨.direct, "市、县（市、区）人民政府自然资源主管部门", "本行政区域内国土空间规划编制和村庄规划的管理工作"⟩
theorem rule_3b9c2e28eaf3_5 (x : Record) :
    assess check_3b9c2e28eaf3_5 x = .missing ↔
      x.inScope check_3b9c2e28eaf3_5.office check_3b9c2e28eaf3_5.matter = .yes ∧
      allocation check_3b9c2e28eaf3_5 x = .yes ∧ x.performed check_3b9c2e28eaf3_5.office check_3b9c2e28eaf3_5.matter = .no :=
  missing_iff _ _
example : tests check_3b9c2e28eaf3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《韶关市农村饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605
原文节选
第五条（节选）　市、县（市、区）人民政府生态环境主管部门负责农村集中式饮用水水源生态环境保护的监督管理工作。
直接负责事项
-/
def check_8221f45b0d5c_5 : Rule := ⟨.direct, "市、县（市、区）人民政府生态环境主管部门", "农村集中式饮用水水源生态环境保护的监督管理工作"⟩
theorem rule_8221f45b0d5c_5 (x : Record) :
    assess check_8221f45b0d5c_5 x = .missing ↔
      x.inScope check_8221f45b0d5c_5.office check_8221f45b0d5c_5.matter = .yes ∧
      allocation check_8221f45b0d5c_5 x = .yes ∧ x.performed check_8221f45b0d5c_5.office check_8221f45b0d5c_5.matter = .no :=
  missing_iff _ _
example : tests check_8221f45b0d5c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第十二条（节选）　市人民代表大会有关的专门委员会和市人民代表大会常务委员会有关工作机构在各自职责范围内组织实施。
职责分工事项
-/
def check_a8ca1805338b_12 : Rule := ⟨.allocated, "市人民代表大会有关的专门委员会和市人民代表大会常务委员会有关工作机构", "组织实施"⟩
theorem rule_a8ca1805338b_12 (x : Record) :
    assess check_a8ca1805338b_12 x = .missing ↔
      x.inScope check_a8ca1805338b_12.office check_a8ca1805338b_12.matter = .yes ∧
      allocation check_a8ca1805338b_12 x = .yes ∧ x.performed check_a8ca1805338b_12.office check_a8ca1805338b_12.matter = .no :=
  missing_iff _ _
example : tests check_a8ca1805338b_12 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第四条（节选）　发展改革、工业和信息化、公安、财政、自然资源、生态环境、交通运输、市场监督管理、林业等行政主管部门在各自职责范围内负责城市绿地的管理工作。
职责分工事项
-/
def check_381d4f5ef043_4 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、财政、自然资源、生态环境、交通运输、市场监督管理、林业等行政主管部门", "负责城市绿地的管理工作"⟩
theorem rule_381d4f5ef043_4 (x : Record) :
    assess check_381d4f5ef043_4 x = .missing ↔
      x.inScope check_381d4f5ef043_4.office check_381d4f5ef043_4.matter = .yes ∧
      allocation check_381d4f5ef043_4 x = .yes ∧ x.performed check_381d4f5ef043_4.office check_381d4f5ef043_4.matter = .no :=
  missing_iff _ _
example : tests check_381d4f5ef043_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第五条（节选）　发展改革、住房和城乡建设、公安、交通运输、水务、自然资源、生态环境、市场监管、农业农村、林业等行政主管部门按照各自职责，协同做好建筑垃圾的监督管理工作。
职责分工事项
-/
def check_48c968b262ab_5 : Rule := ⟨.allocated, "发展改革、住房和城乡建设、公安、交通运输、水务、自然资源、生态环境、市场监管、农业农村、林业等行政主管部门", "协同做好建筑垃圾的监督管理工作"⟩
theorem rule_48c968b262ab_5 (x : Record) :
    assess check_48c968b262ab_5 x = .missing ↔
      x.inScope check_48c968b262ab_5.office check_48c968b262ab_5.matter = .yes ∧
      allocation check_48c968b262ab_5 x = .yes ∧ x.performed check_48c968b262ab_5.office check_48c968b262ab_5.matter = .no :=
  missing_iff _ _
example : tests check_48c968b262ab_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十五条（节选）　环境卫生行政主管部门负责工程建设施工现场建筑垃圾及粉尘排放、道路运输途中渣土清理、消纳场环境卫生、建筑垃圾综合利用效果等日常监督检查。
直接负责事项
-/
def check_48c968b262ab_25 : Rule := ⟨.direct, "环境卫生行政主管部门", "工程建设施工现场建筑垃圾及粉尘排放、道路运输途中渣土清理、消纳场环境卫生、建筑垃圾综合利用效果等日常监督检查"⟩
theorem rule_48c968b262ab_25 (x : Record) :
    assess check_48c968b262ab_25 x = .missing ↔
      x.inScope check_48c968b262ab_25.office check_48c968b262ab_25.matter = .yes ∧
      allocation check_48c968b262ab_25 x = .yes ∧ x.performed check_48c968b262ab_25.office check_48c968b262ab_25.matter = .no :=
  missing_iff _ _
example : tests check_48c968b262ab_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第二十六条（节选）　镇、民族乡人民政府负责本辖区内管线铺设、道路开挖、管道清污、建筑物、构筑物拆除等建筑垃圾处理的监督管理工作。
直接负责事项
-/
def check_48c968b262ab_26 : Rule := ⟨.direct, "镇、民族乡人民政府", "本辖区内管线铺设、道路开挖、管道清污、建筑物、构筑物拆除等建筑垃圾处理的监督管理工作"⟩
theorem rule_48c968b262ab_26 (x : Record) :
    assess check_48c968b262ab_26 x = .missing ↔
      x.inScope check_48c968b262ab_26.office check_48c968b262ab_26.matter = .yes ∧
      allocation check_48c968b262ab_26 x = .yes ∧ x.performed check_48c968b262ab_26.office check_48c968b262ab_26.matter = .no :=
  missing_iff _ _
example : tests check_48c968b262ab_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第七条（节选）　市、县（市、区）公安、城市管理、综合执法、教育、文化、旅游、交通运输、卫生健康、财政等有关行政主管部门应当按照各自职责分工，做好本行政区域的文明行为促进工作。
职责分工事项
-/
def check_f2c5ccbe066d_7 : Rule := ⟨.allocated, "市、县（市、区）公安、城市管理、综合执法、教育、文化、旅游、交通运输、卫生健康、财政等有关行政主管部门", "做好本行政区域的文明行为促进工作"⟩
theorem rule_f2c5ccbe066d_7 (x : Record) :
    assess check_f2c5ccbe066d_7 x = .missing ↔
      x.inScope check_f2c5ccbe066d_7.office check_f2c5ccbe066d_7.matter = .yes ∧
      allocation check_f2c5ccbe066d_7 x = .yes ∧ x.performed check_f2c5ccbe066d_7.office check_f2c5ccbe066d_7.matter = .no :=
  missing_iff _ _
example : tests check_f2c5ccbe066d_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第四条（节选）　发展改革、工业和信息化、公安、自然资源、生态环境、城市管理、交通运输、农业农村、商务、应急管理、市场监管等部门和消防救援机构在各自职责范围内做好燃气监督管理工作。
职责分工事项
-/
def check_696130ab9e2d_4 : Rule := ⟨.allocated, "发展改革、工业和信息化、公安、自然资源、生态环境、城市管理、交通运输、农业农村、商务、应急管理、市场监管等部门和消防救援机构", "做好燃气监督管理工作"⟩
theorem rule_696130ab9e2d_4 (x : Record) :
    assess check_696130ab9e2d_4 x = .missing ↔
      x.inScope check_696130ab9e2d_4.office check_696130ab9e2d_4.matter = .yes ∧
      allocation check_696130ab9e2d_4 x = .yes ∧ x.performed check_696130ab9e2d_4.office check_696130ab9e2d_4.matter = .no :=
  missing_iff _ _
example : tests check_696130ab9e2d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第七条（节选）　南雄市住房和城乡建设行政主管部门负责珠玑古巷历史文化资源相关的历史文化街区、历史文化名镇、历史文化名村、传统村落、古建筑、历史建筑、古驿道以及附属建筑（构筑）物的保护工作。
直接负责事项
-/
def check_53ddcadd0308_7 : Rule := ⟨.direct, "南雄市住房和城乡建设行政主管部门", "珠玑古巷历史文化资源相关的历史文化街区、历史文化名镇、历史文化名村、传统村落、古建筑、历史建筑、古驿道以及附属建筑（构筑）物的保护工作"⟩
theorem rule_53ddcadd0308_7 (x : Record) :
    assess check_53ddcadd0308_7 x = .missing ↔
      x.inScope check_53ddcadd0308_7.office check_53ddcadd0308_7.matter = .yes ∧
      allocation check_53ddcadd0308_7 x = .yes ∧ x.performed check_53ddcadd0308_7.office check_53ddcadd0308_7.matter = .no :=
  missing_iff _ _
example : tests check_53ddcadd0308_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《韶关市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd
原文节选
第六条（节选）　市、县（市、区）文化行政主管部门负责本行政区域内红色资源保护利用的监督指导；
直接负责事项
-/
def check_6ed8869a1378_6 : Rule := ⟨.direct, "市、县（市、区）文化行政主管部门", "本行政区域内红色资源保护利用的监督指导"⟩
theorem rule_6ed8869a1378_6 (x : Record) :
    assess check_6ed8869a1378_6 x = .missing ↔
      x.inScope check_6ed8869a1378_6.office check_6ed8869a1378_6.matter = .yes ∧
      allocation check_6ed8869a1378_6 x = .yes ∧ x.performed check_6ed8869a1378_6.office check_6ed8869a1378_6.matter = .no :=
  missing_iff _ _
example : tests check_6ed8869a1378_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《韶关市野外用火管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955
原文节选
第五条（节选）　林业行政主管部门负责森林防火区的野外用火监督管理。
直接负责事项
-/
def check_3abda6679910_5 : Rule := ⟨.direct, "林业行政主管部门", "森林防火区的野外用火监督管理"⟩
theorem rule_3abda6679910_5 (x : Record) :
    assess check_3abda6679910_5 x = .missing ↔
      x.inScope check_3abda6679910_5.office check_3abda6679910_5.matter = .yes ∧
      allocation check_3abda6679910_5 x = .yes ∧ x.performed check_3abda6679910_5.office check_3abda6679910_5.matter = .no :=
  missing_iff _ _
example : tests check_3abda6679910_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
