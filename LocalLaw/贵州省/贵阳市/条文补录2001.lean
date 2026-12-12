import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第二十一条（节选）　在人民调解活动中，当事人履行下列义务：（一）遵守调解规则；（二）如实陈述纠纷事实，不得提供虚假证明材料；（三）不得激化矛盾；（四）自觉履行调解协议。
清单义务适用
-/
def check_619a5241e8c3_21 : Rule := ⟨.duty, "在人民调解活动中，当事人履行下列义务：", ["遵守调解规则", "如实陈述纠纷事实，不得提供虚假证明材料", "不得激化矛盾", "自觉履行调解协议"]⟩
theorem rule_619a5241e8c3_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_619a5241e8c3_21.items[k]? = some s) (a : eligible e s) :
    review check_619a5241e8c3_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_619a5241e8c3_21 e k s h a
example : tests check_619a5241e8c3_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第五条（节选）　县级以上人民政府应当加强旅游工作的领导，建立综合协调机制，履行以下职责：（一）提出引导、扶持旅游业发展的政策、措施；（二）组织编制、实施旅游发展总体规划、专项规划；（三）协调解决旅游重点项目建设、旅游公共服务设施建设、旅游管理体制改革、旅游合作、行政执法等旅游业发展中的重大问题；（四）审查旅游宣传、旅游人才培训、重大旅游节庆活动的计划和方案；（五）审定旅游发展专项资金和各类旅游专项资金使用计划，审核旅游业申报国家资金的项目和重大旅游招商项目，统筹安排各部门与旅游发展相关的各项资金；（六）指导、监督和检查旅游安全工作的落实情况。
清单义务适用
-/
def check_fbcf66140d21_5 : Rule := ⟨.duty, "县级以上人民政府应当加强旅游工作的领导，建立综合协调机制，履行以下职责：", ["提出引导、扶持旅游业发展的政策、措施", "组织编制、实施旅游发展总体规划、专项规划", "协调解决旅游重点项目建设、旅游公共服务设施建设、旅游管理体制改革、旅游合作、行政执法等旅游业发展中的重大问题", "审查旅游宣传、旅游人才培训、重大旅游节庆活动的计划和方案", "审定旅游发展专项资金和各类旅游专项资金使用计划，审核旅游业申报国家资金的项目和重大旅游招商项目，统筹安排各部门与旅游发展相关的各项资金", "指导、监督和检查旅游安全工作的落实情况"]⟩
theorem rule_fbcf66140d21_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_fbcf66140d21_5.items[k]? = some s) (a : eligible e s) :
    review check_fbcf66140d21_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_fbcf66140d21_5 e k s h a
example : tests check_fbcf66140d21_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第九条（节选）　公园、绿化广场的建设应当符合以下要求：（一）因地制宜、布局合理、规模恰当、突出特色；（二）绿化用地比例达到国家规定标准；（三）配套设施完善，管网埋地敷设；（四）具有生态、景观效应。
清单义务适用
-/
def check_6ed1ba1ef240_9 : Rule := ⟨.duty, "公园、绿化广场的建设应当符合以下要求：", ["因地制宜、布局合理、规模恰当、突出特色", "绿化用地比例达到国家规定标准", "配套设施完善，管网埋地敷设", "具有生态、景观效应"]⟩
theorem rule_6ed1ba1ef240_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_6ed1ba1ef240_9.items[k]? = some s) (a : eligible e s) :
    review check_6ed1ba1ef240_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6ed1ba1ef240_9 e k s h a
example : tests check_6ed1ba1ef240_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第十五条（节选）　公园、绿化广场内应当设置下列设施：（一）示意图、指示牌、标志牌；（二）游客守则、须知；（三）收费项目、标准、依据公告栏；（四）服务监督电话公告栏。
清单义务适用
-/
def check_6ed1ba1ef240_15 : Rule := ⟨.duty, "公园、绿化广场内应当设置下列设施：", ["示意图、指示牌、标志牌", "游客守则、须知", "收费项目、标准、依据公告栏", "服务监督电话公告栏"]⟩
theorem rule_6ed1ba1ef240_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_6ed1ba1ef240_15.items[k]? = some s) (a : eligible e s) :
    review check_6ed1ba1ef240_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6ed1ba1ef240_15 e k s h a
example : tests check_6ed1ba1ef240_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第十六条（节选）　养护作业单位作业时应当采取以下安全措施：（一）设置规范的安全警示标志和安全防护设施；（二）作业人员穿着统一的安全标志服；（三）作业车辆、机械设备应当设置明显的作业标志，开启危险报警闪光灯；（四）雨、雪、雾天或者夜间，设置警示灯光信号；（五）避让交通高峰时段。
清单义务适用
-/
def check_a64842f22181_16 : Rule := ⟨.duty, "养护作业单位作业时应当采取以下安全措施：", ["设置规范的安全警示标志和安全防护设施", "作业人员穿着统一的安全标志服", "作业车辆、机械设备应当设置明显的作业标志，开启危险报警闪光灯", "雨、雪、雾天或者夜间，设置警示灯光信号", "避让交通高峰时段"]⟩
theorem rule_a64842f22181_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_a64842f22181_16.items[k]? = some s) (a : eligible e s) :
    review check_a64842f22181_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a64842f22181_16 e k s h a
example : tests check_a64842f22181_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第三条（节选）　制定地方性法规应当遵循以下原则：（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导；（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；（三）符合宪法的规定、原则和精神，维护社会主义法制的统一、尊严、权威；（四）坚持和发展全过程人民民主，体现人民意志，保障人民通过多种途径参与立法活动，尊重和保障人权，保障和促进社会公平正义；（五）适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；（六）倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；（七）适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用；（八）法规规范应当从本市实际出发，以问题和需求为导向，突出地方特色，具有实施性、补充性、探索性。
清单义务适用
-/
def check_01f462d4213f_3 : Rule := ⟨.duty, "制定地方性法规应当遵循以下原则：", ["坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念", "符合宪法的规定、原则和精神，维护社会主义法制的统一、尊严、权威", "坚持和发展全过程人民民主，体现人民意志，保障人民通过多种途径参与立法活动，尊重和保障人权，保障和促进社会公平正义", "适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任", "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设", "适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用", "法规规范应当从本市实际出发，以问题和需求为导向，突出地方特色，具有实施性、补充性、探索性"]⟩
theorem rule_01f462d4213f_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_01f462d4213f_3.items[k]? = some s) (a : eligible e s) :
    review check_01f462d4213f_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_01f462d4213f_3 e k s h a
example : tests check_01f462d4213f_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十二条（节选）　起草地方性法规可以采取下列形式：（一）综合性、全局性、基础性或者规范市人民代表大会及其常务委员会工作的法规，由相关专门委员会或者常务委员会工作机构牵头组织起草；（二）需要平衡多方利益关系、容易出现部门利益倾向或者专业性较强的法规，由法制工作机构、专门委员会、市人民政府有关部门联合起草，或者委托专家、教学科研单位、社会组织等第三方主体起草；（三）重要的行政管理类法规，由市人民政府法制工作机构组织起草；（四）其他的行政管理类法规，由市人民政府有关部门组织起草；（五）创制性地方性法规，可以采取有偿征集法规草案形式进行起草。
清单许可适用
-/
def check_01f462d4213f_12 : Rule := ⟨.option, "起草地方性法规可以采取下列形式：", ["综合性、全局性、基础性或者规范市人民代表大会及其常务委员会工作的法规，由相关专门委员会或者常务委员会工作机构牵头组织起草", "需要平衡多方利益关系、容易出现部门利益倾向或者专业性较强的法规，由法制工作机构、专门委员会、市人民政府有关部门联合起草，或者委托专家、教学科研单位、社会组织等第三方主体起草", "重要的行政管理类法规，由市人民政府法制工作机构组织起草", "其他的行政管理类法规，由市人民政府有关部门组织起草", "创制性地方性法规，可以采取有偿征集法规草案形式进行起草"]⟩
theorem rule_01f462d4213f_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_01f462d4213f_12.items[k]? = some s) (a : eligible e s) :
    review check_01f462d4213f_12 e (k+1) = resolve .option (e.acted s) :=
  applicable check_01f462d4213f_12 e k s h a
example : tests check_01f462d4213f_12 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第六十条（节选）　本市地方性法规清理可以采取以下方式：（一）按照国家或者省的统一部署进行集中清理；（二）根据本市经济社会发展和重大改革的需要进行专门清理；（三）根据每年上位法的制定、修改或者废止等情况进行定期清理。
清单许可适用
-/
def check_01f462d4213f_60 : Rule := ⟨.option, "本市地方性法规清理可以采取以下方式：", ["按照国家或者省的统一部署进行集中清理", "根据本市经济社会发展和重大改革的需要进行专门清理", "根据每年上位法的制定、修改或者废止等情况进行定期清理"]⟩
theorem rule_01f462d4213f_60 (e : Evidence) (k : Nat) (s : String)
    (h : check_01f462d4213f_60.items[k]? = some s) (a : eligible e s) :
    review check_01f462d4213f_60 e (k+1) = resolve .option (e.acted s) :=
  applicable check_01f462d4213f_60 e k s h a
example : tests check_01f462d4213f_60 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循以下原则：（一）贯彻生态文明理念，人文和谐，合理布局，构建山水林城相融合的城市特色；（二）城乡统筹，推进城乡一体化，促进区域协调发展；（三）节约用地，集约发展，促进人口、资源、环境相统一；（四）科学决策，公开透明，公众参与，强化监督。
清单义务适用
-/
def check_134f0ac6503e_3 : Rule := ⟨.duty, "制定和实施城乡规划，应当遵循以下原则：", ["贯彻生态文明理念，人文和谐，合理布局，构建山水林城相融合的城市特色", "城乡统筹，推进城乡一体化，促进区域协调发展", "节约用地，集约发展，促进人口、资源、环境相统一", "科学决策，公开透明，公众参与，强化监督"]⟩
theorem rule_134f0ac6503e_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_134f0ac6503e_3.items[k]? = some s) (a : eligible e s) :
    review check_134f0ac6503e_3 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_134f0ac6503e_3 e k s h a
example : tests check_134f0ac6503e_3 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第二十七条（节选）　建设单位或者个人申请建设工程竣工规划核实，应当向城乡规划主管部门提交下列材料：（一）建设工程竣工规划核实申请报告；（二）建设工程用地批准文件以及相关图件复印件；（三）经规划审批的修建性详细规划方案或者总平面布置图、建筑单体设计方案图以及效果图原件；（四）竣工规划实测图以及竣工图；（五）建设项目竣工现状照片；（六）法律、法规规定的其他材料。
清单义务适用
-/
def check_134f0ac6503e_27 : Rule := ⟨.duty, "建设单位或者个人申请建设工程竣工规划核实，应当向城乡规划主管部门提交下列材料：", ["建设工程竣工规划核实申请报告", "建设工程用地批准文件以及相关图件复印件", "经规划审批的修建性详细规划方案或者总平面布置图、建筑单体设计方案图以及效果图原件", "竣工规划实测图以及竣工图", "建设项目竣工现状照片", "法律、法规规定的其他材料"]⟩
theorem rule_134f0ac6503e_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_134f0ac6503e_27.items[k]? = some s) (a : eligible e s) :
    review check_134f0ac6503e_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_134f0ac6503e_27 e k s h a
example : tests check_134f0ac6503e_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第二十四条（节选）　城市客运管理机构及其工作人员不得有以下行为：（一）索取、收受财物；（二）违法收费、罚款、扣车；（三）擅自增加收费项目、提高收费标准。
清单禁止适用
-/
def check_77ce5fab741e_24 : Rule := ⟨.prohibition, "城市客运管理机构及其工作人员不得有以下行为：", ["索取、收受财物", "违法收费、罚款、扣车", "擅自增加收费项目、提高收费标准"]⟩
theorem rule_77ce5fab741e_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_77ce5fab741e_24.items[k]? = some s) (a : eligible e s) :
    review check_77ce5fab741e_24 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_77ce5fab741e_24 e k s h a
example : tests check_77ce5fab741e_24 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第二十五条（节选）　禁止以下行为：（一）损毁、侵占城市公共客运设施；（二）擅自移动、改变、拆除城市公共客运设施；（三）在场站、站点设置摊点、堆放物品，停放其他车辆。
清单禁止适用
-/
def check_77ce5fab741e_25 : Rule := ⟨.prohibition, "禁止以下行为：", ["损毁、侵占城市公共客运设施", "擅自移动、改变、拆除城市公共客运设施", "在场站、站点设置摊点、堆放物品，停放其他车辆"]⟩
theorem rule_77ce5fab741e_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_77ce5fab741e_25.items[k]? = some s) (a : eligible e s) :
    review check_77ce5fab741e_25 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_77ce5fab741e_25 e k s h a
example : tests check_77ce5fab741e_25 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第十条（节选）　禁止以下行为：（一）不按要求及时修复、拆除残缺、脱落、存在安全隐患的户外广告、设施；（二）在树木、护栏、路牌等设施上晾晒衣物；（三）擅自涂写、张贴广告。
清单禁止适用
-/
def check_6b2af3438952_10 : Rule := ⟨.prohibition, "禁止以下行为：", ["不按要求及时修复、拆除残缺、脱落、存在安全隐患的户外广告、设施", "在树木、护栏、路牌等设施上晾晒衣物", "擅自涂写、张贴广告"]⟩
theorem rule_6b2af3438952_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_6b2af3438952_10.items[k]? = some s) (a : eligible e s) :
    review check_6b2af3438952_10 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6b2af3438952_10 e k s h a
example : tests check_6b2af3438952_10 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第二十九条（节选）　新建、改建、扩建或者整修、迁移专用下水道，应当遵守下列规定：（一）建设单位或者个人需使用城市公用排水管渠，新增排水的，应当向市政设施管理部门申请，并提供有关设计文件、施工图纸、排水的水量、水质、废水治理等资料，经审查同意后，按照批准位置和技术要求与城市公用排水管渠相接，由市政设施管理部门验收，其工程费用由建设单位或者个人承担；（二）任何单位或者个人需将新建下水道接入其他单位专用下水道和处理设施的，应当与所有权人协商，并且报市政设施管理部门审查同意。
清单义务适用
-/
def check_4af20b95db40_29 : Rule := ⟨.duty, "新建、改建、扩建或者整修、迁移专用下水道，应当遵守下列规定：", ["建设单位或者个人需使用城市公用排水管渠，新增排水的，应当向市政设施管理部门申请，并提供有关设计文件、施工图纸、排水的水量、水质、废水治理等资料，经审查同意后，按照批准位置和技术要求与城市公用排水管渠相接，由市政设施管理部门验收，其工程费用由建设单位或者个人承担", "任何单位或者个人需将新建下水道接入其他单位专用下水道和处理设施的，应当与所有权人协商，并且报市政设施管理部门审查同意"]⟩
theorem rule_4af20b95db40_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_4af20b95db40_29.items[k]? = some s) (a : eligible e s) :
    review check_4af20b95db40_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4af20b95db40_29 e k s h a
example : tests check_4af20b95db40_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第五条（节选）　县级以上档案馆应当承担下列职责：（一）做好各种载体档案及电子文件的收集、整理、归档和管理工作；（二）加强馆藏档案的研究整理，按照国家有关规范和标准，实施档案信息化，推进档案现代化管理；（三）开发档案信息资源，依法利用未开放档案和涉密档案，为社会利用档案信息提供条件和服务；（四）配备必要的设备设施，确保档案安全；（五）开展档案鉴定，对超过保管期限或者失去保存价值的档案，按照规定予以销毁。
清单义务适用
-/
def check_aeb66d2ed47f_5 : Rule := ⟨.duty, "县级以上档案馆应当承担下列职责：", ["做好各种载体档案及电子文件的收集、整理、归档和管理工作", "加强馆藏档案的研究整理，按照国家有关规范和标准，实施档案信息化，推进档案现代化管理", "开发档案信息资源，依法利用未开放档案和涉密档案，为社会利用档案信息提供条件和服务", "配备必要的设备设施，确保档案安全", "开展档案鉴定，对超过保管期限或者失去保存价值的档案，按照规定予以销毁"]⟩
theorem rule_aeb66d2ed47f_5 (e : Evidence) (k : Nat) (s : String)
    (h : check_aeb66d2ed47f_5.items[k]? = some s) (a : eligible e s) :
    review check_aeb66d2ed47f_5 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aeb66d2ed47f_5 e k s h a
example : tests check_aeb66d2ed47f_5 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十四条（节选）　综合经营的建设项目必须符合以下条件：（一）不影响水库安全；（二）不妨碍水库正常运行；（三）不污染水体；（四）不破坏环境。
清单义务适用
-/
def check_b13b2f2ff1ec_14 : Rule := ⟨.duty, "综合经营的建设项目必须符合以下条件：", ["不影响水库安全", "不妨碍水库正常运行", "不污染水体", "不破坏环境"]⟩
theorem rule_b13b2f2ff1ec_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_b13b2f2ff1ec_14.items[k]? = some s) (a : eligible e s) :
    review check_b13b2f2ff1ec_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b13b2f2ff1ec_14 e k s h a
example : tests check_b13b2f2ff1ec_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第九条（节选）　获得生态公益林补偿应当具备以下条件：（一）有县级人民政府核发的全国统一式样的林权证书；（二）有县级人民政府批准认可的国家重点生态公益林现场认定协议书或者地方生态公益林现场界定书；（三）有与县级人民政府林业主管部门签定的生态公益林管护协议书；（四）有县级人民政府林业主管部门对生态公益林管护效果的验收证明。
清单义务适用
-/
def check_171765caf3f5_9 : Rule := ⟨.duty, "获得生态公益林补偿应当具备以下条件：", ["有县级人民政府核发的全国统一式样的林权证书", "有县级人民政府批准认可的国家重点生态公益林现场认定协议书或者地方生态公益林现场界定书", "有与县级人民政府林业主管部门签定的生态公益林管护协议书", "有县级人民政府林业主管部门对生态公益林管护效果的验收证明"]⟩
theorem rule_171765caf3f5_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_171765caf3f5_9.items[k]? = some s) (a : eligible e s) :
    review check_171765caf3f5_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_171765caf3f5_9 e k s h a
example : tests check_171765caf3f5_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第八条（节选）　街道办事处行使下列职权：（一）指挥调度或者协调辖区内有关职能部门开展联合执法；（二）统筹协调、考核督办多部门协同解决的综合性工作事项；（三）对有关职能部门工作考核和派出（驻）机构人事任免提出意见、建议；（四）对涉及辖区的政策措施、重大决策提出意见、建议；（五）参与涉及辖区公共服务设施的规划编制、建设和验收；（六）统筹管理和安排下沉人员；（七）统筹社区工作者以及网格管理员的日常管理。
清单职权适用
-/
def check_84d00649208b_8 : Rule := ⟨.power, "街道办事处行使下列职权：", ["指挥调度或者协调辖区内有关职能部门开展联合执法", "统筹协调、考核督办多部门协同解决的综合性工作事项", "对有关职能部门工作考核和派出（驻）机构人事任免提出意见、建议", "对涉及辖区的政策措施、重大决策提出意见、建议", "参与涉及辖区公共服务设施的规划编制、建设和验收", "统筹管理和安排下沉人员", "统筹社区工作者以及网格管理员的日常管理"]⟩
theorem rule_84d00649208b_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_84d00649208b_8.items[k]? = some s) (a : eligible e s) :
    review check_84d00649208b_8 e (k+1) = resolve .power (e.acted s) :=
  applicable check_84d00649208b_8 e k s h a
example : tests check_84d00649208b_8 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
