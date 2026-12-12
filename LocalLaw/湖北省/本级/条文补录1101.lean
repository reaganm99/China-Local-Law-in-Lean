import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第六十一条（节选）　当事人应当配合国家安全审查工作，提供必要的材料和信息。
并列两项任务
-/
def check_42a3bf1a96dd_61 : Rule := ⟨"当事人", "配合国家安全审查工作", "提供必要的材料和信息", []⟩
theorem rule_42a3bf1a96dd_61 (x : Record) :
    review check_42a3bf1a96dd_61 x = .missing ↔ gap check_42a3bf1a96dd_61 x :=
  missing_iff check_42a3bf1a96dd_61 x
example : tests check_42a3bf1a96dd_61 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第五十五条（节选）　县级以上人民政府中医药主管部门应当加强中医医疗机构信息化建设，提升中医医疗服务便利化程度；
并列两项任务
-/
def check_b4d0975baf0a_55 : Rule := ⟨"县级以上人民政府中医药主管部门", "加强中医医疗机构信息化建设", "提升中医医疗服务便利化程度", []⟩
theorem rule_b4d0975baf0a_55 (x : Record) :
    review check_b4d0975baf0a_55 x = .missing ↔ gap check_b4d0975baf0a_55 x :=
  missing_iff check_b4d0975baf0a_55 x
example : tests check_b4d0975baf0a_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十一条（节选）　寄宿制学校应当建立健全安全、卫生、生活等管理制度，保障寄宿学生的人身安全和身心健康。
并列两项任务
-/
def check_ff0a24b463c4_31 : Rule := ⟨"寄宿制学校", "建立健全安全、卫生、生活等管理制度", "保障寄宿学生的人身安全和身心健康", []⟩
theorem rule_ff0a24b463c4_31 (x : Record) :
    review check_ff0a24b463c4_31 x = .missing ↔ gap check_ff0a24b463c4_31 x :=
  missing_iff check_ff0a24b463c4_31 x
example : tests check_ff0a24b463c4_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第二十八条（节选）　省人民政府应当建立生态保护补偿机制，加大对重点生态功能区补偿力度。
并列两项任务
-/
def check_e980e999d395_28 : Rule := ⟨"省人民政府", "建立生态保护补偿机制", "加大对重点生态功能区补偿力度", []⟩
theorem rule_e980e999d395_28 (x : Record) :
    review check_e980e999d395_28 x = .missing ↔ gap check_e980e999d395_28 x :=
  missing_iff check_e980e999d395_28 x
example : tests check_e980e999d395_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第四十三条（节选）　省人民政府应当统筹县乡工作人员待遇标准，提高乡镇工作补贴标准，保障乡镇工作人员收入高于县级机关同职级人员水平；
并列三项任务
-/
def check_e980e999d395_43 : Rule := ⟨"省人民政府", "统筹县乡工作人员待遇标准", "提高乡镇工作补贴标准", ["保障乡镇工作人员收入高于县级机关同职级人员水平"]⟩
theorem rule_e980e999d395_43 (x : Record) :
    review check_e980e999d395_43 x = .missing ↔ gap check_e980e999d395_43 x :=
  missing_iff check_e980e999d395_43 x
example : tests check_e980e999d395_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第五十五条（节选）　省人民政府应当完善农业转移人口市民化财政支持政策，实施城镇建设用地增加规模与吸纳农业转移人口落户数量挂钩政策。
并列两项任务
-/
def check_e980e999d395_55 : Rule := ⟨"省人民政府", "完善农业转移人口市民化财政支持政策", "实施城镇建设用地增加规模与吸纳农业转移人口落户数量挂钩政策", []⟩
theorem rule_e980e999d395_55 (x : Record) :
    review check_e980e999d395_55 x = .missing ↔ gap check_e980e999d395_55 x :=
  missing_iff check_e980e999d395_55 x
example : tests check_e980e999d395_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第二十二条（节选）　乡镇人民代表大会应当配备工作人员，协助乡镇人民代表大会主席团及主席、副主席开展工作。
并列两项任务
-/
def check_520d7301fdcd_22 : Rule := ⟨"乡镇人民代表大会", "配备工作人员", "协助乡镇人民代表大会主席团及主席、副主席开展工作", []⟩
theorem rule_520d7301fdcd_22 (x : Record) :
    review check_520d7301fdcd_22 x = .missing ↔ gap check_520d7301fdcd_22 x :=
  missing_iff check_520d7301fdcd_22 x
example : tests check_520d7301fdcd_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第十八条（节选）　专门委员会应当建立健全联系代表工作机制，支持和保障代表依法履职；
并列两项任务
-/
def check_d82efa15a255_18 : Rule := ⟨"专门委员会", "建立健全联系代表工作机制", "支持和保障代表依法履职", []⟩
theorem rule_d82efa15a255_18 (x : Record) :
    review check_d82efa15a255_18 x = .missing ↔ gap check_d82efa15a255_18 x :=
  missing_iff check_d82efa15a255_18 x
example : tests check_d82efa15a255_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第十九条（节选）　县级以上人民政府企业负担监督主管部门和财政、物价、监察、审计等部门应当建立和完善受理企业负担监督举报、投诉制度，完善举报、投诉信息网络，加强相互之间的协调、配合。
并列三项任务
-/
def check_26ab622a738a_19 : Rule := ⟨"县级以上人民政府企业负担监督主管部门和财政、物价、监察、审计等部门", "建立和完善受理企业负担监督举报、投诉制度", "完善举报、投诉信息网络", ["加强相互之间的协调、配合"]⟩
theorem rule_26ab622a738a_19 (x : Record) :
    review check_26ab622a738a_19 x = .missing ↔ gap check_26ab622a738a_19 x :=
  missing_iff check_26ab622a738a_19 x
example : tests check_26ab622a738a_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第五条（节选）　县级以上人民政府及有关部门应当建立健全政府、市场、社会协同推进优化营商环境的机制，鼓励、支持和引导市场主体、社会组织和个人积极参与；
并列两项任务
-/
def check_fccf89162cd6_5 : Rule := ⟨"县级以上人民政府及有关部门", "建立健全政府、市场、社会协同推进优化营商环境的机制", "鼓励、支持和引导市场主体、社会组织和个人积极参与", []⟩
theorem rule_fccf89162cd6_5 (x : Record) :
    review check_fccf89162cd6_5 x = .missing ↔ gap check_fccf89162cd6_5 x :=
  missing_iff check_fccf89162cd6_5 x
example : tests check_fccf89162cd6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第二十条（节选）　县级以上人民政府及其交通运输等主管部门应当完善物流运输相关证照和许可办理程序，推动大宗货物和集装箱中长距离运输多式联运改革，优化大件运输跨地区并联许可服务；
并列三项任务
-/
def check_fccf89162cd6_20 : Rule := ⟨"县级以上人民政府及其交通运输等主管部门", "完善物流运输相关证照和许可办理程序", "推动大宗货物和集装箱中长距离运输多式联运改革", ["优化大件运输跨地区并联许可服务"]⟩
theorem rule_fccf89162cd6_20 (x : Record) :
    review check_fccf89162cd6_20 x = .missing ↔ gap check_fccf89162cd6_20 x :=
  missing_iff check_fccf89162cd6_20 x
example : tests check_fccf89162cd6_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第三十九条（节选）　县级以上人民政府及其人力资源和社会保障等主管部门应当建立健全统一开放、竞争有序的人力资源市场体系，促进人力资源合理流动和优化配置；
并列两项任务
-/
def check_fccf89162cd6_39 : Rule := ⟨"县级以上人民政府及其人力资源和社会保障等主管部门", "建立健全统一开放、竞争有序的人力资源市场体系", "促进人力资源合理流动和优化配置", []⟩
theorem rule_fccf89162cd6_39 (x : Record) :
    review check_fccf89162cd6_39 x = .missing ↔ gap check_fccf89162cd6_39 x :=
  missing_iff check_fccf89162cd6_39 x
example : tests check_fccf89162cd6_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a0ea9c54bc
原文节选
第四十条（节选）　县级以上人民政府及有关部门应当建立主要由市场决定的科技项目遴选、经费分配、成果评价机制，完善支持市场主体科技创新的扶持政策和激励措施；
并列两项任务
-/
def check_fccf89162cd6_40 : Rule := ⟨"县级以上人民政府及有关部门", "建立主要由市场决定的科技项目遴选、经费分配、成果评价机制", "完善支持市场主体科技创新的扶持政策和激励措施", []⟩
theorem rule_fccf89162cd6_40 (x : Record) :
    review check_fccf89162cd6_40 x = .missing ↔ gap check_fccf89162cd6_40 x :=
  missing_iff check_fccf89162cd6_40 x
example : tests check_fccf89162cd6_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第四十一条（节选）　茶行业社会组织应当建立健全行业规范，加强行业自律和诚信建设，组织开展标准制定、品质评价、技术成果评价、知识产权保护、品牌推介、职业培训与技能竞赛等工作，推动茶产业发展。
并列四项任务
-/
def check_77bfe32ea24e_41 : Rule := ⟨"茶行业社会组织", "建立健全行业规范", "加强行业自律和诚信建设", ["组织开展标准制定、品质评价、技术成果评价、知识产权保护、品牌推介、职业培训与技能竞赛等工作", "推动茶产业发展"]⟩
theorem rule_77bfe32ea24e_41 (x : Record) :
    review check_77bfe32ea24e_41 x = .missing ↔ gap check_77bfe32ea24e_41 x :=
  missing_iff check_77bfe32ea24e_41 x
example : tests check_77bfe32ea24e_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第五十六条（节选）　省人民政府人力资源和社会保障、民政等部门应当建立养老护理专业技术职称体系，完善养老服务技能人才职业技能等级与薪酬待遇挂钩机制，促进养老服务从业人员劳动报酬合理增长。
并列三项任务
-/
def check_1fe3565e0c3c_56 : Rule := ⟨"省人民政府人力资源和社会保障、民政等部门", "建立养老护理专业技术职称体系", "完善养老服务技能人才职业技能等级与薪酬待遇挂钩机制", ["促进养老服务从业人员劳动报酬合理增长"]⟩
theorem rule_1fe3565e0c3c_56 (x : Record) :
    review check_1fe3565e0c3c_56 x = .missing ↔ gap check_1fe3565e0c3c_56 x :=
  missing_iff check_1fe3565e0c3c_56 x
example : tests check_1fe3565e0c3c_56 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第十四条（节选）　单位应当加强内部审计人员业务培训，提升其职业素养和能力。
并列两项任务
-/
def check_2db6416b9e89_14 : Rule := ⟨"单位", "加强内部审计人员业务培训", "提升其职业素养和能力", []⟩
theorem rule_2db6416b9e89_14 (x : Record) :
    review check_2db6416b9e89_14 x = .missing ↔ gap check_2db6416b9e89_14 x :=
  missing_iff check_2db6416b9e89_14 x
example : tests check_2db6416b9e89_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d44a3351fb
原文节选
第七条（节选）　各级人民政府及其有关部门应当宣传开发利用和节约农村可再生能源知识，普及农村可再生能源应用技术；
并列两项任务
-/
def check_93db01053232_7 : Rule := ⟨"各级人民政府及其有关部门", "宣传开发利用和节约农村可再生能源知识", "普及农村可再生能源应用技术", []⟩
theorem rule_93db01053232_7 (x : Record) :
    review check_93db01053232_7 x = .missing ↔ gap check_93db01053232_7 x :=
  missing_iff check_93db01053232_7 x
example : tests check_93db01053232_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省农村扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cf6852b56
原文节选
第四十四条（节选）　扶贫项目主管部门应当公开受理电话和电子信箱，接受社会监督、咨询。
并列两项任务
-/
def check_26c40f5c1c83_44 : Rule := ⟨"扶贫项目主管部门", "公开受理电话和电子信箱", "接受社会监督、咨询", []⟩
theorem rule_26c40f5c1c83_44 (x : Record) :
    review check_26c40f5c1c83_44 x = .missing ↔ gap check_26c40f5c1c83_44 x :=
  missing_iff check_26c40f5c1c83_44 x
example : tests check_26c40f5c1c83_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第四十条（节选）　县级以上人民代表大会常务委员会应当加强备案审查工作信息化建设，推动提高备案审查工作效能。
并列两项任务
-/
def check_062169a98956_40 : Rule := ⟨"县级以上人民代表大会常务委员会", "加强备案审查工作信息化建设", "推动提高备案审查工作效能", []⟩
theorem rule_062169a98956_40 (x : Record) :
    review check_062169a98956_40 x = .missing ↔ gap check_062169a98956_40 x :=
  missing_iff check_062169a98956_40 x
example : tests check_062169a98956_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第十条（节选）　地方金融组织应当建立健全投诉处理机制，妥善处理与金融消费者的争议。
并列两项任务
-/
def check_4f44de9d7fdf_10 : Rule := ⟨"地方金融组织", "建立健全投诉处理机制", "妥善处理与金融消费者的争议", []⟩
theorem rule_4f44de9d7fdf_10 (x : Record) :
    review check_4f44de9d7fdf_10 x = .missing ↔ gap check_4f44de9d7fdf_10 x :=
  missing_iff check_4f44de9d7fdf_10 x
example : tests check_4f44de9d7fdf_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第二十一条（节选）　县级以上人民政府应当推动金融与科技融合发展，支持云计算、大数据、人工智能、区块链等新兴科技在金融服务和监督管理领域的运用；
并列两项任务
-/
def check_4f44de9d7fdf_21 : Rule := ⟨"县级以上人民政府", "推动金融与科技融合发展", "支持云计算、大数据、人工智能、区块链等新兴科技在金融服务和监督管理领域的运用", []⟩
theorem rule_4f44de9d7fdf_21 (x : Record) :
    review check_4f44de9d7fdf_21 x = .missing ↔ gap check_4f44de9d7fdf_21 x :=
  missing_iff check_4f44de9d7fdf_21 x
example : tests check_4f44de9d7fdf_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff808181791b807701795f72f2a52050
原文节选
第三十一条（节选）　地方金融监督管理部门应当建立健全地方金融风险监测预警和早期预防机制，开展风险评估；
并列两项任务
-/
def check_4f44de9d7fdf_31 : Rule := ⟨"地方金融监督管理部门", "建立健全地方金融风险监测预警和早期预防机制", "开展风险评估", []⟩
theorem rule_4f44de9d7fdf_31 (x : Record) :
    review check_4f44de9d7fdf_31 x = .missing ↔ gap check_4f44de9d7fdf_31 x :=
  missing_iff check_4f44de9d7fdf_31 x
example : tests check_4f44de9d7fdf_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第九条（节选）　城乡规划主管部门应当建立规划管理信息系统，促进各有关行政管理部门之间的信息共享，保障城乡规划的科学制定、有效实施。
并列三项任务
-/
def check_8182a9dcd187_9 : Rule := ⟨"城乡规划主管部门", "建立规划管理信息系统", "促进各有关行政管理部门之间的信息共享", ["保障城乡规划的科学制定、有效实施"]⟩
theorem rule_8182a9dcd187_9 (x : Record) :
    review check_8182a9dcd187_9 x = .missing ↔ gap check_8182a9dcd187_9 x :=
  missing_iff check_8182a9dcd187_9 x
example : tests check_8182a9dcd187_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第十一条（节选）　县级以上人民政府及其有关部门和新闻媒体、学校应当加强大气环境保护宣传，普及大气污染防治法律法规和科学知识，提高全社会的生态文明意识。
并列三项任务
-/
def check_5be3f7717b57_11 : Rule := ⟨"县级以上人民政府及其有关部门和新闻媒体、学校", "加强大气环境保护宣传", "普及大气污染防治法律法规和科学知识", ["提高全社会的生态文明意识"]⟩
theorem rule_5be3f7717b57_11 (x : Record) :
    review check_5be3f7717b57_11 x = .missing ↔ gap check_5be3f7717b57_11 x :=
  missing_iff check_5be3f7717b57_11 x
example : tests check_5be3f7717b57_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第五十条（节选）　市、县级人民政府应当制定扬尘污染防治方案，明确扬尘污染防治目标、措施和责任主体。
并列两项任务
-/
def check_5be3f7717b57_50 : Rule := ⟨"市、县级人民政府", "制定扬尘污染防治方案", "明确扬尘污染防治目标、措施和责任主体", []⟩
theorem rule_5be3f7717b57_50 (x : Record) :
    review check_5be3f7717b57_50 x = .missing ↔ gap check_5be3f7717b57_50 x :=
  missing_iff check_5be3f7717b57_50 x
example : tests check_5be3f7717b57_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第七十条（节选）　重点区域的市、县级人民政府应当组织实施联合防治方案，采取更严格的大气污染防治措施，促进区域大气环境质量达标、改善。
并列三项任务
-/
def check_5be3f7717b57_70 : Rule := ⟨"重点区域的市、县级人民政府", "组织实施联合防治方案", "采取更严格的大气污染防治措施", ["促进区域大气环境质量达标、改善"]⟩
theorem rule_5be3f7717b57_70 (x : Record) :
    review check_5be3f7717b57_70 x = .missing ↔ gap check_5be3f7717b57_70 x :=
  missing_iff check_5be3f7717b57_70 x
example : tests check_5be3f7717b57_70 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cc1cc4f181194
原文节选
第十一条（节选）　省人民政府科学技术行政部门应当建立科技企业孵化机构运营评价体系，引导和鼓励各类科技企业孵化机构为初创期科技型中小企业提供孵化场地、创业辅导、研究开发与管理咨询等服务。
并列两项任务
-/
def check_3c92c55ac398_11 : Rule := ⟨"省人民政府科学技术行政部门", "建立科技企业孵化机构运营评价体系", "引导和鼓励各类科技企业孵化机构为初创期科技型中小企业提供孵化场地、创业辅导、研究开发与管理咨询等服务", []⟩
theorem rule_3c92c55ac398_11 (x : Record) :
    review check_3c92c55ac398_11 x = .missing ↔ gap check_3c92c55ac398_11 x :=
  missing_iff check_3c92c55ac398_11 x
example : tests check_3c92c55ac398_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cc18c589486d
原文节选
第四十九条（节选）　婚姻登记机关应当提供婚姻家庭辅导服务，充分发挥婚姻家庭辅导师等专业人员和其他社会力量在婚前教育、婚姻家庭关系辅导等方面的作用。
并列两项任务
-/
def check_404c86af48be_49 : Rule := ⟨"婚姻登记机关", "提供婚姻家庭辅导服务", "充分发挥婚姻家庭辅导师等专业人员和其他社会力量在婚前教育、婚姻家庭关系辅导等方面的作用", []⟩
theorem rule_404c86af48be_49 (x : Record) :
    review check_404c86af48be_49 x = .missing ↔ gap check_404c86af48be_49 x :=
  missing_iff check_404c86af48be_49 x
example : tests check_404c86af48be_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第十八条（节选）　企业、事业单位和社会组织应当建立健全以职工（代表）大会为基本形式的民主管理制度，保障职工依法行使民主权利。
并列两项任务
-/
def check_6d2ca807370c_18 : Rule := ⟨"企业、事业单位和社会组织", "建立健全以职工（代表）大会为基本形式的民主管理制度", "保障职工依法行使民主权利", []⟩
theorem rule_6d2ca807370c_18 (x : Record) :
    review check_6d2ca807370c_18 x = .missing ↔ gap check_6d2ca807370c_18 x :=
  missing_iff check_6d2ca807370c_18 x
example : tests check_6d2ca807370c_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第十二条（节选）　本省各级人民政府应当鼓励和支持归侨、侨眷利用自身优势，引进资金、技术和人才，促进当地经济发展；
并列三项任务
-/
def check_51376753f2ce_12 : Rule := ⟨"本省各级人民政府", "鼓励和支持归侨、侨眷利用自身优势", "引进资金、技术和人才", ["促进当地经济发展"]⟩
theorem rule_51376753f2ce_12 (x : Record) :
    review check_51376753f2ce_12 x = .missing ↔ gap check_51376753f2ce_12 x :=
  missing_iff check_51376753f2ce_12 x
example : tests check_51376753f2ce_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第四十一条（节选）　村民委员会应当配合当地人民政府建立完善农村社区服务中心和服务管理信息化平台，办理公共事务，完善社区服务；
并列三项任务
-/
def check_d83a689ed2cf_41 : Rule := ⟨"村民委员会", "配合当地人民政府建立完善农村社区服务中心和服务管理信息化平台", "办理公共事务", ["完善社区服务"]⟩
theorem rule_d83a689ed2cf_41 (x : Record) :
    review check_d83a689ed2cf_41 x = .missing ↔ gap check_d83a689ed2cf_41 x :=
  missing_iff check_d83a689ed2cf_41 x
example : tests check_d83a689ed2cf_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第六条（节选）　上级国家机关应当组织、支持和鼓励所属部门、经济发达地区和企业、事业单位对口支援民族自治地方，开展经济技术协作，帮助和促进民族自治地方的经济和社会发展。
并列三项任务
-/
def check_b8a9cbb76102_6 : Rule := ⟨"上级国家机关", "组织、支持和鼓励所属部门、经济发达地区和企业、事业单位对口支援民族自治地方", "开展经济技术协作", ["帮助和促进民族自治地方的经济和社会发展"]⟩
theorem rule_b8a9cbb76102_6 (x : Record) :
    review check_b8a9cbb76102_6 x = .missing ↔ gap check_b8a9cbb76102_6 x :=
  missing_iff check_b8a9cbb76102_6 x
example : tests check_b8a9cbb76102_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第十九条（节选）　上级国家机关应当扩大民族自治地方对外贸易经营的自主权，扶持民族自治地方发展适合市场需求和有地方优势的产品，并落实民族自治地方对外经济贸易中的优惠政策。
并列三项任务
-/
def check_b8a9cbb76102_19 : Rule := ⟨"上级国家机关", "扩大民族自治地方对外贸易经营的自主权", "扶持民族自治地方发展适合市场需求和有地方优势的产品", ["并落实民族自治地方对外经济贸易中的优惠政策"]⟩
theorem rule_b8a9cbb76102_19 (x : Record) :
    review check_b8a9cbb76102_19 x = .missing ↔ gap check_b8a9cbb76102_19 x :=
  missing_iff check_b8a9cbb76102_19 x
example : tests check_b8a9cbb76102_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第二十条（节选）　县级以上人民政府及有关部门应当加强对农村小水库、塘堰等水资源的保护，改善农村饮用水环境；
并列两项任务
-/
def check_516d8b90dda1_20 : Rule := ⟨"县级以上人民政府及有关部门", "加强对农村小水库、塘堰等水资源的保护", "改善农村饮用水环境", []⟩
theorem rule_516d8b90dda1_20 (x : Record) :
    review check_516d8b90dda1_20 x = .missing ↔ gap check_516d8b90dda1_20 x :=
  missing_iff check_516d8b90dda1_20 x
example : tests check_516d8b90dda1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612070f502b9
原文节选
第二十四条（节选）　公安机关、金融监督管理机构应当依法查处针对老年人的传销、诈骗和非法集资等违法犯罪行为，保障老年人人身和财产安全。
并列两项任务
-/
def check_ae7d3f2562ee_24 : Rule := ⟨"公安机关、金融监督管理机构", "依法查处针对老年人的传销、诈骗和非法集资等违法犯罪行为", "保障老年人人身和财产安全", []⟩
theorem rule_ae7d3f2562ee_24 (x : Record) :
    review check_ae7d3f2562ee_24 x = .missing ↔ gap check_ae7d3f2562ee_24 x :=
  missing_iff check_ae7d3f2562ee_24 x
example : tests check_ae7d3f2562ee_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第五条（节选）　各级人民政府应当组织有关部门对广大群众进行防洪教育，普及防洪知识，提高水患意识；
并列三项任务
-/
def check_b04108c9d107_5 : Rule := ⟨"各级人民政府", "组织有关部门对广大群众进行防洪教育", "普及防洪知识", ["提高水患意识"]⟩
theorem rule_b04108c9d107_5 (x : Record) :
    review check_b04108c9d107_5 x = .missing ↔ gap check_b04108c9d107_5 x :=
  missing_iff check_b04108c9d107_5 x
example : tests check_b04108c9d107_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第十三条（节选）　县级以上人民政府应当制定、落实高校毕业生就业政策，拓宽就业渠道，加强就业服务，鼓励、引导其树立正确的就业观念和自主创业、自谋职业；
并列四项任务
-/
def check_436973e351c5_13 : Rule := ⟨"县级以上人民政府", "制定、落实高校毕业生就业政策", "拓宽就业渠道", ["加强就业服务", "鼓励、引导其树立正确的就业观念和自主创业、自谋职业"]⟩
theorem rule_436973e351c5_13 (x : Record) :
    review check_436973e351c5_13 x = .missing ↔ gap check_436973e351c5_13 x :=
  missing_iff check_436973e351c5_13 x
example : tests check_436973e351c5_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第五十二条（节选）　县级以上人民政府应当制定优惠政策，鼓励企业事业单位接收高等院校、职业学校和职业培训机构的学生实习，并提供实习场所和实习指导教师；
并列三项任务
-/
def check_436973e351c5_52 : Rule := ⟨"县级以上人民政府", "制定优惠政策", "鼓励企业事业单位接收高等院校、职业学校和职业培训机构的学生实习", ["并提供实习场所和实习指导教师"]⟩
theorem rule_436973e351c5_52 (x : Record) :
    review check_436973e351c5_52 x = .missing ↔ gap check_436973e351c5_52 x :=
  missing_iff check_436973e351c5_52 x
example : tests check_436973e351c5_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第八条（节选）　行业协会、商会等社会组织应当发挥行业自律作用，协助主管部门做好本行业平安建设相关工作。
并列两项任务
-/
def check_1f657c3caf6d_8 : Rule := ⟨"行业协会、商会等社会组织", "发挥行业自律作用", "协助主管部门做好本行业平安建设相关工作", []⟩
theorem rule_1f657c3caf6d_8 (x : Record) :
    review check_1f657c3caf6d_8 x = .missing ↔ gap check_1f657c3caf6d_8 x :=
  missing_iff check_1f657c3caf6d_8 x
example : tests check_1f657c3caf6d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第九条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当加强社会主义核心价值观和平安建设宣传教育工作，普及平安建设知识。
并列两项任务
-/
def check_1f657c3caf6d_9 : Rule := ⟨"国家机关、人民团体、企业事业单位以及其他组织", "加强社会主义核心价值观和平安建设宣传教育工作", "普及平安建设知识", []⟩
theorem rule_1f657c3caf6d_9 (x : Record) :
    review check_1f657c3caf6d_9 x = .missing ↔ gap check_1f657c3caf6d_9 x :=
  missing_iff check_1f657c3caf6d_9 x
example : tests check_1f657c3caf6d_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第十八条（节选）　平安建设主管机关应当统筹推进矛盾纠纷多元预防化解综合机制建设，拓宽第三方参与矛盾纠纷化解的制度化渠道，推动发挥调解、仲裁、公证、行政裁决、行政复议、诉讼等作用，促进矛盾纠纷及时有效化解。
并列四项任务
-/
def check_1f657c3caf6d_18 : Rule := ⟨"平安建设主管机关", "统筹推进矛盾纠纷多元预防化解综合机制建设", "拓宽第三方参与矛盾纠纷化解的制度化渠道", ["推动发挥调解、仲裁、公证、行政裁决、行政复议、诉讼等作用", "促进矛盾纠纷及时有效化解"]⟩
theorem rule_1f657c3caf6d_18 (x : Record) :
    review check_1f657c3caf6d_18 x = .missing ↔ gap check_1f657c3caf6d_18 x :=
  missing_iff check_1f657c3caf6d_18 x
example : tests check_1f657c3caf6d_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第三十条（节选）　公安机关应当加强警校联动，依法办理校园欺凌违法犯罪案件。
并列两项任务
-/
def check_1f657c3caf6d_30 : Rule := ⟨"公安机关", "加强警校联动", "依法办理校园欺凌违法犯罪案件", []⟩
theorem rule_1f657c3caf6d_30 (x : Record) :
    review check_1f657c3caf6d_30 x = .missing ↔ gap check_1f657c3caf6d_30 x :=
  missing_iff check_1f657c3caf6d_30 x
example : tests check_1f657c3caf6d_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第三十五条（节选）　相关互联网平台企业应当依法维护劳动者合法权益，加强对从业人员的安全教育和管理，提高风险识别和预警能力。
并列三项任务
-/
def check_1f657c3caf6d_35 : Rule := ⟨"相关互联网平台企业", "依法维护劳动者合法权益", "加强对从业人员的安全教育和管理", ["提高风险识别和预警能力"]⟩
theorem rule_1f657c3caf6d_35 (x : Record) :
    review check_1f657c3caf6d_35 x = .missing ↔ gap check_1f657c3caf6d_35 x :=
  missing_iff check_1f657c3caf6d_35 x
example : tests check_1f657c3caf6d_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第四十五条（节选）　国家机关、人民团体、企业事业单位应当建立健全平安建设联系点制度，推动联系点完善平安建设载体和平台，加强对联系点平安建设工作的指导和支持。
并列三项任务
-/
def check_1f657c3caf6d_45 : Rule := ⟨"国家机关、人民团体、企业事业单位", "建立健全平安建设联系点制度", "推动联系点完善平安建设载体和平台", ["加强对联系点平安建设工作的指导和支持"]⟩
theorem rule_1f657c3caf6d_45 (x : Record) :
    review check_1f657c3caf6d_45 x = .missing ↔ gap check_1f657c3caf6d_45 x :=
  missing_iff check_1f657c3caf6d_45 x
example : tests check_1f657c3caf6d_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第三十八条（节选）　省无线电管理机构和公安、应急管理、国防动员、国家安全等部门应当建立无线电安全保障联动机制，做好无线电监测与干扰查处等无线电安全保障工作。
并列两项任务
-/
def check_f4f7a9a06d81_38 : Rule := ⟨"省无线电管理机构和公安、应急管理、国防动员、国家安全等部门", "建立无线电安全保障联动机制", "做好无线电监测与干扰查处等无线电安全保障工作", []⟩
theorem rule_f4f7a9a06d81_38 (x : Record) :
    review check_f4f7a9a06d81_38 x = .missing ↔ gap check_f4f7a9a06d81_38 x :=
  missing_iff check_f4f7a9a06d81_38 x
example : tests check_f4f7a9a06d81_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第二十条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当建立档案安全工作机制，制定安全风险管控措施和应急预案，定期开展风险排查和应急演练，提高档案安全应急处置能力。
并列四项任务
-/
def check_068a878dedaa_20 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", "建立档案安全工作机制", "制定安全风险管控措施和应急预案", ["定期开展风险排查和应急演练", "提高档案安全应急处置能力"]⟩
theorem rule_068a878dedaa_20 (x : Record) :
    review check_068a878dedaa_20 x = .missing ↔ gap check_068a878dedaa_20 x :=
  missing_iff check_068a878dedaa_20 x
example : tests check_068a878dedaa_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第四条（节选）　县级以上人民政府应当加强对建筑节能工作的领导，制定建筑节能中长期规划和政策措施，实行建筑节能目标责任制，建立建筑节能考核体系；
并列四项任务
-/
def check_eb0208c26ead_4 : Rule := ⟨"县级以上人民政府", "加强对建筑节能工作的领导", "制定建筑节能中长期规划和政策措施", ["实行建筑节能目标责任制", "建立建筑节能考核体系"]⟩
theorem rule_eb0208c26ead_4 (x : Record) :
    review check_eb0208c26ead_4 x = .missing ↔ gap check_eb0208c26ead_4 x :=
  missing_iff check_eb0208c26ead_4 x
example : tests check_eb0208c26ead_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第八条（节选）　县级以上建设主管部门应当采取措施，鼓励研发、推广应用建筑节能材料；
并列两项任务
-/
def check_eb0208c26ead_8 : Rule := ⟨"县级以上建设主管部门", "采取措施", "鼓励研发、推广应用建筑节能材料", []⟩
theorem rule_eb0208c26ead_8 (x : Record) :
    review check_eb0208c26ead_8 x = .missing ↔ gap check_eb0208c26ead_8 x :=
  missing_iff check_eb0208c26ead_8 x
example : tests check_eb0208c26ead_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040db44ea7e7f
原文节选
第二十九条（节选）　县级以上人民政府应当加强农村饮用水水源保护和治理，安排资金，支持农村饮用水工程建设，促进城镇供水管网向农村延伸；
并列四项任务
-/
def check_11584eabb1f8_29 : Rule := ⟨"县级以上人民政府", "加强农村饮用水水源保护和治理", "安排资金", ["支持农村饮用水工程建设", "促进城镇供水管网向农村延伸"]⟩
theorem rule_11584eabb1f8_29 (x : Record) :
    review check_11584eabb1f8_29 x = .missing ↔ gap check_11584eabb1f8_29 x :=
  missing_iff check_11584eabb1f8_29 x
example : tests check_11584eabb1f8_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第五十九条（节选）　县级以上人民政府应当加快船舶更新改造，推进船型标准化；
并列两项任务
-/
def check_9e49b8e8a7f1_59 : Rule := ⟨"县级以上人民政府", "加快船舶更新改造", "推进船型标准化", []⟩
theorem rule_9e49b8e8a7f1_59 (x : Record) :
    review check_9e49b8e8a7f1_59 x = .missing ↔ gap check_9e49b8e8a7f1_59 x :=
  missing_iff check_9e49b8e8a7f1_59 x
example : tests check_9e49b8e8a7f1_59 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第六十二条（节选）　县级以上人民政府及其有关部门应当加强水路交通职业教育和专业人才培养，提升从业人员素质；
并列两项任务
-/
def check_9e49b8e8a7f1_62 : Rule := ⟨"县级以上人民政府及其有关部门", "加强水路交通职业教育和专业人才培养", "提升从业人员素质", []⟩
theorem rule_9e49b8e8a7f1_62 (x : Record) :
    review check_9e49b8e8a7f1_62 x = .missing ↔ gap check_9e49b8e8a7f1_62 x :=
  missing_iff check_9e49b8e8a7f1_62 x
example : tests check_9e49b8e8a7f1_62 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第二十五条（节选）　省人民政府及其农业农村等主管部门应当制定以绿色生态为导向的农业支持政策，完善农业生态保护补偿机制；
并列两项任务
-/
def check_c678db679fa1_25 : Rule := ⟨"省人民政府及其农业农村等主管部门", "制定以绿色生态为导向的农业支持政策", "完善农业生态保护补偿机制", []⟩
theorem rule_c678db679fa1_25 (x : Record) :
    review check_c678db679fa1_25 x = .missing ↔ gap check_c678db679fa1_25 x :=
  missing_iff check_c678db679fa1_25 x
example : tests check_c678db679fa1_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三十六条（节选）　汉江流域各级人民政府应当加强农村饮用水水源保护，做好水源选择、水质检测和卫生防护等工作，保障农村饮用水安全。
并列三项任务
-/
def check_c678db679fa1_36 : Rule := ⟨"汉江流域各级人民政府", "加强农村饮用水水源保护", "做好水源选择、水质检测和卫生防护等工作", ["保障农村饮用水安全"]⟩
theorem rule_c678db679fa1_36 (x : Record) :
    review check_c678db679fa1_36 x = .missing ↔ gap check_c678db679fa1_36 x :=
  missing_iff check_c678db679fa1_36 x
example : tests check_c678db679fa1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第五十四条（节选）　省人民政府应当协调国家有关部门支持在汉江流域开展生态保护补偿，制定补偿办法，落实补偿资金；
并列三项任务
-/
def check_c678db679fa1_54 : Rule := ⟨"省人民政府", "协调国家有关部门支持在汉江流域开展生态保护补偿", "制定补偿办法", ["落实补偿资金"]⟩
theorem rule_c678db679fa1_54 (x : Record) :
    review check_c678db679fa1_54 x = .missing ↔ gap check_c678db679fa1_54 x :=
  missing_iff check_c678db679fa1_54 x
example : tests check_c678db679fa1_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第九条（节选）　文化、新闻出版、广播电视行政部门以及新闻媒体主管部门应当充分发挥大众传播媒介、文艺演出团体、图书音像出版等单位的作用，组织开展多种形式的经常性法制宣传教育活动。
并列两项任务
-/
def check_aee6523730c0_9 : Rule := ⟨"文化、新闻出版、广播电视行政部门以及新闻媒体主管部门", "充分发挥大众传播媒介、文艺演出团体、图书音像出版等单位的作用", "组织开展多种形式的经常性法制宣传教育活动", []⟩
theorem rule_aee6523730c0_9 (x : Record) :
    review check_aee6523730c0_9 x = .missing ↔ gap check_aee6523730c0_9 x :=
  missing_iff check_aee6523730c0_9 x
example : tests check_aee6523730c0_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第二十二条（节选）　人力资源和社会保障、卫生行政部门应当建立健全流动人口社会保险体系，完善基本养老保险、基本医疗保险异地转移接续以及基本医疗保险异地就医结算等办法，保障流动人口依法参加基本养老、基本医疗等社会保险。
并列三项任务
-/
def check_176346ce7c47_22 : Rule := ⟨"人力资源和社会保障、卫生行政部门", "建立健全流动人口社会保险体系", "完善基本养老保险、基本医疗保险异地转移接续以及基本医疗保险异地就医结算等办法", ["保障流动人口依法参加基本养老、基本医疗等社会保险"]⟩
theorem rule_176346ce7c47_22 (x : Record) :
    review check_176346ce7c47_22 x = .missing ↔ gap check_176346ce7c47_22 x :=
  missing_iff check_176346ce7c47_22 x
example : tests check_176346ce7c47_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第四十六条（节选）　用人单位和经营业主应当建立健全单位内部流动人口服务管理制度，落实服务管理责任。
并列两项任务
-/
def check_176346ce7c47_46 : Rule := ⟨"用人单位和经营业主", "建立健全单位内部流动人口服务管理制度", "落实服务管理责任", []⟩
theorem rule_176346ce7c47_46 (x : Record) :
    review check_176346ce7c47_46 x = .missing ↔ gap check_176346ce7c47_46 x :=
  missing_iff check_176346ce7c47_46 x
example : tests check_176346ce7c47_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第三十条（节选）　公共交通运营单位应当加强对工作人员的消防安全教育培训，提高工作人员使用消防器材和组织、引导乘客及时疏散的能力。
并列两项任务
-/
def check_0292a1a33743_30 : Rule := ⟨"公共交通运营单位", "加强对工作人员的消防安全教育培训", "提高工作人员使用消防器材和组织、引导乘客及时疏散的能力", []⟩
theorem rule_0292a1a33743_30 (x : Record) :
    review check_0292a1a33743_30 x = .missing ↔ gap check_0292a1a33743_30 x :=
  missing_iff check_0292a1a33743_30 x
example : tests check_0292a1a33743_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第五十四条（节选）　社区、村（居）民委员会应当协助当地人民政府开展湖泊保护工作，督促、引导村（居）民依法履行保护湖泊义务。
并列两项任务
-/
def check_a6386d3bf255_54 : Rule := ⟨"社区、村（居）民委员会", "协助当地人民政府开展湖泊保护工作", "督促、引导村（居）民依法履行保护湖泊义务", []⟩
theorem rule_a6386d3bf255_54 (x : Record) :
    review check_a6386d3bf255_54 x = .missing ↔ gap check_a6386d3bf255_54 x :=
  missing_iff check_a6386d3bf255_54 x
example : tests check_a6386d3bf255_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五十八条（节选）　物业服务企业应当加强物业区域内养犬行为的监督，及时制止违法违规养犬行为。
并列两项任务
-/
def check_298c3d502484_58 : Rule := ⟨"物业服务企业", "加强物业区域内养犬行为的监督", "及时制止违法违规养犬行为", []⟩
theorem rule_298c3d502484_58 (x : Record) :
    review check_298c3d502484_58 x = .missing ↔ gap check_298c3d502484_58 x :=
  missing_iff check_298c3d502484_58 x
example : tests check_298c3d502484_58 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第七条（节选）　电力设施所有人、管理人应当依法履行电力设施建设与保护的义务，接受政府有关部门和社会的监督。
并列两项任务
-/
def check_1bdfdbe77caf_7 : Rule := ⟨"电力设施所有人、管理人", "依法履行电力设施建设与保护的义务", "接受政府有关部门和社会的监督", []⟩
theorem rule_1bdfdbe77caf_7 (x : Record) :
    review check_1bdfdbe77caf_7 x = .missing ↔ gap check_1bdfdbe77caf_7 x :=
  missing_iff check_1bdfdbe77caf_7 x
example : tests check_1bdfdbe77caf_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929eb4f5a55dee
原文节选
第四十条（节选）　省人民政府负有知识产权促进和保护职责的部门应当制定网络服务知识产权保护指引，引导和督促网络服务提供者履行知识产权保护义务。
并列两项任务
-/
def check_770b46c47394_40 : Rule := ⟨"省人民政府负有知识产权促进和保护职责的部门", "制定网络服务知识产权保护指引", "引导和督促网络服务提供者履行知识产权保护义务", []⟩
theorem rule_770b46c47394_40 (x : Record) :
    review check_770b46c47394_40 x = .missing ↔ gap check_770b46c47394_40 x :=
  missing_iff check_770b46c47394_40 x
example : tests check_770b46c47394_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二十一条（节选）　各类学会的依托单位应当支持学会开展活动，帮助解决实际问题，充分发挥学会在本系统、本行业科技活动中的作用。
并列三项任务
-/
def check_bdaaecb9f166_21 : Rule := ⟨"各类学会的依托单位", "支持学会开展活动", "帮助解决实际问题", ["充分发挥学会在本系统、本行业科技活动中的作用"]⟩
theorem rule_bdaaecb9f166_21 (x : Record) :
    review check_bdaaecb9f166_21 x = .missing ↔ gap check_bdaaecb9f166_21 x :=
  missing_iff check_bdaaecb9f166_21 x
example : tests check_bdaaecb9f166_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第六条（节选）　各级科学技术协会应当充分发挥和利用自身优势，组织开展群众性、社会性、经常性的科普活动，支持有关社会组织和企业事业单位开展科普活动。
并列三项任务
-/
def check_b4ddbfb06af1_6 : Rule := ⟨"各级科学技术协会", "充分发挥和利用自身优势", "组织开展群众性、社会性、经常性的科普活动", ["支持有关社会组织和企业事业单位开展科普活动"]⟩
theorem rule_b4ddbfb06af1_6 (x : Record) :
    review check_b4ddbfb06af1_6 x = .missing ↔ gap check_b4ddbfb06af1_6 x :=
  missing_iff check_b4ddbfb06af1_6 x
example : tests check_b4ddbfb06af1_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128054bdd46e9
原文节选
第十一条（节选）　各级人民政府应当加强农村科普工作，采取有效措施，支持科普队伍建设，健全科普工作网络；
并列四项任务
-/
def check_b4ddbfb06af1_11 : Rule := ⟨"各级人民政府", "加强农村科普工作", "采取有效措施", ["支持科普队伍建设", "健全科普工作网络"]⟩
theorem rule_b4ddbfb06af1_11 (x : Record) :
    review check_b4ddbfb06af1_11 x = .missing ↔ gap check_b4ddbfb06af1_11 x :=
  missing_iff check_b4ddbfb06af1_11 x
example : tests check_b4ddbfb06af1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第十四条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校应当建立专业从事科技成果转化服务的技术转移中心，建立完善促进科技成果转化的制度。
并列两项任务
-/
def check_b5e8166d7f08_14 : Rule := ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校", "建立专业从事科技成果转化服务的技术转移中心", "建立完善促进科技成果转化的制度", []⟩
theorem rule_b5e8166d7f08_14 (x : Record) :
    review check_b5e8166d7f08_14 x = .missing ↔ gap check_b5e8166d7f08_14 x :=
  missing_iff check_b5e8166d7f08_14 x
example : tests check_b5e8166d7f08_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第二十七条（节选）　利用财政性资金设立的科学技术研究开发机构应当建立现代院所制度，实行院（所）长负责制，建立技术创新与服务绩效考核机制。
并列三项任务
-/
def check_b5e8166d7f08_27 : Rule := ⟨"利用财政性资金设立的科学技术研究开发机构", "建立现代院所制度", "实行院（所）长负责制", ["建立技术创新与服务绩效考核机制"]⟩
theorem rule_b5e8166d7f08_27 (x : Record) :
    review check_b5e8166d7f08_27 x = .missing ↔ gap check_b5e8166d7f08_27 x :=
  missing_iff check_b5e8166d7f08_27 x
example : tests check_b5e8166d7f08_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省耕地质量保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d1539d459c
原文节选
第十五条（节选）　村（居）民委员会、农村集体经济组织应当组织耕地使用者维护田间基础设施，改善耕作条件。
并列两项任务
-/
def check_bfd734c6c040_15 : Rule := ⟨"村（居）民委员会、农村集体经济组织", "组织耕地使用者维护田间基础设施", "改善耕作条件", []⟩
theorem rule_bfd734c6c040_15 (x : Record) :
    review check_bfd734c6c040_15 x = .missing ↔ gap check_bfd734c6c040_15 x :=
  missing_iff check_bfd734c6c040_15 x
example : tests check_bfd734c6c040_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181612496c80336
原文节选
第六条（节选）　药学会、医学会、执业药师协会、广告协会、价格协会等组织应当加强行业自律，引导药品生产、经营企业和使用单位依法生产、经营、使用药品，推动行业诚信建设，宣传、普及药品知识，提供科学准确的药品信息和咨询等服务。
并列五项任务
-/
def check_85d358200c7f_6 : Rule := ⟨"药学会、医学会、执业药师协会、广告协会、价格协会等组织", "加强行业自律", "引导药品生产、经营企业和使用单位依法生产、经营、使用药品", ["推动行业诚信建设", "宣传、普及药品知识", "提供科学准确的药品信息和咨询等服务"]⟩
theorem rule_85d358200c7f_6 (x : Record) :
    review check_85d358200c7f_6 x = .missing ↔ gap check_85d358200c7f_6 x :=
  missing_iff check_85d358200c7f_6 x
example : tests check_85d358200c7f_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第十条（节选）　血吸虫病重点防治地区的农业主管部门应当推进牛、羊、猪等家畜的舍饲圈养，实行圈养家畜粪便的无害化处理，引导养殖户调整养殖模式，发展以禽代畜。
并列四项任务
-/
def check_3a961b5359b9_10 : Rule := ⟨"血吸虫病重点防治地区的农业主管部门", "推进牛、羊、猪等家畜的舍饲圈养", "实行圈养家畜粪便的无害化处理", ["引导养殖户调整养殖模式", "发展以禽代畜"]⟩
theorem rule_3a961b5359b9_10 (x : Record) :
    review check_3a961b5359b9_10 x = .missing ↔ gap check_3a961b5359b9_10 x :=
  missing_iff check_3a961b5359b9_10 x
example : tests check_3a961b5359b9_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第十三条（节选）　血防地区的县（市）、乡（镇）人民政府应当制定禁牧的具体管理办法，明确禁牧监督责任、监管人员、资金安排等事项，并组织实施。
并列三项任务
-/
def check_3a961b5359b9_13 : Rule := ⟨"血防地区的县（市）、乡（镇）人民政府", "制定禁牧的具体管理办法", "明确禁牧监督责任、监管人员、资金安排等事项", ["并组织实施"]⟩
theorem rule_3a961b5359b9_13 (x : Record) :
    review check_3a961b5359b9_13 x = .missing ↔ gap check_3a961b5359b9_13 x :=
  missing_iff check_3a961b5359b9_13 x
example : tests check_3a961b5359b9_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c4de84cd1
原文节选
第十四条（节选）　血防地区交通、卫生、农业主管部门应当加强水上流动人员的防治工作，组织有关单位开展血吸虫病检查、治疗和健康咨询，实施粪便无害化处理。
并列三项任务
-/
def check_3a961b5359b9_14 : Rule := ⟨"血防地区交通、卫生、农业主管部门", "加强水上流动人员的防治工作", "组织有关单位开展血吸虫病检查、治疗和健康咨询", ["实施粪便无害化处理"]⟩
theorem rule_3a961b5359b9_14 (x : Record) :
    review check_3a961b5359b9_14 x = .missing ↔ gap check_3a961b5359b9_14 x :=
  missing_iff check_3a961b5359b9_14 x
example : tests check_3a961b5359b9_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第八条（节选）　计量、标准、认证认可、检验检测、知识产权等领域专业服务机构应当加强能力建设，规范服务行为，提高服务水平，发挥质量促进专业支撑作用。
并列四项任务
-/
def check_6d187b069b10_8 : Rule := ⟨"计量、标准、认证认可、检验检测、知识产权等领域专业服务机构", "加强能力建设", "规范服务行为", ["提高服务水平", "发挥质量促进专业支撑作用"]⟩
theorem rule_6d187b069b10_8 (x : Record) :
    review check_6d187b069b10_8 x = .missing ↔ gap check_6d187b069b10_8 x :=
  missing_iff check_6d187b069b10_8 x
example : tests check_6d187b069b10_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501912f73dde75b04
原文节选
第三十二条（节选）　省人民政府及其商务、知识产权等部门应当鼓励和支持企业开展商标国际注册，参与国际品牌合作与交流活动，引导企业争创国际品牌。
并列三项任务
-/
def check_6d187b069b10_32 : Rule := ⟨"省人民政府及其商务、知识产权等部门", "鼓励和支持企业开展商标国际注册", "参与国际品牌合作与交流活动", ["引导企业争创国际品牌"]⟩
theorem rule_6d187b069b10_32 (x : Record) :
    review check_6d187b069b10_32 x = .missing ↔ gap check_6d187b069b10_32 x :=
  missing_iff check_6d187b069b10_32 x
example : tests check_6d187b069b10_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第三十七条（节选）　邮政企业、快递企业应当建立快递运单实物及电子数据档案管理制度，采取技术措施确保用户信息安全。
并列两项任务
-/
def check_2c9507505cfe_37 : Rule := ⟨"邮政企业、快递企业", "建立快递运单实物及电子数据档案管理制度", "采取技术措施确保用户信息安全", []⟩
theorem rule_2c9507505cfe_37 (x : Record) :
    review check_2c9507505cfe_37 x = .missing ↔ gap check_2c9507505cfe_37 x :=
  missing_iff check_2c9507505cfe_37 x
example : tests check_2c9507505cfe_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第三十八条（节选）　邮政企业、快递企业应当建立邮件、快件处理场所安全管理制度，完善安全生产条件，落实安全防范措施，防范各类安全生产事故。
并列四项任务
-/
def check_2c9507505cfe_38 : Rule := ⟨"邮政企业、快递企业", "建立邮件、快件处理场所安全管理制度", "完善安全生产条件", ["落实安全防范措施", "防范各类安全生产事故"]⟩
theorem rule_2c9507505cfe_38 (x : Record) :
    review check_2c9507505cfe_38 x = .missing ↔ gap check_2c9507505cfe_38 x :=
  missing_iff check_2c9507505cfe_38 x
example : tests check_2c9507505cfe_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第四十四条（节选）　邮政管理部门应当建立健全监督检查制度，加强对邮政普遍服务和邮政市场的监督检查，依法查处违反邮政法律、法规的行为。
并列三项任务
-/
def check_2c9507505cfe_44 : Rule := ⟨"邮政管理部门", "建立健全监督检查制度", "加强对邮政普遍服务和邮政市场的监督检查", ["依法查处违反邮政法律、法规的行为"]⟩
theorem rule_2c9507505cfe_44 (x : Record) :
    review check_2c9507505cfe_44 x = .missing ↔ gap check_2c9507505cfe_44 x :=
  missing_iff check_2c9507505cfe_44 x
example : tests check_2c9507505cfe_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第七条（节选）　铁路运输企业应当落实铁路设备质量安全管理规定，加强铁路护路巡防管理，合理配置护路巡防力量，做好铁路沿线和站场巡查、检查、监控、排险等工作，配合铁路沿线人民政府处理涉及铁路安全的矛盾纠纷。
并列五项任务
-/
def check_de1fa597a792_7 : Rule := ⟨"铁路运输企业", "落实铁路设备质量安全管理规定", "加强铁路护路巡防管理", ["合理配置护路巡防力量", "做好铁路沿线和站场巡查、检查、监控、排险等工作", "配合铁路沿线人民政府处理涉及铁路安全的矛盾纠纷"]⟩
theorem rule_de1fa597a792_7 (x : Record) :
    review check_de1fa597a792_7 x = .missing ↔ gap check_de1fa597a792_7 x :=
  missing_iff check_de1fa597a792_7 x
example : tests check_de1fa597a792_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第三十四条（节选）　铁路车站周边地区有关单位和个人应当遵守道路交通法律、法规和铁路车站周边地区管理规定，维护治安、交通、市容环境卫生等管理秩序。
并列两项任务
-/
def check_de1fa597a792_34 : Rule := ⟨"铁路车站周边地区有关单位和个人", "遵守道路交通法律、法规和铁路车站周边地区管理规定", "维护治安、交通、市容环境卫生等管理秩序", []⟩
theorem rule_de1fa597a792_34 (x : Record) :
    review check_de1fa597a792_34 x = .missing ↔ gap check_de1fa597a792_34 x :=
  missing_iff check_de1fa597a792_34 x
example : tests check_de1fa597a792_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第十二条（节选）　省人民政府交通运输主管部门应当制定和完善委托管理规范，加强指导和监督。
并列两项任务
-/
def check_b3ba3e7c2f82_12 : Rule := ⟨"省人民政府交通运输主管部门", "制定和完善委托管理规范", "加强指导和监督", []⟩
theorem rule_b3ba3e7c2f82_12 (x : Record) :
    review check_b3ba3e7c2f82_12 x = .missing ↔ gap check_b3ba3e7c2f82_12 x :=
  missing_iff check_b3ba3e7c2f82_12 x
example : tests check_b3ba3e7c2f82_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十二条（节选）　省人民政府应当组织对神农架国家公园的自然资源资产管理、生态系统状况、环境质量变化、生态文明制度执行情况等进行第三方评估，评估结果作为生态保护绩效考核的重要依据。
并列两项任务
-/
def check_c51764d30e3d_12 : Rule := ⟨"省人民政府", "组织对神农架国家公园的自然资源资产管理、生态系统状况、环境质量变化、生态文明制度执行情况等进行第三方评估", "评估结果作为生态保护绩效考核的重要依据", []⟩
theorem rule_c51764d30e3d_12 (x : Record) :
    review check_c51764d30e3d_12 x = .missing ↔ gap check_c51764d30e3d_12 x :=
  missing_iff check_c51764d30e3d_12 x
example : tests check_c51764d30e3d_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第三十四条（节选）　省人民政府应当建立资金、技术、实物、就业岗位等相结合的补偿机制，探索开展综合补偿并加强生态保护补偿效益评估。
并列两项任务
-/
def check_c51764d30e3d_34 : Rule := ⟨"省人民政府", "建立资金、技术、实物、就业岗位等相结合的补偿机制", "探索开展综合补偿并加强生态保护补偿效益评估", []⟩
theorem rule_c51764d30e3d_34 (x : Record) :
    review check_c51764d30e3d_34 x = .missing ↔ gap check_c51764d30e3d_34 x :=
  missing_iff check_c51764d30e3d_34 x
example : tests check_c51764d30e3d_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第三十七条（节选）　国家公园管理机构应当建立科学研究合作机制，推动神农架国家公园与国内外国家公园、科研机构、专家学者的交流合作，加强神农架国家公园资源保护。
并列三项任务
-/
def check_c51764d30e3d_37 : Rule := ⟨"国家公园管理机构", "建立科学研究合作机制", "推动神农架国家公园与国内外国家公园、科研机构、专家学者的交流合作", ["加强神农架国家公园资源保护"]⟩
theorem rule_c51764d30e3d_37 (x : Record) :
    review check_c51764d30e3d_37 x = .missing ↔ gap check_c51764d30e3d_37 x :=
  missing_iff check_c51764d30e3d_37 x
example : tests check_c51764d30e3d_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第四十八条（节选）　林区人民政府、国家公园管理机构应当规范、引导园区居民在传统利用区开展与生态保护相适应的观光休闲、民俗体验等服务，发展绿色低碳产业，增加居民收入。
并列三项任务
-/
def check_c51764d30e3d_48 : Rule := ⟨"林区人民政府、国家公园管理机构", "规范、引导园区居民在传统利用区开展与生态保护相适应的观光休闲、民俗体验等服务", "发展绿色低碳产业", ["增加居民收入"]⟩
theorem rule_c51764d30e3d_48 (x : Record) :
    review check_c51764d30e3d_48 x = .missing ↔ gap check_c51764d30e3d_48 x :=
  missing_iff check_c51764d30e3d_48 x
example : tests check_c51764d30e3d_48 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第五十五条（节选）　国家公园管理机构应当建立公民、社会组织、利益群体、媒体参与的国家公园社会监督机制，建立社会监督员和举报制度；
并列两项任务
-/
def check_c51764d30e3d_55 : Rule := ⟨"国家公园管理机构", "建立公民、社会组织、利益群体、媒体参与的国家公园社会监督机制", "建立社会监督员和举报制度", []⟩
theorem rule_c51764d30e3d_55 (x : Record) :
    review check_c51764d30e3d_55 x = .missing ↔ gap check_c51764d30e3d_55 x :=
  missing_iff check_c51764d30e3d_55 x
example : tests check_c51764d30e3d_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
