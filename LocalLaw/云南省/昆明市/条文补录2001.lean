import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《昆明市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e4df16dd
原文节选
第十五条（节选）　禁止下列损害公共汽车客运服务设施或者影响其使用功能的行为：（一）侵占规划预留的公共汽车客运服务设施建设用地或者擅自改变其使用性质；（二）挤占公共汽车客运服务设施用地或者改变土地用途；（三）擅自改变公共汽车客运服务设施用途；（四）擅自迁移、拆除、占用、关闭公共汽车客运服务设施；（五）其他损害公共汽车客运服务设施或者影响其使用功能的行为。
清单禁止适用
-/
def check_d63762267307_15 : Rule := ⟨.prohibition, "禁止下列损害公共汽车客运服务设施或者影响其使用功能的行为：", ["侵占规划预留的公共汽车客运服务设施建设用地或者擅自改变其使用性质", "挤占公共汽车客运服务设施用地或者改变土地用途", "擅自改变公共汽车客运服务设施用途", "擅自迁移、拆除、占用、关闭公共汽车客运服务设施", "其他损害公共汽车客运服务设施或者影响其使用功能的行为"]⟩
theorem rule_d63762267307_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_d63762267307_15.items[k]? = some s) (a : eligible e s) :
    review check_d63762267307_15 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_d63762267307_15 e k s h a
example : tests check_d63762267307_15 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第八条（节选）　市、县（市、区）人民政府有关部门应当编制下列专项发展规划：（一）总体发展规划确定的重大战略和重大工程；（二）农业、林业、水利、能源、交通、通信、信息化应用等基础设施建设；（三）土地、水、矿产、湖泊等重要资源的开发利用和保护；（四）环境保护、生态建设、循环经济、低碳发展、园林绿化、安全生产、防灾减灾和应急能力建设；（五）教育、科技、文体广电、卫生、社会保障、住房保障、人力资源、社会管理等公共事业和公共服务；（六）产业发展和结构调整；（七）区域合作、对外开放和体制改革的重点领域；（八）国家、省、市确定的其他领域。
清单义务适用
-/
def check_849a9b82c6da_8 : Rule := ⟨.duty, "市、县（市、区）人民政府有关部门应当编制下列专项发展规划：", ["总体发展规划确定的重大战略和重大工程", "农业、林业、水利、能源、交通、通信、信息化应用等基础设施建设", "土地、水、矿产、湖泊等重要资源的开发利用和保护", "环境保护、生态建设、循环经济、低碳发展、园林绿化、安全生产、防灾减灾和应急能力建设", "教育、科技、文体广电、卫生、社会保障、住房保障、人力资源、社会管理等公共事业和公共服务", "产业发展和结构调整", "区域合作、对外开放和体制改革的重点领域", "国家、省、市确定的其他领域"]⟩
theorem rule_849a9b82c6da_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_849a9b82c6da_8.items[k]? = some s) (a : eligible e s) :
    review check_849a9b82c6da_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_849a9b82c6da_8 e k s h a
example : tests check_849a9b82c6da_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第十六条（节选）　城市管理综合行政执法部门在查处违法行为时，可以采取以下措施：（一）询问案件当事人、证人，制作询问笔录或者调查笔录；（二）依法进入正在发生违法行为的场所实施现场检查，制止违法行为；（三）查阅、调取、复印与违法行为有关的文件资料；（四）采用录音、拍照、摄像等方式对违法行为进行现场调查取证；（五）法律、法规规定的相关措施。
清单许可适用
-/
def check_e0b7f11ad147_16 : Rule := ⟨.option, "城市管理综合行政执法部门在查处违法行为时，可以采取以下措施：", ["询问案件当事人、证人，制作询问笔录或者调查笔录", "依法进入正在发生违法行为的场所实施现场检查，制止违法行为", "查阅、调取、复印与违法行为有关的文件资料", "采用录音、拍照、摄像等方式对违法行为进行现场调查取证", "法律、法规规定的相关措施"]⟩
theorem rule_e0b7f11ad147_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_e0b7f11ad147_16.items[k]? = some s) (a : eligible e s) :
    review check_e0b7f11ad147_16 e (k+1) = resolve .option (e.acted s) :=
  applicable check_e0b7f11ad147_16 e k s h a
example : tests check_e0b7f11ad147_16 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十四条（节选）　城市道路在移交时应当具备以下条件：（一）工程竣工验收合格；（二）工程竣工技术资料符合档案管理要求；（三）出具城市道路《工程质量保修书》；（四）公交站台、环卫、绿化、城市照明、地下配套管网、桥梁限高限载等配套设施及交通管理标识齐全完备，并符合技术标准和规范；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_683f3652a228_14 : Rule := ⟨.duty, "城市道路在移交时应当具备以下条件：", ["工程竣工验收合格", "工程竣工技术资料符合档案管理要求", "出具城市道路《工程质量保修书》", "公交站台、环卫、绿化、城市照明、地下配套管网、桥梁限高限载等配套设施及交通管理标识齐全完备，并符合技术标准和规范", "法律、法规规定的其他条件"]⟩
theorem rule_683f3652a228_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_683f3652a228_14.items[k]? = some s) (a : eligible e s) :
    review check_683f3652a228_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_683f3652a228_14 e k s h a
example : tests check_683f3652a228_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第十条（节选）　生产经营单位应当履行下列事故隐患排查治理责任：（一）建立健全并落实事故隐患排查治理制度；（二）定期组织事故隐患排查，及时发现并消除事故隐患；（三）如实记录事故隐患排查治理情况，并向从业人员通报；（四）法律、法规规定的其他责任。
清单义务适用
-/
def check_805215e0c397_10 : Rule := ⟨.duty, "生产经营单位应当履行下列事故隐患排查治理责任：", ["建立健全并落实事故隐患排查治理制度", "定期组织事故隐患排查，及时发现并消除事故隐患", "如实记录事故隐患排查治理情况，并向从业人员通报", "法律、法规规定的其他责任"]⟩
theorem rule_805215e0c397_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_805215e0c397_10.items[k]? = some s) (a : eligible e s) :
    review check_805215e0c397_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_805215e0c397_10 e k s h a
example : tests check_805215e0c397_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第十五条（节选）　工会劳动法律监督员应当具备以下条件：（一）熟悉劳动法律、法规，具有一定的政策水平和工作能力；（二）奉公守法，公道正派，清正廉洁，忠于职守，热心维护职工合法权益；（三）经过统一培训、考核，取得中华全国总工会统一印制的《工会劳动法律监督员证》。
清单义务适用
-/
def check_34dc228e38ec_15 : Rule := ⟨.duty, "工会劳动法律监督员应当具备以下条件：", ["熟悉劳动法律、法规，具有一定的政策水平和工作能力", "奉公守法，公道正派，清正廉洁，忠于职守，热心维护职工合法权益", "经过统一培训、考核，取得中华全国总工会统一印制的《工会劳动法律监督员证》"]⟩
theorem rule_34dc228e38ec_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_34dc228e38ec_15.items[k]? = some s) (a : eligible e s) :
    review check_34dc228e38ec_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_34dc228e38ec_15 e k s h a
example : tests check_34dc228e38ec_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7f60316ee
原文节选
第二十三条（节选）　工商行政管理、城市管理行政部门在查处涉嫌违法户外广告时，可以采取下列措施：（一）对涉嫌违法广告活动的场所实施现场检查；（二）对涉嫌违法当事人和其他有关人员进行询问和调查；（三）要求涉嫌违法当事人限期提供相关材料；（四）查阅、复制与涉嫌违法广告活动有关的合同、票据、账簿、广告作品和其他有关资料；（五）查封、扣押与涉嫌违法广告直接相关的广告物品、经营工具、设备等财物；（六）责令当事人限期整改、停止发布。
清单许可适用
-/
def check_9ba129a496f0_23 : Rule := ⟨.option, "工商行政管理、城市管理行政部门在查处涉嫌违法户外广告时，可以采取下列措施：", ["对涉嫌违法广告活动的场所实施现场检查", "对涉嫌违法当事人和其他有关人员进行询问和调查", "要求涉嫌违法当事人限期提供相关材料", "查阅、复制与涉嫌违法广告活动有关的合同、票据、账簿、广告作品和其他有关资料", "查封、扣押与涉嫌违法广告直接相关的广告物品、经营工具、设备等财物", "责令当事人限期整改、停止发布"]⟩
theorem rule_9ba129a496f0_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_9ba129a496f0_23.items[k]? = some s) (a : eligible e s) :
    review check_9ba129a496f0_23 e (k+1) = resolve .option (e.acted s) :=
  applicable check_9ba129a496f0_23 e k s h a
example : tests check_9ba129a496f0_23 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第二十八条（节选）　任何单位、组织或者个人不得实施下列侵害民营经济组织合法权益的行为：（一）违法干预生产经营自主权；（二）违法收费、罚款、摊派财物；（三）强制或者变相强制民营经济组织参加考核、评比、表彰、培训等活动；（四）侵犯依法取得的名称、字号、商标、地理标志、专利和商业秘密；（五）以非法拘禁或者其他非法限制民营经济人士人身自由的方式解决经济纠纷；（六）其他侵害民营经济组织合法权益的行为。
清单禁止适用
-/
def check_f4e1f81339bd_28 : Rule := ⟨.prohibition, "任何单位、组织或者个人不得实施下列侵害民营经济组织合法权益的行为：", ["违法干预生产经营自主权", "违法收费、罚款、摊派财物", "强制或者变相强制民营经济组织参加考核、评比、表彰、培训等活动", "侵犯依法取得的名称、字号、商标、地理标志、专利和商业秘密", "以非法拘禁或者其他非法限制民营经济人士人身自由的方式解决经济纠纷", "其他侵害民营经济组织合法权益的行为"]⟩
theorem rule_f4e1f81339bd_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_f4e1f81339bd_28.items[k]? = some s) (a : eligible e s) :
    review check_f4e1f81339bd_28 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_f4e1f81339bd_28 e k s h a
example : tests check_f4e1f81339bd_28 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第十二条（节选）　机关、团体、企业、事业等单位应当履行下列消防职责：（一）制定落实防火检查、巡查、培训、演练等消防安全制度；（二）消防安全重点单位每季度、非重点单位每半年自行或者委托有资质的机构对本单位进行一次消防安全评估；（三）消防安全重点单位消防安全责任人、消防安全管理人的确定或变更报当地消防救援机构备案；（四）法律、法规规定的其他消防职责。
清单义务适用
-/
def check_30b2145e9465_12 : Rule := ⟨.duty, "机关、团体、企业、事业等单位应当履行下列消防职责：", ["制定落实防火检查、巡查、培训、演练等消防安全制度", "消防安全重点单位每季度、非重点单位每半年自行或者委托有资质的机构对本单位进行一次消防安全评估", "消防安全重点单位消防安全责任人、消防安全管理人的确定或变更报当地消防救援机构备案", "法律、法规规定的其他消防职责"]⟩
theorem rule_30b2145e9465_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_30b2145e9465_12.items[k]? = some s) (a : eligible e s) :
    review check_30b2145e9465_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_30b2145e9465_12 e k s h a
example : tests check_30b2145e9465_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第十条（节选）　申请办理《清真食品准营证》，应当具备下列条件：（一）企业或者个体工商户名称预先核准通知；（二）已依法取得食品生产许可、食品流通许可或者餐饮服务许可；（三）有生产经营清真食品专用的场所、加工工具、计量器具、储存容器和运输工具；（四）生产经营清真食品的个体工商户应当是具有清真饮食习惯的少数民族公民；（五）企业的法定代表人或者主要生产经营管理者中有具有清真饮食习惯的少数民族公民；（六）采购、屠宰、保管、主要制作等关键岗位的人员，应当是具有清真饮食习惯的少数民族公民。
清单义务适用
-/
def check_9134a8b2eaa8_10 : Rule := ⟨.duty, "申请办理《清真食品准营证》，应当具备下列条件：", ["企业或者个体工商户名称预先核准通知", "已依法取得食品生产许可、食品流通许可或者餐饮服务许可", "有生产经营清真食品专用的场所、加工工具、计量器具、储存容器和运输工具", "生产经营清真食品的个体工商户应当是具有清真饮食习惯的少数民族公民", "企业的法定代表人或者主要生产经营管理者中有具有清真饮食习惯的少数民族公民", "采购、屠宰、保管、主要制作等关键岗位的人员，应当是具有清真饮食习惯的少数民族公民"]⟩
theorem rule_9134a8b2eaa8_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_9134a8b2eaa8_10.items[k]? = some s) (a : eligible e s) :
    review check_9134a8b2eaa8_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9134a8b2eaa8_10 e k s h a
example : tests check_9134a8b2eaa8_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13d23c8554d17
原文节选
第二十二条（节选）　农村人居环境治理应当符合以下要求：（一）建立村庄保洁制度，清扫保洁常态化，庭院整洁有序，禁止乱堆乱放、乱贴乱画，生活垃圾分类收集，收集、转运、处置设施全覆盖；（二）建立基本的生活污水处理设施，禁止村庄乱排放污水，村内无黑臭污水；（三）水冲式无害化公厕管护到位，无害化卫生户厕全覆盖；（四）畜禽实行圈养，有畜禽粪污收集设施，禁止粪污随地排放；（五）道路通畅、路面硬化，物件柴草码放整齐；（六）其他农村人居环境治理工作的要求。
清单义务适用
-/
def check_52a38d29d67c_22 : Rule := ⟨.duty, "农村人居环境治理应当符合以下要求：", ["建立村庄保洁制度，清扫保洁常态化，庭院整洁有序，禁止乱堆乱放、乱贴乱画，生活垃圾分类收集，收集、转运、处置设施全覆盖", "建立基本的生活污水处理设施，禁止村庄乱排放污水，村内无黑臭污水", "水冲式无害化公厕管护到位，无害化卫生户厕全覆盖", "畜禽实行圈养，有畜禽粪污收集设施，禁止粪污随地排放", "道路通畅、路面硬化，物件柴草码放整齐", "其他农村人居环境治理工作的要求"]⟩
theorem rule_52a38d29d67c_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_52a38d29d67c_22.items[k]? = some s) (a : eligible e s) :
    review check_52a38d29d67c_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_52a38d29d67c_22 e k s h a
example : tests check_52a38d29d67c_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第七条（节选）　市住房城乡建设部门负责全市物业管理活动的监督管理工作，履行下列职责：（一）制定并组织实施本市物业服务行业相关政策；（二）指导和监督县（市、区）住房城乡建设部门开展辖区内物业管理的相关工作；（三）指导和监督县（市、区）住房城乡建设部门开展辖区内住宅专项维修资金的管理；（四）建立完善本市物业管理分级培训体系；（五）建立统一的物业管理监管与服务信息平台；（六）会同市发展改革部门监管物业服务收费价格形成机制；（七）指导物业管理行业协会制定和实施自律性规范。
清单职责适用
-/
def check_d9b6de488bcc_7 : Rule := ⟨.responsibility, "市住房城乡建设部门负责全市物业管理活动的监督管理工作，履行下列职责：", ["制定并组织实施本市物业服务行业相关政策", "指导和监督县（市、区）住房城乡建设部门开展辖区内物业管理的相关工作", "指导和监督县（市、区）住房城乡建设部门开展辖区内住宅专项维修资金的管理", "建立完善本市物业管理分级培训体系", "建立统一的物业管理监管与服务信息平台", "会同市发展改革部门监管物业服务收费价格形成机制", "指导物业管理行业协会制定和实施自律性规范"]⟩
theorem rule_d9b6de488bcc_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_d9b6de488bcc_7.items[k]? = some s) (a : eligible e s) :
    review check_d9b6de488bcc_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d9b6de488bcc_7 e k s h a
example : tests check_d9b6de488bcc_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第十三条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约、业主大会议事规则；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）执行业主大会的决定和业主大会授权业主委员会作出的决定；（四）按照国家有关规定交纳专项维修资金；（五）按时交纳物业服务费用；（六）法律、法规规定的其他义务。
清单义务适用
-/
def check_d9b6de488bcc_13 : Rule := ⟨.duty, "业主在物业管理活动中，履行下列义务：", ["遵守管理规约、业主大会议事规则", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "执行业主大会的决定和业主大会授权业主委员会作出的决定", "按照国家有关规定交纳专项维修资金", "按时交纳物业服务费用", "法律、法规规定的其他义务"]⟩
theorem rule_d9b6de488bcc_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_d9b6de488bcc_13.items[k]? = some s) (a : eligible e s) :
    review check_d9b6de488bcc_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d9b6de488bcc_13 e k s h a
example : tests check_d9b6de488bcc_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第十二条（节选）　申请设置生猪定点屠宰厂（场），应当向市人民政府农业农村主管部门提交下列材料：（一）申请报告和申请人身份证明；（二）生猪屠宰厂（场）设计方案、工艺流程及地形图、总平面图、设备布局平面图等资料；（三）符合本条例第十条、第十一条规定条件的材料。
清单义务适用
-/
def check_a2b58e7ec9d4_12 : Rule := ⟨.duty, "申请设置生猪定点屠宰厂（场），应当向市人民政府农业农村主管部门提交下列材料：", ["申请报告和申请人身份证明", "生猪屠宰厂（场）设计方案、工艺流程及地形图、总平面图、设备布局平面图等资料", "符合本条例第十条、第十一条规定条件的材料"]⟩
theorem rule_a2b58e7ec9d4_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2b58e7ec9d4_12.items[k]? = some s) (a : eligible e s) :
    review check_a2b58e7ec9d4_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2b58e7ec9d4_12 e k s h a
example : tests check_a2b58e7ec9d4_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddc0dc687136
原文节选
第三十四条（节选）　市、县（市、区）人民政府农业农村主管部门依法进行监督检查，可以采取下列措施：（一）进入生猪屠宰等有关场所实施现场检查；（二）向有关单位和个人了解情况；（三）查阅、复制有关记录、票据以及其他资料；（四）查封与违法生猪屠宰活动有关的场所、设施，扣押与违法生猪屠宰活动有关的生猪、生猪产品以及屠宰工具和设备。
清单许可适用
-/
def check_a2b58e7ec9d4_34 : Rule := ⟨.option, "市、县（市、区）人民政府农业农村主管部门依法进行监督检查，可以采取下列措施：", ["进入生猪屠宰等有关场所实施现场检查", "向有关单位和个人了解情况", "查阅、复制有关记录、票据以及其他资料", "查封与违法生猪屠宰活动有关的场所、设施，扣押与违法生猪屠宰活动有关的生猪、生猪产品以及屠宰工具和设备"]⟩
theorem rule_a2b58e7ec9d4_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2b58e7ec9d4_34.items[k]? = some s) (a : eligible e s) :
    review check_a2b58e7ec9d4_34 e (k+1) = resolve .option (e.acted s) :=
  applicable check_a2b58e7ec9d4_34 e k s h a
example : tests check_a2b58e7ec9d4_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第十六条（节选）　人民政府及其职能部门应当采取下列措施预防职务犯罪：（一）实行政务公开和政府信息公开，接受社会监督；（二）规范行政执法行为，落实行政执法责任制和执法过错责任追究制；（三）加强对财政预算资金、国债资金、国有土地使用权出让金、土地征收征用补偿费用、社保资金和其他资金收支情况及国有公司、企业、事业单位财务管理的审计监督；（四）对市政、水利、交通、电力、通讯等公共投资建设项目，及政府采购、经营性土地使用权出让和产权交易等依法实行招标投标或者拍卖；（五）对人事、财政、行政审批、资金项目管理等工作中易发、多发职务犯罪岗位的工作人员加强监督；（六）其他预防职务犯罪工作措施。
清单义务适用
-/
def check_42ecadf79dfa_16 : Rule := ⟨.duty, "人民政府及其职能部门应当采取下列措施预防职务犯罪：", ["实行政务公开和政府信息公开，接受社会监督", "规范行政执法行为，落实行政执法责任制和执法过错责任追究制", "加强对财政预算资金、国债资金、国有土地使用权出让金、土地征收征用补偿费用、社保资金和其他资金收支情况及国有公司、企业、事业单位财务管理的审计监督", "对市政、水利、交通、电力、通讯等公共投资建设项目，及政府采购、经营性土地使用权出让和产权交易等依法实行招标投标或者拍卖", "对人事、财政、行政审批、资金项目管理等工作中易发、多发职务犯罪岗位的工作人员加强监督", "其他预防职务犯罪工作措施"]⟩
theorem rule_42ecadf79dfa_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_42ecadf79dfa_16.items[k]? = some s) (a : eligible e s) :
    review check_42ecadf79dfa_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_42ecadf79dfa_16 e k s h a
example : tests check_42ecadf79dfa_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明市预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e68a7225af
原文节选
第十八条（节选）　国有公司、企业、事业单位和人民团体应当采取下列措施预防职务犯罪：（一）建立健全重大投资、资产处置、资金调度、企业改制、人员分流、利益分配和其他重要经营活动决策、执行的监督管理制约机制；（二）实行厂务公开制度，企业的财务活动和企业负责人的经营管理行为要接受职工大会、职工代表大会和监事会的监督；（三）建立健全国有企业及国有资本占控股地位、主导地位企业领导人员的经济责任审计制度；（四）加强对人事、财务、物资供销、工程建设等重要岗位人员的管理和监督。
清单义务适用
-/
def check_42ecadf79dfa_18 : Rule := ⟨.duty, "国有公司、企业、事业单位和人民团体应当采取下列措施预防职务犯罪：", ["建立健全重大投资、资产处置、资金调度、企业改制、人员分流、利益分配和其他重要经营活动决策、执行的监督管理制约机制", "实行厂务公开制度，企业的财务活动和企业负责人的经营管理行为要接受职工大会、职工代表大会和监事会的监督", "建立健全国有企业及国有资本占控股地位、主导地位企业领导人员的经济责任审计制度", "加强对人事、财务、物资供销、工程建设等重要岗位人员的管理和监督"]⟩
theorem rule_42ecadf79dfa_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_42ecadf79dfa_18.items[k]? = some s) (a : eligible e s) :
    review check_42ecadf79dfa_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_42ecadf79dfa_18 e k s h a
example : tests check_42ecadf79dfa_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《昆明高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c5800a9a
原文节选
第六条（节选）　管委会履行以下职责：（一）宣传贯彻法律、法规和规章，依法制定和实施高新区有关管理规定及其他促进科技与经济社会发展相结合、提升自主创新能力的各项政策和措施；（二）依据昆明城市总体规划和经济社会发展规划，组织编制高新区产业园区规划、控制性详细规划和经济社会发展规划、计划，经市人民政府批准后组织实施；（三）按照管理权限审批或者核准进入高新区的企业和投资项目；（四）组织、引导、支持高新区的科技创新活动，推进创新型特色园区建设；（五）管理高新区的财政收支和国有资产；（六）负责高新区的规划、国土资源、住房和城乡建设、科技、教育、文化、卫生、生产安全、城市管理等事务；（七）组织建立中介、信息和信用等各类服务体系，为高新区的组织和个人提供服务；（八）根据授权行使其他职权。
清单职责适用
-/
def check_6603e1f86389_6 : Rule := ⟨.responsibility, "管委会履行以下职责：", ["宣传贯彻法律、法规和规章，依法制定和实施高新区有关管理规定及其他促进科技与经济社会发展相结合、提升自主创新能力的各项政策和措施", "依据昆明城市总体规划和经济社会发展规划，组织编制高新区产业园区规划、控制性详细规划和经济社会发展规划、计划，经市人民政府批准后组织实施", "按照管理权限审批或者核准进入高新区的企业和投资项目", "组织、引导、支持高新区的科技创新活动，推进创新型特色园区建设", "管理高新区的财政收支和国有资产", "负责高新区的规划、国土资源、住房和城乡建设、科技、教育、文化、卫生、生产安全、城市管理等事务", "组织建立中介、信息和信用等各类服务体系，为高新区的组织和个人提供服务", "根据授权行使其他职权"]⟩
theorem rule_6603e1f86389_6 (e : Evidence) (k : Nat) (s : String)
    (h : check_6603e1f86389_6.items[k]? = some s) (a : eligible e s) :
    review check_6603e1f86389_6 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_6603e1f86389_6 e k s h a
example : tests check_6603e1f86389_6 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
