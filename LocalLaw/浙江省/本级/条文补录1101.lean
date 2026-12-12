import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第四十条（节选）　县级以上人民政府及其有关部门应当推进农村电网改造提升，发展农村分布式新能源；
并列两项任务
-/
def check_d8a1775960fc_40 : Rule := ⟨"县级以上人民政府及其有关部门", "推进农村电网改造提升", "发展农村分布式新能源", []⟩
theorem rule_d8a1775960fc_40 (x : Record) :
    review check_d8a1775960fc_40 x = .missing ↔ gap check_d8a1775960fc_40 x :=
  missing_iff check_d8a1775960fc_40 x
example : tests check_d8a1775960fc_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第四十二条（节选）　县级以上人民政府及其教育主管部门应当建设城乡义务教育共同体，统筹优质教育资源，完善城乡教师交流轮岗机制；
并列三项任务
-/
def check_d8a1775960fc_42 : Rule := ⟨"县级以上人民政府及其教育主管部门", "建设城乡义务教育共同体", "统筹优质教育资源", ["完善城乡教师交流轮岗机制"]⟩
theorem rule_d8a1775960fc_42 (x : Record) :
    review check_d8a1775960fc_42 x = .missing ↔ gap check_d8a1775960fc_42 x :=
  missing_iff check_d8a1775960fc_42 x
example : tests check_d8a1775960fc_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第五十三条（节选）　县（市、区）人民政府应当组织编制村干部廉洁履职负面清单，推进小微权力规范运行。
并列两项任务
-/
def check_d8a1775960fc_53 : Rule := ⟨"县（市、区）人民政府", "组织编制村干部廉洁履职负面清单", "推进小微权力规范运行", []⟩
theorem rule_d8a1775960fc_53 (x : Record) :
    review check_d8a1775960fc_53 x = .missing ↔ gap check_d8a1775960fc_53 x :=
  missing_iff check_d8a1775960fc_53 x
example : tests check_d8a1775960fc_53 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省“千万工程”条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f1972dfc3209
原文节选
第五十四条（节选）　县（市、区）人民政府及有关部门应当制定移风易俗的倡导性标准和激励性措施，引导培育文明乡风、良好家风、淳朴民风。
并列两项任务
-/
def check_d8a1775960fc_54 : Rule := ⟨"县（市、区）人民政府及有关部门", "制定移风易俗的倡导性标准和激励性措施", "引导培育文明乡风、良好家风、淳朴民风", []⟩
theorem rule_d8a1775960fc_54 (x : Record) :
    review check_d8a1775960fc_54 x = .missing ↔ gap check_d8a1775960fc_54 x :=
  missing_iff check_d8a1775960fc_54 x
example : tests check_d8a1775960fc_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第二十条（节选）　省卫生健康、中医药、商务、经济和信息化、农业农村、林业、市场监督管理、药品监督管理等部门应当建立省级中药动态监测和信息服务平台，制定中药材生产流通使用全过程追溯标准和规范，制定并实施中药材生产流通追溯计划，加强中药材种质资源和种植养殖过程管理以及中药材质量监督管理。
并列四项任务
-/
def check_baf7d672ccde_20 : Rule := ⟨"省卫生健康、中医药、商务、经济和信息化、农业农村、林业、市场监督管理、药品监督管理等部门", "建立省级中药动态监测和信息服务平台", "制定中药材生产流通使用全过程追溯标准和规范", ["制定并实施中药材生产流通追溯计划", "加强中药材种质资源和种植养殖过程管理以及中药材质量监督管理"]⟩
theorem rule_baf7d672ccde_20 (x : Record) :
    review check_baf7d672ccde_20 x = .missing ↔ gap check_baf7d672ccde_20 x :=
  missing_iff check_baf7d672ccde_20 x
example : tests check_baf7d672ccde_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第二十八条（节选）　省、设区的市人民政府应当加强名中医培养，定期开展名中医评选，实行名中医动态管理。
并列三项任务
-/
def check_baf7d672ccde_28 : Rule := ⟨"省、设区的市人民政府", "加强名中医培养", "定期开展名中医评选", ["实行名中医动态管理"]⟩
theorem rule_baf7d672ccde_28 (x : Record) :
    review check_baf7d672ccde_28 x = .missing ↔ gap check_baf7d672ccde_28 x :=
  missing_iff check_baf7d672ccde_28 x
example : tests check_baf7d672ccde_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第二十六条（节选）　学校应当建立健全教职工（代表）大会制度，实行民主管理、民主监督。
并列两项任务
-/
def check_741d521c1464_26 : Rule := ⟨"学校", "建立健全教职工（代表）大会制度", "实行民主管理、民主监督", []⟩
theorem rule_741d521c1464_26 (x : Record) :
    review check_741d521c1464_26 x = .missing ↔ gap check_741d521c1464_26 x :=
  missing_iff check_741d521c1464_26 x
example : tests check_741d521c1464_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
原文节选
第二十六条（节选）　村民委员会应当落实人员，做好本村公共厕所的日常保洁和维护工作。
并列两项任务
-/
def check_5ed8b659626d_26 : Rule := ⟨"村民委员会", "落实人员", "做好本村公共厕所的日常保洁和维护工作", []⟩
theorem rule_5ed8b659626d_26 (x : Record) :
    review check_5ed8b659626d_26 x = .missing ↔ gap check_5ed8b659626d_26 x :=
  missing_iff check_5ed8b659626d_26 x
example : tests check_5ed8b659626d_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第五条（节选）　省、设区的市和县（市、区）人民代表大会常务委员会应当建立健全联系、指导和监督工作机制，加强对本行政区域内乡镇人民代表大会工作的联系、指导和监督，支持其依法开展工作。
并列三项任务
-/
def check_9b4fa6d2f573_5 : Rule := ⟨"省、设区的市和县（市、区）人民代表大会常务委员会", "建立健全联系、指导和监督工作机制", "加强对本行政区域内乡镇人民代表大会工作的联系、指导和监督", ["支持其依法开展工作"]⟩
theorem rule_9b4fa6d2f573_5 (x : Record) :
    review check_9b4fa6d2f573_5 x = .missing ↔ gap check_9b4fa6d2f573_5 x :=
  missing_iff check_9b4fa6d2f573_5 x
example : tests check_9b4fa6d2f573_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da3a2c55f2bc3
原文节选
第五条（节选）　卫生健康、教育、科技、文化旅游、民政、新闻出版、广播电视等部门应当组织开展人口与计划生育宣传教育，引导公民树立科学、文明的生育、养育观念。
并列两项任务
-/
def check_d62b7261030a_5 : Rule := ⟨"卫生健康、教育、科技、文化旅游、民政、新闻出版、广播电视等部门", "组织开展人口与计划生育宣传教育", "引导公民树立科学、文明的生育、养育观念", []⟩
theorem rule_d62b7261030a_5 (x : Record) :
    review check_d62b7261030a_5 x = .missing ↔ gap check_d62b7261030a_5 x :=
  missing_iff check_d62b7261030a_5 x
example : tests check_d62b7261030a_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第三条（节选）　有关机关、组织应当履行法定职责，加强代表议案处理工作，提高议案处理工作实效。
并列三项任务
-/
def check_e3cb0d9b003f_3 : Rule := ⟨"有关机关、组织", "履行法定职责", "加强代表议案处理工作", ["提高议案处理工作实效"]⟩
theorem rule_e3cb0d9b003f_3 (x : Record) :
    review check_e3cb0d9b003f_3 x = .missing ↔ gap check_e3cb0d9b003f_3 x :=
  missing_iff check_e3cb0d9b003f_3 x
example : tests check_e3cb0d9b003f_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十二条（节选）　省人大常委会应当加强对被任命人员的监督，受理公民和单位对被任命人员的检举、揭发和控告并依法处理。
并列两项任务
-/
def check_17a953c60732_22 : Rule := ⟨"省人大常委会", "加强对被任命人员的监督", "受理公民和单位对被任命人员的检举、揭发和控告并依法处理", []⟩
theorem rule_17a953c60732_22 (x : Record) :
    review check_17a953c60732_22 x = .missing ↔ gap check_17a953c60732_22 x :=
  missing_iff check_17a953c60732_22 x
example : tests check_17a953c60732_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第二十条（节选）　市场监督管理、税务、人力资源社会保障等部门以及相关经营许可机关应当建立歇业协同服务机制，加强歇业信息共享和政策支持。
并列两项任务
-/
def check_fd3f4ddfd8a6_20 : Rule := ⟨"市场监督管理、税务、人力资源社会保障等部门以及相关经营许可机关", "建立歇业协同服务机制", "加强歇业信息共享和政策支持", []⟩
theorem rule_fd3f4ddfd8a6_20 (x : Record) :
    review check_fd3f4ddfd8a6_20 x = .missing ↔ gap check_fd3f4ddfd8a6_20 x :=
  missing_iff check_fd3f4ddfd8a6_20 x
example : tests check_fd3f4ddfd8a6_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第二十一条（节选）　市场监督管理、税务、人力资源社会保障等部门以及相关经营许可机关应当实施市场主体注销便利化改革，建立税务注销预检机制，优化办理流程、精简申请材料、压缩办理时间、降低注销成本。
并列三项任务
-/
def check_fd3f4ddfd8a6_21 : Rule := ⟨"市场监督管理、税务、人力资源社会保障等部门以及相关经营许可机关", "实施市场主体注销便利化改革", "建立税务注销预检机制", ["优化办理流程、精简申请材料、压缩办理时间、降低注销成本"]⟩
theorem rule_fd3f4ddfd8a6_21 (x : Record) :
    review check_fd3f4ddfd8a6_21 x = .missing ↔ gap check_fd3f4ddfd8a6_21 x :=
  missing_iff check_fd3f4ddfd8a6_21 x
example : tests check_fd3f4ddfd8a6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第五十条（节选）　县级以上人民政府及其发展改革、经济和信息化、地方金融管理等部门应当加强企业上市培育，支持符合产业政策导向、技术含量高的企业上市挂牌融资，扩大直接融资规模；
并列三项任务
-/
def check_fd3f4ddfd8a6_50 : Rule := ⟨"县级以上人民政府及其发展改革、经济和信息化、地方金融管理等部门", "加强企业上市培育", "支持符合产业政策导向、技术含量高的企业上市挂牌融资", ["扩大直接融资规模"]⟩
theorem rule_fd3f4ddfd8a6_50 (x : Record) :
    review check_fd3f4ddfd8a6_50 x = .missing ↔ gap check_fd3f4ddfd8a6_50 x :=
  missing_iff check_fd3f4ddfd8a6_50 x
example : tests check_fd3f4ddfd8a6_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第七十四条（节选）　市场监督管理、商务、科学技术等部门应当支持市场主体参与国际标准制定，构建与国际接轨的贸易标准体系。
并列两项任务
-/
def check_fd3f4ddfd8a6_74 : Rule := ⟨"市场监督管理、商务、科学技术等部门", "支持市场主体参与国际标准制定", "构建与国际接轨的贸易标准体系", []⟩
theorem rule_fd3f4ddfd8a6_74 (x : Record) :
    review check_fd3f4ddfd8a6_74 x = .missing ↔ gap check_fd3f4ddfd8a6_74 x :=
  missing_iff check_fd3f4ddfd8a6_74 x
example : tests check_fd3f4ddfd8a6_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第八十五条（节选）　省、设区的市人民政府及其有关部门应当健全行政裁量权基准制度，建立行政裁量权基准动态调整机制。
并列两项任务
-/
def check_fd3f4ddfd8a6_85 : Rule := ⟨"省、设区的市人民政府及其有关部门", "健全行政裁量权基准制度", "建立行政裁量权基准动态调整机制", []⟩
theorem rule_fd3f4ddfd8a6_85 (x : Record) :
    review check_fd3f4ddfd8a6_85 x = .missing ↔ gap check_fd3f4ddfd8a6_85 x :=
  missing_iff check_fd3f4ddfd8a6_85 x
example : tests check_fd3f4ddfd8a6_85 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省公共数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9134da5a40a3
原文节选
第十三条（节选）　省公共数据主管部门应当统筹推进省、设区的市、县（市、区）三级公共数据目录一体化建设，制定统一的目录编制标准，组织编制全省公共数据目录。
并列三项任务
-/
def check_45e0a4ea979f_13 : Rule := ⟨"省公共数据主管部门", "统筹推进省、设区的市、县（市、区）三级公共数据目录一体化建设", "制定统一的目录编制标准", ["组织编制全省公共数据目录"]⟩
theorem rule_45e0a4ea979f_13 (x : Record) :
    review check_45e0a4ea979f_13 x = .missing ↔ gap check_45e0a4ea979f_13 x :=
  missing_iff check_45e0a4ea979f_13 x
example : tests check_45e0a4ea979f_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第十三条（节选）　人民法院、人民检察院以及有关部门应当建立健全以案释法工作制度，开展典型案例收集、整理和发布工作，发挥典型案例的预防和教育功能。
并列三项任务
-/
def check_27f7e175cdb4_13 : Rule := ⟨"人民法院、人民检察院以及有关部门", "建立健全以案释法工作制度", "开展典型案例收集、整理和发布工作", ["发挥典型案例的预防和教育功能"]⟩
theorem rule_27f7e175cdb4_13 (x : Record) :
    review check_27f7e175cdb4_13 x = .missing ↔ gap check_27f7e175cdb4_13 x :=
  missing_iff check_27f7e175cdb4_13 x
example : tests check_27f7e175cdb4_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第二十三条（节选）　省、设区的市司法行政部门应当支持司法鉴定机构的培育和发展，优化司法鉴定行业结构布局，加强规范化管理，提升司法鉴定质量和公信力。
并列四项任务
-/
def check_27f7e175cdb4_23 : Rule := ⟨"省、设区的市司法行政部门", "支持司法鉴定机构的培育和发展", "优化司法鉴定行业结构布局", ["加强规范化管理", "提升司法鉴定质量和公信力"]⟩
theorem rule_27f7e175cdb4_23 (x : Record) :
    review check_27f7e175cdb4_23 x = .missing ↔ gap check_27f7e175cdb4_23 x :=
  missing_iff check_27f7e175cdb4_23 x
example : tests check_27f7e175cdb4_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d9a44312f09
原文节选
第三十六条（节选）　省、设区的市人民政府应当采取措施，支持山区海岛县法律服务机构培育和发展。
并列两项任务
-/
def check_27f7e175cdb4_36 : Rule := ⟨"省、设区的市人民政府", "采取措施", "支持山区海岛县法律服务机构培育和发展", []⟩
theorem rule_27f7e175cdb4_36 (x : Record) :
    review check_27f7e175cdb4_36 x = .missing ↔ gap check_27f7e175cdb4_36 x :=
  missing_iff check_27f7e175cdb4_36 x
example : tests check_27f7e175cdb4_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304b256d92334
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当建立健全公路行业科学技术创新机制，鼓励公路行业科学技术创新和先进专利、专有技术的应用；
并列两项任务
-/
def check_d18ec3078464_7 : Rule := ⟨"县级以上人民政府及其有关部门", "建立健全公路行业科学技术创新机制", "鼓励公路行业科学技术创新和先进专利、专有技术的应用", []⟩
theorem rule_d18ec3078464_7 (x : Record) :
    review check_d18ec3078464_7 x = .missing ↔ gap check_d18ec3078464_7 x :=
  missing_iff check_d18ec3078464_7 x
example : tests check_d18ec3078464_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第八条（节选）　农产品质量监督管理部门、市场监督管理部门应当加大信息公开力度，及时公布农产品质量安全监督抽查、违法行为处理情况等日常监督管理信息。
并列两项任务
-/
def check_4523d33a27a3_8 : Rule := ⟨"农产品质量监督管理部门、市场监督管理部门", "加大信息公开力度", "及时公布农产品质量安全监督抽查、违法行为处理情况等日常监督管理信息", []⟩
theorem rule_4523d33a27a3_8 (x : Record) :
    review check_4523d33a27a3_8 x = .missing ↔ gap check_4523d33a27a3_8 x :=
  missing_iff check_4523d33a27a3_8 x
example : tests check_4523d33a27a3_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省农产品质量安全规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce2b34be7059
原文节选
第九条（节选）　省农产品质量监督管理部门应当制定农产品质量安全信用评价办法，组织开展信用动态评价。
并列两项任务
-/
def check_4523d33a27a3_9 : Rule := ⟨"省农产品质量监督管理部门", "制定农产品质量安全信用评价办法", "组织开展信用动态评价", []⟩
theorem rule_4523d33a27a3_9 (x : Record) :
    review check_4523d33a27a3_9 x = .missing ↔ gap check_4523d33a27a3_9 x :=
  missing_iff check_4523d33a27a3_9 x
example : tests check_4523d33a27a3_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第五条（节选）　村集体经济组织应当建立健全资产与财务管理各项规章制度，实行财务公开和民主理财，保障本集体经济组织及其成员的合法权益。
并列三项任务
-/
def check_5d5bd3105c82_5 : Rule := ⟨"村集体经济组织", "建立健全资产与财务管理各项规章制度", "实行财务公开和民主理财", ["保障本集体经济组织及其成员的合法权益"]⟩
theorem rule_5d5bd3105c82_5 (x : Record) :
    review check_5d5bd3105c82_5 x = .missing ↔ gap check_5d5bd3105c82_5 x :=
  missing_iff check_5d5bd3105c82_5 x
example : tests check_5d5bd3105c82_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第八条（节选）　省、设区的市哲学社会科学工作机构应当建立健全对口联系和协作机制，统筹支持山区、海岛县（市、区）哲学社会科学工作，促进哲学社会科学事业区域协调发展。
并列三项任务
-/
def check_847150fa57fb_8 : Rule := ⟨"省、设区的市哲学社会科学工作机构", "建立健全对口联系和协作机制", "统筹支持山区、海岛县（市、区）哲学社会科学工作", ["促进哲学社会科学事业区域协调发展"]⟩
theorem rule_847150fa57fb_8 (x : Record) :
    review check_847150fa57fb_8 x = .missing ↔ gap check_847150fa57fb_8 x :=
  missing_iff check_847150fa57fb_8 x
example : tests check_847150fa57fb_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第十五条（节选）　智库依托单位应当健全智库内部治理结构，建立适合智库特点的考核体系，完善智库研究人员绩效评价办法，落实智库实体化建设要求。
并列四项任务
-/
def check_847150fa57fb_15 : Rule := ⟨"智库依托单位", "健全智库内部治理结构", "建立适合智库特点的考核体系", ["完善智库研究人员绩效评价办法", "落实智库实体化建设要求"]⟩
theorem rule_847150fa57fb_15 (x : Record) :
    review check_847150fa57fb_15 x = .missing ↔ gap check_847150fa57fb_15 x :=
  missing_iff check_847150fa57fb_15 x
example : tests check_847150fa57fb_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省哲学社会科学工作促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018267f50afc4600
原文节选
第十七条（节选）　高等学校、社会科学研究机构应当完善以学术质量、社会影响、实际效果为衡量标准的评价指标，建立健全学术成果分类评价、代表作评价、第三方评估等制度，构建科学规范、公开透明的学术评价体系。
并列三项任务
-/
def check_847150fa57fb_17 : Rule := ⟨"高等学校、社会科学研究机构", "完善以学术质量、社会影响、实际效果为衡量标准的评价指标", "建立健全学术成果分类评价、代表作评价、第三方评估等制度", ["构建科学规范、公开透明的学术评价体系"]⟩
theorem rule_847150fa57fb_17 (x : Record) :
    review check_847150fa57fb_17 x = .missing ↔ gap check_847150fa57fb_17 x :=
  missing_iff check_847150fa57fb_17 x
example : tests check_847150fa57fb_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十六条（节选）　设区的市、县（市、区）人民政府应当鼓励开展土地综合整治，推进节约集约用地。
并列两项任务
-/
def check_60cad60d0f0b_36 : Rule := ⟨"设区的市、县（市、区）人民政府", "鼓励开展土地综合整治", "推进节约集约用地", []⟩
theorem rule_60cad60d0f0b_36 (x : Record) :
    review check_60cad60d0f0b_36 x = .missing ↔ gap check_60cad60d0f0b_36 x :=
  missing_iff check_60cad60d0f0b_36 x
example : tests check_60cad60d0f0b_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第二十五条（节选）　省、设区的市国土资源主管部门应当加强对土地整治工作的监督管理，组织有关部门和专家对土地整治项目进行抽查、复核。
并列两项任务
-/
def check_0c33a0f57465_25 : Rule := ⟨"省、设区的市国土资源主管部门", "加强对土地整治工作的监督管理", "组织有关部门和专家对土地整治项目进行抽查、复核", []⟩
theorem rule_0c33a0f57465_25 (x : Record) :
    review check_0c33a0f57465_25 x = .missing ↔ gap check_0c33a0f57465_25 x :=
  missing_iff check_0c33a0f57465_25 x
example : tests check_0c33a0f57465_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第四条（节选）　省、设区的市人民代表大会及其常务委员会和景宁畲族自治县人民代表大会应当加强对地方立法工作的组织协调，健全地方立法工作机制，发挥在地方立法工作中的主导作用。
并列三项任务
-/
def check_c36d7bfedabb_4 : Rule := ⟨"省、设区的市人民代表大会及其常务委员会和景宁畲族自治县人民代表大会", "加强对地方立法工作的组织协调", "健全地方立法工作机制", ["发挥在地方立法工作中的主导作用"]⟩
theorem rule_c36d7bfedabb_4 (x : Record) :
    review check_c36d7bfedabb_4 x = .missing ↔ gap check_c36d7bfedabb_4 x :=
  missing_iff check_c36d7bfedabb_4 x
example : tests check_c36d7bfedabb_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第四条（节选）　省人民政府应当建立健全地方金融监督管理体制，完善地方政府金融工作议事协调机制，统筹地方金融改革发展稳定重大事项，协调解决地方金融监督管理、金融风险防范与处置工作中的重大问题，落实属地金融监督管理、金融风险防范与处置责任以及处置非法集资第一责任人的责任，并接受国务院金融稳定发展委员会的指导和监督。
并列六项任务
-/
def check_2aa226d2ee0f_4 : Rule := ⟨"省人民政府", "建立健全地方金融监督管理体制", "完善地方政府金融工作议事协调机制", ["统筹地方金融改革发展稳定重大事项", "协调解决地方金融监督管理、金融风险防范与处置工作中的重大问题", "落实属地金融监督管理、金融风险防范与处置责任以及处置非法集资第一责任人的责任", "并接受国务院金融稳定发展委员会的指导和监督"]⟩
theorem rule_2aa226d2ee0f_4 (x : Record) :
    review check_2aa226d2ee0f_4 x = .missing ↔ gap check_2aa226d2ee0f_4 x :=
  missing_iff check_2aa226d2ee0f_4 x
example : tests check_2aa226d2ee0f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第三十五条（节选）　地方金融监督管理（工作）部门应当推动企业开展规范化股份制改制，支持企业上市、并购重组，支持企业在全国中小企业股份转让系统、区域性股权市场挂牌，引导企业通过股权投资、股票债券发行等方式融资，提高直接融资比例，改善融资结构。
并列六项任务
-/
def check_2aa226d2ee0f_35 : Rule := ⟨"地方金融监督管理（工作）部门", "推动企业开展规范化股份制改制", "支持企业上市、并购重组", ["支持企业在全国中小企业股份转让系统、区域性股权市场挂牌", "引导企业通过股权投资、股票债券发行等方式融资", "提高直接融资比例", "改善融资结构"]⟩
theorem rule_2aa226d2ee0f_35 (x : Record) :
    review check_2aa226d2ee0f_35 x = .missing ↔ gap check_2aa226d2ee0f_35 x :=
  missing_iff check_2aa226d2ee0f_35 x
example : tests check_2aa226d2ee0f_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第四十七条（节选）　承保安全生产责任保险的保险机构应当建立并落实生产安全事故预防服务制度，协助投保的生产经营单位开展安全生产宣传教育培训、风险辨识评估、事故隐患排查、应急预案编制和应急救援演练等工作。
并列两项任务
-/
def check_b5167ffa0dff_47 : Rule := ⟨"承保安全生产责任保险的保险机构", "建立并落实生产安全事故预防服务制度", "协助投保的生产经营单位开展安全生产宣传教育培训、风险辨识评估、事故隐患排查、应急预案编制和应急救援演练等工作", []⟩
theorem rule_b5167ffa0dff_47 (x : Record) :
    review check_b5167ffa0dff_47 x = .missing ↔ gap check_b5167ffa0dff_47 x :=
  missing_iff check_b5167ffa0dff_47 x
example : tests check_b5167ffa0dff_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第二十二条（节选）　县（市、区）、乡镇农业技术推广机构应当组织农业劳动者和各类农业规模经营者学习农业科技知识，提供技术指导，提高农业劳动者应用农业技术的能力。
并列三项任务
-/
def check_f05d2daff2d5_22 : Rule := ⟨"县（市、区）、乡镇农业技术推广机构", "组织农业劳动者和各类农业规模经营者学习农业科技知识", "提供技术指导", ["提高农业劳动者应用农业技术的能力"]⟩
theorem rule_f05d2daff2d5_22 (x : Record) :
    review check_f05d2daff2d5_22 x = .missing ↔ gap check_f05d2daff2d5_22 x :=
  missing_iff check_f05d2daff2d5_22 x
example : tests check_f05d2daff2d5_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第十一条（节选）　公安、金融、电信、网信等部门应当加强指导，推广典型宣传教育作品。
并列两项任务
-/
def check_45d0e196758b_11 : Rule := ⟨"公安、金融、电信、网信等部门", "加强指导", "推广典型宣传教育作品", []⟩
theorem rule_45d0e196758b_11 (x : Record) :
    review check_45d0e196758b_11 x = .missing ↔ gap check_45d0e196758b_11 x :=
  missing_iff check_45d0e196758b_11 x
example : tests check_45d0e196758b_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第二十五条（节选）　公安、电信、网信等部门应当督促互联网服务提供者依法履行涉诈信息监测和处置等义务，指导电信业务经营者和互联网服务提供者开展电话卡与互联网账号关联安全风险防范工作。
并列两项任务
-/
def check_45d0e196758b_25 : Rule := ⟨"公安、电信、网信等部门", "督促互联网服务提供者依法履行涉诈信息监测和处置等义务", "指导电信业务经营者和互联网服务提供者开展电话卡与互联网账号关联安全风险防范工作", []⟩
theorem rule_45d0e196758b_25 (x : Record) :
    review check_45d0e196758b_25 x = .missing ↔ gap check_45d0e196758b_25 x :=
  missing_iff check_45d0e196758b_25 x
example : tests check_45d0e196758b_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第四条（节选）　国家机关、企事业单位、社会团体以及其他组织应当建立和实施单位内部道路交通安全管理制度，教育本单位人员遵守道路交通安全法律、法规，保障交通安全经费投入。
并列三项任务
-/
def check_8466f6c8c5a3_4 : Rule := ⟨"国家机关、企事业单位、社会团体以及其他组织", "建立和实施单位内部道路交通安全管理制度", "教育本单位人员遵守道路交通安全法律、法规", ["保障交通安全经费投入"]⟩
theorem rule_8466f6c8c5a3_4 (x : Record) :
    review check_8466f6c8c5a3_4 x = .missing ↔ gap check_8466f6c8c5a3_4 x :=
  missing_iff check_8466f6c8c5a3_4 x
example : tests check_8466f6c8c5a3_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第三十三条（节选）　审计机关应当建立健全审计整改跟踪检查机制，督促被审计单位和其他有关单位根据审计结果分类进行整改；
并列两项任务
-/
def check_0c47ceb99515_33 : Rule := ⟨"审计机关", "建立健全审计整改跟踪检查机制", "督促被审计单位和其他有关单位根据审计结果分类进行整改", []⟩
theorem rule_0c47ceb99515_33 (x : Record) :
    review check_0c47ceb99515_33 x = .missing ↔ gap check_0c47ceb99515_33 x :=
  missing_iff check_0c47ceb99515_33 x
example : tests check_0c47ceb99515_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第三十五条（节选）　省商务主管部门、省人力资源社会保障主管部门应当推动设区的市之间建立家政服务协作机制，提升省内家政服务供需对接效率。
并列两项任务
-/
def check_78ffd45f68da_35 : Rule := ⟨"省商务主管部门、省人力资源社会保障主管部门", "推动设区的市之间建立家政服务协作机制", "提升省内家政服务供需对接效率", []⟩
theorem rule_78ffd45f68da_35 (x : Record) :
    review check_78ffd45f68da_35 x = .missing ↔ gap check_78ffd45f68da_35 x :=
  missing_iff check_78ffd45f68da_35 x
example : tests check_78ffd45f68da_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体应当加强民族政策、民族法律法规和民族知识的宣传教育，提高中华民族共同体意识，促进民族团结进步。
并列三项任务
-/
def check_adda88e9c657_6 : Rule := ⟨"国家机关、企业事业单位、社会团体", "加强民族政策、民族法律法规和民族知识的宣传教育", "提高中华民族共同体意识", ["促进民族团结进步"]⟩
theorem rule_adda88e9c657_6 (x : Record) :
    review check_adda88e9c657_6 x = .missing ↔ gap check_adda88e9c657_6 x :=
  missing_iff check_adda88e9c657_6 x
example : tests check_adda88e9c657_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第三十条（节选）　各级人民政府应当加强少数民族流动人口信息资源整合，构建服务管理信息化平台，完善工作机制，推进城市民族工作制度化、规范化；
并列四项任务
-/
def check_adda88e9c657_30 : Rule := ⟨"各级人民政府", "加强少数民族流动人口信息资源整合", "构建服务管理信息化平台", ["完善工作机制", "推进城市民族工作制度化、规范化"]⟩
theorem rule_adda88e9c657_30 (x : Record) :
    review check_adda88e9c657_30 x = .missing ↔ gap check_adda88e9c657_30 x :=
  missing_iff check_adda88e9c657_30 x
example : tests check_adda88e9c657_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第十九条（节选）　设区的市、县（市、区）人民政府应当采取措施，鼓励和引导高等学校毕业生到山区海岛县就业。
并列两项任务
-/
def check_14fe127ce9b8_19 : Rule := ⟨"设区的市、县（市、区）人民政府", "采取措施", "鼓励和引导高等学校毕业生到山区海岛县就业", []⟩
theorem rule_14fe127ce9b8_19 (x : Record) :
    review check_14fe127ce9b8_19 x = .missing ↔ gap check_14fe127ce9b8_19 x :=
  missing_iff check_14fe127ce9b8_19 x
example : tests check_14fe127ce9b8_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第十六条（节选）　工会劳动法律监督委员会应当公布办公地址、联系电话、电子邮箱和通信地址等信息，接受劳动者对用人单位违反劳动法律法规、侵害劳动者合法权益行为的投诉。
并列两项任务
-/
def check_27b8b8410cb3_16 : Rule := ⟨"工会劳动法律监督委员会", "公布办公地址、联系电话、电子邮箱和通信地址等信息", "接受劳动者对用人单位违反劳动法律法规、侵害劳动者合法权益行为的投诉", []⟩
theorem rule_27b8b8410cb3_16 (x : Record) :
    review check_27b8b8410cb3_16 x = .missing ↔ gap check_27b8b8410cb3_16 x :=
  missing_iff check_27b8b8410cb3_16 x
example : tests check_27b8b8410cb3_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第五条（节选）　行业协会、商会等社会组织应当发挥行业自律作用，支持和指导会员参与平安建设。
并列两项任务
-/
def check_444d655d7443_5 : Rule := ⟨"行业协会、商会等社会组织", "发挥行业自律作用", "支持和指导会员参与平安建设", []⟩
theorem rule_444d655d7443_5 (x : Record) :
    review check_444d655d7443_5 x = .missing ↔ gap check_444d655d7443_5 x :=
  missing_iff check_444d655d7443_5 x
example : tests check_444d655d7443_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第三十条（节选）　网信、公安、电信等部门应当加强关键信息基础设施和重要信息系统运行安全、网络信息安全、数据安全监督管理和保护工作，防范、制止和依法惩治网络攻击、网络入侵、网络窃密、散布违法有害信息等网络违法犯罪行为。
并列两项任务
-/
def check_444d655d7443_30 : Rule := ⟨"网信、公安、电信等部门", "加强关键信息基础设施和重要信息系统运行安全、网络信息安全、数据安全监督管理和保护工作", "防范、制止和依法惩治网络攻击、网络入侵、网络窃密、散布违法有害信息等网络违法犯罪行为", []⟩
theorem rule_444d655d7443_30 (x : Record) :
    review check_444d655d7443_30 x = .missing ↔ gap check_444d655d7443_30 x :=
  missing_iff check_444d655d7443_30 x
example : tests check_444d655d7443_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第五十四条（节选）　平安建设组织协调机构、各级人民政府及有关部门应当运用数字平安系统加强数据分析、研判，发挥大数据在社会风险防控、基层社会治理以及平安建设决策、管理和服务方面的作用。
并列两项任务
-/
def check_444d655d7443_54 : Rule := ⟨"平安建设组织协调机构、各级人民政府及有关部门", "运用数字平安系统加强数据分析、研判", "发挥大数据在社会风险防控、基层社会治理以及平安建设决策、管理和服务方面的作用", []⟩
theorem rule_444d655d7443_54 (x : Record) :
    review check_444d655d7443_54 x = .missing ↔ gap check_444d655d7443_54 x :=
  missing_iff check_444d655d7443_54 x
example : tests check_444d655d7443_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第四十一条（节选）　快递经营企业应当建立合理的考核奖惩制度，完善快件收派人员的投诉澄清免责机制。
并列两项任务
-/
def check_8621638f3179_41 : Rule := ⟨"快递经营企业", "建立合理的考核奖惩制度", "完善快件收派人员的投诉澄清免责机制", []⟩
theorem rule_8621638f3179_41 (x : Record) :
    review check_8621638f3179_41 x = .missing ↔ gap check_8621638f3179_41 x :=
  missing_iff check_8621638f3179_41 x
example : tests check_8621638f3179_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第二十五条（节选）　设区的市、县（市、区）人民政府应当建立解危救助制度，安排资金用于补助低收入家庭房屋和因不可抗力损坏房屋的房屋安全鉴定和危险房屋治理改造、应急处置等费用。
并列两项任务
-/
def check_3386188d33d6_25 : Rule := ⟨"设区的市、县（市、区）人民政府", "建立解危救助制度", "安排资金用于补助低收入家庭房屋和因不可抗力损坏房屋的房屋安全鉴定和危险房屋治理改造、应急处置等费用", []⟩
theorem rule_3386188d33d6_25 (x : Record) :
    review check_3386188d33d6_25 x = .missing ↔ gap check_3386188d33d6_25 x :=
  missing_iff check_3386188d33d6_25 x
example : tests check_3386188d33d6_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183e4b755cb2a5d
原文节选
第十八条（节选）　县级以上人民政府及有关部门应当加强线上线下业务安全管理，采取相应的技术措施和其他的必要措施，加强风险监测，建立突发事件应急处置机制，做好相关数据安全和网络安全工作；
并列五项任务
-/
def check_5b730631ccdc_18 : Rule := ⟨"县级以上人民政府及有关部门", "加强线上线下业务安全管理", "采取相应的技术措施和其他的必要措施", ["加强风险监测", "建立突发事件应急处置机制", "做好相关数据安全和网络安全工作"]⟩
theorem rule_5b730631ccdc_18 (x : Record) :
    review check_5b730631ccdc_18 x = .missing ↔ gap check_5b730631ccdc_18 x :=
  missing_iff check_5b730631ccdc_18 x
example : tests check_5b730631ccdc_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第八条（节选）　旅游者、旅游经营者和旅游从业人员应当遵守文明旅游公约，维护旅游秩序，保护旅游资源和生态环境。
并列三项任务
-/
def check_41aaf2065c3f_8 : Rule := ⟨"旅游者、旅游经营者和旅游从业人员", "遵守文明旅游公约", "维护旅游秩序", ["保护旅游资源和生态环境"]⟩
theorem rule_41aaf2065c3f_8 (x : Record) :
    review check_41aaf2065c3f_8 x = .missing ↔ gap check_41aaf2065c3f_8 x :=
  missing_iff check_41aaf2065c3f_8 x
example : tests check_41aaf2065c3f_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第三十五条（节选）　省旅游、公安、农业农村、卫生健康、市场监督管理、消防救援等部门应当加强对民宿行业的指导，引导民宿行业建立健全民宿等级评定工作体系，培育体现当地特色文化的主题民宿，提升民宿服务品质。
并列四项任务
-/
def check_41aaf2065c3f_35 : Rule := ⟨"省旅游、公安、农业农村、卫生健康、市场监督管理、消防救援等部门", "加强对民宿行业的指导", "引导民宿行业建立健全民宿等级评定工作体系", ["培育体现当地特色文化的主题民宿", "提升民宿服务品质"]⟩
theorem rule_41aaf2065c3f_35 (x : Record) :
    review check_41aaf2065c3f_35 x = .missing ↔ gap check_41aaf2065c3f_35 x :=
  missing_iff check_41aaf2065c3f_35 x
example : tests check_41aaf2065c3f_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第四十一条（节选）　设区的市、县（市、区）人民政府应当组织实施景区等级管理工作，支持申报高等级景区。
并列两项任务
-/
def check_41aaf2065c3f_41 : Rule := ⟨"设区的市、县（市、区）人民政府", "组织实施景区等级管理工作", "支持申报高等级景区", []⟩
theorem rule_41aaf2065c3f_41 (x : Record) :
    review check_41aaf2065c3f_41 x = .missing ↔ gap check_41aaf2065c3f_41 x :=
  missing_iff check_41aaf2065c3f_41 x
example : tests check_41aaf2065c3f_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第二十三条（节选）　公安机关和其他有关部门应当加强校园周边治安和交通秩序管理，保障校园及周边安全。
并列两项任务
-/
def check_ccccba7c81f0_23 : Rule := ⟨"公安机关和其他有关部门", "加强校园周边治安和交通秩序管理", "保障校园及周边安全", []⟩
theorem rule_ccccba7c81f0_23 (x : Record) :
    review check_ccccba7c81f0_23 x = .missing ↔ gap check_ccccba7c81f0_23 x :=
  missing_iff check_ccccba7c81f0_23 x
example : tests check_ccccba7c81f0_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第三十八条（节选）　县级以上人民政府机关事务主管部门应当加强机关运行保障理论研究和队伍建设，提升服务保障能力；
并列两项任务
-/
def check_85e494e48f28_38 : Rule := ⟨"县级以上人民政府机关事务主管部门", "加强机关运行保障理论研究和队伍建设", "提升服务保障能力", []⟩
theorem rule_85e494e48f28_38 (x : Record) :
    review check_85e494e48f28_38 x = .missing ↔ gap check_85e494e48f28_38 x :=
  missing_iff check_85e494e48f28_38 x
example : tests check_85e494e48f28_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第十一条（节选）　民用机场运营人、航空运输企业以及其他相关驻场企业应当建立服务规章制度，明确服务规范，提供安全、便捷、优质的服务。
并列三项任务
-/
def check_a1ecc1898a52_11 : Rule := ⟨"民用机场运营人、航空运输企业以及其他相关驻场企业", "建立服务规章制度", "明确服务规范", ["提供安全、便捷、优质的服务"]⟩
theorem rule_a1ecc1898a52_11 (x : Record) :
    review check_a1ecc1898a52_11 x = .missing ↔ gap check_a1ecc1898a52_11 x :=
  missing_iff check_a1ecc1898a52_11 x
example : tests check_a1ecc1898a52_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第二十九条（节选）　省交通运输、金融监督管理等部门应当推动完善无人驾驶航空器责任保险制度，引导保险机构根据低空飞行应用场景、风险类型、安全管理需要等提供针对性的保险产品。
并列两项任务
-/
def check_a1ecc1898a52_29 : Rule := ⟨"省交通运输、金融监督管理等部门", "推动完善无人驾驶航空器责任保险制度", "引导保险机构根据低空飞行应用场景、风险类型、安全管理需要等提供针对性的保险产品", []⟩
theorem rule_a1ecc1898a52_29 (x : Record) :
    review check_a1ecc1898a52_29 x = .missing ↔ gap check_a1ecc1898a52_29 x :=
  missing_iff check_a1ecc1898a52_29 x
example : tests check_a1ecc1898a52_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十条（节选）　交通运输、发展改革、经济和信息化、住房城乡建设、商务等部门应当促进地面物流网络和低空物流网络融合发展，培育低空交通新业态，推动低空飞行在物流配送、交通出行等领域的应用。
并列三项任务
-/
def check_a1ecc1898a52_30 : Rule := ⟨"交通运输、发展改革、经济和信息化、住房城乡建设、商务等部门", "促进地面物流网络和低空物流网络融合发展", "培育低空交通新业态", ["推动低空飞行在物流配送、交通出行等领域的应用"]⟩
theorem rule_a1ecc1898a52_30 (x : Record) :
    review check_a1ecc1898a52_30 x = .missing ↔ gap check_a1ecc1898a52_30 x :=
  missing_iff check_a1ecc1898a52_30 x
example : tests check_a1ecc1898a52_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十一条（节选）　应急管理、消防救援、卫生健康等部门应当加强低空应急救援体系建设，探索建立由政府部门、医疗卫生机构、低空飞行企业等共同参与的联动救援机制，推动低空飞行在应急处置、消防救援、医疗救护等领域的应用。
并列三项任务
-/
def check_a1ecc1898a52_31 : Rule := ⟨"应急管理、消防救援、卫生健康等部门", "加强低空应急救援体系建设", "探索建立由政府部门、医疗卫生机构、低空飞行企业等共同参与的联动救援机制", ["推动低空飞行在应急处置、消防救援、医疗救护等领域的应用"]⟩
theorem rule_a1ecc1898a52_31 (x : Record) :
    review check_a1ecc1898a52_31 x = .missing ↔ gap check_a1ecc1898a52_31 x :=
  missing_iff check_a1ecc1898a52_31 x
example : tests check_a1ecc1898a52_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十二条（节选）　公安、自然资源、生态环境、交通运输、气象等部门应当推动低空飞行在警务活动、国土测绘、环境监测、交通运输巡查、气象监测等领域的应用，支持低空飞行在社会治理场景中的应用推广。
并列两项任务
-/
def check_a1ecc1898a52_32 : Rule := ⟨"公安、自然资源、生态环境、交通运输、气象等部门", "推动低空飞行在警务活动、国土测绘、环境监测、交通运输巡查、气象监测等领域的应用", "支持低空飞行在社会治理场景中的应用推广", []⟩
theorem rule_a1ecc1898a52_32 (x : Record) :
    review check_a1ecc1898a52_32 x = .missing ↔ gap check_a1ecc1898a52_32 x :=
  missing_iff check_a1ecc1898a52_32 x
example : tests check_a1ecc1898a52_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十三条（节选）　文化广电旅游、体育等部门应当推动低空飞行在旅游、体育等领域的应用，开展低空旅游、低空飞行表演、航空拍摄、航空运动等活动，支持举办低空赛事。
并列三项任务
-/
def check_a1ecc1898a52_33 : Rule := ⟨"文化广电旅游、体育等部门", "推动低空飞行在旅游、体育等领域的应用", "开展低空旅游、低空飞行表演、航空拍摄、航空运动等活动", ["支持举办低空赛事"]⟩
theorem rule_a1ecc1898a52_33 (x : Record) :
    review check_a1ecc1898a52_33 x = .missing ↔ gap check_a1ecc1898a52_33 x :=
  missing_iff check_a1ecc1898a52_33 x
example : tests check_a1ecc1898a52_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第三十七条（节选）　省和设区的市发展改革、经济和信息化、科学技术、知识产权等部门应当支持民用航空相关企业提升自主研发和生产能力，推动民用航空领域的技术创新和成果转化。
并列两项任务
-/
def check_a1ecc1898a52_37 : Rule := ⟨"省和设区的市发展改革、经济和信息化、科学技术、知识产权等部门", "支持民用航空相关企业提升自主研发和生产能力", "推动民用航空领域的技术创新和成果转化", []⟩
theorem rule_a1ecc1898a52_37 (x : Record) :
    review check_a1ecc1898a52_37 x = .missing ↔ gap check_a1ecc1898a52_37 x :=
  missing_iff check_a1ecc1898a52_37 x
example : tests check_a1ecc1898a52_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第十九条（节选）　设区的市、县（市、区）人民政府应当支持小微企业发展平台建设，推进小微企业园的规划建设和改造升级，统筹安排小微企业园的建设用地以及园区公共配套设施建设。
并列三项任务
-/
def check_e1daa62f07b2_19 : Rule := ⟨"设区的市、县（市、区）人民政府", "支持小微企业发展平台建设", "推进小微企业园的规划建设和改造升级", ["统筹安排小微企业园的建设用地以及园区公共配套设施建设"]⟩
theorem rule_e1daa62f07b2_19 (x : Record) :
    review check_e1daa62f07b2_19 x = .missing ↔ gap check_e1daa62f07b2_19 x :=
  missing_iff check_e1daa62f07b2_19 x
example : tests check_e1daa62f07b2_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第十三条（节选）　电信企业应当提供有效渠道，保障紧急异常天气信息的及时传播。
并列两项任务
-/
def check_7934e130489a_13 : Rule := ⟨"电信企业", "提供有效渠道", "保障紧急异常天气信息的及时传播", []⟩
theorem rule_7934e130489a_13 (x : Record) :
    review check_7934e130489a_13 x = .missing ↔ gap check_7934e130489a_13 x :=
  missing_iff check_7934e130489a_13 x
example : tests check_7934e130489a_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第十七条（节选）　沿海设区的市、县（市、区）人民政府应当推进滨海旅游经济带建设，维护和修复重要海洋生态廊道，完善邮轮码头、运动休闲船艇码头等海洋旅游配套服务设施，引导企业开发相关海洋文化旅游产品。
并列四项任务
-/
def check_b83d6c81f783_17 : Rule := ⟨"沿海设区的市、县（市、区）人民政府", "推进滨海旅游经济带建设", "维护和修复重要海洋生态廊道", ["完善邮轮码头、运动休闲船艇码头等海洋旅游配套服务设施", "引导企业开发相关海洋文化旅游产品"]⟩
theorem rule_b83d6c81f783_17 (x : Record) :
    review check_b83d6c81f783_17 x = .missing ↔ gap check_b83d6c81f783_17 x :=
  missing_iff check_b83d6c81f783_17 x
example : tests check_b83d6c81f783_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第十八条（节选）　省和沿海设区的市、县（市、区）人民政府应当采取措施稳定海水养殖水域滩涂面积和质量，推动海水养殖业转型升级，促进深远海养殖业发展；
并列三项任务
-/
def check_b83d6c81f783_18 : Rule := ⟨"省和沿海设区的市、县（市、区）人民政府", "采取措施稳定海水养殖水域滩涂面积和质量", "推动海水养殖业转型升级", ["促进深远海养殖业发展"]⟩
theorem rule_b83d6c81f783_18 (x : Record) :
    review check_b83d6c81f783_18 x = .missing ↔ gap check_b83d6c81f783_18 x :=
  missing_iff check_b83d6c81f783_18 x
example : tests check_b83d6c81f783_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第十九条（节选）　省和沿海设区的市、县（市、区）人民政府应当推动海上风电向深远海拓展，支持沿海核电、潮流能、波浪能、潮汐能等清洁能源的发展利用，探索海陆协同的能源基地建设，推动海洋新能源多元化开发利用。
并列四项任务
-/
def check_b83d6c81f783_19 : Rule := ⟨"省和沿海设区的市、县（市、区）人民政府", "推动海上风电向深远海拓展", "支持沿海核电、潮流能、波浪能、潮汐能等清洁能源的发展利用", ["探索海陆协同的能源基地建设", "推动海洋新能源多元化开发利用"]⟩
theorem rule_b83d6c81f783_19 (x : Record) :
    review check_b83d6c81f783_19 x = .missing ↔ gap check_b83d6c81f783_19 x :=
  missing_iff check_b83d6c81f783_19 x
example : tests check_b83d6c81f783_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第三十九条（节选）　省人民政府及有关部门应当推动完善与有关省、直辖市的区域协作机制，支持企业依托长江、钱塘江、大运河等内河网络建设物流中转基地、分拨基地，发展江海直达运输；
并列三项任务
-/
def check_b83d6c81f783_39 : Rule := ⟨"省人民政府及有关部门", "推动完善与有关省、直辖市的区域协作机制", "支持企业依托长江、钱塘江、大运河等内河网络建设物流中转基地、分拨基地", ["发展江海直达运输"]⟩
theorem rule_b83d6c81f783_39 (x : Record) :
    review check_b83d6c81f783_39 x = .missing ↔ gap check_b83d6c81f783_39 x :=
  missing_iff check_b83d6c81f783_39 x
example : tests check_b83d6c81f783_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第四十四条（节选）　沿海设区的市、县（市、区）人民政府应当加强海洋生态空间和海洋开发利用空间管控，完善海域资源确权登记制度，落实近岸海域环境功能区划管控要求，引导近海高效绿色利用，拓展深远海发展空间，规范无居民海岛的保护和利用。
并列六项任务
-/
def check_b83d6c81f783_44 : Rule := ⟨"沿海设区的市、县（市、区）人民政府", "加强海洋生态空间和海洋开发利用空间管控", "完善海域资源确权登记制度", ["落实近岸海域环境功能区划管控要求", "引导近海高效绿色利用", "拓展深远海发展空间", "规范无居民海岛的保护和利用"]⟩
theorem rule_b83d6c81f783_44 (x : Record) :
    review check_b83d6c81f783_44 x = .missing ↔ gap check_b83d6c81f783_44 x :=
  missing_iff check_b83d6c81f783_44 x
example : tests check_b83d6c81f783_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第四十五条（节选）　沿海设区的市、县（市、区）人民政府应当完善自然岸线保护利用和海岸线管理制度，划定严格保护岸段，实施生态保护分级管控，加强动态监测，落实自然岸线保有管控目标责任制。
并列五项任务
-/
def check_b83d6c81f783_45 : Rule := ⟨"沿海设区的市、县（市、区）人民政府", "完善自然岸线保护利用和海岸线管理制度", "划定严格保护岸段", ["实施生态保护分级管控", "加强动态监测", "落实自然岸线保有管控目标责任制"]⟩
theorem rule_b83d6c81f783_45 (x : Record) :
    review check_b83d6c81f783_45 x = .missing ↔ gap check_b83d6c81f783_45 x :=
  missing_iff check_b83d6c81f783_45 x
example : tests check_b83d6c81f783_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省海洋经济高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdab2362d4b97
原文节选
第五十六条（节选）　省和沿海设区的市、县（市、区）人民政府及有关部门、人民法院、人民检察院应当建立健全海洋领域纠纷多元化解机制，推进一站式海事法律服务平台、法务集聚区建设，推动调解、仲裁、行政裁决、行政复议、诉讼等纠纷解决途径有效衔接。
并列三项任务
-/
def check_b83d6c81f783_56 : Rule := ⟨"省和沿海设区的市、县（市、区）人民政府及有关部门、人民法院、人民检察院", "建立健全海洋领域纠纷多元化解机制", "推进一站式海事法律服务平台、法务集聚区建设", ["推动调解、仲裁、行政裁决、行政复议、诉讼等纠纷解决途径有效衔接"]⟩
theorem rule_b83d6c81f783_56 (x : Record) :
    review check_b83d6c81f783_56 x = .missing ↔ gap check_b83d6c81f783_56 x :=
  missing_iff check_b83d6c81f783_56 x
example : tests check_b83d6c81f783_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第三十三条（节选）　公共交通运营单位应当加强对工作人员的消防安全教育培训，提高工作人员使用灭火器材和组织、引导乘客及时疏散的技能；
并列两项任务
-/
def check_3c86310b273e_33 : Rule := ⟨"公共交通运营单位", "加强对工作人员的消防安全教育培训", "提高工作人员使用灭火器材和组织、引导乘客及时疏散的技能", []⟩
theorem rule_3c86310b273e_33 (x : Record) :
    review check_3c86310b273e_33 x = .missing ↔ gap check_3c86310b273e_33 x :=
  missing_iff check_3c86310b273e_33 x
example : tests check_3c86310b273e_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第十二条（节选）　省自然资源、生态环境、林业等部门应当加强生态系统碳汇基础支撑，建立森林、海洋、湿地、土壤碳汇监测系统，组织开展碳储量、碳汇量调查评估。
并列三项任务
-/
def check_6b589c75caf0_12 : Rule := ⟨"省自然资源、生态环境、林业等部门", "加强生态系统碳汇基础支撑", "建立森林、海洋、湿地、土壤碳汇监测系统", ["组织开展碳储量、碳汇量调查评估"]⟩
theorem rule_6b589c75caf0_12 (x : Record) :
    review check_6b589c75caf0_12 x = .missing ↔ gap check_6b589c75caf0_12 x :=
  missing_iff check_6b589c75caf0_12 x
example : tests check_6b589c75caf0_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第二十四条（节选）　省能源主管部门应当推进落实国家细分行业能效水平控制指标，推动重点领域、重点行业能效水平提升。
并列两项任务
-/
def check_6b589c75caf0_24 : Rule := ⟨"省能源主管部门", "推进落实国家细分行业能效水平控制指标", "推动重点领域、重点行业能效水平提升", []⟩
theorem rule_6b589c75caf0_24 (x : Record) :
    review check_6b589c75caf0_24 x = .missing ↔ gap check_6b589c75caf0_24 x :=
  missing_iff check_6b589c75caf0_24 x
example : tests check_6b589c75caf0_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第二十九条（节选）　县级以上人民政府及其住房城乡建设等部门应当采取措施，推广绿色建造方式和绿色建材应用，发展超低能耗建筑和近零能耗建筑，加强绿色建筑全生命周期监督管理，加快既有建筑和市政基础设施节能节水降碳改造，推进城乡建设发展绿色低碳转型。
并列六项任务
-/
def check_6b589c75caf0_29 : Rule := ⟨"县级以上人民政府及其住房城乡建设等部门", "采取措施", "推广绿色建造方式和绿色建材应用", ["发展超低能耗建筑和近零能耗建筑", "加强绿色建筑全生命周期监督管理", "加快既有建筑和市政基础设施节能节水降碳改造", "推进城乡建设发展绿色低碳转型"]⟩
theorem rule_6b589c75caf0_29 (x : Record) :
    review check_6b589c75caf0_29 x = .missing ↔ gap check_6b589c75caf0_29 x :=
  missing_iff check_6b589c75caf0_29 x
example : tests check_6b589c75caf0_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第三十九条（节选）　县级以上人民政府应当定期组织检查、评估湿地保护规划实施情况，督促有关部门做好湿地保护工作；
并列两项任务
-/
def check_bb778b941e24_39 : Rule := ⟨"县级以上人民政府", "定期组织检查、评估湿地保护规划实施情况", "督促有关部门做好湿地保护工作", []⟩
theorem rule_bb778b941e24_39 (x : Record) :
    review check_bb778b941e24_39 x = .missing ↔ gap check_bb778b941e24_39 x :=
  missing_iff check_bb778b941e24_39 x
example : tests check_bb778b941e24_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第二十二条（节选）　燃气经营单位和个人应当遵守行业服务规范，制定并提供燃气用户安全用气手册，宣传燃气安全使用、燃气设施保养和事故紧急处置等常识；
并列三项任务
-/
def check_f8c3d578aea2_22 : Rule := ⟨"燃气经营单位和个人", "遵守行业服务规范", "制定并提供燃气用户安全用气手册", ["宣传燃气安全使用、燃气设施保养和事故紧急处置等常识"]⟩
theorem rule_f8c3d578aea2_22 (x : Record) :
    review check_f8c3d578aea2_22 x = .missing ↔ gap check_f8c3d578aea2_22 x :=
  missing_iff check_f8c3d578aea2_22 x
example : tests check_f8c3d578aea2_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第二十三条（节选）　县级以上人民政府环境保护、农业等部门应当加强土壤和农业面源污染防治的监督管理，指导农业生产经营者规范施用肥料、农药；
并列两项任务
-/
def check_798d0aa54709_23 : Rule := ⟨"县级以上人民政府环境保护、农业等部门", "加强土壤和农业面源污染防治的监督管理", "指导农业生产经营者规范施用肥料、农药", []⟩
theorem rule_798d0aa54709_23 (x : Record) :
    review check_798d0aa54709_23 x = .missing ↔ gap check_798d0aa54709_23 x :=
  missing_iff check_798d0aa54709_23 x
example : tests check_798d0aa54709_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十条（节选）　物业主管部门应当加强对物业服务人提供物业服务质量的监督管理，建立分级分类监管制度。
并列两项任务
-/
def check_5c9164b4ade8_30 : Rule := ⟨"物业主管部门", "加强对物业服务人提供物业服务质量的监督管理", "建立分级分类监管制度", []⟩
theorem rule_5c9164b4ade8_30 (x : Record) :
    review check_5c9164b4ade8_30 x = .missing ↔ gap check_5c9164b4ade8_30 x :=
  missing_iff check_5c9164b4ade8_30 x
example : tests check_5c9164b4ade8_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第七条（节选）　再生资源、物业服务、环境卫生、生态环境、住宿、餐饮、电子商务、快递、旅游、家政服务等相关行业协会应当制定行业自律规范，督促、指导会员单位开展生活垃圾源头减量和分类投放等工作。
并列两项任务
-/
def check_8356279fe0f8_7 : Rule := ⟨"再生资源、物业服务、环境卫生、生态环境、住宿、餐饮、电子商务、快递、旅游、家政服务等相关行业协会", "制定行业自律规范", "督促、指导会员单位开展生活垃圾源头减量和分类投放等工作", []⟩
theorem rule_8356279fe0f8_7 (x : Record) :
    review check_8356279fe0f8_7 x = .missing ↔ gap check_8356279fe0f8_7 x :=
  missing_iff check_8356279fe0f8_7 x
example : tests check_8356279fe0f8_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第三十条（节选）　省电力管理部门应当加强对电力交易机构运行的监督管理，推进电力交易信息的公开、透明。
并列两项任务
-/
def check_db3c70e51283_30 : Rule := ⟨"省电力管理部门", "加强对电力交易机构运行的监督管理", "推进电力交易信息的公开、透明", []⟩
theorem rule_db3c70e51283_30 (x : Record) :
    review check_db3c70e51283_30 x = .missing ↔ gap check_db3c70e51283_30 x :=
  missing_iff check_db3c70e51283_30 x
example : tests check_db3c70e51283_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第九条（节选）　省、设区的市人民政府应当加强与有关国家和地区以及世界知识产权组织等国际组织的交流合作，提升知识产权保护和促进工作国际化水平。
并列两项任务
-/
def check_d649c9985651_9 : Rule := ⟨"省、设区的市人民政府", "加强与有关国家和地区以及世界知识产权组织等国际组织的交流合作", "提升知识产权保护和促进工作国际化水平", []⟩
theorem rule_d649c9985651_9 (x : Record) :
    review check_d649c9985651_9 x = .missing ↔ gap check_d649c9985651_9 x :=
  missing_iff check_d649c9985651_9 x
example : tests check_d649c9985651_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第二十四条（节选）　负有知识产权保护职责的部门应当建立健全知识产权违法行为投诉、举报机制，鼓励社会公众对知识产权违法行为进行投诉、举报；
并列两项任务
-/
def check_d649c9985651_24 : Rule := ⟨"负有知识产权保护职责的部门", "建立健全知识产权违法行为投诉、举报机制", "鼓励社会公众对知识产权违法行为进行投诉、举报", []⟩
theorem rule_d649c9985651_24 (x : Record) :
    review check_d649c9985651_24 x = .missing ↔ gap check_d649c9985651_24 x :=
  missing_iff check_d649c9985651_24 x
example : tests check_d649c9985651_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第二十八条（节选）　人民检察院应当依法履行法律监督职能，加强知识产权民事、刑事、行政案件法律监督，探索开展知识产权领域的公益诉讼。
并列三项任务
-/
def check_d649c9985651_28 : Rule := ⟨"人民检察院", "依法履行法律监督职能", "加强知识产权民事、刑事、行政案件法律监督", ["探索开展知识产权领域的公益诉讼"]⟩
theorem rule_d649c9985651_28 (x : Record) :
    review check_d649c9985651_28 x = .missing ↔ gap check_d649c9985651_28 x :=
  missing_iff check_d649c9985651_28 x
example : tests check_d649c9985651_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第三十三条（节选）　市场主体、高等院校、科研机构应当加强知识产权内部管理和自我保护，履行知识产权保护义务，维护自身知识产权合法权益。
并列三项任务
-/
def check_d649c9985651_33 : Rule := ⟨"市场主体、高等院校、科研机构", "加强知识产权内部管理和自我保护", "履行知识产权保护义务", ["维护自身知识产权合法权益"]⟩
theorem rule_d649c9985651_33 (x : Record) :
    review check_d649c9985651_33 x = .missing ↔ gap check_d649c9985651_33 x :=
  missing_iff check_d649c9985651_33 x
example : tests check_d649c9985651_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第三十四条（节选）　市场监督管理、公安、司法行政、人力资源社会保障等部门应当建立商业秘密保护协同联动机制，加强对市场主体、高等院校、科研机构商业秘密管理和保护的指导。
并列两项任务
-/
def check_d649c9985651_34 : Rule := ⟨"市场监督管理、公安、司法行政、人力资源社会保障等部门", "建立商业秘密保护协同联动机制", "加强对市场主体、高等院校、科研机构商业秘密管理和保护的指导", []⟩
theorem rule_d649c9985651_34 (x : Record) :
    review check_d649c9985651_34 x = .missing ↔ gap check_d649c9985651_34 x :=
  missing_iff check_d649c9985651_34 x
example : tests check_d649c9985651_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第五十条（节选）　省、设区的市人民政府应当建立境外知识产权风险防控体系，健全风险预警和应急处置机制，提升境外知识产权风险防控水平。
并列三项任务
-/
def check_d649c9985651_50 : Rule := ⟨"省、设区的市人民政府", "建立境外知识产权风险防控体系", "健全风险预警和应急处置机制", ["提升境外知识产权风险防控水平"]⟩
theorem rule_d649c9985651_50 (x : Record) :
    review check_d649c9985651_50 x = .missing ↔ gap check_d649c9985651_50 x :=
  missing_iff check_d649c9985651_50 x
example : tests check_d649c9985651_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第二十九条（节选）　社区居家养老服务照料中心、养老机构和居家养老服务专业组织应当加强对本机构工作人员的职业道德教育和业务培训，提高其职业道德素养和业务能力。
并列两项任务
-/
def check_cc537830a43c_29 : Rule := ⟨"社区居家养老服务照料中心、养老机构和居家养老服务专业组织", "加强对本机构工作人员的职业道德教育和业务培训", "提高其职业道德素养和业务能力", []⟩
theorem rule_cc537830a43c_29 (x : Record) :
    review check_cc537830a43c_29 x = .missing ↔ gap check_cc537830a43c_29 x :=
  missing_iff check_cc537830a43c_29 x
example : tests check_cc537830a43c_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第十六条（节选）　生态环境、自然资源和水行政等部门应当加强生态环境和土地、海洋、矿产、水等自然资源保护的科普工作，倡导绿色低碳发展，促进社会形成保护生态环境、节约自然资源的生产生活方式。
并列三项任务
-/
def check_3d9c7892e2ec_16 : Rule := ⟨"生态环境、自然资源和水行政等部门", "加强生态环境和土地、海洋、矿产、水等自然资源保护的科普工作", "倡导绿色低碳发展", ["促进社会形成保护生态环境、节约自然资源的生产生活方式"]⟩
theorem rule_3d9c7892e2ec_16 (x : Record) :
    review check_3d9c7892e2ec_16 x = .missing ↔ gap check_3d9c7892e2ec_16 x :=
  missing_iff check_3d9c7892e2ec_16 x
example : tests check_3d9c7892e2ec_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第三十二条（节选）　高等院校、科研机构应当加强科技成果科普转化，加大科普资源供给，开展面向社会的科普服务。
并列三项任务
-/
def check_3d9c7892e2ec_32 : Rule := ⟨"高等院校、科研机构", "加强科技成果科普转化", "加大科普资源供给", ["开展面向社会的科普服务"]⟩
theorem rule_3d9c7892e2ec_32 (x : Record) :
    review check_3d9c7892e2ec_32 x = .missing ↔ gap check_3d9c7892e2ec_32 x :=
  missing_iff check_3d9c7892e2ec_32 x
example : tests check_3d9c7892e2ec_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第三十七条（节选）　民政、卫生健康、科学技术协会等部门和单位应当组织开展老年人群科普活动，普及卫生健康、网络通信、智能技术、安全应急等知识。
并列两项任务
-/
def check_3d9c7892e2ec_37 : Rule := ⟨"民政、卫生健康、科学技术协会等部门和单位", "组织开展老年人群科普活动", "普及卫生健康、网络通信、智能技术、安全应急等知识", []⟩
theorem rule_3d9c7892e2ec_37 (x : Record) :
    review check_3d9c7892e2ec_37 x = .missing ↔ gap check_3d9c7892e2ec_37 x :=
  missing_iff check_3d9c7892e2ec_37 x
example : tests check_3d9c7892e2ec_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第二十八条（节选）　发展改革、经济和信息化、科学技术、农业农村、卫生健康等部门应当完善以市场为导向的科技计划项目立项机制，支持企业承担科技计划项目。
并列两项任务
-/
def check_84498656d85e_28 : Rule := ⟨"发展改革、经济和信息化、科学技术、农业农村、卫生健康等部门", "完善以市场为导向的科技计划项目立项机制", "支持企业承担科技计划项目", []⟩
theorem rule_84498656d85e_28 (x : Record) :
    review check_84498656d85e_28 x = .missing ↔ gap check_84498656d85e_28 x :=
  missing_iff check_84498656d85e_28 x
example : tests check_84498656d85e_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第六条（节选）　各级人民政府应当鼓励节约粮食，推广节粮减损的新技术、新装备；
并列两项任务
-/
def check_eb63b04da706_6 : Rule := ⟨"各级人民政府", "鼓励节约粮食", "推广节粮减损的新技术、新装备", []⟩
theorem rule_eb63b04da706_6 (x : Record) :
    review check_eb63b04da706_6 x = .missing ↔ gap check_eb63b04da706_6 x :=
  missing_iff check_eb63b04da706_6 x
example : tests check_eb63b04da706_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第十一条（节选）　设区的市、县（市、区）人民政府应当建立健全跨部门、跨区域、跨层级的行政执法协同工作机制，推进违法线索证据材料、执法标准、处理结果的互通、互认，提高行政执法效能。
并列三项任务
-/
def check_b411474446e1_11 : Rule := ⟨"设区的市、县（市、区）人民政府", "建立健全跨部门、跨区域、跨层级的行政执法协同工作机制", "推进违法线索证据材料、执法标准、处理结果的互通、互认", ["提高行政执法效能"]⟩
theorem rule_b411474446e1_11 (x : Record) :
    review check_b411474446e1_11 x = .missing ↔ gap check_b411474446e1_11 x :=
  missing_iff check_b411474446e1_11 x
example : tests check_b411474446e1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第二十七条（节选）　公务员主管部门应当明确行政执法类公务员考录标准和条件，规范职务职级管理，加强职业发展激励，保障行政执法力量与行政执法职责和任务相适应。
并列四项任务
-/
def check_b411474446e1_27 : Rule := ⟨"公务员主管部门", "明确行政执法类公务员考录标准和条件", "规范职务职级管理", ["加强职业发展激励", "保障行政执法力量与行政执法职责和任务相适应"]⟩
theorem rule_b411474446e1_27 (x : Record) :
    review check_b411474446e1_27 x = .missing ↔ gap check_b411474446e1_27 x :=
  missing_iff check_b411474446e1_27 x
example : tests check_b411474446e1_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第十二条（节选）　省自然资源、生态环境、林业等部门应当加强生态系统碳汇基础支撑，建立森林、海洋、湿地、土壤碳汇监测系统，组织开展碳储量、碳汇量调查评估。
并列三项任务
-/
def check_d7b78ac9e847_12 : Rule := ⟨"省自然资源、生态环境、林业等部门", "加强生态系统碳汇基础支撑", "建立森林、海洋、湿地、土壤碳汇监测系统", ["组织开展碳储量、碳汇量调查评估"]⟩
theorem rule_d7b78ac9e847_12 (x : Record) :
    review check_d7b78ac9e847_12 x = .missing ↔ gap check_d7b78ac9e847_12 x :=
  missing_iff check_d7b78ac9e847_12 x
example : tests check_d7b78ac9e847_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第二十四条（节选）　省能源主管部门应当推进落实国家细分行业能效水平控制指标，推动重点领域、重点行业能效水平提升。
并列两项任务
-/
def check_d7b78ac9e847_24 : Rule := ⟨"省能源主管部门", "推进落实国家细分行业能效水平控制指标", "推动重点领域、重点行业能效水平提升", []⟩
theorem rule_d7b78ac9e847_24 (x : Record) :
    review check_d7b78ac9e847_24 x = .missing ↔ gap check_d7b78ac9e847_24 x :=
  missing_iff check_d7b78ac9e847_24 x
example : tests check_d7b78ac9e847_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第二十九条（节选）　县级以上人民政府及其住房城乡建设等部门应当采取措施，推广绿色建造方式和绿色建材应用，发展超低能耗建筑和近零能耗建筑，加强绿色建筑全生命周期监督管理，加快既有建筑和市政基础设施节能节水降碳改造，推进城乡建设发展绿色低碳转型。
并列六项任务
-/
def check_d7b78ac9e847_29 : Rule := ⟨"县级以上人民政府及其住房城乡建设等部门", "采取措施", "推广绿色建造方式和绿色建材应用", ["发展超低能耗建筑和近零能耗建筑", "加强绿色建筑全生命周期监督管理", "加快既有建筑和市政基础设施节能节水降碳改造", "推进城乡建设发展绿色低碳转型"]⟩
theorem rule_d7b78ac9e847_29 (x : Record) :
    review check_d7b78ac9e847_29 x = .missing ↔ gap check_d7b78ac9e847_29 x :=
  missing_iff check_d7b78ac9e847_29 x
example : tests check_d7b78ac9e847_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第四十三条（节选）　劳动保障行政部门、财政部门、地方税务机关应当加强协作，建立信息共享和工作配合机制。
并列两项任务
-/
def check_e81b1a594a42_43 : Rule := ⟨"劳动保障行政部门、财政部门、地方税务机关", "加强协作", "建立信息共享和工作配合机制", []⟩
theorem rule_e81b1a594a42_43 (x : Record) :
    review check_e81b1a594a42_43 x = .missing ↔ gap check_e81b1a594a42_43 x :=
  missing_iff check_e81b1a594a42_43 x
example : tests check_e81b1a594a42_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第十九条（节选）　港航管理机构、收费航道经营管理者应当加强对航道的养护，保障航道安全畅通。
并列两项任务
-/
def check_ca370df2a79b_19 : Rule := ⟨"港航管理机构、收费航道经营管理者", "加强对航道的养护", "保障航道安全畅通", []⟩
theorem rule_ca370df2a79b_19 (x : Record) :
    review check_ca370df2a79b_19 x = .missing ↔ gap check_ca370df2a79b_19 x :=
  missing_iff check_ca370df2a79b_19 x
example : tests check_ca370df2a79b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第三十七条（节选）　铁路运输企业应当制定自然灾害、事故灾难、公共卫生和社会安全等突发事件应急预案，定期开展应急演练；
并列两项任务
-/
def check_e87d283d2616_37 : Rule := ⟨"铁路运输企业", "制定自然灾害、事故灾难、公共卫生和社会安全等突发事件应急预案", "定期开展应急演练", []⟩
theorem rule_e87d283d2616_37 (x : Record) :
    review check_e87d283d2616_37 x = .missing ↔ gap check_e87d283d2616_37 x :=
  missing_iff check_e87d283d2616_37 x
example : tests check_e87d283d2616_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第二十七条（节选）　县级以上人民政府防汛防台抗旱指挥机构以及应急管理、水行政、自然资源、住房城乡建设、农业农村、气象等主管部门应当加强洪涝、台风、干旱等自然灾害风险形势分析，建立健全自然灾害风险会商研判和提示机制。
并列两项任务
-/
def check_95084866da84_27 : Rule := ⟨"县级以上人民政府防汛防台抗旱指挥机构以及应急管理、水行政、自然资源、住房城乡建设、农业农村、气象等主管部门", "加强洪涝、台风、干旱等自然灾害风险形势分析", "建立健全自然灾害风险会商研判和提示机制", []⟩
theorem rule_95084866da84_27 (x : Record) :
    review check_95084866da84_27 x = .missing ↔ gap check_95084866da84_27 x :=
  missing_iff check_95084866da84_27 x
example : tests check_95084866da84_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第四条（节选）　各级人民代表大会、县级以上人民代表大会常务委员会应当依法履行预算审查监督职责，建立健全预算审查监督制度，加强预算审查监督机构和队伍建设。
并列三项任务
-/
def check_010f64d20836_4 : Rule := ⟨"各级人民代表大会、县级以上人民代表大会常务委员会", "依法履行预算审查监督职责", "建立健全预算审查监督制度", ["加强预算审查监督机构和队伍建设"]⟩
theorem rule_010f64d20836_4 (x : Record) :
    review check_010f64d20836_4 x = .missing ↔ gap check_010f64d20836_4 x :=
  missing_iff check_010f64d20836_4 x
example : tests check_010f64d20836_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第三十七条（节选）　省生态环境、水行政等有关部门以及流域、区域有关人民政府应当建立健全执法协作机制，提高跨界饮用水水污染防治监督管理水平。
并列两项任务
-/
def check_438db5583ffe_37 : Rule := ⟨"省生态环境、水行政等有关部门以及流域、区域有关人民政府", "建立健全执法协作机制", "提高跨界饮用水水污染防治监督管理水平", []⟩
theorem rule_438db5583ffe_37 (x : Record) :
    review check_438db5583ffe_37 x = .missing ↔ gap check_438db5583ffe_37 x :=
  missing_iff check_438db5583ffe_37 x
example : tests check_438db5583ffe_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第十七条（节选）　县级以上人民政府应当落实外商投资准入前国民待遇加负面清单管理制度和跨境服务贸易负面清单管理制度，推进贸易和投资自由化便利化；
并列两项任务
-/
def check_968e59c30dc9_17 : Rule := ⟨"县级以上人民政府", "落实外商投资准入前国民待遇加负面清单管理制度和跨境服务贸易负面清单管理制度", "推进贸易和投资自由化便利化", []⟩
theorem rule_968e59c30dc9_17 (x : Record) :
    review check_968e59c30dc9_17 x = .missing ↔ gap check_968e59c30dc9_17 x :=
  missing_iff check_968e59c30dc9_17 x
example : tests check_968e59c30dc9_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第四十一条（节选）　县级以上人民政府应当探索建立以家庭为单位的抚养负担评估制度，完善和落实积极生育支持政策；
并列两项任务
-/
def check_968e59c30dc9_41 : Rule := ⟨"县级以上人民政府", "探索建立以家庭为单位的抚养负担评估制度", "完善和落实积极生育支持政策", []⟩
theorem rule_968e59c30dc9_41 (x : Record) :
    review check_968e59c30dc9_41 x = .missing ↔ gap check_968e59c30dc9_41 x :=
  missing_iff check_968e59c30dc9_41 x
example : tests check_968e59c30dc9_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第五十七条（节选）　县级以上人民政府和有关部门、单位应当推进文化惠民活动，引导优秀文艺作品进基层展演、展示、展映、展播；
并列两项任务
-/
def check_968e59c30dc9_57 : Rule := ⟨"县级以上人民政府和有关部门、单位", "推进文化惠民活动", "引导优秀文艺作品进基层展演、展示、展映、展播", []⟩
theorem rule_968e59c30dc9_57 (x : Record) :
    review check_968e59c30dc9_57 x = .missing ↔ gap check_968e59c30dc9_57 x :=
  missing_iff check_968e59c30dc9_57 x
example : tests check_968e59c30dc9_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第六十一条（节选）　省、设区的市人民政府及有关部门应当采取措施，推动生态经济绿色低碳先行示范，推进能源、工业、建筑、交通、农业、居民生活领域绿色低碳转型。
并列三项任务
-/
def check_968e59c30dc9_61 : Rule := ⟨"省、设区的市人民政府及有关部门", "采取措施", "推动生态经济绿色低碳先行示范", ["推进能源、工业、建筑、交通、农业、居民生活领域绿色低碳转型"]⟩
theorem rule_968e59c30dc9_61 (x : Record) :
    review check_968e59c30dc9_61 x = .missing ↔ gap check_968e59c30dc9_61 x :=
  missing_iff check_968e59c30dc9_61 x
example : tests check_968e59c30dc9_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第七十六条（节选）　县级以上人民政府应当完善国家工作人员激励机制，鼓励在示范区建设中担当作为、干事创业、大胆探索、先行先试；
并列两项任务
-/
def check_968e59c30dc9_76 : Rule := ⟨"县级以上人民政府", "完善国家工作人员激励机制", "鼓励在示范区建设中担当作为、干事创业、大胆探索、先行先试", []⟩
theorem rule_968e59c30dc9_76 (x : Record) :
    review check_968e59c30dc9_76 x = .missing ↔ gap check_968e59c30dc9_76 x :=
  missing_iff check_968e59c30dc9_76 x
example : tests check_968e59c30dc9_76 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
