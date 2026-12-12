import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第十九条（节选）　申请住房公积金贷款，应当符合下列条件：（一）申请贷款前缴存住房公积金达到规定的期限；（二）自有资金支付房款不低于规定的比例；（三）具有稳定的经济收入和贷款偿还能力；（四）无影响贷款偿还能力的债务；（五）提供必要的担保；（六）根据需要规定的其他条件。
清单义务适用
-/
def check_3bb4f3e4859a_19 : Rule := ⟨.duty, "申请住房公积金贷款，应当符合下列条件：", ["申请贷款前缴存住房公积金达到规定的期限", "自有资金支付房款不低于规定的比例", "具有稳定的经济收入和贷款偿还能力", "无影响贷款偿还能力的债务", "提供必要的担保", "根据需要规定的其他条件"]⟩
theorem rule_3bb4f3e4859a_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_3bb4f3e4859a_19.items[k]? = some s) (a : eligible e s) :
    review check_3bb4f3e4859a_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3bb4f3e4859a_19 e k s h a
example : tests check_3bb4f3e4859a_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第十八条（节选）　供水单位应当依法取得企业法人资格和取水许可证、卫生许可证，并履行下列义务：（一）具备符合国家和地方标准的取水、制水、输配水设施；（二）具备国家和地方规定的水质检测能力，能够开展与供水规模相适应的原水和供水水质检测；（三）供水水质、水压符合国家规定的标准，保障安全正常供水；（四）建立安全生产责任制度，配备专职安全生产管理人员；（五）从事制水、水泵运行、水质检验等岗位的人员应当经健康体检和专业培训合格；（六）定期检查、维护公共供水设施、市政道路配建的消火栓以及受委托管养的住宅项目配建的户外供水设施；（七）安装符合国家计量规定的结算水表，并定期检定、维修和更换；（八）建立经营服务信息公开制度，定期公开水质、水压、水价等相关信息；（九）履行服务承诺义务，建立投诉、查询专线和投诉处理机制，及时答复、处理用户反映的供水问题；（十）按照有关规定报送非居民用户用水量数据；（十一）法律、法规规定以及合同约定的其他事项。
清单义务适用
-/
def check_489c86034bc0_18 : Rule := ⟨.duty, "供水单位应当依法取得企业法人资格和取水许可证、卫生许可证，并履行下列义务：", ["具备符合国家和地方标准的取水、制水、输配水设施", "具备国家和地方规定的水质检测能力，能够开展与供水规模相适应的原水和供水水质检测", "供水水质、水压符合国家规定的标准，保障安全正常供水", "建立安全生产责任制度，配备专职安全生产管理人员", "从事制水、水泵运行、水质检验等岗位的人员应当经健康体检和专业培训合格", "定期检查、维护公共供水设施、市政道路配建的消火栓以及受委托管养的住宅项目配建的户外供水设施", "安装符合国家计量规定的结算水表，并定期检定、维修和更换", "建立经营服务信息公开制度，定期公开水质、水压、水价等相关信息", "履行服务承诺义务，建立投诉、查询专线和投诉处理机制，及时答复、处理用户反映的供水问题", "按照有关规定报送非居民用户用水量数据", "法律、法规规定以及合同约定的其他事项"]⟩
theorem rule_489c86034bc0_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_489c86034bc0_18.items[k]? = some s) (a : eligible e s) :
    review check_489c86034bc0_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_489c86034bc0_18 e k s h a
example : tests check_489c86034bc0_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第五十条（节选）　科学技术行政部门在促进技术转移工作中履行以下职责：（一）拟定技术转移相关政策，编制技术转移专项计划；（二）规范技术转移活动，维护技术转移市场秩序；（三）建设科技公共服务平台，定期收集发布技术转移信息，提供技术转移法规和政策咨询等服务；（四）推动技术转移服务机构建设，培育技术市场；（五）推动技术转移的产学研合作；（六）受理相关的投诉和举报；（七）法律法规规定的有关技术转移的其他职责。
清单职责适用
-/
def check_69fd8b4c0f87_50 : Rule := ⟨.responsibility, "科学技术行政部门在促进技术转移工作中履行以下职责：", ["拟定技术转移相关政策，编制技术转移专项计划", "规范技术转移活动，维护技术转移市场秩序", "建设科技公共服务平台，定期收集发布技术转移信息，提供技术转移法规和政策咨询等服务", "推动技术转移服务机构建设，培育技术市场", "推动技术转移的产学研合作", "受理相关的投诉和举报", "法律法规规定的有关技术转移的其他职责"]⟩
theorem rule_69fd8b4c0f87_50 (e : Evidence) (k : Nat) (s : String)
    (h : check_69fd8b4c0f87_50.items[k]? = some s) (a : eligible e s) :
    review check_69fd8b4c0f87_50 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_69fd8b4c0f87_50 e k s h a
example : tests check_69fd8b4c0f87_50 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二十四条（节选）　重点管理区养犬还应当遵守下列规定：（一）个人养犬每户限养一只，不得饲养烈性犬、大型犬；（二）不得在禁止遛犬的区域和时间内遛犬；（三）不得污染环境。
清单义务适用
-/
def check_7856588b0f28_24 : Rule := ⟨.duty, "重点管理区养犬还应当遵守下列规定：", ["个人养犬每户限养一只，不得饲养烈性犬、大型犬", "不得在禁止遛犬的区域和时间内遛犬", "不得污染环境"]⟩
theorem rule_7856588b0f28_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_7856588b0f28_24.items[k]? = some s) (a : eligible e s) :
    review check_7856588b0f28_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7856588b0f28_24 e k s h a
example : tests check_7856588b0f28_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第二十二条（节选）　兽医主管部门应当做好下列动物强制免疫的监督工作：（一）检查强制免疫实施方案的落实情况；（二）监督动物疫病预防控制机构、动物卫生监督机构依法履行职责的情况；（三）其他依法应当履行的监督职责。
清单义务适用
-/
def check_7d869faea8dd_22 : Rule := ⟨.duty, "兽医主管部门应当做好下列动物强制免疫的监督工作：", ["检查强制免疫实施方案的落实情况", "监督动物疫病预防控制机构、动物卫生监督机构依法履行职责的情况", "其他依法应当履行的监督职责"]⟩
theorem rule_7d869faea8dd_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_7d869faea8dd_22.items[k]? = some s) (a : eligible e s) :
    review check_7d869faea8dd_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7d869faea8dd_22 e k s h a
example : tests check_7d869faea8dd_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第二十九条（节选）　文物行政主管部门应当履行下列地下文物保护和监督管理职责：（一）建立健全地下文物保护和监督管理制度；（二）会同相关行政主管部门划定地下文物重点保护区和地下文物埋藏区，建立地下文物保护联合执法工作机制；（三）会同规划、城乡建设等相关行政主管部门做好建设、施工等相关单位和人员的地下文物保护宣传教育工作；（四）建立地下文物信息共享平台，汇总地下文物保存状况和保护需求信息，提供文物保护基础资料；（五）组织、指导考古调查、勘探、发掘工作；（六）对建设项目用地施工现场的地下文物保护工作进行监督检查；（七）对地下文物重点保护区和地下文物埋藏区进行日常安全巡查；（八）受理有关地下文物保护和管理工作的投诉，查处违法行为；（九）法律、法规规定的其他职责。
清单义务适用
-/
def check_e5fb432bb24b_29 : Rule := ⟨.duty, "文物行政主管部门应当履行下列地下文物保护和监督管理职责：", ["建立健全地下文物保护和监督管理制度", "会同相关行政主管部门划定地下文物重点保护区和地下文物埋藏区，建立地下文物保护联合执法工作机制", "会同规划、城乡建设等相关行政主管部门做好建设、施工等相关单位和人员的地下文物保护宣传教育工作", "建立地下文物信息共享平台，汇总地下文物保存状况和保护需求信息，提供文物保护基础资料", "组织、指导考古调查、勘探、发掘工作", "对建设项目用地施工现场的地下文物保护工作进行监督检查", "对地下文物重点保护区和地下文物埋藏区进行日常安全巡查", "受理有关地下文物保护和管理工作的投诉，查处违法行为", "法律、法规规定的其他职责"]⟩
theorem rule_e5fb432bb24b_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_e5fb432bb24b_29.items[k]? = some s) (a : eligible e s) :
    review check_e5fb432bb24b_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e5fb432bb24b_29 e k s h a
example : tests check_e5fb432bb24b_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第十九条（节选）　风景名胜区应当重点保护下列风景名胜资源：（一）整体空间环境，包括传统路网、街巷体系，历史建筑、规划控制建筑及其他风貌建筑的外形、空间布局和色彩，传统地形地貌和绿化空间；（二）秦淮河以及河道两岸风貌；（三）夫子庙、门东三条营、南捕厅等历史文化街区；（四）景区内城墙、夫子庙遗迹、瞻园、甘熙宅第、朝天宫、大报恩寺遗址、江南贡院等文物保护单位，尚未核定公布为文物保护单位的不可移动文物，市人民政府公布的历史建筑；（五）古桥梁、驳岸、水埠、古井、古碑刻、古牌坊等建（构）筑物，古树名木；（六）中国古琴艺术·金陵琴派、南京剪纸、秦淮灯会、南京白局、秦淮（夫子庙）传统风味小吃制作技艺、烙画、绳结等非物质文化遗产；（七）历史地名、历史掌故、商业老字号；（八）其他具有保护价值的风景名胜资源。
清单义务适用
-/
def check_76c6519fcf02_19 : Rule := ⟨.duty, "风景名胜区应当重点保护下列风景名胜资源：", ["整体空间环境，包括传统路网、街巷体系，历史建筑、规划控制建筑及其他风貌建筑的外形、空间布局和色彩，传统地形地貌和绿化空间", "秦淮河以及河道两岸风貌", "夫子庙、门东三条营、南捕厅等历史文化街区", "景区内城墙、夫子庙遗迹、瞻园、甘熙宅第、朝天宫、大报恩寺遗址、江南贡院等文物保护单位，尚未核定公布为文物保护单位的不可移动文物，市人民政府公布的历史建筑", "古桥梁、驳岸、水埠、古井、古碑刻、古牌坊等建（构）筑物，古树名木", "中国古琴艺术·金陵琴派、南京剪纸、秦淮灯会、南京白局、秦淮（夫子庙）传统风味小吃制作技艺、烙画、绳结等非物质文化遗产", "历史地名、历史掌故、商业老字号", "其他具有保护价值的风景名胜资源"]⟩
theorem rule_76c6519fcf02_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_76c6519fcf02_19.items[k]? = some s) (a : eligible e s) :
    review check_76c6519fcf02_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_76c6519fcf02_19 e k s h a
example : tests check_76c6519fcf02_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第九条（节选）　志愿者履行下列义务：（一）维护志愿者及志愿者组织的形象和声誉；（二）履行志愿服务承诺；（三）尊重志愿服务对象的意愿，不得损害志愿服务对象的合法权益；（四）不得向志愿服务对象收取或者变相收取报酬；（五）不得以志愿者身份从事营利性活动；（六）其他应当履行的义务。
清单义务适用
-/
def check_da3237635d9a_9 : Rule := ⟨.duty, "志愿者履行下列义务：", ["维护志愿者及志愿者组织的形象和声誉", "履行志愿服务承诺", "尊重志愿服务对象的意愿，不得损害志愿服务对象的合法权益", "不得向志愿服务对象收取或者变相收取报酬", "不得以志愿者身份从事营利性活动", "其他应当履行的义务"]⟩
theorem rule_da3237635d9a_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_da3237635d9a_9.items[k]? = some s) (a : eligible e s) :
    review check_da3237635d9a_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_da3237635d9a_9 e k s h a
example : tests check_da3237635d9a_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第四十一条（节选）　排水行政主管部门应当履行下列排水监督管理职责：（一）建立健全排水设施管理和维护运营制度；（二）组织编制年度公共排水设施建设和维护计划；（三）指导和监督排水设施建设、河道排水口设置以及排水户预处理设施和水质、水量检测设施建设；（四）对排入排水设施的水质、水量进行监测，建立监测档案；（五）对排水设施的安全保护、运行情况、工程维修质量、污水处理情况进行监督检查；（六）受理有关排水管理工作的投诉，及时调处纠纷，依法查处违法行为；（七）依法应当履行的其他职责。
清单义务适用
-/
def check_6c0d80ebec7c_41 : Rule := ⟨.duty, "排水行政主管部门应当履行下列排水监督管理职责：", ["建立健全排水设施管理和维护运营制度", "组织编制年度公共排水设施建设和维护计划", "指导和监督排水设施建设、河道排水口设置以及排水户预处理设施和水质、水量检测设施建设", "对排入排水设施的水质、水量进行监测，建立监测档案", "对排水设施的安全保护、运行情况、工程维修质量、污水处理情况进行监督检查", "受理有关排水管理工作的投诉，及时调处纠纷，依法查处违法行为", "依法应当履行的其他职责"]⟩
theorem rule_6c0d80ebec7c_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_6c0d80ebec7c_41.items[k]? = some s) (a : eligible e s) :
    review check_6c0d80ebec7c_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6c0d80ebec7c_41 e k s h a
example : tests check_6c0d80ebec7c_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第二十二条（节选）　实施教育督导可以采取下列方式：（一）听取被督导单位的情况汇报；（二）查阅、复制财务账目和与督导事项有关的其他文件、资料；（三）参加教育教学活动或者进行其他现场考察；（四）参加有关工作会议或者组织召开座谈会；（五）开展问卷调查、测评、个别访谈；（六）法律、法规和国家、省、市规定的其他督导方式。
清单许可适用
-/
def check_b2eec7f81bf0_22 : Rule := ⟨.option, "实施教育督导可以采取下列方式：", ["听取被督导单位的情况汇报", "查阅、复制财务账目和与督导事项有关的其他文件、资料", "参加教育教学活动或者进行其他现场考察", "参加有关工作会议或者组织召开座谈会", "开展问卷调查、测评、个别访谈", "法律、法规和国家、省、市规定的其他督导方式"]⟩
theorem rule_b2eec7f81bf0_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_b2eec7f81bf0_22.items[k]? = some s) (a : eligible e s) :
    review check_b2eec7f81bf0_22 e (k+1) = resolve .option (e.acted s) :=
  applicable check_b2eec7f81bf0_22 e k s h a
example : tests check_b2eec7f81bf0_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十一条（节选）　残疾人按照有关规定享受下列优惠待遇：（一）免费乘坐市内公共汽车、城市轨道交通车辆、渡船等公共交通工具；（二）残疾人携带必备的辅助器具以及有识别标识的服务犬出入公共场所、乘坐市内公共交通工具以及出租汽车，有关主体应当给予便利，并不得另行收费；（三）残疾人驾驶汽车，在公共停车设施和城市道路停车泊位停车的，按照有关规定减免停车费用，鼓励其他停车场减免残疾人停车费用；（四）视力、听力、言语残疾人本人使用手机，按照有关规定享受信息（流量）补贴或者优惠政策；（五）下肢残疾人购买、更新符合国家标准的残疾人机动（电动）轮椅车可以享受补贴；（六）国家、省、市规定的其他优惠待遇。
清单权利适用
-/
def check_b6dd69a2af10_41 : Rule := ⟨.right, "残疾人按照有关规定享受下列优惠待遇：", ["免费乘坐市内公共汽车、城市轨道交通车辆、渡船等公共交通工具", "残疾人携带必备的辅助器具以及有识别标识的服务犬出入公共场所、乘坐市内公共交通工具以及出租汽车，有关主体应当给予便利，并不得另行收费", "残疾人驾驶汽车，在公共停车设施和城市道路停车泊位停车的，按照有关规定减免停车费用，鼓励其他停车场减免残疾人停车费用", "视力、听力、言语残疾人本人使用手机，按照有关规定享受信息（流量）补贴或者优惠政策", "下肢残疾人购买、更新符合国家标准的残疾人机动（电动）轮椅车可以享受补贴", "国家、省、市规定的其他优惠待遇"]⟩
theorem rule_b6dd69a2af10_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_b6dd69a2af10_41.items[k]? = some s) (a : eligible e s) :
    review check_b6dd69a2af10_41 e (k+1) = resolve .right (e.acted s) :=
  applicable check_b6dd69a2af10_41 e k s h a
example : tests check_b6dd69a2af10_41 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第四十二条（节选）　公共娱乐场所应当遵守下列消防安全管理规定：（一）制定防火安全管理制度和紧急安全疏散方案，设立消防安全疏散引导员，在营业时间和营业结束后指定专人进行安全巡视检查；（二）建立健全全员防火安全责任制度和培训制度，员工应当掌握必要的消防安全知识，具备使用灭火器材、组织人员疏散等能力；（三）不得在营业时间进行设备检修、电气焊、油漆粉刷等影响消防安全的施工、维修作业；（四）法律、法规的其他规定。
清单义务适用
-/
def check_46663b52e1c9_42 : Rule := ⟨.duty, "公共娱乐场所应当遵守下列消防安全管理规定：", ["制定防火安全管理制度和紧急安全疏散方案，设立消防安全疏散引导员，在营业时间和营业结束后指定专人进行安全巡视检查", "建立健全全员防火安全责任制度和培训制度，员工应当掌握必要的消防安全知识，具备使用灭火器材、组织人员疏散等能力", "不得在营业时间进行设备检修、电气焊、油漆粉刷等影响消防安全的施工、维修作业", "法律、法规的其他规定"]⟩
theorem rule_46663b52e1c9_42 (e : Evidence) (k : Nat) (s : String)
    (h : check_46663b52e1c9_42.items[k]? = some s) (a : eligible e s) :
    review check_46663b52e1c9_42 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46663b52e1c9_42 e k s h a
example : tests check_46663b52e1c9_42 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第二十九条（节选）　景区管理机构应当采取下列措施加强安全管理：（一）合理规划、设置登山线路，并在出入口、游览区、重要景点、游径端点，设置明显的游览指示标志；（二）在登山道沿途设置线路标志和禁行标志，配备必要的废弃物收集容器等设施；（三）在危险地带和游客可能遭受伤害的区域设置安全保护设施和警示标识。
清单义务适用
-/
def check_f727755933b9_29 : Rule := ⟨.duty, "景区管理机构应当采取下列措施加强安全管理：", ["合理规划、设置登山线路，并在出入口、游览区、重要景点、游径端点，设置明显的游览指示标志", "在登山道沿途设置线路标志和禁行标志，配备必要的废弃物收集容器等设施", "在危险地带和游客可能遭受伤害的区域设置安全保护设施和警示标识"]⟩
theorem rule_f727755933b9_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_f727755933b9_29.items[k]? = some s) (a : eligible e s) :
    review check_f727755933b9_29 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f727755933b9_29 e k s h a
example : tests check_f727755933b9_29 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第二十三条（节选）　器官捐献登记应当明确下列事项：（一）捐献人的姓名、性别、年龄、职业、家庭住址、身份证号；（二）捐献人自愿捐献的器官名称；（三）配偶、成年子女、父母的联系方式。
清单义务适用
-/
def check_54df3155a453_23 : Rule := ⟨.duty, "器官捐献登记应当明确下列事项：", ["捐献人的姓名、性别、年龄、职业、家庭住址、身份证号", "捐献人自愿捐献的器官名称", "配偶、成年子女、父母的联系方式"]⟩
theorem rule_54df3155a453_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_54df3155a453_23.items[k]? = some s) (a : eligible e s) :
    review check_54df3155a453_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_54df3155a453_23 e k s h a
example : tests check_54df3155a453_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《南京市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19
原文节选
第十七条（节选）　对濒临消失、活态传承困难的代表性项目，应当列入濒危项目名录，文化行政主管部门应当采取下列措施实施抢救性保护：（一）会同有关部门制定抢救保护方案，优先安排资金和展示、展演场地；（二）对国家级代表性传承人和六十岁以上省级代表性传承人给予重点保护，为其提供工作和生活便利；（三）安排或者招募二名以上常随学员学艺，并为其生活提供基本保障；（四）记录代表性传承人掌握的技艺和工艺流程。
清单义务适用
-/
def check_d17ffa001aa2_17 : Rule := ⟨.duty, "对濒临消失、活态传承困难的代表性项目，应当列入濒危项目名录，文化行政主管部门应当采取下列措施实施抢救性保护：", ["会同有关部门制定抢救保护方案，优先安排资金和展示、展演场地", "对国家级代表性传承人和六十岁以上省级代表性传承人给予重点保护，为其提供工作和生活便利", "安排或者招募二名以上常随学员学艺，并为其生活提供基本保障", "记录代表性传承人掌握的技艺和工艺流程"]⟩
theorem rule_d17ffa001aa2_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_d17ffa001aa2_17.items[k]? = some s) (a : eligible e s) :
    review check_d17ffa001aa2_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_d17ffa001aa2_17 e k s h a
example : tests check_d17ffa001aa2_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
