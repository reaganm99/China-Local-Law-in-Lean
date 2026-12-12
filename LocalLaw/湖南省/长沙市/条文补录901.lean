import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第二十条（节选）　各方面的意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_d3f3ca786257_20 : Rule := ⟨.may, some "各方面的意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_d3f3ca786257_20 (x : Request) :
    basis check_d3f3ca786257_20 x = .allowed ↔ established check_d3f3ca786257_20 x :=
  basis_iff check_d3f3ca786257_20 x
example : tests check_d3f3ca786257_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第十四条（节选）　公民、法人和其他组织可以向听证机构申请旁听。
主体许可行为
-/
def check_159bd244cdb1_14 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向听证机构申请旁听"⟩
theorem rule_159bd244cdb1_14 (x : Request) :
    basis check_159bd244cdb1_14 x = .allowed ↔ established check_159bd244cdb1_14 x :=
  basis_iff check_159bd244cdb1_14 x
example : tests check_159bd244cdb1_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第十九条（节选）　停车场地不能满足活动需求的，公安机关交通管理部门可以根据周边道路情况依法设置临时停车区域。
条件许可行为
-/
def check_3f2aa6336533_19 : Rule := ⟨.may, some "停车场地不能满足活动需求的", some "公安机关交通管理部门", "根据周边道路情况依法设置临时停车区域"⟩
theorem rule_3f2aa6336533_19 (x : Request) :
    basis check_3f2aa6336533_19 x = .allowed ↔ established check_3f2aa6336533_19 x :=
  basis_iff check_3f2aa6336533_19 x
example : tests check_3f2aa6336533_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第三十二条（节选）　住房公积金贷款额度不能满足个人购房需求的，可以申请住房公积金和商业银行的组合贷款。
条件许可行为
-/
def check_1d3b17c1168b_32 : Rule := ⟨.may, some "住房公积金贷款额度不能满足个人购房需求的", none, "申请住房公积金和商业银行的组合贷款"⟩
theorem rule_1d3b17c1168b_32 (x : Request) :
    basis check_1d3b17c1168b_32 x = .allowed ↔ established check_1d3b17c1168b_32 x :=
  basis_iff check_1d3b17c1168b_32 x
example : tests check_1d3b17c1168b_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第四十六条（节选）　对住房公积金账户内的存储余额有异议的，可以申请受委托银行复核；
条件许可行为
-/
def check_1d3b17c1168b_46 : Rule := ⟨.may, some "对住房公积金账户内的存储余额有异议的", none, "申请受委托银行复核"⟩
theorem rule_1d3b17c1168b_46 (x : Request) :
    basis check_1d3b17c1168b_46 x = .allowed ↔ established check_1d3b17c1168b_46 x :=
  basis_iff check_1d3b17c1168b_46 x
example : tests check_1d3b17c1168b_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第二十一条（节选）　当事人对行政机关的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d68ae3c5c176_21 : Rule := ⟨.may, some "当事人对行政机关的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d68ae3c5c176_21 (x : Request) :
    basis check_d68ae3c5c176_21 x = .allowed ↔ established check_d68ae3c5c176_21 x :=
  basis_iff check_d68ae3c5c176_21 x
example : tests check_d68ae3c5c176_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第五十二条（节选）　当事人逾期不申请复议或者不提起诉讼又不履行处罚决定的，作出行政处罚决定的行政主管部门可以申请人民法院强制执行。
条件许可行为
-/
def check_d905177eea96_52 : Rule := ⟨.may, some "当事人逾期不申请复议或者不提起诉讼又不履行处罚决定的", some "作出行政处罚决定的行政主管部门", "申请人民法院强制执行"⟩
theorem rule_d905177eea96_52 (x : Request) :
    basis check_d905177eea96_52 x = .allowed ↔ established check_d905177eea96_52 x :=
  basis_iff check_d905177eea96_52 x
example : tests check_d905177eea96_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第六条（节选）　公共客运经营者及其从业人员可以自愿加入行业协会。
主体许可行为
-/
def check_186f49e2f736_6 : Rule := ⟨.may, none, some "公共客运经营者及其从业人员", "自愿加入行业协会"⟩
theorem rule_186f49e2f736_6 (x : Request) :
    basis check_186f49e2f736_6 x = .allowed ↔ established check_186f49e2f736_6 x :=
  basis_iff check_186f49e2f736_6 x
example : tests check_186f49e2f736_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第四十八条（节选）　乘车人需要去偏僻地区或者出市区时，出租汽车驾驶人可以要求乘车人随同到就近的公安机关或者相关部门办理登记手续。
条件许可行为
-/
def check_186f49e2f736_48 : Rule := ⟨.may, some "乘车人需要去偏僻地区或者出市区时", some "出租汽车驾驶人", "要求乘车人随同到就近的公安机关或者相关部门办理登记手续"⟩
theorem rule_186f49e2f736_48 (x : Request) :
    basis check_186f49e2f736_48 x = .allowed ↔ established check_186f49e2f736_48 x :=
  basis_iff check_186f49e2f736_48 x
example : tests check_186f49e2f736_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第五十二条（节选）　乘车人与驾驶人、乘务员对客运服务有争议的，可以到公共客运管理机构申请调解。
条件许可行为
-/
def check_186f49e2f736_52 : Rule := ⟨.may, some "乘车人与驾驶人、乘务员对客运服务有争议的", none, "到公共客运管理机构申请调解"⟩
theorem rule_186f49e2f736_52 (x : Request) :
    basis check_186f49e2f736_52 x = .allowed ↔ established check_186f49e2f736_52 x :=
  basis_iff check_186f49e2f736_52 x
example : tests check_186f49e2f736_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第六十二条（节选）　情节特别严重的，公共客运主管部门可以吊销相关经营者的线路经营许可证、出租汽车经营许可证、车辆运营证和相关从业人员的客运服务资格证。
条件许可行为
-/
def check_186f49e2f736_62 : Rule := ⟨.may, some "情节特别严重的", some "公共客运主管部门", "吊销相关经营者的线路经营许可证、出租汽车经营许可证、车辆运营证和相关从业人员的客运服务资格证"⟩
theorem rule_186f49e2f736_62 (x : Request) :
    basis check_186f49e2f736_62 x = .allowed ↔ established check_186f49e2f736_62 x :=
  basis_iff check_186f49e2f736_62 x
example : tests check_186f49e2f736_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第六十四条（节选）　经营者及其从业人员对公共客运主管部门、公共客运管理机构及其他管理部门给予的行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_186f49e2f736_64 : Rule := ⟨.may, some "经营者及其从业人员对公共客运主管部门、公共客运管理机构及其他管理部门给予的行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_186f49e2f736_64 (x : Request) :
    basis check_186f49e2f736_64 x = .allowed ↔ established check_186f49e2f736_64 x :=
  basis_iff check_186f49e2f736_64 x
example : tests check_186f49e2f736_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第三十五条（节选）　综合管廊建设、运营单位在运营期间不能通过收费弥补成本的，市人民政府可以根据实际情况给予财政支持。
条件许可行为
-/
def check_526bc4b7236d_35 : Rule := ⟨.may, some "综合管廊建设、运营单位在运营期间不能通过收费弥补成本的", some "市人民政府", "根据实际情况给予财政支持"⟩
theorem rule_526bc4b7236d_35 (x : Request) :
    basis check_526bc4b7236d_35 x = .allowed ↔ established check_526bc4b7236d_35 x :=
  basis_iff check_526bc4b7236d_35 x
example : tests check_526bc4b7236d_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第五十二条（节选）　当事人对行政机关作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_010ccf4d1ae8_52 : Rule := ⟨.may, some "当事人对行政机关作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_010ccf4d1ae8_52 (x : Request) :
    basis check_010ccf4d1ae8_52 x = .allowed ↔ established check_010ccf4d1ae8_52 x :=
  basis_iff check_010ccf4d1ae8_52 x
example : tests check_010ccf4d1ae8_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第三十四条（节选）　对行政处罚决定不服的，有权依法申请行政复议或者提起行政诉讼。
条件权利行使
-/
def check_936d43f730bf_34 : Rule := ⟨.right, some "对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_936d43f730bf_34 (x : Request) :
    basis check_936d43f730bf_34 x = .entitled ↔ established check_936d43f730bf_34 x :=
  basis_iff check_936d43f730bf_34 x
example : tests check_936d43f730bf_34 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第四十五条（节选）　城市管理部门可以实施与法律法规规定由其行使的行政处罚权有关的查封、扣押等行政强制措施。
主体许可行为
-/
def check_936d43f730bf_45 : Rule := ⟨.may, none, some "城市管理部门", "实施与法律法规规定由其行使的行政处罚权有关的查封、扣押等行政强制措施"⟩
theorem rule_936d43f730bf_45 (x : Request) :
    basis check_936d43f730bf_45 x = .allowed ↔ established check_936d43f730bf_45 x :=
  basis_iff check_936d43f730bf_45 x
example : tests check_936d43f730bf_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第六条（节选）　捐资、认养的单位和个人可以享受绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_d1bb891ad64f_6 : Rule := ⟨.may, none, some "捐资、认养的单位和个人", "享受绿地、树木一定期限的冠名权"⟩
theorem rule_d1bb891ad64f_6 (x : Request) :
    basis check_d1bb891ad64f_6 x = .allowed ↔ established check_d1bb891ad64f_6 x :=
  basis_iff check_d1bb891ad64f_6 x
example : tests check_d1bb891ad64f_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第二十三条（节选）　当事人对公安机关交通管理部门的行政处罚决定或者行政强制措施决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_35bf5e19674b_23 : Rule := ⟨.may, some "当事人对公安机关交通管理部门的行政处罚决定或者行政强制措施决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_35bf5e19674b_23 (x : Request) :
    basis check_35bf5e19674b_23 x = .allowed ↔ established check_35bf5e19674b_23 x :=
  basis_iff check_35bf5e19674b_23 x
example : tests check_35bf5e19674b_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第六条（节选）　相关行政主管部门可以依法委托大围山区域管理机构行使与大围山区域生态和人文资源保护相关的行政处罚职权。
主体许可行为
-/
def check_23dc8af0ed94_6 : Rule := ⟨.may, none, some "相关行政主管部门", "依法委托大围山区域管理机构行使与大围山区域生态和人文资源保护相关的行政处罚职权"⟩
theorem rule_23dc8af0ed94_6 (x : Request) :
    basis check_23dc8af0ed94_6 x = .allowed ↔ established check_23dc8af0ed94_6 x :=
  basis_iff check_23dc8af0ed94_6 x
example : tests check_23dc8af0ed94_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第五条（节选）　其他公益性社会团体和公益性非营利的事业单位经市、县（市）民政部门许可后，可以开展面向社会公众的慈善募捐活动。
条件许可行为
-/
def check_34afc8529bbb_5 : Rule := ⟨.may, some "其他公益性社会团体和公益性非营利的事业单位经市、县（市）民政部门许可后", none, "开展面向社会公众的慈善募捐活动"⟩
theorem rule_34afc8529bbb_5 (x : Request) :
    basis check_34afc8529bbb_5 x = .allowed ↔ established check_34afc8529bbb_5 x :=
  basis_iff check_34afc8529bbb_5 x
example : tests check_34afc8529bbb_5 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第十五条（节选）　公益性社会团体和公益性非营利的事业单位开展慈善救助活动时，可以邀请志愿者参与救助对象核查、救助项目实施等工作。
条件许可行为
-/
def check_34afc8529bbb_15 : Rule := ⟨.may, some "公益性社会团体和公益性非营利的事业单位开展慈善救助活动时", none, "邀请志愿者参与救助对象核查、救助项目实施等工作"⟩
theorem rule_34afc8529bbb_15 (x : Request) :
    basis check_34afc8529bbb_15 x = .allowed ↔ established check_34afc8529bbb_15 x :=
  basis_iff check_34afc8529bbb_15 x
example : tests check_34afc8529bbb_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十二条（节选）　任何单位和个人有权对行政管理部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行检举。
主体权利行使
-/
def check_e183ce488332_22 : Rule := ⟨.right, none, some "任何单位和个人", "对行政管理部门及其工作人员不履行或者不正确履行文明行为促进法定职责的行为进行检举"⟩
theorem rule_e183ce488332_22 (x : Request) :
    basis check_e183ce488332_22 x = .entitled ↔ established check_e183ce488332_22 x :=
  basis_iff check_e183ce488332_22 x
example : tests check_e183ce488332_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十七条（节选）　市人民政府确定的行政执法部门可以委托具有管理公共事务职能的组织实施处罚。
主体许可行为
-/
def check_e183ce488332_37 : Rule := ⟨.may, none, some "市人民政府确定的行政执法部门", "委托具有管理公共事务职能的组织实施处罚"⟩
theorem rule_e183ce488332_37 (x : Request) :
    basis check_e183ce488332_37 x = .allowed ↔ established check_e183ce488332_37 x :=
  basis_iff check_e183ce488332_37 x
example : tests check_e183ce488332_37 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
原文节选
第八条（节选）　公民、法人和其他组织发现任何单位和个人有污染、损害水体行为的，可以通过信函、举报热线、政府网站等途径进行检举。
条件许可行为
-/
def check_4f541893adba_8 : Rule := ⟨.may, some "公民、法人和其他组织发现任何单位和个人有污染、损害水体行为的", none, "通过信函、举报热线、政府网站等途径进行检举"⟩
theorem rule_4f541893adba_8 (x : Request) :
    basis check_4f541893adba_8 x = .allowed ↔ established check_4f541893adba_8 x :=
  basis_iff check_4f541893adba_8 x
example : tests check_4f541893adba_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第五条（节选）　文化行政主管部门可以依法委托炭河里遗址保护管理机构行使与遗址保护有关的行政管理职能。
主体许可行为
-/
def check_fe561022b93d_5 : Rule := ⟨.may, none, some "文化行政主管部门", "依法委托炭河里遗址保护管理机构行使与遗址保护有关的行政管理职能"⟩
theorem rule_fe561022b93d_5 (x : Request) :
    basis check_fe561022b93d_5 x = .allowed ↔ established check_fe561022b93d_5 x :=
  basis_iff check_fe561022b93d_5 x
example : tests check_fe561022b93d_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第三十条（节选）　管道燃气供用气当事人发生计量争议时，可以向市场监督管理部门书面申请调解或者仲裁检定。
条件许可行为
-/
def check_a17f0c8551a5_30 : Rule := ⟨.may, some "管道燃气供用气当事人发生计量争议时", none, "向市场监督管理部门书面申请调解或者仲裁检定"⟩
theorem rule_a17f0c8551a5_30 (x : Request) :
    basis check_a17f0c8551a5_30 x = .allowed ↔ established check_a17f0c8551a5_30 x :=
  basis_iff check_a17f0c8551a5_30 x
example : tests check_a17f0c8551a5_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第三十二条（节选）　拒不改正的，可以向环境卫生行政主管部门举报。
条件许可行为
-/
def check_9a13eacbc090_32 : Rule := ⟨.may, some "拒不改正的", none, "向环境卫生行政主管部门举报"⟩
theorem rule_9a13eacbc090_32 (x : Request) :
    basis check_9a13eacbc090_32 x = .allowed ↔ established check_9a13eacbc090_32 x :=
  basis_iff check_9a13eacbc090_32 x
example : tests check_9a13eacbc090_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
原文节选
第十三条（节选）　未能协商一致的，可以依法由市、县（市）人民政府收回土地使用权并给予补偿。
条件许可行为
-/
def check_22e2bec29548_13 : Rule := ⟨.may, some "未能协商一致的", none, "依法由市、县（市）人民政府收回土地使用权并给予补偿"⟩
theorem rule_22e2bec29548_13 (x : Request) :
    basis check_22e2bec29548_13 x = .allowed ↔ established check_22e2bec29548_13 x :=
  basis_iff check_22e2bec29548_13 x
example : tests check_22e2bec29548_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
