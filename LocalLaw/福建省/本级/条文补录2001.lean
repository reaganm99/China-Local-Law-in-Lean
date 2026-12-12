import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第九条（节选）　实验区管委会是省人民政府派出机构，行使设区的市人民政府经济社会管理权限以及国务院、省人民政府赋予的特殊管理权限，履行以下职责：（一）组织编制和实施实验区国民经济和社会发展规划、计划；（二）负责实验区经济调节、公共服务、市场监管、社会管理和环境保护等行政管理工作；（三）经依法授权或者委托行使省人民政府及其有关部门的行政审批权限；（四）负责配合管理国家和省级有关部门、单位设在实验区的分支机构；（五）探索建立有利于促进自由贸易发展、加强与台湾地区及对外交流合作、先行先试的体制机制；（六）国家、省人民政府赋予的其他职责。
清单职责适用
-/
def check_f566009be44a_9 : Rule := ⟨.responsibility, "实验区管委会是省人民政府派出机构，行使设区的市人民政府经济社会管理权限以及国务院、省人民政府赋予的特殊管理权限，履行以下职责：", ["组织编制和实施实验区国民经济和社会发展规划、计划", "负责实验区经济调节、公共服务、市场监管、社会管理和环境保护等行政管理工作", "经依法授权或者委托行使省人民政府及其有关部门的行政审批权限", "负责配合管理国家和省级有关部门、单位设在实验区的分支机构", "探索建立有利于促进自由贸易发展、加强与台湾地区及对外交流合作、先行先试的体制机制", "国家、省人民政府赋予的其他职责"]⟩
theorem rule_f566009be44a_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_f566009be44a_9.items[k]? = some s) (a : eligible e s) :
    review check_f566009be44a_9 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_f566009be44a_9 e k s h a
example : tests check_f566009be44a_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第九条（节选）　村民委员会、居民委员会负责下列工作：（一）登记老年人基础信息，调查老年人服务需求，收集意见建议，宣传居家养老服务政策；（二）协助乡（镇）人民政府、街道办事处做好居家养老服务设施运营、维护、管理等相关工作；（三）协助建立基层老年人协会、老年人社会组织、老年志愿者服务队伍，组织开展适合老年人的互助养老、文体娱乐、志愿服务等活动；（四）引导村民、居民依法履行赡养和扶养义务；（五）其他居家养老服务相关工作。
清单职责适用
-/
def check_d74f3835b931_9 : Rule := ⟨.responsibility, "村民委员会、居民委员会负责下列工作：", ["登记老年人基础信息，调查老年人服务需求，收集意见建议，宣传居家养老服务政策", "协助乡（镇）人民政府、街道办事处做好居家养老服务设施运营、维护、管理等相关工作", "协助建立基层老年人协会、老年人社会组织、老年志愿者服务队伍，组织开展适合老年人的互助养老、文体娱乐、志愿服务等活动", "引导村民、居民依法履行赡养和扶养义务", "其他居家养老服务相关工作"]⟩
theorem rule_d74f3835b931_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_d74f3835b931_9.items[k]? = some s) (a : eligible e s) :
    review check_d74f3835b931_9 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_d74f3835b931_9 e k s h a
example : tests check_d74f3835b931_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十四条（节选）　学校不得实施以下行为：（一）擅自增减课程和课时；（二）按照考试成绩公布学生的排名；（三）利用假期、公休日、课余时间组织或者变相组织学生上课或者集体补课；（四）组织学生参加与教育教学无关的社会活动和未经教育行政部门批准的各类比赛、竞赛活动；（五）组织或者变相组织学生参加社会经营性培训机构举办的有偿补课和培训；（六）法律、法规规定禁止的其他行为。
清单禁止适用
-/
def check_6d460a97e7f6_44 : Rule := ⟨.prohibition, "学校不得实施以下行为：", ["擅自增减课程和课时", "按照考试成绩公布学生的排名", "利用假期、公休日、课余时间组织或者变相组织学生上课或者集体补课", "组织学生参加与教育教学无关的社会活动和未经教育行政部门批准的各类比赛、竞赛活动", "组织或者变相组织学生参加社会经营性培训机构举办的有偿补课和培训", "法律、法规规定禁止的其他行为"]⟩
theorem rule_6d460a97e7f6_44 (e : Evidence) (k : Nat) (s : String)
    (h : check_6d460a97e7f6_44.items[k]? = some s) (a : eligible e s) :
    review check_6d460a97e7f6_44 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_6d460a97e7f6_44 e k s h a
example : tests check_6d460a97e7f6_44 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第十九条（节选）　行业性、区域性集体合同应当包括以下内容：（一）本行业、本区域的最低工资标准；（二）本行业、本区域工资调整的最低幅度。
清单义务适用
-/
def check_4f4d54f4ee91_19 : Rule := ⟨.duty, "行业性、区域性集体合同应当包括以下内容：", ["本行业、本区域的最低工资标准", "本行业、本区域工资调整的最低幅度"]⟩
theorem rule_4f4d54f4ee91_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_4f4d54f4ee91_19.items[k]? = some s) (a : eligible e s) :
    review check_4f4d54f4ee91_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4f4d54f4ee91_19 e k s h a
example : tests check_4f4d54f4ee91_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第三十四条（节选）　监督检查部门调查涉嫌妨碍公平竞争的行为，可以依法采取下列措施：（一）进入涉嫌妨碍公平竞争行为的经营场所进行检查；（二）询问被调查的经营者、利害关系人及其他有关单位、个人，要求其说明有关情况或者提供与被调查行为有关的其他资料；（三）查询、复制与涉嫌妨碍公平竞争行为有关的协议、账簿、单据、文件、记录、业务函电和其他资料；（四）查封、扣押与涉嫌妨碍公平竞争行为有关的财物；（五）查询涉嫌妨碍公平竞争行为的经营者的银行账户。
清单许可适用
-/
def check_189e56389d61_34 : Rule := ⟨.option, "监督检查部门调查涉嫌妨碍公平竞争的行为，可以依法采取下列措施：", ["进入涉嫌妨碍公平竞争行为的经营场所进行检查", "询问被调查的经营者、利害关系人及其他有关单位、个人，要求其说明有关情况或者提供与被调查行为有关的其他资料", "查询、复制与涉嫌妨碍公平竞争行为有关的协议、账簿、单据、文件、记录、业务函电和其他资料", "查封、扣押与涉嫌妨碍公平竞争行为有关的财物", "查询涉嫌妨碍公平竞争行为的经营者的银行账户"]⟩
theorem rule_189e56389d61_34 (e : Evidence) (k : Nat) (s : String)
    (h : check_189e56389d61_34.items[k]? = some s) (a : eligible e s) :
    review check_189e56389d61_34 e (k+1) = resolve .option (e.acted s) :=
  applicable check_189e56389d61_34 e k s h a
example : tests check_189e56389d61_34 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第二十八条（节选）　申请土地权属变更登记应当提交下列证件和材料：（一）变更登记申请书；（二）原土地权利证书；（三）变更后的房屋所有权证书；（四）身份证件。
清单义务适用
-/
def check_2e6325da2d62_28 : Rule := ⟨.duty, "申请土地权属变更登记应当提交下列证件和材料：", ["变更登记申请书", "原土地权利证书", "变更后的房屋所有权证书", "身份证件"]⟩
theorem rule_2e6325da2d62_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_2e6325da2d62_28.items[k]? = some s) (a : eligible e s) :
    review check_2e6325da2d62_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2e6325da2d62_28 e k s h a
example : tests check_2e6325da2d62_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第四十六条（节选）　发生安全事故，学校应当采取以下措施处理：（一）采取有效措施，组织抢救，防止事故扩大，减少人员伤亡和财产损失；（二）将安全事故信息和学生人身伤害情况按照有关规定向教育等有关行政部门报告，并及时告知学生监护人或者近亲属；（三）及时进行安全事故调查处理，配合有关部门做好事故调查取证工作。
清单义务适用
-/
def check_b5496b09eb24_46 : Rule := ⟨.duty, "发生安全事故，学校应当采取以下措施处理：", ["采取有效措施，组织抢救，防止事故扩大，减少人员伤亡和财产损失", "将安全事故信息和学生人身伤害情况按照有关规定向教育等有关行政部门报告，并及时告知学生监护人或者近亲属", "及时进行安全事故调查处理，配合有关部门做好事故调查取证工作"]⟩
theorem rule_b5496b09eb24_46 (e : Evidence) (k : Nat) (s : String)
    (h : check_b5496b09eb24_46.items[k]? = some s) (a : eligible e s) :
    review check_b5496b09eb24_46 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b5496b09eb24_46 e k s h a
example : tests check_b5496b09eb24_46 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第七条（节选）　台湾同胞投资者，除根据《中华人民共和国台湾同胞投资保护法》第七条规定设立台湾同胞投资企业外，还可以依法采取下列投资形式：（一）设立个体工商户、合伙企业；（二）合作勘探开发自然资源；（三）开展补偿贸易和来料加工装配；（四）购买公司、企业的股票、债券；（五）承包或者租赁省内企业；（六）购买本省的公司、企业；（七）购置房产；（八）取得土地使用权，开发经营；（九）法律、法规允许的其他投资形式。
清单许可适用
-/
def check_c72ec35c080a_7 : Rule := ⟨.option, "台湾同胞投资者，除根据《中华人民共和国台湾同胞投资保护法》第七条规定设立台湾同胞投资企业外，还可以依法采取下列投资形式：", ["设立个体工商户、合伙企业", "合作勘探开发自然资源", "开展补偿贸易和来料加工装配", "购买公司、企业的股票、债券", "承包或者租赁省内企业", "购买本省的公司、企业", "购置房产", "取得土地使用权，开发经营", "法律、法规允许的其他投资形式"]⟩
theorem rule_c72ec35c080a_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_c72ec35c080a_7.items[k]? = some s) (a : eligible e s) :
    review check_c72ec35c080a_7 e (k+1) = resolve .option (e.acted s) :=
  applicable check_c72ec35c080a_7 e k s h a
example : tests check_c72ec35c080a_7 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第十条（节选）　下列人员的普通话水平应当分别达到下列等级标准：（一）播音员、节目主持人和影视、话剧演员为一级乙等以上水平，其中省级广播电台、电视台的播音员为一级甲等水平；（二）教师和申请教师资格的人员为二级乙等以上水平，其中语文教师和对外汉语教学教师为二级甲等以上水平、普通话语音教师为一级乙等以上水平；（三）国家机关工作人员为三级甲等以上水平；（四）公共服务行业中直接面向公众服务的广播员、解说员、话务员、导游等为二级乙等以上水平。
清单义务适用
-/
def check_7c0a4edf3beb_10 : Rule := ⟨.duty, "下列人员的普通话水平应当分别达到下列等级标准：", ["播音员、节目主持人和影视、话剧演员为一级乙等以上水平，其中省级广播电台、电视台的播音员为一级甲等水平", "教师和申请教师资格的人员为二级乙等以上水平，其中语文教师和对外汉语教学教师为二级甲等以上水平、普通话语音教师为一级乙等以上水平", "国家机关工作人员为三级甲等以上水平", "公共服务行业中直接面向公众服务的广播员、解说员、话务员、导游等为二级乙等以上水平"]⟩
theorem rule_7c0a4edf3beb_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c0a4edf3beb_10.items[k]? = some s) (a : eligible e s) :
    review check_7c0a4edf3beb_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c0a4edf3beb_10 e k s h a
example : tests check_7c0a4edf3beb_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第十条（节选）　村民委员会应当履行以下职责：（一）宣传贯彻宪法、法律、法规，宣传贯彻党和国家的政策，维护村民的合法权益，教育和推动村民履行法律规定的义务，建立、健全开展自治活动的各项制度，督促村民遵守村民自治章程和村规民约；（二）支持和引导村民践行社会主义核心价值观，铸牢中华民族共同体意识，发展文化教育，普及科技知识，促进男女平等和家庭和睦，关心关爱老年人、留守儿童、残疾人和困难村民，增强团结互助，推进移风易俗，培育文明乡风；（三）召集村民会议和村民代表会议，并报告工作，执行村民会议和村民代表会议的决定、决议；（四）起草并组织实施本村经济和社会发展规划以及年度计划；（五）依法管理本村财务，办理本村的公共事务和公益事业；（六）引导村民合理利用自然资源，保护和改善生态环境，推进美丽乡村建设；（七）协助组织村民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作；（八）支持和引导社会组织、社会工作者、志愿者等社会力量参与乡村治理和服务；（九）向人民政府反映村民意见、要求和提出建议；（十）履行法律、法规规定的其他职责。
清单义务适用
-/
def check_e013f4ca8f2e_10 : Rule := ⟨.duty, "村民委员会应当履行以下职责：", ["宣传贯彻宪法、法律、法规，宣传贯彻党和国家的政策，维护村民的合法权益，教育和推动村民履行法律规定的义务，建立、健全开展自治活动的各项制度，督促村民遵守村民自治章程和村规民约", "支持和引导村民践行社会主义核心价值观，铸牢中华民族共同体意识，发展文化教育，普及科技知识，促进男女平等和家庭和睦，关心关爱老年人、留守儿童、残疾人和困难村民，增强团结互助，推进移风易俗，培育文明乡风", "召集村民会议和村民代表会议，并报告工作，执行村民会议和村民代表会议的决定、决议", "起草并组织实施本村经济和社会发展规划以及年度计划", "依法管理本村财务，办理本村的公共事务和公益事业", "引导村民合理利用自然资源，保护和改善生态环境，推进美丽乡村建设", "协助组织村民参与群防群治，协助处理信访事项和协调化解矛盾纠纷，协助做好社区矫正工作和刑满释放人员帮教工作，协助做好突发事件应对工作", "支持和引导社会组织、社会工作者、志愿者等社会力量参与乡村治理和服务", "向人民政府反映村民意见、要求和提出建议", "履行法律、法规规定的其他职责"]⟩
theorem rule_e013f4ca8f2e_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_e013f4ca8f2e_10.items[k]? = some s) (a : eligible e s) :
    review check_e013f4ca8f2e_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e013f4ca8f2e_10 e k s h a
example : tests check_e013f4ca8f2e_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第十二条（节选）　开采可自燃的矿产资源的矿井必须采取以下措施：（一）主要运输巷道和总回风道布置在岩层内或无自燃倾向的矿层内；（二）及时清出采场浮矿和其他可燃物质，回采结束后及时封闭采空区；（三）建立防火灌浆系统；（四）定期检查井巷及采区的封闭情况，测定可能自然发火地点的温度和风量，检测火区内的温度、气压和空气成分。
清单义务适用
-/
def check_536d3066d874_12 : Rule := ⟨.duty, "开采可自燃的矿产资源的矿井必须采取以下措施：", ["主要运输巷道和总回风道布置在岩层内或无自燃倾向的矿层内", "及时清出采场浮矿和其他可燃物质，回采结束后及时封闭采空区", "建立防火灌浆系统", "定期检查井巷及采区的封闭情况，测定可能自然发火地点的温度和风量，检测火区内的温度、气压和空气成分"]⟩
theorem rule_536d3066d874_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_536d3066d874_12.items[k]? = some s) (a : eligible e s) :
    review check_536d3066d874_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_536d3066d874_12 e k s h a
example : tests check_536d3066d874_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第九条（节选）　申请书应当载明以下事项：（一）负责人姓名、性别、年龄、民族、籍贯、职业、居民身份证号码、工作单位、常住地址、联系的电话号码；（二）举行的目的、方式、标语、口号、人数以及标语牌规格；（三）举行的日期、起止时间、地点（包括集合地和解散地）、行进路线；（四）车辆数量、机动车辆的车型及牌照号码、使用音响设备的种类和数量；（五）集会、游行、示威的安全措施。
清单义务适用
-/
def check_1f0192212018_9 : Rule := ⟨.duty, "申请书应当载明以下事项：", ["负责人姓名、性别、年龄、民族、籍贯、职业、居民身份证号码、工作单位、常住地址、联系的电话号码", "举行的目的、方式、标语、口号、人数以及标语牌规格", "举行的日期、起止时间、地点（包括集合地和解散地）、行进路线", "车辆数量、机动车辆的车型及牌照号码、使用音响设备的种类和数量", "集会、游行、示威的安全措施"]⟩
theorem rule_1f0192212018_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_1f0192212018_9.items[k]? = some s) (a : eligible e s) :
    review check_1f0192212018_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1f0192212018_9 e k s h a
example : tests check_1f0192212018_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十九条（节选）　军人、残疾军人、离退休军人，凭有效证件享受下列优待：（一）免门票游览参观风景区、名胜古迹、公园、纪念馆、博物馆；（二）免费乘坐市内公共汽车和轨道交通工具；（三）机场、车站、港口、医院、银行等场所单设窗口、通道等优先服务；（四）法律、法规规定的其他优待。
清单权利适用
-/
def check_e28281b09d7b_29 : Rule := ⟨.right, "军人、残疾军人、离退休军人，凭有效证件享受下列优待：", ["免门票游览参观风景区、名胜古迹、公园、纪念馆、博物馆", "免费乘坐市内公共汽车和轨道交通工具", "机场、车站、港口、医院、银行等场所单设窗口、通道等优先服务", "法律、法规规定的其他优待"]⟩
theorem rule_e28281b09d7b_29 (e : Evidence) (k : Nat) (s : String)
    (h : check_e28281b09d7b_29.items[k]? = some s) (a : eligible e s) :
    review check_e28281b09d7b_29 e (k+1) = resolve .right (e.acted s) :=
  applicable check_e28281b09d7b_29 e k s h a
example : tests check_e28281b09d7b_29 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第十八条（节选）　实施教育督导可以采取以下方式：（一）听取被督导单位的情况汇报；（二）查阅有关文件、账目、档案等资料；（三）参加教育教学活动或者进行其他现场考察；（四）参加有关工作会议或者组织召开座谈会；（五）开展问卷调查、测评、个别访谈；（六）依法可以采取的其他方式。
清单许可适用
-/
def check_96bc2f7f8a28_18 : Rule := ⟨.option, "实施教育督导可以采取以下方式：", ["听取被督导单位的情况汇报", "查阅有关文件、账目、档案等资料", "参加教育教学活动或者进行其他现场考察", "参加有关工作会议或者组织召开座谈会", "开展问卷调查、测评、个别访谈", "依法可以采取的其他方式"]⟩
theorem rule_96bc2f7f8a28_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_96bc2f7f8a28_18.items[k]? = some s) (a : eligible e s) :
    review check_96bc2f7f8a28_18 e (k+1) = resolve .option (e.acted s) :=
  applicable check_96bc2f7f8a28_18 e k s h a
example : tests check_96bc2f7f8a28_18 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第二十二条（节选）　省无线电管理机构或其派出机构在实施监督检查时可以采取下列措施：（一）进行现场检查、取证；（二）要求被检查单位和个人提供有关材料和文件；（三）询问当事人和证人，制作询问笔录；（四）进行技术性干扰；（五）依法封存或扣留违法使用的无线电发射设备。
清单许可适用
-/
def check_e46d7b36361b_22 : Rule := ⟨.option, "省无线电管理机构或其派出机构在实施监督检查时可以采取下列措施：", ["进行现场检查、取证", "要求被检查单位和个人提供有关材料和文件", "询问当事人和证人，制作询问笔录", "进行技术性干扰", "依法封存或扣留违法使用的无线电发射设备"]⟩
theorem rule_e46d7b36361b_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_e46d7b36361b_22.items[k]? = some s) (a : eligible e s) :
    review check_e46d7b36361b_22 e (k+1) = resolve .option (e.acted s) :=
  applicable check_e46d7b36361b_22 e k s h a
example : tests check_e46d7b36361b_22 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第二十八条（节选）　林木林地权属争议调解书应当载明以下事项并附林木林地权属界至图：（一）申请人和被申请人的姓名、住所（法人或者其它组织名称、住所和法定代表人或者主要负责人的姓名及职务）、联系方式；（二）争议的主要事实、理由和请求；（三）调解结果；（四）其它需要载明的事项。
清单义务适用
-/
def check_4d05489d519a_28 : Rule := ⟨.duty, "林木林地权属争议调解书应当载明以下事项并附林木林地权属界至图：", ["申请人和被申请人的姓名、住所（法人或者其它组织名称、住所和法定代表人或者主要负责人的姓名及职务）、联系方式", "争议的主要事实、理由和请求", "调解结果", "其它需要载明的事项"]⟩
theorem rule_4d05489d519a_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_4d05489d519a_28.items[k]? = some s) (a : eligible e s) :
    review check_4d05489d519a_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4d05489d519a_28 e k s h a
example : tests check_4d05489d519a_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第九条（节选）　水利工程管理者应当履行下列管理、保护职责：（一）建立健全管理制度，按照有关规程规范水利工程运行管理；（二）做好水利工程检查、观测、记录和有关资料的收集、整理、分析工作，完善水利工程技术档案；（三）承担水利工程日常维修养护，确保水利工程设施完整和正常运行；（四）抢险期间提供技术支持，做好计划用水等水利工程利用工作；（五）法律、法规规定的其他职责。
清单义务适用
-/
def check_9d12f80c5e90_9 : Rule := ⟨.duty, "水利工程管理者应当履行下列管理、保护职责：", ["建立健全管理制度，按照有关规程规范水利工程运行管理", "做好水利工程检查、观测、记录和有关资料的收集、整理、分析工作，完善水利工程技术档案", "承担水利工程日常维修养护，确保水利工程设施完整和正常运行", "抢险期间提供技术支持，做好计划用水等水利工程利用工作", "法律、法规规定的其他职责"]⟩
theorem rule_9d12f80c5e90_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_9d12f80c5e90_9.items[k]? = some s) (a : eligible e s) :
    review check_9d12f80c5e90_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_9d12f80c5e90_9 e k s h a
example : tests check_9d12f80c5e90_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第十二条（节选）　单位和个人申请办理浅海、滩涂水产养殖证时，应当提交下列申请材料：（一）书面申请书；（二）申请人身份证明材料；（三）申请使用的浅海、滩涂的位置、面积、使用年限和用途；（四）与所申请使用的浅海、滩涂的面积、使用年限和水产养殖品种相应的投资资金的来源和技术条件的说明。
清单义务适用
-/
def check_c9b5488f0aca_12 : Rule := ⟨.duty, "单位和个人申请办理浅海、滩涂水产养殖证时，应当提交下列申请材料：", ["书面申请书", "申请人身份证明材料", "申请使用的浅海、滩涂的位置、面积、使用年限和用途", "与所申请使用的浅海、滩涂的面积、使用年限和水产养殖品种相应的投资资金的来源和技术条件的说明"]⟩
theorem rule_c9b5488f0aca_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_c9b5488f0aca_12.items[k]? = some s) (a : eligible e s) :
    review check_c9b5488f0aca_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_c9b5488f0aca_12 e k s h a
example : tests check_c9b5488f0aca_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十三条（节选）　县级以上地方人民政府住房和城乡建设主管部门依法应当履行下列消防工作职责：（一）实施建设工程消防设计审查、消防验收、备案和抽查及查处相关的违法行为；（二）参与火灾事故原因调查及事故处理；（三）法律、法规以及国家和本省有关规定明确的其他职责。
清单义务适用
-/
def check_ef8e53219b83_13 : Rule := ⟨.duty, "县级以上地方人民政府住房和城乡建设主管部门依法应当履行下列消防工作职责：", ["实施建设工程消防设计审查、消防验收、备案和抽查及查处相关的违法行为", "参与火灾事故原因调查及事故处理", "法律、法规以及国家和本省有关规定明确的其他职责"]⟩
theorem rule_ef8e53219b83_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_ef8e53219b83_13.items[k]? = some s) (a : eligible e s) :
    review check_ef8e53219b83_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ef8e53219b83_13 e k s h a
example : tests check_ef8e53219b83_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十四条（节选）　公民应当遵守下列基本的社会卫生规范：（一）不乱扔果皮纸屑和其他废弃物，不乱倒垃圾污物；（二）不随地吐痰、便溺；（三）不在禁烟场所吸烟；（四）不作其他有碍社会卫生的行为。
清单义务适用
-/
def check_25d68d00f837_14 : Rule := ⟨.duty, "公民应当遵守下列基本的社会卫生规范：", ["不乱扔果皮纸屑和其他废弃物，不乱倒垃圾污物", "不随地吐痰、便溺", "不在禁烟场所吸烟", "不作其他有碍社会卫生的行为"]⟩
theorem rule_25d68d00f837_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_25d68d00f837_14.items[k]? = some s) (a : eligible e s) :
    review check_25d68d00f837_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_25d68d00f837_14 e k s h a
example : tests check_25d68d00f837_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第七十条（节选）　乡（镇）人民政府或者街道办事处履行以下职责：（一）明确物业管理机构；（二）指导和协助业主大会的成立、业主委员会的选举；（三）指导和监督业主大会、业主委员会开展工作；（四）协调物业管理与社区管理、社区服务之间关系，调处业主、业主委员会、物业使用人、物业服务企业在物业管理活动中的纠纷；（五）配合有关部门对物业服务企业或者老旧小区管理服务单位物业服务情况进行考评；（六）协调和监督物业服务企业的交接。
清单职责适用
-/
def check_52156570acf2_70 : Rule := ⟨.responsibility, "乡（镇）人民政府或者街道办事处履行以下职责：", ["明确物业管理机构", "指导和协助业主大会的成立、业主委员会的选举", "指导和监督业主大会、业主委员会开展工作", "协调物业管理与社区管理、社区服务之间关系，调处业主、业主委员会、物业使用人、物业服务企业在物业管理活动中的纠纷", "配合有关部门对物业服务企业或者老旧小区管理服务单位物业服务情况进行考评", "协调和监督物业服务企业的交接"]⟩
theorem rule_52156570acf2_70 (e : Evidence) (k : Nat) (s : String)
    (h : check_52156570acf2_70.items[k]? = some s) (a : eligible e s) :
    review check_52156570acf2_70 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_52156570acf2_70 e k s h a
example : tests check_52156570acf2_70 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十条（节选）　电梯制造单位应当对其制造的电梯的质量安全负责，保证安全性能符合法律法规以及安全技术规范和标准的要求，并履行下列义务：（一）建立电梯整机、主要零部件验收和溯源制度；（二）明确电梯整机、主要零部件的保修期限，在保修期限内电梯出现质量问题的，应当予以免费修理或者更换；（三）对需要使用密码进行电梯调试的，应当无偿提供相应的技术支持，不得设置影响电梯正常运行的技术障碍；（四）保证电梯零部件的供应，提供电梯施工过程、安全运行和故障处理的技术指导，协助开展应急救援等专业技能培训；（五）对电梯安全运行情况进行跟踪调查和了解，对运行中存在的问题提出改进建议；（六）提供的电梯安装及使用维护保养说明书中，应当明确电梯日常维护保养的项目、内容及达到的要求；（七）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知电梯使用管理单位，并向特种设备安全监督管理部门报告；（八）按照法律法规、安全技术规范以及相关标准应当履行的其他义务。
清单义务适用
-/
def check_28cf3d04b0e9_10 : Rule := ⟨.duty, "电梯制造单位应当对其制造的电梯的质量安全负责，保证安全性能符合法律法规以及安全技术规范和标准的要求，并履行下列义务：", ["建立电梯整机、主要零部件验收和溯源制度", "明确电梯整机、主要零部件的保修期限，在保修期限内电梯出现质量问题的，应当予以免费修理或者更换", "对需要使用密码进行电梯调试的，应当无偿提供相应的技术支持，不得设置影响电梯正常运行的技术障碍", "保证电梯零部件的供应，提供电梯施工过程、安全运行和故障处理的技术指导，协助开展应急救援等专业技能培训", "对电梯安全运行情况进行跟踪调查和了解，对运行中存在的问题提出改进建议", "提供的电梯安装及使用维护保养说明书中，应当明确电梯日常维护保养的项目、内容及达到的要求", "因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止生产、主动召回，及时告知电梯使用管理单位，并向特种设备安全监督管理部门报告", "按照法律法规、安全技术规范以及相关标准应当履行的其他义务"]⟩
theorem rule_28cf3d04b0e9_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_28cf3d04b0e9_10.items[k]? = some s) (a : eligible e s) :
    review check_28cf3d04b0e9_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_28cf3d04b0e9_10 e k s h a
example : tests check_28cf3d04b0e9_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第二十二条（节选）　科普组织和科普工作者享有以下权利：（一）开展科普宣传、展览展示、研究、创作等各种形式的科普活动；（二）承担政府部门、企业、事业单位、社会团体和其他组织委托的科普项目；（三）向政府部门和有关社会团体和组织提出加强和改进科普工作的意见和建议；（四）享受优惠政策，获得报酬、奖励和其他合法权益。
清单权利适用
-/
def check_d253e906b541_22 : Rule := ⟨.right, "科普组织和科普工作者享有以下权利：", ["开展科普宣传、展览展示、研究、创作等各种形式的科普活动", "承担政府部门、企业、事业单位、社会团体和其他组织委托的科普项目", "向政府部门和有关社会团体和组织提出加强和改进科普工作的意见和建议", "享受优惠政策，获得报酬、奖励和其他合法权益"]⟩
theorem rule_d253e906b541_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_d253e906b541_22.items[k]? = some s) (a : eligible e s) :
    review check_d253e906b541_22 e (k+1) = resolve .right (e.acted s) :=
  applicable check_d253e906b541_22 e k s h a
example : tests check_d253e906b541_22 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第十条（节选）　县级以上地方人民政府有关部门应当依法组织、管理本部门职责范围内的统计工作，履行以下职责：（一）组织实施本部门统计调查，明确具体承担统计工作的机构或者人员，对本行业本主管领域范围内的统计工作进行指导；（二）及时向同级人民政府统计机构报送国民经济核算和政府管理所需要的统计资料和行政记录等资料；（三）参与国家和地方各项普查和专项统计调查工作；（四）按照相关规定保存、管理和公布本部门统计资料；（五）依照法律法规规定应当履行的其他职责。
清单义务适用
-/
def check_94ec5413429e_10 : Rule := ⟨.duty, "县级以上地方人民政府有关部门应当依法组织、管理本部门职责范围内的统计工作，履行以下职责：", ["组织实施本部门统计调查，明确具体承担统计工作的机构或者人员，对本行业本主管领域范围内的统计工作进行指导", "及时向同级人民政府统计机构报送国民经济核算和政府管理所需要的统计资料和行政记录等资料", "参与国家和地方各项普查和专项统计调查工作", "按照相关规定保存、管理和公布本部门统计资料", "依照法律法规规定应当履行的其他职责"]⟩
theorem rule_94ec5413429e_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_94ec5413429e_10.items[k]? = some s) (a : eligible e s) :
    review check_94ec5413429e_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_94ec5413429e_10 e k s h a
example : tests check_94ec5413429e_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第五十五条（节选）　行政执法机关根据调查需要，可以采取以下措施：（一）书面通知有关公民、法人和其他组织对调查事项作出解释和说明；（二）要求公民、法人和其他组织提供与调查事项有关的文件、资料，并进行复制；（三）对有关公民、法人和其他组织的工作场所、经营场所等进行现场勘验、检查；（四）勘验检查时，对现场测量、拍照、录音、录像、抽取样品、询问在场人；（五）自行或者委托法定鉴定、检验机构对有关事实进行鉴定、检验；（六）法律、法规、规章规定的其他调查措施。
清单许可适用
-/
def check_10af3cef6da8_55 : Rule := ⟨.option, "行政执法机关根据调查需要，可以采取以下措施：", ["书面通知有关公民、法人和其他组织对调查事项作出解释和说明", "要求公民、法人和其他组织提供与调查事项有关的文件、资料，并进行复制", "对有关公民、法人和其他组织的工作场所、经营场所等进行现场勘验、检查", "勘验检查时，对现场测量、拍照、录音、录像、抽取样品、询问在场人", "自行或者委托法定鉴定、检验机构对有关事实进行鉴定、检验", "法律、法规、规章规定的其他调查措施"]⟩
theorem rule_10af3cef6da8_55 (e : Evidence) (k : Nat) (s : String)
    (h : check_10af3cef6da8_55.items[k]? = some s) (a : eligible e s) :
    review check_10af3cef6da8_55 e (k+1) = resolve .option (e.acted s) :=
  applicable check_10af3cef6da8_55 e k s h a
example : tests check_10af3cef6da8_55 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第二十七条（节选）　从事出租汽车客运经营活动的车辆除应当符合国家规定的机动车技术标准外，还必须具备以下条件：（一）符合国家和地方营运车辆标准；（二）符合车籍所在地人民政府交通运输主管部门规定的车型、车身颜色；（三）固定装置统一的出租汽车顶灯、空车标志、暂停载客标志，车身喷有经营者名称和监督电话号码；（四）安装经检定合格的出租汽车里程计价器，在车内醒目位置张贴起步价、每公里运价等价费的收取标准；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_5a4237eca946_27 : Rule := ⟨.duty, "从事出租汽车客运经营活动的车辆除应当符合国家规定的机动车技术标准外，还必须具备以下条件：", ["符合国家和地方营运车辆标准", "符合车籍所在地人民政府交通运输主管部门规定的车型、车身颜色", "固定装置统一的出租汽车顶灯、空车标志、暂停载客标志，车身喷有经营者名称和监督电话号码", "安装经检定合格的出租汽车里程计价器，在车内醒目位置张贴起步价、每公里运价等价费的收取标准", "法律、法规规定的其他条件"]⟩
theorem rule_5a4237eca946_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_5a4237eca946_27.items[k]? = some s) (a : eligible e s) :
    review check_5a4237eca946_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5a4237eca946_27 e k s h a
example : tests check_5a4237eca946_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第六十二条（节选）　食品摊贩在从事食品经营活动前，应当提供以下材料：（一）食品摊贩经营信息登记表；（二）摊主身份证件、户籍或者居住证明；（三）从事接触直接入口食品工作的从业人员健康证明。
清单义务适用
-/
def check_13c31f72871c_62 : Rule := ⟨.duty, "食品摊贩在从事食品经营活动前，应当提供以下材料：", ["食品摊贩经营信息登记表", "摊主身份证件、户籍或者居住证明", "从事接触直接入口食品工作的从业人员健康证明"]⟩
theorem rule_13c31f72871c_62 (e : Evidence) (k : Nat) (s : String)
    (h : check_13c31f72871c_62.items[k]? = some s) (a : eligible e s) :
    review check_13c31f72871c_62 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_13c31f72871c_62 e k s h a
example : tests check_13c31f72871c_62 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
