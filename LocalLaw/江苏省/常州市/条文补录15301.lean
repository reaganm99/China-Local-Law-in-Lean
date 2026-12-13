import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第七十七条（节选）　市、县级市（区）人民政府应当加强执法管理进住宅小区的监督检查，建立监督评价机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b8e68550ffb2_77 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "加强执法管理进住宅小区的监督检查，建立监督评价机制", .duty⟩
theorem rule_b8e68550ffb2_77 (e : Evidence) :
    review check_b8e68550ffb2_77 e = outcome check_b8e68550ffb2_77.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8e68550ffb2_77.context = .yes ∧ e.party check_b8e68550ffb2_77.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8e68550ffb2_77.action = .yes ∧ qualification check_b8e68550ffb2_77 e = .yes :=
  review_iff check_b8e68550ffb2_77 e
example : tests check_b8e68550ffb2_77 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第三十七条（节选）　公共汽车客运经营企业应当结合岗位劳动强度和技术等级，建立健全职工工资、福利待遇与本地经济社会发展水平、劳动力市场价格相适应的调整机制，依法为从业人员办理社会保险，保障从业人员休息休假的权利，关爱从业人员心理健康，及时进行干预、疏导和调节，落实有关劳动保护法律、法规与政策。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f610e5a9c0ba_37 : Rule :=
  ⟨"公共汽车客运经营企业", "公共汽车客运经营企业", "", "结合岗位劳动强度和技术等级，建立健全职工工资、福利待遇与本地经济社会发展水平、劳动力市场价格相适应的调整机制，依法为从业人员办理社会保险，保障从业人员休息休假的权利，关爱从业人员心理健康，及时进行干预、疏导和调节，落实有关劳动保护法律、法规与政策", .duty⟩
theorem rule_f610e5a9c0ba_37 (e : Evidence) :
    review check_f610e5a9c0ba_37 e = outcome check_f610e5a9c0ba_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f610e5a9c0ba_37.context = .yes ∧ e.party check_f610e5a9c0ba_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f610e5a9c0ba_37.action = .yes ∧ qualification check_f610e5a9c0ba_37 e = .yes :=
  review_iff check_f610e5a9c0ba_37 e
example : tests check_f610e5a9c0ba_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第二十五条（节选）　销售犬只的，应当如实记录犬只的品种、数量和买受人信息，告知买受人本市养犬管理的相关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c36c09a03563_25 : Rule :=
  ⟨"销售犬只的，", "本分句依上下文确定的适用主体", "如实", "记录犬只的品种、数量和买受人信息，告知买受人本市养犬管理的相关规定", .duty⟩
theorem rule_c36c09a03563_25 (e : Evidence) :
    review check_c36c09a03563_25 e = outcome check_c36c09a03563_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c36c09a03563_25.context = .yes ∧ e.party check_c36c09a03563_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c36c09a03563_25.action = .yes ∧ qualification check_c36c09a03563_25 e = .yes :=
  review_iff check_c36c09a03563_25 e
example : tests check_c36c09a03563_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第十五条（节选）　历史文化名城、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑等保护规划的编制，应当注重整体保护，保持和延续传统格局、历史风貌和空间尺度；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b939f66f4944_15 : Rule :=
  ⟨"历史文化名城、历史文化街区、历史文化名镇、历史文化名村、中国传统村落、历史地段和历史建筑等保护规划的编制，", "本分句依上下文确定的适用主体", "", "注重整体保护，保持和延续传统格局、历史风貌和空间尺度", .duty⟩
theorem rule_b939f66f4944_15 (e : Evidence) :
    review check_b939f66f4944_15 e = outcome check_b939f66f4944_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b939f66f4944_15.context = .yes ∧ e.party check_b939f66f4944_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b939f66f4944_15.action = .yes ∧ qualification check_b939f66f4944_15 e = .yes :=
  review_iff check_b939f66f4944_15 e
example : tests check_b939f66f4944_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第四十条（节选）　对历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段保护范围内，除文物保护单位、不可移动文物和历史建筑之外的建筑物、构筑物，应当进行分类保护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b939f66f4944_40 : Rule :=
  ⟨"对历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段保护范围内，除文物保护单位、不可移动文物和历史建筑之外的建筑物、构筑物，", "本分句依上下文确定的适用主体", "", "进行分类保护", .duty⟩
theorem rule_b939f66f4944_40 (e : Evidence) :
    review check_b939f66f4944_40 e = outcome check_b939f66f4944_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_b939f66f4944_40.context = .yes ∧ e.party check_b939f66f4944_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b939f66f4944_40.action = .yes ∧ qualification check_b939f66f4944_40 e = .yes :=
  review_iff check_b939f66f4944_40 e
example : tests check_b939f66f4944_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第十八条（节选）　进行地下管线工程建设的，建设单位应当依法办理施工许可手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_365cc74902ec_18 : Rule :=
  ⟨"进行地下管线工程建设的", "建设单位", "依法", "办理施工许可手续", .duty⟩
theorem rule_365cc74902ec_18 (e : Evidence) :
    review check_365cc74902ec_18 e = outcome check_365cc74902ec_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_365cc74902ec_18.context = .yes ∧ e.party check_365cc74902ec_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_365cc74902ec_18.action = .yes ∧ qualification check_365cc74902ec_18 e = .yes :=
  review_iff check_365cc74902ec_18 e
example : tests check_365cc74902ec_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第十六条（节选）　市民政部门应当会同市自然资源和规划、住房城乡建设、市场监督管理等部门，制定社区养老服务设施建设标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6849e1409f67_16 : Rule :=
  ⟨"市民政部门", "市民政部门", "", "会同市自然资源和规划、住房城乡建设、市场监督管理等部门，制定社区养老服务设施建设标准", .duty⟩
theorem rule_6849e1409f67_16 (e : Evidence) :
    review check_6849e1409f67_16 e = outcome check_6849e1409f67_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6849e1409f67_16.context = .yes ∧ e.party check_6849e1409f67_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6849e1409f67_16.action = .yes ∧ qualification check_6849e1409f67_16 e = .yes :=
  review_iff check_6849e1409f67_16 e
example : tests check_6849e1409f67_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三条（节选）　居民住宅区消防安全工作应当贯彻预防为主、防消结合的方针，坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，纳入基层治理体系，构建共建共治共享的消防安全体系。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_245a87d91a38_3 : Rule :=
  ⟨"居民住宅区消防安全工作", "居民住宅区消防安全工作", "", "贯彻预防为主、防消结合的方针，坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，纳入基层治理体系，构建共建共治共享的消防安全体系", .duty⟩
theorem rule_245a87d91a38_3 (e : Evidence) :
    review check_245a87d91a38_3 e = outcome check_245a87d91a38_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_245a87d91a38_3.context = .yes ∧ e.party check_245a87d91a38_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_245a87d91a38_3.action = .yes ∧ qualification check_245a87d91a38_3 e = .yes :=
  review_iff check_245a87d91a38_3 e
example : tests check_245a87d91a38_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第二十条（节选）　维护保养检测机构名称、联系方式应当长期公布、及时更新；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_245a87d91a38_20 : Rule :=
  ⟨"维护保养检测机构名称、联系方式", "本分句依上下文确定的适用主体", "", "长期公布、及时更新", .duty⟩
theorem rule_245a87d91a38_20 (e : Evidence) :
    review check_245a87d91a38_20 e = outcome check_245a87d91a38_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_245a87d91a38_20.context = .yes ∧ e.party check_245a87d91a38_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_245a87d91a38_20.action = .yes ∧ qualification check_245a87d91a38_20 e = .yes :=
  review_iff check_245a87d91a38_20 e
example : tests check_245a87d91a38_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第二十九条（节选）　教育、公安、城市管理、生态环境、商务、卫生健康、市场监管、互联网信息管理等部门应当在各自职责范围内推动行业文明行为建设，及时制止和纠正不文明行为，依法查处违法行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7972025b1b45_29 : Rule :=
  ⟨"教育、公安、城市管理、生态环境、商务、卫生健康、市场监管、互联网信息管理等部门", "教育、公安、城市管理、生态环境、商务、卫生健康、市场监管、互联网信息管理等部门", "", "在各自职责范围内推动行业文明行为建设，及时制止和纠正不文明行为，依法查处违法行为", .duty⟩
theorem rule_7972025b1b45_29 (e : Evidence) :
    review check_7972025b1b45_29 e = outcome check_7972025b1b45_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7972025b1b45_29.context = .yes ∧ e.party check_7972025b1b45_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7972025b1b45_29.action = .yes ∧ qualification check_7972025b1b45_29 e = .yes :=
  review_iff check_7972025b1b45_29 e
example : tests check_7972025b1b45_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第四十三条（节选）　市、县级市（区）人民政府应当合理规划本区域农业产业布局，支持高标准生态农田、水产养殖等基础设施建设，推进农业绿色发展，减少农业面源污染，转变农业发展方式。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_16696d088346_43 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "合理规划本区域农业产业布局，支持高标准生态农田、水产养殖等基础设施建设，推进农业绿色发展，减少农业面源污染，转变农业发展方式", .duty⟩
theorem rule_16696d088346_43 (e : Evidence) :
    review check_16696d088346_43 e = outcome check_16696d088346_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_16696d088346_43.context = .yes ∧ e.party check_16696d088346_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16696d088346_43.action = .yes ∧ qualification check_16696d088346_43 e = .yes :=
  review_iff check_16696d088346_43 e
example : tests check_16696d088346_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第十六条（节选）　确因保护需要，无法按照现行标准和规范设置的，消防救援机构应当会同有关部门和单位制订相应的防火安全保障方案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_26eddc1a7457_16 : Rule :=
  ⟨"确因保护需要，无法按照现行标准和规范设置的", "消防救援机构", "", "会同有关部门和单位制订相应的防火安全保障方案", .duty⟩
theorem rule_26eddc1a7457_16 (e : Evidence) :
    review check_26eddc1a7457_16 e = outcome check_26eddc1a7457_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_26eddc1a7457_16.context = .yes ∧ e.party check_26eddc1a7457_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_26eddc1a7457_16.action = .yes ∧ qualification check_26eddc1a7457_16 e = .yes :=
  review_iff check_26eddc1a7457_16 e
example : tests check_26eddc1a7457_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第五十一条（节选）　现场救援完成后，电梯维护保养单位应当对电梯进行检修，排除故障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_31a59af7b458_51 : Rule :=
  ⟨"现场救援完成后", "电梯维护保养单位", "", "对电梯进行检修，排除故障", .duty⟩
theorem rule_31a59af7b458_51 (e : Evidence) :
    review check_31a59af7b458_51 e = outcome check_31a59af7b458_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_31a59af7b458_51.context = .yes ∧ e.party check_31a59af7b458_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31a59af7b458_51.action = .yes ∧ qualification check_31a59af7b458_51 e = .yes :=
  review_iff check_31a59af7b458_51 e
example : tests check_31a59af7b458_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十八条（节选）　市、县级市（区）人民政府应当完善科技创新国际交流合作机制，积极参与“一带一路”科技创新行动计划，融入全球科技创新网络。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b13862ed2e0b_48 : Rule :=
  ⟨"市、县级市（区）人民政府", "市、县级市（区）人民政府", "", "完善科技创新国际交流合作机制，积极参与“一带一路”科技创新行动计划，融入全球科技创新网络", .duty⟩
theorem rule_b13862ed2e0b_48 (e : Evidence) :
    review check_b13862ed2e0b_48 e = outcome check_b13862ed2e0b_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_b13862ed2e0b_48.context = .yes ∧ e.party check_b13862ed2e0b_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b13862ed2e0b_48.action = .yes ∧ qualification check_b13862ed2e0b_48 e = .yes :=
  review_iff check_b13862ed2e0b_48 e
example : tests check_b13862ed2e0b_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第十六条（节选）　轨道交通工程开工前，市公安机关交通管理部门应当会同市住房城乡建设、交通运输、城市管理等有关部门和轨道交通经营单位编制交通组织方案，避免或者减少对城市交通造成的影响，并将方案提前向社会公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29712bb6cde3_16 : Rule :=
  ⟨"轨道交通工程开工前", "市公安机关交通管理部门", "", "会同市住房城乡建设、交通运输、城市管理等有关部门和轨道交通经营单位编制交通组织方案，避免或者减少对城市交通造成的影响，并将方案提前向社会公告", .duty⟩
theorem rule_29712bb6cde3_16 (e : Evidence) :
    review check_29712bb6cde3_16 e = outcome check_29712bb6cde3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_29712bb6cde3_16.context = .yes ∧ e.party check_29712bb6cde3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29712bb6cde3_16.action = .yes ∧ qualification check_29712bb6cde3_16 e = .yes :=
  review_iff check_29712bb6cde3_16 e
example : tests check_29712bb6cde3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d6df12f3272
原文节选
第三十四条（节选）　乘客进站乘车应当遵守乘客守则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29712bb6cde3_34 : Rule :=
  ⟨"乘客进站乘车", "本分句依上下文确定的适用主体", "", "遵守乘客守则", .duty⟩
theorem rule_29712bb6cde3_34 (e : Evidence) :
    review check_29712bb6cde3_34 e = outcome check_29712bb6cde3_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_29712bb6cde3_34.context = .yes ∧ e.party check_29712bb6cde3_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29712bb6cde3_34.action = .yes ∧ qualification check_29712bb6cde3_34 e = .yes :=
  review_iff check_29712bb6cde3_34 e
example : tests check_29712bb6cde3_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第三十八条（节选）　发生道路交通事故造成车辆损坏或者在道路上散落物品，妨碍其他车辆正常通行的，当事人应当听从交通警察指令，及时将车辆、物品移至不妨碍交通的地点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_924585373bff_38 : Rule :=
  ⟨"发生道路交通事故造成车辆损坏或者在道路上散落物品，妨碍其他车辆正常通行的", "当事人", "", "听从交通警察指令，及时将车辆、物品移至不妨碍交通的地点", .duty⟩
theorem rule_924585373bff_38 (e : Evidence) :
    review check_924585373bff_38 e = outcome check_924585373bff_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_924585373bff_38.context = .yes ∧ e.party check_924585373bff_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_924585373bff_38.action = .yes ∧ qualification check_924585373bff_38 e = .yes :=
  review_iff check_924585373bff_38 e
example : tests check_924585373bff_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十二条（节选）　公安机关交通管理部门根据道路交通安全管理工作需要，可以聘用警务辅助人员。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_924585373bff_52 : Rule :=
  ⟨"公安机关交通管理部门根据道路交通安全管理工作需要，", "本分句依上下文确定的适用主体", "", "聘用警务辅助人员", .choice⟩
theorem rule_924585373bff_52 (e : Evidence) :
    review check_924585373bff_52 e = outcome check_924585373bff_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_924585373bff_52.context = .yes ∧ e.party check_924585373bff_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_924585373bff_52.action = .yes ∧ qualification check_924585373bff_52 e = .yes :=
  review_iff check_924585373bff_52 e
example : tests check_924585373bff_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十三条（节选）　公安机关交通管理部门应当公开办事制度和办事程序，简化办事手续，推行预约、“一站式”服务等便民措施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_924585373bff_53 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "公开办事制度和办事程序，简化办事手续，推行预约、“一站式”服务等便民措施", .duty⟩
theorem rule_924585373bff_53 (e : Evidence) :
    review check_924585373bff_53 e = outcome check_924585373bff_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_924585373bff_53.context = .yes ∧ e.party check_924585373bff_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_924585373bff_53.action = .yes ∧ qualification check_924585373bff_53 e = .yes :=
  review_iff check_924585373bff_53 e
example : tests check_924585373bff_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
