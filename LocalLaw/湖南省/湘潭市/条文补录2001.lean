import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第八条（节选）　湘潭市、韶山市人民政府应当重点加强下列旅游交通基础设施的建设和管理：（一）停车场设施和旅游厕所；（二）主要游客集散点至换乘中心的公共交通体系；（三）核心景区交通标牌标识导引系统；（四）交通换乘和交通卡口智能监控系统。
清单义务适用
-/
def check_56c02e8356cb_8 : Rule := ⟨.duty, "湘潭市、韶山市人民政府应当重点加强下列旅游交通基础设施的建设和管理：", ["停车场设施和旅游厕所", "主要游客集散点至换乘中心的公共交通体系", "核心景区交通标牌标识导引系统", "交通换乘和交通卡口智能监控系统"]⟩
theorem rule_56c02e8356cb_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_56c02e8356cb_8.items[k]? = some s) (a : eligible e s) :
    review check_56c02e8356cb_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_56c02e8356cb_8 e k s h a
example : tests check_56c02e8356cb_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第六条（节选）　乡（镇）人民政府负责本辖区内村庄规划和建设管理的具体工作，履行以下职责：（一）村庄规划的组织编制、提出修改、实施和管理；（二）村庄建设的日常监督管理和行政执法；（三）村民宅基地用地的审核批准、监督管理等工作；（四）建立村庄规划和建设档案；（五）村庄规划和建设管理的其他职责。
清单职责适用
-/
def check_ff5879871bbb_6 : Rule := ⟨.responsibility, "乡（镇）人民政府负责本辖区内村庄规划和建设管理的具体工作，履行以下职责：", ["村庄规划的组织编制、提出修改、实施和管理", "村庄建设的日常监督管理和行政执法", "村民宅基地用地的审核批准、监督管理等工作", "建立村庄规划和建设档案", "村庄规划和建设管理的其他职责"]⟩
theorem rule_ff5879871bbb_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_ff5879871bbb_6.items[k]? = some s) (a : eligible e s) :
    review check_ff5879871bbb_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_ff5879871bbb_6 e k s h a
example : tests check_ff5879871bbb_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第四条（节选）　市、县（市、区）人民政府应当履行以下职责：（一）统一领导本区域内的爱国卫生工作；（二）制定爱国卫生发展目标，建立爱国卫生目标责任制；（三）将爱国卫生日常工作经费和专项经费列入本级财政预算；（四）组织各类卫生创建、健康创建活动；（五）法律、法规规定的其他爱国卫生工作职责。
清单义务适用
-/
def check_5665a8b31a23_4 : Rule := ⟨.duty, "市、县（市、区）人民政府应当履行以下职责：", ["统一领导本区域内的爱国卫生工作", "制定爱国卫生发展目标，建立爱国卫生目标责任制", "将爱国卫生日常工作经费和专项经费列入本级财政预算", "组织各类卫生创建、健康创建活动", "法律、法规规定的其他爱国卫生工作职责"]⟩
theorem rule_5665a8b31a23_4 (e : Evidence) (k : Nat) (s : String)
    (h : check_5665a8b31a23_4.items[k]? = some s) (a : eligible e s) :
    review check_5665a8b31a23_4 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5665a8b31a23_4 e k s h a
example : tests check_5665a8b31a23_4 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第六条（节选）　市、县（市、区）人民政府设立的爱国卫生运动委员会（以下简称爱卫会）是同级人民政府统筹爱国卫生工作的议事协调机构，应当履行以下职责：（一）贯彻实施爱国卫生工作法律、法规；（二）制定爱国卫生工作规划、计划；（三）组织动员、协调和指导爱国卫生工作，开展爱国卫生工作监督检查；（四）组织开展爱国卫生宣传和全民健康教育；（五）组织开展与爱国卫生有关的其他工作。
清单义务适用
-/
def check_5665a8b31a23_6 : Rule := ⟨.duty, "市、县（市、区）人民政府设立的爱国卫生运动委员会（以下简称爱卫会）是同级人民政府统筹爱国卫生工作的议事协调机构，应当履行以下职责：", ["贯彻实施爱国卫生工作法律、法规", "制定爱国卫生工作规划、计划", "组织动员、协调和指导爱国卫生工作，开展爱国卫生工作监督检查", "组织开展爱国卫生宣传和全民健康教育", "组织开展与爱国卫生有关的其他工作"]⟩
theorem rule_5665a8b31a23_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_5665a8b31a23_6.items[k]? = some s) (a : eligible e s) :
    review check_5665a8b31a23_6 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5665a8b31a23_6 e k s h a
example : tests check_5665a8b31a23_6 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十九条（节选）　农村环境卫生治理应当符合以下要求：（一）公路沿线、河渠塘沟沿岸以及人员密集的公共区域无暴露的生活垃圾、农业垃圾和建筑废弃物，垃圾及时清运、处置；（二）农户房前屋后整洁干净，无垃圾杂物和乱搭乱建；（三）堰塘、小溪水面无漂浮垃圾，无黑臭水体；（四）农村集中式供水的水质符合国家生活饮用水卫生标准；（五）其他农村环境卫生整治工作的要求。
清单义务适用
-/
def check_5665a8b31a23_19 : Rule := ⟨.duty, "农村环境卫生治理应当符合以下要求：", ["公路沿线、河渠塘沟沿岸以及人员密集的公共区域无暴露的生活垃圾、农业垃圾和建筑废弃物，垃圾及时清运、处置", "农户房前屋后整洁干净，无垃圾杂物和乱搭乱建", "堰塘、小溪水面无漂浮垃圾，无黑臭水体", "农村集中式供水的水质符合国家生活饮用水卫生标准", "其他农村环境卫生整治工作的要求"]⟩
theorem rule_5665a8b31a23_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_5665a8b31a23_19.items[k]? = some s) (a : eligible e s) :
    review check_5665a8b31a23_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5665a8b31a23_19 e k s h a
example : tests check_5665a8b31a23_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第五条（节选）　湖南省韶山灌区工程管理局（以下简称韶灌局）是灌区工程的专门管理机构，主要承担以下职责：（一）贯彻实施有关法律、法规、方针和政策；（二）负责灌区引水枢纽、干渠工程的管理保护；（三）组织编制和实施灌区的相关规划和制度；（四）执行灌区供水计划和防汛抗旱调度命令；（五）开展资源综合利用、管理和保护；（六）根据委托开展灌区执法活动。
清单职责适用
-/
def check_21aae30947d7_5 : Rule := ⟨.responsibility, "湖南省韶山灌区工程管理局（以下简称韶灌局）是灌区工程的专门管理机构，主要承担以下职责：", ["贯彻实施有关法律、法规、方针和政策", "负责灌区引水枢纽、干渠工程的管理保护", "组织编制和实施灌区的相关规划和制度", "执行灌区供水计划和防汛抗旱调度命令", "开展资源综合利用、管理和保护", "根据委托开展灌区执法活动"]⟩
theorem rule_21aae30947d7_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_21aae30947d7_5.items[k]? = some s) (a : eligible e s) :
    review check_21aae30947d7_5 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_21aae30947d7_5 e k s h a
example : tests check_21aae30947d7_5 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第六条（节选）　灌区工程管理委员会是灌区管理的议事协调机构，主要承担以下职责：（一）定期听取灌区工程管理单位的工作报告；（二）审查灌区用水调水计划；（三）协商灌区防汛抗旱、重大工程迁改、养护经费分担、水费调整等重大事项；（四）监督灌区工程管理委员会成员单位的相关工作。
清单职责适用
-/
def check_21aae30947d7_6 : Rule := ⟨.responsibility, "灌区工程管理委员会是灌区管理的议事协调机构，主要承担以下职责：", ["定期听取灌区工程管理单位的工作报告", "审查灌区用水调水计划", "协商灌区防汛抗旱、重大工程迁改、养护经费分担、水费调整等重大事项", "监督灌区工程管理委员会成员单位的相关工作"]⟩
theorem rule_21aae30947d7_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_21aae30947d7_6.items[k]? = some s) (a : eligible e s) :
    review check_21aae30947d7_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_21aae30947d7_6 e k s h a
example : tests check_21aae30947d7_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
