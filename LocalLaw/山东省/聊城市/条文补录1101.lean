import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第四条（节选）　市、县（市、区）人民政府教育和体育部门应当采取措施，扶持、保障体育社会组织发展。
并列两项任务
-/
def check_b5d95046d618_4 : Rule := ⟨"市、县（市、区）人民政府教育和体育部门", "采取措施", "扶持、保障体育社会组织发展", []⟩
theorem rule_b5d95046d618_4 (x : Record) :
    review check_b5d95046d618_4 x = .missing ↔ gap check_b5d95046d618_4 x :=
  missing_iff check_b5d95046d618_4 x
example : tests check_b5d95046d618_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二十五条（节选）　教育和体育、人力资源社会保障部门应当拓宽退役运动员就业安置渠道，做好就业安置工作。
并列两项任务
-/
def check_b5d95046d618_25 : Rule := ⟨"教育和体育、人力资源社会保障部门", "拓宽退役运动员就业安置渠道", "做好就业安置工作", []⟩
theorem rule_b5d95046d618_25 (x : Record) :
    review check_b5d95046d618_25 x = .missing ↔ gap check_b5d95046d618_25 x :=
  missing_iff check_b5d95046d618_25 x
example : tests check_b5d95046d618_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当规范引导体育产业园区、体育运动类特色小镇等建设，促进体育产业集聚发展。
并列两项任务
-/
def check_b5d95046d618_26 : Rule := ⟨"市、县（市、区）人民政府", "规范引导体育产业园区、体育运动类特色小镇等建设", "促进体育产业集聚发展", []⟩
theorem rule_b5d95046d618_26 (x : Record) :
    review check_b5d95046d618_26 x = .missing ↔ gap check_b5d95046d618_26 x :=
  missing_iff check_b5d95046d618_26 x
example : tests check_b5d95046d618_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当统筹公共体育设施与应急避难场所的建设，加强公共体育设施的突发事件应对和防灾避险功能。
并列两项任务
-/
def check_b5d95046d618_33 : Rule := ⟨"市、县（市、区）人民政府", "统筹公共体育设施与应急避难场所的建设", "加强公共体育设施的突发事件应对和防灾避险功能", []⟩
theorem rule_b5d95046d618_33 (x : Record) :
    review check_b5d95046d618_33 x = .missing ↔ gap check_b5d95046d618_33 x :=
  missing_iff check_b5d95046d618_33 x
example : tests check_b5d95046d618_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08
原文节选
第四十六条（节选）　教育和体育、公安、卫生健康、行政审批服务、市场监督管理、大数据、消防救援等部门应当依法履行监督管理职责，加强体育赛事、体育市场等监管信息共享。
并列两项任务
-/
def check_b5d95046d618_46 : Rule := ⟨"教育和体育、公安、卫生健康、行政审批服务、市场监督管理、大数据、消防救援等部门", "依法履行监督管理职责", "加强体育赛事、体育市场等监管信息共享", []⟩
theorem rule_b5d95046d618_46 (x : Record) :
    review check_b5d95046d618_46 x = .missing ↔ gap check_b5d95046d618_46 x :=
  missing_iff check_b5d95046d618_46 x
example : tests check_b5d95046d618_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第五条（节选）　市、县（市、区）人民政府古树名木主管部门应当加强对古树名木保护管理的研究，推广应用科研成果，探索现代化、智能化、信息化保护管理模式，提高保护管理水平。
并列四项任务
-/
def check_2933b2590f2b_5 : Rule := ⟨"市、县（市、区）人民政府古树名木主管部门", "加强对古树名木保护管理的研究", "推广应用科研成果", ["探索现代化、智能化、信息化保护管理模式", "提高保护管理水平"]⟩
theorem rule_2933b2590f2b_5 (x : Record) :
    review check_2933b2590f2b_5 x = .missing ↔ gap check_2933b2590f2b_5 x :=
  missing_iff check_2933b2590f2b_5 x
example : tests check_2933b2590f2b_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第六条（节选）　市、县（市、区）人民政府古树名木主管部门应当普及古树名木保护的法律法规和科学知识，加强古树名木以及古树后备资源保护的宣传教育。
并列两项任务
-/
def check_2933b2590f2b_6 : Rule := ⟨"市、县（市、区）人民政府古树名木主管部门", "普及古树名木保护的法律法规和科学知识", "加强古树名木以及古树后备资源保护的宣传教育", []⟩
theorem rule_2933b2590f2b_6 (x : Record) :
    review check_2933b2590f2b_6 x = .missing ↔ gap check_2933b2590f2b_6 x :=
  missing_iff check_2933b2590f2b_6 x
example : tests check_2933b2590f2b_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第二十条（节选）　市、县（市、区）人民政府应当制定、实施散煤治理方案，采取科学合理的治理方式和治理模式，加强散煤清洁化治理，推进煤炭清洁高效利用。
并列四项任务
-/
def check_f51297b3b9c9_20 : Rule := ⟨"市、县（市、区）人民政府", "制定、实施散煤治理方案", "采取科学合理的治理方式和治理模式", ["加强散煤清洁化治理", "推进煤炭清洁高效利用"]⟩
theorem rule_f51297b3b9c9_20 (x : Record) :
    review check_f51297b3b9c9_20 x = .missing ↔ gap check_f51297b3b9c9_20 x :=
  missing_iff check_f51297b3b9c9_20 x
example : tests check_f51297b3b9c9_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三十六条（节选）　机动车排放检验机构应当公开检验资格、制度、程序、检验方法、污染物排放限值、收费标准、监督投诉电话，接受社会监督。
并列两项任务
-/
def check_f51297b3b9c9_36 : Rule := ⟨"机动车排放检验机构", "公开检验资格、制度、程序、检验方法、污染物排放限值、收费标准、监督投诉电话", "接受社会监督", []⟩
theorem rule_f51297b3b9c9_36 (x : Record) :
    review check_f51297b3b9c9_36 x = .missing ↔ gap check_f51297b3b9c9_36 x :=
  missing_iff check_f51297b3b9c9_36 x
example : tests check_f51297b3b9c9_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a
原文节选
第七条（节选）　涉及户外广告设施、招牌设置的协会、商会等社会组织应当加强行业自律，引导会员依法从事户外广告设施和招牌设置活动，积极参与配合户外广告设施和招牌设置管理的相关工作。
并列三项任务
-/
def check_6686af0e959d_7 : Rule := ⟨"涉及户外广告设施、招牌设置的协会、商会等社会组织", "加强行业自律", "引导会员依法从事户外广告设施和招牌设置活动", ["积极参与配合户外广告设施和招牌设置管理的相关工作"]⟩
theorem rule_6686af0e959d_7 (x : Record) :
    review check_6686af0e959d_7 x = .missing ↔ gap check_6686af0e959d_7 x :=
  missing_iff check_6686af0e959d_7 x
example : tests check_6686af0e959d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十五条（节选）　文化和旅游主管部门应当加强文明旅游宣传教育，引导旅游经营者、旅游从业人员和旅游者自觉遵守文明旅游行为规范，制止不文明旅游行为，查处旅游违法行为。
并列四项任务
-/
def check_fe26c23acc48_35 : Rule := ⟨"文化和旅游主管部门", "加强文明旅游宣传教育", "引导旅游经营者、旅游从业人员和旅游者自觉遵守文明旅游行为规范", ["制止不文明旅游行为", "查处旅游违法行为"]⟩
theorem rule_fe26c23acc48_35 (x : Record) :
    review check_fe26c23acc48_35 x = .missing ↔ gap check_fe26c23acc48_35 x :=
  missing_iff check_fe26c23acc48_35 x
example : tests check_fe26c23acc48_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十六条（节选）　市人民政府和大运河沿线县（市、区）人民政府应当加强大运河（聊城段）文物保护管理，组织编制大运河文物保护管理专项规划，明确大运河文物保护管理重点和分类保护管理措施。
并列三项任务
-/
def check_306def16cd77_26 : Rule := ⟨"市人民政府和大运河沿线县（市、区）人民政府", "加强大运河（聊城段）文物保护管理", "组织编制大运河文物保护管理专项规划", ["明确大运河文物保护管理重点和分类保护管理措施"]⟩
theorem rule_306def16cd77_26 (x : Record) :
    review check_306def16cd77_26 x = .missing ↔ gap check_306def16cd77_26 x :=
  missing_iff check_306def16cd77_26 x
example : tests check_306def16cd77_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当统筹好文物保护与经济社会发展，推动文物资源利用与文化旅游深度融合，推进文物合理适度利用。
并列三项任务
-/
def check_306def16cd77_35 : Rule := ⟨"市、县（市、区）人民政府", "统筹好文物保护与经济社会发展", "推动文物资源利用与文化旅游深度融合", ["推进文物合理适度利用"]⟩
theorem rule_306def16cd77_35 (x : Record) :
    review check_306def16cd77_35 x = .missing ↔ gap check_306def16cd77_35 x :=
  missing_iff check_306def16cd77_35 x
example : tests check_306def16cd77_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当建立文物保护管理议事协调机制，协调、解决涉及文物保护管理的重大事项。
并列两项任务
-/
def check_306def16cd77_36 : Rule := ⟨"市、县（市、区）人民政府", "建立文物保护管理议事协调机制", "协调、解决涉及文物保护管理的重大事项", []⟩
theorem rule_306def16cd77_36 (x : Record) :
    review check_306def16cd77_36 x = .missing ↔ gap check_306def16cd77_36 x :=
  missing_iff check_306def16cd77_36 x
example : tests check_306def16cd77_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第二十八条（节选）　市、县（市、区）、乡镇人民政府应当加强农村环境卫生综合治理，统筹规划、建设农村污水、垃圾处理设施，合理安排资金使用和项目建设。
并列三项任务
-/
def check_c05b328b2e02_28 : Rule := ⟨"市、县（市、区）、乡镇人民政府", "加强农村环境卫生综合治理", "统筹规划、建设农村污水、垃圾处理设施", ["合理安排资金使用和项目建设"]⟩
theorem rule_c05b328b2e02_28 (x : Record) :
    review check_c05b328b2e02_28 x = .missing ↔ gap check_c05b328b2e02_28 x :=
  missing_iff check_c05b328b2e02_28 x
example : tests check_c05b328b2e02_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第五十一条（节选）　市、县（市、区）人民政府应当组织有关部门对自然退化和遭到破坏的湿地进行科学评估，采取栖息地营造、野生生物恢复、水源补充、水体交换、退耕（垦）还湿、污染防治、生物防控等相应措施进行修复。
并列两项任务
-/
def check_c05b328b2e02_51 : Rule := ⟨"市、县（市、区）人民政府", "组织有关部门对自然退化和遭到破坏的湿地进行科学评估", "采取栖息地营造、野生生物恢复、水源补充、水体交换、退耕（垦）还湿、污染防治、生物防控等相应措施进行修复", []⟩
theorem rule_c05b328b2e02_51 (x : Record) :
    review check_c05b328b2e02_51 x = .missing ↔ gap check_c05b328b2e02_51 x :=
  missing_iff check_c05b328b2e02_51 x
example : tests check_c05b328b2e02_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第二十条（节选）　施工单位应当建立健全施工现场消防安全管理制度，落实消防安全责任，加强用火、用电、用气以及可燃物、易燃易爆危险品管理。
并列三项任务
-/
def check_3c46f8904565_20 : Rule := ⟨"施工单位", "建立健全施工现场消防安全管理制度", "落实消防安全责任", ["加强用火、用电、用气以及可燃物、易燃易爆危险品管理"]⟩
theorem rule_3c46f8904565_20 (x : Record) :
    review check_3c46f8904565_20 x = .missing ↔ gap check_3c46f8904565_20 x :=
  missing_iff check_3c46f8904565_20 x
example : tests check_3c46f8904565_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第四条（节选）　县（市、区）人民政府应当建立物业服务第三方评估制度，组织物业管理联合执法，统筹推进辖区内物业管理工作，协调解决辖区内物业管理重大问题。
并列四项任务
-/
def check_1d5ed61d42c6_4 : Rule := ⟨"县（市、区）人民政府", "建立物业服务第三方评估制度", "组织物业管理联合执法", ["统筹推进辖区内物业管理工作", "协调解决辖区内物业管理重大问题"]⟩
theorem rule_1d5ed61d42c6_4 (x : Record) :
    review check_1d5ed61d42c6_4 x = .missing ↔ gap check_1d5ed61d42c6_4 x :=
  missing_iff check_1d5ed61d42c6_4 x
example : tests check_1d5ed61d42c6_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第七条（节选）　业主应当遵守应急措施管理规定，配合物业服务人落实管控要求。
并列两项任务
-/
def check_1d5ed61d42c6_7 : Rule := ⟨"业主", "遵守应急措施管理规定", "配合物业服务人落实管控要求", []⟩
theorem rule_1d5ed61d42c6_7 (x : Record) :
    review check_1d5ed61d42c6_7 x = .missing ↔ gap check_1d5ed61d42c6_7 x :=
  missing_iff check_1d5ed61d42c6_7 x
example : tests check_1d5ed61d42c6_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第三十五条（节选）　县（市、区）人民政府住房城乡建设主管部门应当建立物业服务人信用档案，开展物业服务人信用评价。
并列两项任务
-/
def check_1d5ed61d42c6_35 : Rule := ⟨"县（市、区）人民政府住房城乡建设主管部门", "建立物业服务人信用档案", "开展物业服务人信用评价", []⟩
theorem rule_1d5ed61d42c6_35 (x : Record) :
    review check_1d5ed61d42c6_35 x = .missing ↔ gap check_1d5ed61d42c6_35 x :=
  missing_iff check_1d5ed61d42c6_35 x
example : tests check_1d5ed61d42c6_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第三十八条（节选）　市人民政府住房城乡建设主管部门应当制定普通住宅前期物业服务等级标准，明确服务标准和服务内容。
并列两项任务
-/
def check_1d5ed61d42c6_38 : Rule := ⟨"市人民政府住房城乡建设主管部门", "制定普通住宅前期物业服务等级标准", "明确服务标准和服务内容", []⟩
theorem rule_1d5ed61d42c6_38 (x : Record) :
    review check_1d5ed61d42c6_38 x = .missing ↔ gap check_1d5ed61d42c6_38 x :=
  missing_iff check_1d5ed61d42c6_38 x
example : tests check_1d5ed61d42c6_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当建立道路交通事故应急救援体系、道路交通事故应急专业队伍和专家队伍，健全公安、应急管理、消防救援、卫生健康、交通运输、生态环境等部门联动的交通事故应急救援机制。
并列两项任务
-/
def check_c558358b5288_47 : Rule := ⟨"市、县（市、区）人民政府", "建立道路交通事故应急救援体系、道路交通事故应急专业队伍和专家队伍", "健全公安、应急管理、消防救援、卫生健康、交通运输、生态环境等部门联动的交通事故应急救援机制", []⟩
theorem rule_c558358b5288_47 (x : Record) :
    review check_c558358b5288_47 x = .missing ↔ gap check_c558358b5288_47 x :=
  missing_iff check_c558358b5288_47 x
example : tests check_c558358b5288_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十八条（节选）　市、县（市、区）人民政府应当采取措施，扶持节水技术、设备和产品的研究开发、推广和应用，推动节水技术创新和成果转化，培育和发展节水产业。
并列四项任务
-/
def check_6f6df8c23dc0_18 : Rule := ⟨"市、县（市、区）人民政府", "采取措施", "扶持节水技术、设备和产品的研究开发、推广和应用", ["推动节水技术创新和成果转化", "培育和发展节水产业"]⟩
theorem rule_6f6df8c23dc0_18 (x : Record) :
    review check_6f6df8c23dc0_18 x = .missing ↔ gap check_6f6df8c23dc0_18 x :=
  missing_iff check_6f6df8c23dc0_18 x
example : tests check_6f6df8c23dc0_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
