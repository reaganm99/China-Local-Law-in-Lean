import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第十八条（节选）　人民调解员应当遵守以下规定：（一）不得徇私舞弊；（二）不得压制、打击报复当事人；（三）不得侮辱当事人；（四）不得泄露当事人的隐私和商业秘密；（五）不得吃请受礼。
清单义务适用
-/
def check_dffff1f9936f_18 : Rule := ⟨.duty, "人民调解员应当遵守以下规定：", ["不得徇私舞弊", "不得压制、打击报复当事人", "不得侮辱当事人", "不得泄露当事人的隐私和商业秘密", "不得吃请受礼"]⟩
theorem rule_dffff1f9936f_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_dffff1f9936f_18.items[k]? = some s) (a : eligible e s) :
    review check_dffff1f9936f_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dffff1f9936f_18 e k s h a
example : tests check_dffff1f9936f_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第二十六条（节选）　人民调解委员会调查了解纠纷事实可以采取以下方式：（一）审阅纠纷当事人的申请材料；（二）听取纠纷当事人的陈述和要求；（三）走访知情人和有关单位；（四）察看有关物品和现场；（五）查阅有关书面材料、资料；（六）其他依法可采用的调查了解方式。
清单许可适用
-/
def check_dffff1f9936f_26 : Rule := ⟨.option, "人民调解委员会调查了解纠纷事实可以采取以下方式：", ["审阅纠纷当事人的申请材料", "听取纠纷当事人的陈述和要求", "走访知情人和有关单位", "察看有关物品和现场", "查阅有关书面材料、资料", "其他依法可采用的调查了解方式"]⟩
theorem rule_dffff1f9936f_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_dffff1f9936f_26.items[k]? = some s) (a : eligible e s) :
    review check_dffff1f9936f_26 e (k+1) = resolve .option (e.acted s) :=
  applicable check_dffff1f9936f_26 e k s h a
example : tests check_dffff1f9936f_26 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第四十一条（节选）　在人民调解活动中，纠纷当事人承担下列义务：（一）如实陈述纠纷事实，不得提供虚假证明材料；（二）遵守调解规则；（三）不得加剧纠纷、激化矛盾；（四）自觉履行人民调解协议。
清单义务适用
-/
def check_dffff1f9936f_41 : Rule := ⟨.duty, "在人民调解活动中，纠纷当事人承担下列义务：", ["如实陈述纠纷事实，不得提供虚假证明材料", "遵守调解规则", "不得加剧纠纷、激化矛盾", "自觉履行人民调解协议"]⟩
theorem rule_dffff1f9936f_41 (e : Evidence) (k : Nat) (s : String)
    (h : check_dffff1f9936f_41.items[k]? = some s) (a : eligible e s) :
    review check_dffff1f9936f_41 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dffff1f9936f_41 e k s h a
example : tests check_dffff1f9936f_41 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第四十八条（节选）　各级司法行政机关指导人民调解工作应当履行以下职责：（一）对成绩显著的人民调解委员会和人民调解员予以表彰和奖励；（二）督促、帮助人民调解委员会加强自身建设，建立和完善人民调解工作制度；（三）总结交流人民调解工作经验，调查研究民间纠纷的特点和规律，指导人民调解委员会改进工作；（四）定期对人民调解员进行培训，提高人民调解员队伍素质；（五）重视和加强乡镇、街道司法所的建设，提高司法所对人民调解委员会的指导水平；（六）加强与人民法院的协调和配合。
清单义务适用
-/
def check_dffff1f9936f_48 : Rule := ⟨.duty, "各级司法行政机关指导人民调解工作应当履行以下职责：", ["对成绩显著的人民调解委员会和人民调解员予以表彰和奖励", "督促、帮助人民调解委员会加强自身建设，建立和完善人民调解工作制度", "总结交流人民调解工作经验，调查研究民间纠纷的特点和规律，指导人民调解委员会改进工作", "定期对人民调解员进行培训，提高人民调解员队伍素质", "重视和加强乡镇、街道司法所的建设，提高司法所对人民调解委员会的指导水平", "加强与人民法院的协调和配合"]⟩
theorem rule_dffff1f9936f_48 (e : Evidence) (k : Nat) (s : String)
    (h : check_dffff1f9936f_48.items[k]? = some s) (a : eligible e s) :
    review check_dffff1f9936f_48 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dffff1f9936f_48 e k s h a
example : tests check_dffff1f9936f_48 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文节选
第四十九条（节选）　乡镇、街道司法所、司法助理员指导人民调解工作应当履行以下职责：（一）解答人民调解委员会就人民调解工作有关问题提出的咨询；（二）解答、处理纠纷当事人就人民调解工作有关问题提出的咨询和投诉；（三）应人民调解委员会的请求或者根据需要，协助、参与民间纠纷的调解活动；（四）对人民调解委员会主持达成的调解协议予以检查，发现违背法律、法规的，应当提出纠正建议；（五）检查和指导人民调解委员会的防止纠纷激化工作，了解各单位、各地区的纠纷特点和信息，建立高效、及时的纠纷社情报告制度。
清单义务适用
-/
def check_dffff1f9936f_49 : Rule := ⟨.duty, "乡镇、街道司法所、司法助理员指导人民调解工作应当履行以下职责：", ["解答人民调解委员会就人民调解工作有关问题提出的咨询", "解答、处理纠纷当事人就人民调解工作有关问题提出的咨询和投诉", "应人民调解委员会的请求或者根据需要，协助、参与民间纠纷的调解活动", "对人民调解委员会主持达成的调解协议予以检查，发现违背法律、法规的，应当提出纠正建议", "检查和指导人民调解委员会的防止纠纷激化工作，了解各单位、各地区的纠纷特点和信息，建立高效、及时的纠纷社情报告制度"]⟩
theorem rule_dffff1f9936f_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_dffff1f9936f_49.items[k]? = some s) (a : eligible e s) :
    review check_dffff1f9936f_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dffff1f9936f_49 e k s h a
example : tests check_dffff1f9936f_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二十条（节选）　居民会议行使下列职权：（一）对居民委员会的工作实施监督，听取并通过居民委员会的工作报告和财务收支情况报告；（二）决定居民委员会成员的撤换和补选；（三）讨论制定和修订居民公约；（四）变更或者撤销居民委员会不适当的决定；（五）听取居民对政府和居民委员会工作的意见、建议和要求；（六）讨论决定涉及本居住地区全体居民利益的其它事项。
清单职权适用
-/
def check_ce621314ae84_20 : Rule := ⟨.power, "居民会议行使下列职权：", ["对居民委员会的工作实施监督，听取并通过居民委员会的工作报告和财务收支情况报告", "决定居民委员会成员的撤换和补选", "讨论制定和修订居民公约", "变更或者撤销居民委员会不适当的决定", "听取居民对政府和居民委员会工作的意见、建议和要求", "讨论决定涉及本居住地区全体居民利益的其它事项"]⟩
theorem rule_ce621314ae84_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_ce621314ae84_20.items[k]? = some s) (a : eligible e s) :
    review check_ce621314ae84_20 e (k+1) = resolve .power (e.acted s) :=
  applicable check_ce621314ae84_20 e k s h a
example : tests check_ce621314ae84_20 =
    [.invalidIndex, .listedPower, .listedPower, .listedPower, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文节选
第十二条（节选）　工会劳动法律监督员应当具备以下条件：（一）具有一定的文化知识、政策水平和工作能力，熟悉劳动法律、法规、规章和政策；（二）热心维护职工合法权益；（三）奉公守法，清正廉洁。
清单义务适用
-/
def check_b19ab68d1b0c_12 : Rule := ⟨.duty, "工会劳动法律监督员应当具备以下条件：", ["具有一定的文化知识、政策水平和工作能力，熟悉劳动法律、法规、规章和政策", "热心维护职工合法权益", "奉公守法，清正廉洁"]⟩
theorem rule_b19ab68d1b0c_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_b19ab68d1b0c_12.items[k]? = some s) (a : eligible e s) :
    review check_b19ab68d1b0c_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b19ab68d1b0c_12 e k s h a
example : tests check_b19ab68d1b0c_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第十条（节选）　特许经营可以采用下列方式：（一）在一定期限内，将市政公用项目授予特许经营者投资建设并运营，期限届满无偿移交给市政府；（二）在一定期限内，将市政公用项目移交特许经营者运营，期限届满无偿移交给市政府；（三）在一定期限内，委托特许经营者提供公共服务；（四）法律、法规规定的其他方式。
清单许可适用
-/
def check_e7856c8760e3_10 : Rule := ⟨.option, "特许经营可以采用下列方式：", ["在一定期限内，将市政公用项目授予特许经营者投资建设并运营，期限届满无偿移交给市政府", "在一定期限内，将市政公用项目移交特许经营者运营，期限届满无偿移交给市政府", "在一定期限内，委托特许经营者提供公共服务", "法律、法规规定的其他方式"]⟩
theorem rule_e7856c8760e3_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_e7856c8760e3_10.items[k]? = some s) (a : eligible e s) :
    review check_e7856c8760e3_10 e (k+1) = resolve .option (e.acted s) :=
  applicable check_e7856c8760e3_10 e k s h a
example : tests check_e7856c8760e3_10 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第十一条（节选）　志愿者享有以下权利：（一）参加志愿服务组织的活动；（二）接受与志愿服务有关的知识和服务技能培训；（三）参与志愿服务组织的管理，对其工作提出建议、批评和进行监督；（四）参与志愿服务计划的拟定、设计、执行及评估，获得所参与志愿服务活动的完整信息；（五）请求志愿服务组织帮助解决在志愿服务活动中遇到的困难和问题；（六）获得从事志愿服务工作所需的物质和安全保障；（七）有困难时优先获得志愿服务组织的帮助和服务；（八）自由退出志愿服务组织；（九）其他应当享有的权利。
清单权利适用
-/
def check_1798c800d825_11 : Rule := ⟨.right, "志愿者享有以下权利：", ["参加志愿服务组织的活动", "接受与志愿服务有关的知识和服务技能培训", "参与志愿服务组织的管理，对其工作提出建议、批评和进行监督", "参与志愿服务计划的拟定、设计、执行及评估，获得所参与志愿服务活动的完整信息", "请求志愿服务组织帮助解决在志愿服务活动中遇到的困难和问题", "获得从事志愿服务工作所需的物质和安全保障", "有困难时优先获得志愿服务组织的帮助和服务", "自由退出志愿服务组织", "其他应当享有的权利"]⟩
theorem rule_1798c800d825_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_1798c800d825_11.items[k]? = some s) (a : eligible e s) :
    review check_1798c800d825_11 e (k+1) = resolve .right (e.acted s) :=
  applicable check_1798c800d825_11 e k s h a
example : tests check_1798c800d825_11 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文节选
第十五条（节选）　申请设置大型户外广告设施的单位和个人，应当向市容环卫主管部门提交下列材料：（一）按照要求填写的设置申请表；（二）营业执照或者其他证明主体资格合法有效的文件；（三）设施设置的正立面图、安全结构图及彩色效果图以及设置位置的地形图；（四）设置的场地、设施的所有权或者使用权证明文件；（五）法律、法规规定的其他应当提供的材料。
清单义务适用
-/
def check_614877fca674_15 : Rule := ⟨.duty, "申请设置大型户外广告设施的单位和个人，应当向市容环卫主管部门提交下列材料：", ["按照要求填写的设置申请表", "营业执照或者其他证明主体资格合法有效的文件", "设施设置的正立面图、安全结构图及彩色效果图以及设置位置的地形图", "设置的场地、设施的所有权或者使用权证明文件", "法律、法规规定的其他应当提供的材料"]⟩
theorem rule_614877fca674_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_614877fca674_15.items[k]? = some s) (a : eligible e s) :
    review check_614877fca674_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_614877fca674_15 e k s h a
example : tests check_614877fca674_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第六十六条（节选）　旅游主管部门和其他有关部门的行政执法人员执行公务时，可以采取下列措施：（一）查阅、调阅或者复制被检查单位与检查事项有关的资料；（二）进入被检查单位或者现场进行检查或者调查；（三）依法采取抽样取证或者先行登记保存方法收集证据；（四）法律、法规规定的其他措施。
清单许可适用
-/
def check_03816d55ea45_66 : Rule := ⟨.option, "旅游主管部门和其他有关部门的行政执法人员执行公务时，可以采取下列措施：", ["查阅、调阅或者复制被检查单位与检查事项有关的资料", "进入被检查单位或者现场进行检查或者调查", "依法采取抽样取证或者先行登记保存方法收集证据", "法律、法规规定的其他措施"]⟩
theorem rule_03816d55ea45_66 (e : Evidence) (k : Nat) (s : String)
    (h : check_03816d55ea45_66.items[k]? = some s) (a : eligible e s) :
    review check_03816d55ea45_66 e (k+1) = resolve .option (e.acted s) :=
  applicable check_03816d55ea45_66 e k s h a
example : tests check_03816d55ea45_66 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第十条（节选）　功能型无人车测试主体、应用主体应当符合下列条件：（一）在中华人民共和国境内依法成立并具有独立法人资格；（二）具备国家和省、市规定的技术能力；（三）具备符合道路测试或者创新应用条件的车辆；（四）配备远程监控系统，具备紧急接管能力；（五）对功能型无人车道路测试、创新应用可能造成的人身和财产损失，具备民事赔偿能力；（六）国家和省规定的其他条件。
清单义务适用
-/
def check_c16ee67cd9bd_10 : Rule := ⟨.duty, "功能型无人车测试主体、应用主体应当符合下列条件：", ["在中华人民共和国境内依法成立并具有独立法人资格", "具备国家和省、市规定的技术能力", "具备符合道路测试或者创新应用条件的车辆", "配备远程监控系统，具备紧急接管能力", "对功能型无人车道路测试、创新应用可能造成的人身和财产损失，具备民事赔偿能力", "国家和省规定的其他条件"]⟩
theorem rule_c16ee67cd9bd_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_c16ee67cd9bd_10.items[k]? = some s) (a : eligible e s) :
    review check_c16ee67cd9bd_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c16ee67cd9bd_10 e k s h a
example : tests check_c16ee67cd9bd_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第十一条（节选）　各级法律援助机构在本级司法行政部门的领导下，具体负责组织、指导、协调法律援助工作，履行以下职责：（一）贯彻执行法律、法规中有关法律援助的规定；（二）负责受理、审查和批准法律援助申请；（三）负责组织、指派法律服务机构和法律援助人员办理法律援助事务；（四）负责对法律援助的指导、监督和援助案件的质量管理；（五）负责法律援助资金的管理和使用；（六）负责法律援助档案、资料的管理；（七）负责法律援助工作的宣传和交流；（八）负责承办政府指定的其他有关法律援助事项。
清单职责适用
-/
def check_d8f27f9cc890_11 : Rule := ⟨.responsibility, "各级法律援助机构在本级司法行政部门的领导下，具体负责组织、指导、协调法律援助工作，履行以下职责：", ["贯彻执行法律、法规中有关法律援助的规定", "负责受理、审查和批准法律援助申请", "负责组织、指派法律服务机构和法律援助人员办理法律援助事务", "负责对法律援助的指导、监督和援助案件的质量管理", "负责法律援助资金的管理和使用", "负责法律援助档案、资料的管理", "负责法律援助工作的宣传和交流", "负责承办政府指定的其他有关法律援助事项"]⟩
theorem rule_d8f27f9cc890_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_d8f27f9cc890_11.items[k]? = some s) (a : eligible e s) :
    review check_d8f27f9cc890_11 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d8f27f9cc890_11 e k s h a
example : tests check_d8f27f9cc890_11 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文节选
第三十五条（节选）　市场监督管理部门依法承担以下职责：（一）负责瓶装燃气充装、检验单位的安全监察工作，查处瓶装燃气充装单位违规充装行为，建立气瓶充装信息追溯体系，负责瓶装燃气充装单位的气瓶使用登记和定期检验的安全监察工作以及充装单位的特种设备的安全监察工作；（二）负责查处燃气价格违法行为；（三）负责燃气燃烧器具流通环节的监督管理，查处销售国家明令淘汰并禁止销售或者超过使用年限的燃气燃烧器具行为；（四）负责燃气管道安装工程监督检验的安全监察工作。
清单职责适用
-/
def check_3538b5e4481e_35 : Rule := ⟨.responsibility, "市场监督管理部门依法承担以下职责：", ["负责瓶装燃气充装、检验单位的安全监察工作，查处瓶装燃气充装单位违规充装行为，建立气瓶充装信息追溯体系，负责瓶装燃气充装单位的气瓶使用登记和定期检验的安全监察工作以及充装单位的特种设备的安全监察工作", "负责查处燃气价格违法行为", "负责燃气燃烧器具流通环节的监督管理，查处销售国家明令淘汰并禁止销售或者超过使用年限的燃气燃烧器具行为", "负责燃气管道安装工程监督检验的安全监察工作"]⟩
theorem rule_3538b5e4481e_35 (e : Evidence) (k : Nat) (s : String)
    (h : check_3538b5e4481e_35.items[k]? = some s) (a : eligible e s) :
    review check_3538b5e4481e_35 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_3538b5e4481e_35 e k s h a
example : tests check_3538b5e4481e_35 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第十七条（节选）　市区范围内的建设工程配套生活垃圾分类设施，应当符合以下要求：（一）新建、改建、扩建建设项目配套建设的垃圾投放点，应当按照要求的比例设置，具备生活垃圾收集容器集置场所的功能；（二）已有的垃圾转运站、垃圾容器间应当逐步改造为符合生活垃圾分类要求的生活垃圾接驳场所、生活垃圾收集容器集置场所。
清单义务适用
-/
def check_29d522835563_17 : Rule := ⟨.duty, "市区范围内的建设工程配套生活垃圾分类设施，应当符合以下要求：", ["新建、改建、扩建建设项目配套建设的垃圾投放点，应当按照要求的比例设置，具备生活垃圾收集容器集置场所的功能", "已有的垃圾转运站、垃圾容器间应当逐步改造为符合生活垃圾分类要求的生活垃圾接驳场所、生活垃圾收集容器集置场所"]⟩
theorem rule_29d522835563_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_29d522835563_17.items[k]? = some s) (a : eligible e s) :
    review check_29d522835563_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_29d522835563_17 e k s h a
example : tests check_29d522835563_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第二十七条（节选）　生活垃圾分类投放应当符合以下规定：（一）可回收物应当交售给再生资源回收经营者，或者投放至可回收物收集容器；（二）有害垃圾应当交给有害垃圾回收经营者，或者投放至有害垃圾收集容器；（三）餐厨废弃物应当交给有相应资质的单位收集，其他易腐垃圾应当投放至易腐垃圾收集容器；（四）其他垃圾应当投放至其他垃圾收集容器。
清单义务适用
-/
def check_29d522835563_27 : Rule := ⟨.duty, "生活垃圾分类投放应当符合以下规定：", ["可回收物应当交售给再生资源回收经营者，或者投放至可回收物收集容器", "有害垃圾应当交给有害垃圾回收经营者，或者投放至有害垃圾收集容器", "餐厨废弃物应当交给有相应资质的单位收集，其他易腐垃圾应当投放至易腐垃圾收集容器", "其他垃圾应当投放至其他垃圾收集容器"]⟩
theorem rule_29d522835563_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_29d522835563_27.items[k]? = some s) (a : eligible e s) :
    review check_29d522835563_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_29d522835563_27 e k s h a
example : tests check_29d522835563_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文节选
第七条（节选）　市人民政府生态环境主管部门对本辖区内的饮用水源保护实施统一监督管理，具体行使下列职责：（一）贯彻国家有关饮用水源保护的方针、政策，组织实施饮用水源保护的法律、法规和规章；（二）会同有关部门编制饮用水源保护区区划方案；（三）负责饮用水源水质监测工作；（四）查处污染饮用水源的违法行为和事故；（五）协调各有关行政主管部门的饮用水源保护工作；（六）法律、法规规定的其他职责。
清单职责适用
-/
def check_12a0eb08ee46_7 : Rule := ⟨.responsibility, "市人民政府生态环境主管部门对本辖区内的饮用水源保护实施统一监督管理，具体行使下列职责：", ["贯彻国家有关饮用水源保护的方针、政策，组织实施饮用水源保护的法律、法规和规章", "会同有关部门编制饮用水源保护区区划方案", "负责饮用水源水质监测工作", "查处污染饮用水源的违法行为和事故", "协调各有关行政主管部门的饮用水源保护工作", "法律、法规规定的其他职责"]⟩
theorem rule_12a0eb08ee46_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_12a0eb08ee46_7.items[k]? = some s) (a : eligible e s) :
    review check_12a0eb08ee46_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_12a0eb08ee46_7 e k s h a
example : tests check_12a0eb08ee46_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文节选
第十五条（节选）　心理咨询机构可以提供下列心理咨询服务：（一）一般心理状态与功能的评估；（二）心理发展偏差的咨询与干预；（三）认知、情绪或者行为问题的咨询与干预；（四）社会适应不良的咨询与干预；（五）国家有关部门规定的其他心理咨询服务。
清单许可适用
-/
def check_75bf4d77c42c_15 : Rule := ⟨.option, "心理咨询机构可以提供下列心理咨询服务：", ["一般心理状态与功能的评估", "心理发展偏差的咨询与干预", "认知、情绪或者行为问题的咨询与干预", "社会适应不良的咨询与干预", "国家有关部门规定的其他心理咨询服务"]⟩
theorem rule_75bf4d77c42c_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_75bf4d77c42c_15.items[k]? = some s) (a : eligible e s) :
    review check_75bf4d77c42c_15 e (k+1) = resolve .option (e.acted s) :=
  applicable check_75bf4d77c42c_15 e k s h a
example : tests check_75bf4d77c42c_15 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第十一条（节选）　绩效管理规划应当包括以下主要内容：（一）本单位主要职责和承担的工作任务概述；（二）履行主要职责和完成工作任务的总目标和主要指标；（三）影响目标和工作任务的关键因素分析；（四）完成目标和工作任务的方法、措施；（五）和绩效管理有关的其他重大事项。
清单义务适用
-/
def check_1fa10459c64f_11 : Rule := ⟨.duty, "绩效管理规划应当包括以下主要内容：", ["本单位主要职责和承担的工作任务概述", "履行主要职责和完成工作任务的总目标和主要指标", "影响目标和工作任务的关键因素分析", "完成目标和工作任务的方法、措施", "和绩效管理有关的其他重大事项"]⟩
theorem rule_1fa10459c64f_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_1fa10459c64f_11.items[k]? = some s) (a : eligible e s) :
    review check_1fa10459c64f_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1fa10459c64f_11 e k s h a
example : tests check_1fa10459c64f_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第九条（节选）　编制湘湖度假区规划应当遵循以下要求：（一）符合有关法律、法规规定；（二）符合杭州市城市总体规划、杭州市土地利用总体规划、杭州市生态保护红线、杭州市环境功能区划的要求，与区域有关规划相衔接；（三）坚持保护优先，合理利用饮用水水源、沿湖岸线资源，防止环境污染；（四）坚持节约土地，集约发展。
清单义务适用
-/
def check_88206e577cde_9 : Rule := ⟨.duty, "编制湘湖度假区规划应当遵循以下要求：", ["符合有关法律、法规规定", "符合杭州市城市总体规划、杭州市土地利用总体规划、杭州市生态保护红线、杭州市环境功能区划的要求，与区域有关规划相衔接", "坚持保护优先，合理利用饮用水水源、沿湖岸线资源，防止环境污染", "坚持节约土地，集约发展"]⟩
theorem rule_88206e577cde_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_88206e577cde_9.items[k]? = some s) (a : eligible e s) :
    review check_88206e577cde_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_88206e577cde_9 e k s h a
example : tests check_88206e577cde_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第十一条（节选）　编制风景区规划应当遵循以下原则：（一）符合有关法律、法规的规定；（二）符合杭州市城市总体规划，与土地利用总体规划相协调，与杭州市国民经济和社会发展计划相衔接；（三）保持风景区自然景观原有风貌和人文景观历史风貌，保护自然生态环境，改善环境质量，各项建设应当与风景区环境相协调，防止风景区城市化、人工化和商业化；（四）协调处理好保护与建设、近期与远期、局部与整体的关系。
清单义务适用
-/
def check_c7039608f55f_11 : Rule := ⟨.duty, "编制风景区规划应当遵循以下原则：", ["符合有关法律、法规的规定", "符合杭州市城市总体规划，与土地利用总体规划相协调，与杭州市国民经济和社会发展计划相衔接", "保持风景区自然景观原有风貌和人文景观历史风貌，保护自然生态环境，改善环境质量，各项建设应当与风景区环境相协调，防止风景区城市化、人工化和商业化", "协调处理好保护与建设、近期与远期、局部与整体的关系"]⟩
theorem rule_c7039608f55f_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_c7039608f55f_11.items[k]? = some s) (a : eligible e s) :
    review check_c7039608f55f_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c7039608f55f_11 e k s h a
example : tests check_c7039608f55f_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第七条（节选）　杭州高新技术产业开发区管理委员会（以下简称高新区管委会）由市人民政府派出，负责高新区的经济建设和管理工作，具体承担下列职责：（一）依法编制并组织实施高新区建设发展规划；（二）制定并组织实施促进高新技术产业发展的政策措施；（三）负责高新区的招商引资、科技创新、人才引进、知识产权保护等工作；（四）负责高新区对外经济技术合作和其他涉外经济活动；（五）法律、法规、规章以及市和区、县（市）人民政府及其有关部门赋予的其他职责。
清单职责适用
-/
def check_d85438399aa2_7 : Rule := ⟨.responsibility, "杭州高新技术产业开发区管理委员会（以下简称高新区管委会）由市人民政府派出，负责高新区的经济建设和管理工作，具体承担下列职责：", ["依法编制并组织实施高新区建设发展规划", "制定并组织实施促进高新技术产业发展的政策措施", "负责高新区的招商引资、科技创新、人才引进、知识产权保护等工作", "负责高新区对外经济技术合作和其他涉外经济活动", "法律、法规、规章以及市和区、县（市）人民政府及其有关部门赋予的其他职责"]⟩
theorem rule_d85438399aa2_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_d85438399aa2_7.items[k]? = some s) (a : eligible e s) :
    review check_d85438399aa2_7 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d85438399aa2_7 e k s h a
example : tests check_d85438399aa2_7 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第二十七条（节选）　保护区管理机构应当对天目山保护区内的生态环境、自然资源和人文资源进行保护与管理，并承担下列职责：（一）宣传、贯彻有关自然保护区的法律法规和方针、政策；（二）制定各项保护管理制度，统一管理天目山保护区；（三）组织编制和实施天目山保护区规划；（四）开展濒危物种、古树名木等重点对象的保护；（五）配合开展破坏天目山保护区资源环境违法行为的查处工作；（六）维护、管理天目山保护区内界标、标识标牌；（七）组织开展资源调查、科学考察、保护对象监测、科学研究、科普宣教、教学实习、学术交流等工作；（八）负责天目山保护区内人为活动的监督管理，促进保护区周边区域绿色经济发展；（九）法律、法规规定的其他职责。
清单义务适用
-/
def check_8ae7a8bb0dd5_27 : Rule := ⟨.duty, "保护区管理机构应当对天目山保护区内的生态环境、自然资源和人文资源进行保护与管理，并承担下列职责：", ["宣传、贯彻有关自然保护区的法律法规和方针、政策", "制定各项保护管理制度，统一管理天目山保护区", "组织编制和实施天目山保护区规划", "开展濒危物种、古树名木等重点对象的保护", "配合开展破坏天目山保护区资源环境违法行为的查处工作", "维护、管理天目山保护区内界标、标识标牌", "组织开展资源调查、科学考察、保护对象监测、科学研究、科普宣教、教学实习、学术交流等工作", "负责天目山保护区内人为活动的监督管理，促进保护区周边区域绿色经济发展", "法律、法规规定的其他职责"]⟩
theorem rule_8ae7a8bb0dd5_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_8ae7a8bb0dd5_27.items[k]? = some s) (a : eligible e s) :
    review check_8ae7a8bb0dd5_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8ae7a8bb0dd5_27 e k s h a
example : tests check_8ae7a8bb0dd5_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
