import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第三十条（节选）　省人民政府管理专利工作的部门可以依法委托管理公共事务的事业组织对专利代理违法行为实施行政处罚。
主体许可行为
-/
def check_a8fc664d59d5_30 : Rule := ⟨.may, none, some "省人民政府管理专利工作的部门", "依法委托管理公共事务的事业组织对专利代理违法行为实施行政处罚"⟩
theorem rule_a8fc664d59d5_30 (x : Request) :
    basis check_a8fc664d59d5_30 x = .allowed ↔ established check_a8fc664d59d5_30 x :=
  basis_iff check_a8fc664d59d5_30 x
example : tests check_a8fc664d59d5_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十八条（节选）　不同选区选出的代表可以联合提出候选人。
主体许可行为
-/
def check_1c91a4cc3275_28 : Rule := ⟨.may, none, some "不同选区选出的代表", "联合提出候选人"⟩
theorem rule_1c91a4cc3275_28 (x : Request) :
    basis check_1c91a4cc3275_28 x = .allowed ↔ established check_1c91a4cc3275_28 x :=
  basis_iff check_1c91a4cc3275_28 x
example : tests check_1c91a4cc3275_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第三十条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_1c91a4cc3275_30 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_1c91a4cc3275_30 (x : Request) :
    basis check_1c91a4cc3275_30 x = .allowed ↔ established check_1c91a4cc3275_30 x :=
  basis_iff check_1c91a4cc3275_30 x
example : tests check_1c91a4cc3275_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第五十三条（节选）　代表不足三人的，可以联合编组。
条件许可行为
-/
def check_1c91a4cc3275_53 : Rule := ⟨.may, some "代表不足三人的", none, "联合编组"⟩
theorem rule_1c91a4cc3275_53 (x : Request) :
    basis check_1c91a4cc3275_53 x = .allowed ↔ established check_1c91a4cc3275_53 x :=
  basis_iff check_1c91a4cc3275_53 x
example : tests check_1c91a4cc3275_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第三十二条（节选）　公民、法人或者其他组织有权对交通运输综合行政执法违法失职行为向上级交通运输综合行政执法机构、交通运输主管部门、国家监察机关等有关国家机关提出申诉、控告或者检举。
主体权利行使
-/
def check_62c94517d1d2_32 : Rule := ⟨.right, none, some "公民、法人或者其他组织", "对交通运输综合行政执法违法失职行为向上级交通运输综合行政执法机构、交通运输主管部门、国家监察机关等有关国家机关提出申诉、控告或者检举"⟩
theorem rule_62c94517d1d2_32 (x : Request) :
    basis check_62c94517d1d2_32 x = .entitled ↔ established check_62c94517d1d2_32 x :=
  basis_iff check_62c94517d1d2_32 x
example : tests check_62c94517d1d2_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第十九条（节选）　旁听人员可以就听证问题向听证机构提交书面意见。
主体许可行为
-/
def check_a407cbedce81_19 : Rule := ⟨.may, none, some "旁听人员", "就听证问题向听证机构提交书面意见"⟩
theorem rule_a407cbedce81_19 (x : Request) :
    basis check_a407cbedce81_19 x = .allowed ↔ established check_a407cbedce81_19 x :=
  basis_iff check_a407cbedce81_19 x
example : tests check_a407cbedce81_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十七条（节选）　常务委员会举行全体会议时，可以组织公民旁听。
条件许可行为
-/
def check_98e040e8498d_17 : Rule := ⟨.may, some "常务委员会举行全体会议时", none, "组织公民旁听"⟩
theorem rule_98e040e8498d_17 (x : Request) :
    basis check_98e040e8498d_17 x = .allowed ↔ established check_98e040e8498d_17 x :=
  basis_iff check_98e040e8498d_17 x
example : tests check_98e040e8498d_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十四条（节选）　提质询案的常务委员会组成人员过半数对质询案的答复不满意的，可以向主任会议提出受质询机关限期再作答复的要求。
条件许可行为
-/
def check_98e040e8498d_44 : Rule := ⟨.may, some "提质询案的常务委员会组成人员过半数对质询案的答复不满意的", none, "向主任会议提出受质询机关限期再作答复的要求"⟩
theorem rule_98e040e8498d_44 (x : Request) :
    basis check_98e040e8498d_44 x = .allowed ↔ established check_98e040e8498d_44 x :=
  basis_iff check_98e040e8498d_44 x
example : tests check_98e040e8498d_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第四十五条（节选）　常务委员会组成人员可以向会议提供书面发言材料。
主体许可行为
-/
def check_98e040e8498d_45 : Rule := ⟨.may, none, some "常务委员会组成人员", "向会议提供书面发言材料"⟩
theorem rule_98e040e8498d_45 (x : Request) :
    basis check_98e040e8498d_45 x = .allowed ↔ established check_98e040e8498d_45 x :=
  basis_iff check_98e040e8498d_45 x
example : tests check_98e040e8498d_45 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十四条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_12b985e4e692_54 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_12b985e4e692_54 (x : Request) :
    basis check_12b985e4e692_54 x = .allowed ↔ established check_12b985e4e692_54 x :=
  basis_iff check_12b985e4e692_54 x
example : tests check_12b985e4e692_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第九条（节选）　县级以上人民政府可以根据中小企业实际发展需要依法设立中小企业发展基金。
主体许可行为
-/
def check_8feb23118829_9 : Rule := ⟨.may, none, some "县级以上人民政府", "根据中小企业实际发展需要依法设立中小企业发展基金"⟩
theorem rule_8feb23118829_9 (x : Request) :
    basis check_8feb23118829_9 x = .allowed ↔ established check_8feb23118829_9 x :=
  basis_iff check_8feb23118829_9 x
example : tests check_8feb23118829_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第三十三条（节选）　公共体育场地设施向社会开放需要消耗水、电、气或者损耗器材、支付体育指导人员薪酬和相关保险费用的，可以适当收费。
条件许可行为
-/
def check_646e60b1800d_33 : Rule := ⟨.may, some "公共体育场地设施向社会开放需要消耗水、电、气或者损耗器材、支付体育指导人员薪酬和相关保险费用的", none, "适当收费"⟩
theorem rule_646e60b1800d_33 (x : Request) :
    basis check_646e60b1800d_33 x = .allowed ↔ established check_646e60b1800d_33 x :=
  basis_iff check_646e60b1800d_33 x
example : tests check_646e60b1800d_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第九条（节选）　职工（代表）大会闭会期间，可以通过职工代表团（组）长联席会议公开。
条件许可行为
-/
def check_f0ab8200a442_9 : Rule := ⟨.may, some "职工（代表）大会闭会期间", none, "通过职工代表团（组）长联席会议公开"⟩
theorem rule_f0ab8200a442_9 (x : Request) :
    basis check_f0ab8200a442_9 x = .allowed ↔ established check_f0ab8200a442_9 x :=
  basis_iff check_f0ab8200a442_9 x
example : tests check_f0ab8200a442_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三十条（节选）　在实施告诫时，可以邀请居民委员会、村民委员会、妇女联合会等有关组织参加。
条件许可行为
-/
def check_861fa29a8974_30 : Rule := ⟨.may, some "在实施告诫时", none, "邀请居民委员会、村民委员会、妇女联合会等有关组织参加"⟩
theorem rule_861fa29a8974_30 (x : Request) :
    basis check_861fa29a8974_30 x = .allowed ↔ established check_861fa29a8974_30 x :=
  basis_iff check_861fa29a8974_30 x
example : tests check_861fa29a8974_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十四条（节选）　县级以上人民代表大会常务委员会可以通过执法检查、专题调研、代表视察等方式开展对反餐饮浪费工作的监督检查。
主体许可行为
-/
def check_6576b4bf35c6_24 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", "通过执法检查、专题调研、代表视察等方式开展对反餐饮浪费工作的监督检查"⟩
theorem rule_6576b4bf35c6_24 (x : Request) :
    basis check_6576b4bf35c6_24 x = .allowed ↔ established check_6576b4bf35c6_24 x :=
  basis_iff check_6576b4bf35c6_24 x
example : tests check_6576b4bf35c6_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第十四条（节选）　县级以上各级人大常委会听取和审议审计查出问题整改情况的报告后，可以对报告作出决议。
条件许可行为
-/
def check_703e67c27460_14 : Rule := ⟨.may, some "县级以上各级人大常委会听取和审议审计查出问题整改情况的报告后", none, "对报告作出决议"⟩
theorem rule_703e67c27460_14 (x : Request) :
    basis check_703e67c27460_14 x = .allowed ↔ established check_703e67c27460_14 x :=
  basis_iff check_703e67c27460_14 x
example : tests check_703e67c27460_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第十五条（节选）　县级以上各级人大财政经济委员会、常委会财经预算工作机构可以根据监督工作的需要调阅有关原始审计报告及相关资料。
主体许可行为
-/
def check_703e67c27460_15 : Rule := ⟨.may, none, some "县级以上各级人大财政经济委员会、常委会财经预算工作机构", "根据监督工作的需要调阅有关原始审计报告及相关资料"⟩
theorem rule_703e67c27460_15 (x : Request) :
    basis check_703e67c27460_15 x = .allowed ↔ established check_703e67c27460_15 x :=
  basis_iff check_703e67c27460_15 x
example : tests check_703e67c27460_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第四十一条（节选）　人民代表大会常务委员会对规范性文件的主动审查工作结束后，备案审查工作机构可以通过备案审查信息平台向制定机关反馈审查结果。
条件许可行为
-/
def check_d8449a05defa_41 : Rule := ⟨.may, some "人民代表大会常务委员会对规范性文件的主动审查工作结束后", some "备案审查工作机构", "通过备案审查信息平台向制定机关反馈审查结果"⟩
theorem rule_d8449a05defa_41 (x : Request) :
    basis check_d8449a05defa_41 x = .allowed ↔ established check_d8449a05defa_41 x :=
  basis_iff check_d8449a05defa_41 x
example : tests check_d8449a05defa_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第十八条（节选）　有关企业和个人订立合同时需要了解签约对方的主体资格和资信情况的，工商行政管理部门和其他有关行政主管部门可以提供相关的业务咨询。
条件许可行为
-/
def check_997b5354c23e_18 : Rule := ⟨.may, some "有关企业和个人订立合同时需要了解签约对方的主体资格和资信情况的", some "工商行政管理部门和其他有关行政主管部门", "提供相关的业务咨询"⟩
theorem rule_997b5354c23e_18 (x : Request) :
    basis check_997b5354c23e_18 x = .allowed ↔ established check_997b5354c23e_18 x :=
  basis_iff check_997b5354c23e_18 x
example : tests check_997b5354c23e_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十一条（节选）　对利用合同进行违法活动的，任何单位和个人有权检举揭发。
条件权利行使
-/
def check_997b5354c23e_21 : Rule := ⟨.right, some "对利用合同进行违法活动的", some "任何单位和个人", "检举揭发"⟩
theorem rule_997b5354c23e_21 (x : Request) :
    basis check_997b5354c23e_21 x = .entitled ↔ established check_997b5354c23e_21 x :=
  basis_iff check_997b5354c23e_21 x
example : tests check_997b5354c23e_21 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第八条（节选）　县级以上语言文字工作部门可以聘请语言文字社会监督员对社会用语用字进行监督。
主体许可行为
-/
def check_539e7d7ce588_8 : Rule := ⟨.may, none, some "县级以上语言文字工作部门", "聘请语言文字社会监督员对社会用语用字进行监督"⟩
theorem rule_539e7d7ce588_8 (x : Request) :
    basis check_539e7d7ce588_8 x = .allowed ↔ established check_539e7d7ce588_8 x :=
  basis_iff check_539e7d7ce588_8 x
example : tests check_539e7d7ce588_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第六十二条（节选）　制定或者修改的地方性法规实施满两年的，省人民代表大会有关专门委员会、常务委员会有关工作机构可以向常务委员会主任会议提出进行立法后评估的建议意见。
条件许可行为
-/
def check_32091514bb1a_62 : Rule := ⟨.may, some "制定或者修改的地方性法规实施满两年的", some "省人民代表大会有关专门委员会、常务委员会有关工作机构", "向常务委员会主任会议提出进行立法后评估的建议意见"⟩
theorem rule_32091514bb1a_62 (x : Request) :
    basis check_32091514bb1a_62 x = .allowed ↔ established check_32091514bb1a_62 x :=
  basis_iff check_32091514bb1a_62 x
example : tests check_32091514bb1a_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第十一条（节选）　见义勇为行为发生后，任何组织和个人可以在三个月内向县（市、区）见义勇为工作机构推荐或者申报。
条件许可行为
-/
def check_17d1838a5481_11 : Rule := ⟨.may, some "见义勇为行为发生后", some "任何组织和个人", "在三个月内向县（市、区）见义勇为工作机构推荐或者申报"⟩
theorem rule_17d1838a5481_11 (x : Request) :
    basis check_17d1838a5481_11 x = .allowed ↔ established check_17d1838a5481_11 x :=
  basis_iff check_17d1838a5481_11 x
example : tests check_17d1838a5481_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第十八条（节选）　国家机关、企业事业单位、社会团体可以对本系统、本单位的见义勇为人员给予表彰奖励。
主体许可行为
-/
def check_17d1838a5481_18 : Rule := ⟨.may, none, some "国家机关、企业事业单位、社会团体", "对本系统、本单位的见义勇为人员给予表彰奖励"⟩
theorem rule_17d1838a5481_18 (x : Request) :
    basis check_17d1838a5481_18 x = .allowed ↔ established check_17d1838a5481_18 x :=
  basis_iff check_17d1838a5481_18 x
example : tests check_17d1838a5481_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十条（节选）　县级以上人民政府及其相关部门可以组织见义勇为人员开展休假、疗养、体检、学习培训、考察交流等活动。
主体许可行为
-/
def check_17d1838a5481_20 : Rule := ⟨.may, none, some "县级以上人民政府及其相关部门", "组织见义勇为人员开展休假、疗养、体检、学习培训、考察交流等活动"⟩
theorem rule_17d1838a5481_20 (x : Request) :
    basis check_17d1838a5481_20 x = .allowed ↔ established check_17d1838a5481_20 x :=
  basis_iff check_17d1838a5481_20 x
example : tests check_17d1838a5481_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第二十七条（节选）　女职工在孕期或者哺乳期不适应原工作岗位的，可以与用人单位协商调整该期间的工作岗位或者改善相应的工作条件。
条件许可行为
-/
def check_572ccde5d809_27 : Rule := ⟨.may, some "女职工在孕期或者哺乳期不适应原工作岗位的", none, "与用人单位协商调整该期间的工作岗位或者改善相应的工作条件"⟩
theorem rule_572ccde5d809_27 (x : Request) :
    basis check_572ccde5d809_27 x = .allowed ↔ established check_572ccde5d809_27 x :=
  basis_iff check_572ccde5d809_27 x
example : tests check_572ccde5d809_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第七十四条（节选）　宗教事务等有关部门可以组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计。
主体许可行为
-/
def check_4bc68c1b298e_74 : Rule := ⟨.may, none, some "宗教事务等有关部门", "组织对宗教团体、宗教院校、宗教活动场所进行财务、资产检查和审计"⟩
theorem rule_4bc68c1b298e_74 (x : Request) :
    basis check_4bc68c1b298e_74 x = .allowed ↔ established check_4bc68c1b298e_74 x :=
  basis_iff check_4bc68c1b298e_74 x
example : tests check_4bc68c1b298e_74 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十一条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_261e897a005c_11 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_261e897a005c_11 (x : Request) :
    basis check_261e897a005c_11 x = .allowed ↔ established check_261e897a005c_11 x :=
  basis_iff check_261e897a005c_11 x
example : tests check_261e897a005c_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十二条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_261e897a005c_12 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_261e897a005c_12 (x : Request) :
    basis check_261e897a005c_12 x = .allowed ↔ established check_261e897a005c_12 x :=
  basis_iff check_261e897a005c_12 x
example : tests check_261e897a005c_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十三条（节选）　提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_261e897a005c_13 : Rule := ⟨.may, some "提出质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_261e897a005c_13 (x : Request) :
    basis check_261e897a005c_13 x = .allowed ↔ established check_261e897a005c_13 x :=
  basis_iff check_261e897a005c_13 x
example : tests check_261e897a005c_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十七条（节选）　各级人民代表大会会议期间，代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_261e897a005c_17 : Rule := ⟨.right, some "各级人民代表大会会议期间", some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_261e897a005c_17 (x : Request) :
    basis check_261e897a005c_17 x = .entitled ↔ established check_261e897a005c_17 x :=
  basis_iff check_261e897a005c_17 x
example : tests check_261e897a005c_17 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第二十条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_261e897a005c_20 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_261e897a005c_20 (x : Request) :
    basis check_261e897a005c_20 x = .allowed ↔ established check_261e897a005c_20 x :=
  basis_iff check_261e897a005c_20 x
example : tests check_261e897a005c_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第二十七条（节选）　不设区的市、县级的人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_261e897a005c_27 : Rule := ⟨.may, none, some "不设区的市、县级的人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_261e897a005c_27 (x : Request) :
    basis check_261e897a005c_27 x = .allowed ↔ established check_261e897a005c_27 x :=
  basis_iff check_261e897a005c_27 x
example : tests check_261e897a005c_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第二十八条（节选）　代表有权依法执行代表职务。
主体权利行使
-/
def check_261e897a005c_28 : Rule := ⟨.right, none, some "代表", "依法执行代表职务"⟩
theorem rule_261e897a005c_28 (x : Request) :
    basis check_261e897a005c_28 x = .entitled ↔ established check_261e897a005c_28 x :=
  basis_iff check_261e897a005c_28 x
example : tests check_261e897a005c_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第三十八条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_261e897a005c_38 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_261e897a005c_38 (x : Request) :
    basis check_261e897a005c_38 x = .entitled ↔ established check_261e897a005c_38 x :=
  basis_iff check_261e897a005c_38 x
example : tests check_261e897a005c_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二十一条（节选）　市（州）和县（市、区）人民代表大会常务委员会可以听取和审议本行政区域内负有社会管理职能的省以下垂直管理部门遵守和执行法律、法规情况的专项工作报告。
主体许可行为
-/
def check_e774851a4655_21 : Rule := ⟨.may, none, some "市（州）和县（市、区）人民代表大会常务委员会", "听取和审议本行政区域内负有社会管理职能的省以下垂直管理部门遵守和执行法律、法规情况的专项工作报告"⟩
theorem rule_e774851a4655_21 (x : Request) :
    basis check_e774851a4655_21 x = .allowed ↔ established check_e774851a4655_21 x :=
  basis_iff check_e774851a4655_21 x
example : tests check_e774851a4655_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第二十五条（节选）　常务委员会审查和批准决算草案时，常务委员会组成人员可以就决算的有关问题提出询问或者质询；
条件许可行为
-/
def check_e774851a4655_25 : Rule := ⟨.may, some "常务委员会审查和批准决算草案时", some "常务委员会组成人员", "就决算的有关问题提出询问或者质询"⟩
theorem rule_e774851a4655_25 (x : Request) :
    basis check_e774851a4655_25 x = .allowed ↔ established check_e774851a4655_25 x :=
  basis_iff check_e774851a4655_25 x
example : tests check_e774851a4655_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十三条（节选）　执法检查前，本级人民代表大会有关专门委员会或者常务委员会有关工作机构可以对重点问题开展专题调查研究。
条件许可行为
-/
def check_e774851a4655_43 : Rule := ⟨.may, some "执法检查前", some "本级人民代表大会有关专门委员会或者常务委员会有关工作机构", "对重点问题开展专题调查研究"⟩
theorem rule_e774851a4655_43 (x : Request) :
    basis check_e774851a4655_43 x = .allowed ↔ established check_e774851a4655_43 x :=
  basis_iff check_e774851a4655_43 x
example : tests check_e774851a4655_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第六十九条（节选）　常务委员会可以作出相应的决议、决定。
主体许可行为
-/
def check_e774851a4655_69 : Rule := ⟨.may, none, some "常务委员会", "作出相应的决议、决定"⟩
theorem rule_e774851a4655_69 (x : Request) :
    basis check_e774851a4655_69 x = .allowed ↔ established check_e774851a4655_69 x :=
  basis_iff check_e774851a4655_69 x
example : tests check_e774851a4655_69 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第十五条（节选）　居民对审计结果有异议的，可以通过居务监督委员会要求审计单位作出解释说明。
条件许可行为
-/
def check_2a0cb65e55dd_15 : Rule := ⟨.may, some "居民对审计结果有异议的", none, "通过居务监督委员会要求审计单位作出解释说明"⟩
theorem rule_2a0cb65e55dd_15 (x : Request) :
    basis check_2a0cb65e55dd_15 x = .allowed ↔ established check_2a0cb65e55dd_15 x :=
  basis_iff check_2a0cb65e55dd_15 x
example : tests check_2a0cb65e55dd_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第十二条（节选）　职工人数较多的，可以配备专职工会主席。
条件许可行为
-/
def check_78619d819541_12 : Rule := ⟨.may, some "职工人数较多的", none, "配备专职工会主席"⟩
theorem rule_78619d819541_12 (x : Request) :
    basis check_78619d819541_12 x = .allowed ↔ established check_78619d819541_12 x :=
  basis_iff check_78619d819541_12 x
example : tests check_78619d819541_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第六十条（节选）　遭受网络欺凌的未成年人及其父母或者其他监护人有权通知网络服务提供者采取删除、屏蔽、断开链接等措施。
主体权利行使
-/
def check_48f5db816f89_60 : Rule := ⟨.right, none, some "遭受网络欺凌的未成年人及其父母或者其他监护人", "通知网络服务提供者采取删除、屏蔽、断开链接等措施"⟩
theorem rule_48f5db816f89_60 (x : Request) :
    basis check_48f5db816f89_60 x = .entitled ↔ established check_48f5db816f89_60 x :=
  basis_iff check_48f5db816f89_60 x
example : tests check_48f5db816f89_60 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第九条（节选）　对不具备划入自然保护地条件的，县级以上人民政府可以采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护。
条件许可行为
-/
def check_32cd9c7b7453_9 : Rule := ⟨.may, some "对不具备划入自然保护地条件的", some "县级以上人民政府", "采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护"⟩
theorem rule_32cd9c7b7453_9 (x : Request) :
    basis check_32cd9c7b7453_9 x = .allowed ↔ established check_32cd9c7b7453_9 x :=
  basis_iff check_32cd9c7b7453_9 x
example : tests check_32cd9c7b7453_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第十三条（节选）　县级以上人民政府可以推动保险机构将野生动物致害赔偿纳入政策性综合保险业务。
主体许可行为
-/
def check_32cd9c7b7453_13 : Rule := ⟨.may, none, some "县级以上人民政府", "推动保险机构将野生动物致害赔偿纳入政策性综合保险业务"⟩
theorem rule_32cd9c7b7453_13 (x : Request) :
    basis check_32cd9c7b7453_13 x = .allowed ↔ established check_32cd9c7b7453_13 x :=
  basis_iff check_32cd9c7b7453_13 x
example : tests check_32cd9c7b7453_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第十六条（节选）　县级以上人民政府农业农村主管部门可以依法对农膜生产、销售、使用和废旧农膜回收利用场所进行检查；
主体许可行为
-/
def check_ca489e241d4b_16 : Rule := ⟨.may, none, some "县级以上人民政府农业农村主管部门", "依法对农膜生产、销售、使用和废旧农膜回收利用场所进行检查"⟩
theorem rule_ca489e241d4b_16 (x : Request) :
    basis check_ca489e241d4b_16 x = .allowed ↔ established check_ca489e241d4b_16 x :=
  basis_iff check_ca489e241d4b_16 x
example : tests check_ca489e241d4b_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第十条（节选）　县级以上人民政府可以委托有条件的行业协会等社会组织开展促进循环经济发展的公共服务。
主体许可行为
-/
def check_4a43c0af6082_10 : Rule := ⟨.may, none, some "县级以上人民政府", "委托有条件的行业协会等社会组织开展促进循环经济发展的公共服务"⟩
theorem rule_4a43c0af6082_10 (x : Request) :
    basis check_4a43c0af6082_10 x = .allowed ↔ established check_4a43c0af6082_10 x :=
  basis_iff check_4a43c0af6082_10 x
example : tests check_4a43c0af6082_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第十五条（节选）　科学技术行政部门可以委托行业组织或者社会中介机构开展技术合同认定登记工作。
主体许可行为
-/
def check_ee87960ac23f_15 : Rule := ⟨.may, none, some "科学技术行政部门", "委托行业组织或者社会中介机构开展技术合同认定登记工作"⟩
theorem rule_ee87960ac23f_15 (x : Request) :
    basis check_ee87960ac23f_15 x = .allowed ↔ established check_ee87960ac23f_15 x :=
  basis_iff check_ee87960ac23f_15 x
example : tests check_ee87960ac23f_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二十七条（节选）　允许拍摄的，可以设定相关拍摄要求。
条件许可行为
-/
def check_a7cee6142817_27 : Rule := ⟨.may, some "允许拍摄的", none, "设定相关拍摄要求"⟩
theorem rule_a7cee6142817_27 (x : Request) :
    basis check_a7cee6142817_27 x = .allowed ↔ established check_a7cee6142817_27 x :=
  basis_iff check_a7cee6142817_27 x
example : tests check_a7cee6142817_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第二十九条（节选）　旅游企业可以参与政府采购和服务外包。
主体许可行为
-/
def check_00a1e21648f1_29 : Rule := ⟨.may, none, some "旅游企业", "参与政府采购和服务外包"⟩
theorem rule_00a1e21648f1_29 (x : Request) :
    basis check_00a1e21648f1_29 x = .allowed ↔ established check_00a1e21648f1_29 x :=
  basis_iff check_00a1e21648f1_29 x
example : tests check_00a1e21648f1_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第十三条（节选）　社会团体、企业事业组织以及公民可以向省、市（州）人民政府标准化行政主管部门或者有关行政主管部门提出地方标准立项建议。
主体许可行为
-/
def check_b3cc62ac21d0_13 : Rule := ⟨.may, none, some "社会团体、企业事业组织以及公民", "向省、市（州）人民政府标准化行政主管部门或者有关行政主管部门提出地方标准立项建议"⟩
theorem rule_b3cc62ac21d0_13 (x : Request) :
    basis check_b3cc62ac21d0_13 x = .allowed ↔ established check_b3cc62ac21d0_13 x :=
  basis_iff check_b3cc62ac21d0_13 x
example : tests check_b3cc62ac21d0_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第三十二条（节选）　本省制定的地方标准、团体标准、企业标准符合国内领先、国际先进要求的，可以使用甘肃标准标识。
条件许可行为
-/
def check_b3cc62ac21d0_32 : Rule := ⟨.may, some "本省制定的地方标准、团体标准、企业标准符合国内领先、国际先进要求的", none, "使用甘肃标准标识"⟩
theorem rule_b3cc62ac21d0_32 (x : Request) :
    basis check_b3cc62ac21d0_32 x = .allowed ↔ established check_b3cc62ac21d0_32 x :=
  basis_iff check_b3cc62ac21d0_32 x
example : tests check_b3cc62ac21d0_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十五条（节选）　档案专业人员可以按照国家有关规定评定专业技术职称。
主体许可行为
-/
def check_bc9a48e43f00_15 : Rule := ⟨.may, none, some "档案专业人员", "按照国家有关规定评定专业技术职称"⟩
theorem rule_bc9a48e43f00_15 (x : Request) :
    basis check_bc9a48e43f00_15 x = .allowed ↔ established check_bc9a48e43f00_15 x :=
  basis_iff check_bc9a48e43f00_15 x
example : tests check_bc9a48e43f00_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第三十二条（节选）　在可采区、可采期内因度汛、供水、航运安全调度及应对河道管理紧急情况不宜采砂的，县级以上人民政府水行政主管部门可以临时采取禁采措施。
条件许可行为
-/
def check_e2029201b2bb_32 : Rule := ⟨.may, some "在可采区、可采期内因度汛、供水、航运安全调度及应对河道管理紧急情况不宜采砂的", some "县级以上人民政府水行政主管部门", "临时采取禁采措施"⟩
theorem rule_e2029201b2bb_32 (x : Request) :
    basis check_e2029201b2bb_32 x = .allowed ↔ established check_e2029201b2bb_32 x :=
  basis_iff check_e2029201b2bb_32 x
example : tests check_e2029201b2bb_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第五条（节选）　任何单位和个人有权对损害消费者合法权益的行为进行社会监督。
主体权利行使
-/
def check_f0d85173c229_5 : Rule := ⟨.right, none, some "任何单位和个人", "对损害消费者合法权益的行为进行社会监督"⟩
theorem rule_f0d85173c229_5 (x : Request) :
    basis check_f0d85173c229_5 x = .entitled ↔ established check_f0d85173c229_5 x :=
  basis_iff check_f0d85173c229_5 x
example : tests check_f0d85173c229_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第六条（节选）　消费者有权要求经营者提供的商品和服务符合保障人体健康和人身、财产安全的要求。
主体权利行使
-/
def check_f0d85173c229_6 : Rule := ⟨.right, none, some "消费者", "要求经营者提供的商品和服务符合保障人体健康和人身、财产安全的要求"⟩
theorem rule_f0d85173c229_6 (x : Request) :
    basis check_f0d85173c229_6 x = .entitled ↔ established check_f0d85173c229_6 x :=
  basis_iff check_f0d85173c229_6 x
example : tests check_f0d85173c229_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第八条（节选）　消费者在自主选择商品或者服务时，有权进行比较、鉴别和挑选。
条件权利行使
-/
def check_f0d85173c229_8 : Rule := ⟨.right, some "消费者在自主选择商品或者服务时", none, "进行比较、鉴别和挑选"⟩
theorem rule_f0d85173c229_8 (x : Request) :
    basis check_f0d85173c229_8 x = .entitled ↔ established check_f0d85173c229_8 x :=
  basis_iff check_f0d85173c229_8 x
example : tests check_f0d85173c229_8 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第三十九条（节选）　任何单位和个人发现违反生活饮用水卫生管理规定的行为或者生活饮用水水质疑似受到污染的，可以向疾病预防控制部门和其他有关部门投诉举报。
条件许可行为
-/
def check_793aa82f8cb6_39 : Rule := ⟨.may, some "任何单位和个人发现违反生活饮用水卫生管理规定的行为或者生活饮用水水质疑似受到污染的", none, "向疾病预防控制部门和其他有关部门投诉举报"⟩
theorem rule_793aa82f8cb6_39 (x : Request) :
    basis check_793aa82f8cb6_39 x = .allowed ↔ established check_793aa82f8cb6_39 x :=
  basis_iff check_793aa82f8cb6_39 x
example : tests check_793aa82f8cb6_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第十二条（节选）　对不具备划定相关自然保护地条件的，县级以上人民政府可以采取建立种质资源保护区（地）、划定禁猎（渔）区、规定禁猎（渔）期、建立重点保护野生植物保护点或者设立保护标志等形式进行保护。
条件许可行为
-/
def check_85c5596222b0_12 : Rule := ⟨.may, some "对不具备划定相关自然保护地条件的", some "县级以上人民政府", "采取建立种质资源保护区（地）、划定禁猎（渔）区、规定禁猎（渔）期、建立重点保护野生植物保护点或者设立保护标志等形式进行保护"⟩
theorem rule_85c5596222b0_12 (x : Request) :
    basis check_85c5596222b0_12 x = .allowed ↔ established check_85c5596222b0_12 x :=
  basis_iff check_85c5596222b0_12 x
example : tests check_85c5596222b0_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第二十二条（节选）　单位和个人发现疑似外来物种的，有权向当地负有外来入侵物种防控管理职责的部门和单位反映。
条件权利行使
-/
def check_85c5596222b0_22 : Rule := ⟨.right, some "单位和个人发现疑似外来物种的", none, "向当地负有外来入侵物种防控管理职责的部门和单位反映"⟩
theorem rule_85c5596222b0_22 (x : Request) :
    basis check_85c5596222b0_22 x = .entitled ↔ established check_85c5596222b0_22 x :=
  basis_iff check_85c5596222b0_22 x
example : tests check_85c5596222b0_22 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b2533809ad
原文节选
第三十二条（节选）　单位和个人可以依法通过捐赠、资助、志愿服务等方式参与生态系统保护与修复、野生动植物保护与救助、外来入侵物种防控、濒危物种抢救性保护等活动。
主体许可行为
-/
def check_85c5596222b0_32 : Rule := ⟨.may, none, some "单位和个人", "依法通过捐赠、资助、志愿服务等方式参与生态系统保护与修复、野生动植物保护与救助、外来入侵物种防控、濒危物种抢救性保护等活动"⟩
theorem rule_85c5596222b0_32 (x : Request) :
    basis check_85c5596222b0_32 x = .allowed ↔ established check_85c5596222b0_32 x :=
  basis_iff check_85c5596222b0_32 x
example : tests check_85c5596222b0_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十六条（节选）　信用主体被列入严重失信主体名单的，有权陈述和申辩。
条件权利行使
-/
def check_8569de9331d4_36 : Rule := ⟨.right, some "信用主体被列入严重失信主体名单的", none, "陈述和申辩"⟩
theorem rule_8569de9331d4_36 (x : Request) :
    basis check_8569de9331d4_36 x = .entitled ↔ established check_8569de9331d4_36 x :=
  basis_iff check_8569de9331d4_36 x
example : tests check_8569de9331d4_36 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第十七条（节选）　本人申请有困难的，可以委托村民委员会、居民委员会代为提出申请。
条件许可行为
-/
def check_341d47226214_17 : Rule := ⟨.may, some "本人申请有困难的", none, "委托村民委员会、居民委员会代为提出申请"⟩
theorem rule_341d47226214_17 (x : Request) :
    basis check_341d47226214_17 x = .allowed ↔ established check_341d47226214_17 x :=
  basis_iff check_341d47226214_17 x
example : tests check_341d47226214_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第十八条（节选）　特困供养人员可以自行选择供养形式。
主体许可行为
-/
def check_341d47226214_18 : Rule := ⟨.may, none, some "特困供养人员", "自行选择供养形式"⟩
theorem rule_341d47226214_18 (x : Request) :
    basis check_341d47226214_18 x = .allowed ↔ established check_341d47226214_18 x :=
  basis_iff check_341d47226214_18 x
example : tests check_341d47226214_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第三十二条（节选）　吸毒人员可以自行到戒毒医疗机构接受戒毒治疗。
主体许可行为
-/
def check_1856cfe5cbc9_32 : Rule := ⟨.may, none, some "吸毒人员", "自行到戒毒医疗机构接受戒毒治疗"⟩
theorem rule_1856cfe5cbc9_32 (x : Request) :
    basis check_1856cfe5cbc9_32 x = .allowed ↔ established check_1856cfe5cbc9_32 x :=
  basis_iff check_1856cfe5cbc9_32 x
example : tests check_1856cfe5cbc9_32 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十五条（节选）　捐赠财产用于科普事业或者投资建设科普场馆、设施的，可以享受国家优惠政策；
条件许可行为
-/
def check_2745e50a0608_25 : Rule := ⟨.may, some "捐赠财产用于科普事业或者投资建设科普场馆、设施的", none, "享受国家优惠政策"⟩
theorem rule_2745e50a0608_25 (x : Request) :
    basis check_2745e50a0608_25 x = .allowed ↔ established check_2745e50a0608_25 x :=
  basis_iff check_2745e50a0608_25 x
example : tests check_2745e50a0608_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第二十二条（节选）　科学技术研究开发机构、高等学校可以自行制定职务科技成果转化现金奖励相关管理办法。
主体许可行为
-/
def check_f2dfcc3c08bb_22 : Rule := ⟨.may, none, some "科学技术研究开发机构、高等学校", "自行制定职务科技成果转化现金奖励相关管理办法"⟩
theorem rule_f2dfcc3c08bb_22 (x : Request) :
    basis check_f2dfcc3c08bb_22 x = .allowed ↔ established check_f2dfcc3c08bb_22 x :=
  basis_iff check_f2dfcc3c08bb_22 x
example : tests check_f2dfcc3c08bb_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第十四条（节选）　机关、团体、企业、事业单位可以注册成立红十字志愿服务组织。
主体许可行为
-/
def check_1fd4b000f950_14 : Rule := ⟨.may, none, some "机关、团体、企业、事业单位", "注册成立红十字志愿服务组织"⟩
theorem rule_1fd4b000f950_14 (x : Request) :
    basis check_1fd4b000f950_14 x = .allowed ↔ established check_1fd4b000f950_14 x :=
  basis_iff check_1fd4b000f950_14 x
example : tests check_1fd4b000f950_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十三条（节选）　公民、法人和其他组织有权对红十字会接受社会捐赠情况进行监督。
主体权利行使
-/
def check_1fd4b000f950_23 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对红十字会接受社会捐赠情况进行监督"⟩
theorem rule_1fd4b000f950_23 (x : Request) :
    basis check_1fd4b000f950_23 x = .entitled ↔ established check_1fd4b000f950_23 x :=
  basis_iff check_1fd4b000f950_23 x
example : tests check_1fd4b000f950_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第十六条（节选）　职业学校和职业培训机构可以面向社会聘用专业技术人员、高技能人才担任专业课教师或者实习指导教师。
主体许可行为
-/
def check_19d7ba6ff740_16 : Rule := ⟨.may, none, some "职业学校和职业培训机构", "面向社会聘用专业技术人员、高技能人才担任专业课教师或者实习指导教师"⟩
theorem rule_19d7ba6ff740_16 (x : Request) :
    basis check_19d7ba6ff740_16 x = .allowed ↔ established check_19d7ba6ff740_16 x :=
  basis_iff check_19d7ba6ff740_16 x
example : tests check_19d7ba6ff740_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第四条（节选）　企业、事业单位、社会组织可以根据实际情况采取符合各自特点的职工代表大会形式。
主体许可行为
-/
def check_90463e8bf2b2_4 : Rule := ⟨.may, none, some "企业、事业单位、社会组织", "根据实际情况采取符合各自特点的职工代表大会形式"⟩
theorem rule_90463e8bf2b2_4 (x : Request) :
    basis check_90463e8bf2b2_4 x = .allowed ↔ established check_90463e8bf2b2_4 x :=
  basis_iff check_90463e8bf2b2_4 x
example : tests check_90463e8bf2b2_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三十三条（节选）　社区、行政村、产业园区、商务楼宇等同一区域内的企业可以联合建立区域性职工代表大会制度。
主体许可行为
-/
def check_90463e8bf2b2_33 : Rule := ⟨.may, none, some "社区、行政村、产业园区、商务楼宇等同一区域内的企业", "联合建立区域性职工代表大会制度"⟩
theorem rule_90463e8bf2b2_33 (x : Request) :
    basis check_90463e8bf2b2_33 x = .allowed ↔ established check_90463e8bf2b2_33 x :=
  basis_iff check_90463e8bf2b2_33 x
example : tests check_90463e8bf2b2_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十四条（节选）　消费者有异议时，有权要求经营者重新操作并显示量值。
条件权利行使
-/
def check_93924bd2c634_14 : Rule := ⟨.right, some "消费者有异议时", none, "要求经营者重新操作并显示量值"⟩
theorem rule_93924bd2c634_14 (x : Request) :
    basis check_93924bd2c634_14 x = .entitled ↔ established check_93924bd2c634_14 x :=
  basis_iff check_93924bd2c634_14 x
example : tests check_93924bd2c634_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九十四条（节选）　社会救助基金管理机构有权向交通事故责任人追偿。
主体权利行使
-/
def check_00d78b626194_94 : Rule := ⟨.right, none, some "社会救助基金管理机构", "向交通事故责任人追偿"⟩
theorem rule_00d78b626194_94 (x : Request) :
    basis check_00d78b626194_94 x = .entitled ↔ established check_00d78b626194_94 x :=
  basis_iff check_00d78b626194_94 x
example : tests check_00d78b626194_94 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第九十五条（节选）　经公安机关交通管理部门或者人民调解委员会调解达成协议的，当事人可以自愿向人民法院申请调解协议诉前司法确认。
条件许可行为
-/
def check_00d78b626194_95 : Rule := ⟨.may, some "经公安机关交通管理部门或者人民调解委员会调解达成协议的", some "当事人", "自愿向人民法院申请调解协议诉前司法确认"⟩
theorem rule_00d78b626194_95 (x : Request) :
    basis check_00d78b626194_95 x = .allowed ↔ established check_00d78b626194_95 x :=
  basis_iff check_00d78b626194_95 x
example : tests check_00d78b626194_95 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第五条（节选）　公民、法人和其他组织有权对破坏长城及其环境风貌的行为进行劝阻和举报。
主体权利行使
-/
def check_3652e865cf0c_5 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对破坏长城及其环境风貌的行为进行劝阻和举报"⟩
theorem rule_3652e865cf0c_5 (x : Request) :
    basis check_3652e865cf0c_5 x = .entitled ↔ established check_3652e865cf0c_5 x :=
  basis_iff check_3652e865cf0c_5 x
example : tests check_3652e865cf0c_5 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十三条（节选）　长城段落有利用单位的，该利用单位可以确定为保护机构。
条件许可行为
-/
def check_3652e865cf0c_13 : Rule := ⟨.may, some "长城段落有利用单位的", some "该利用单位", "确定为保护机构"⟩
theorem rule_3652e865cf0c_13 (x : Request) :
    basis check_3652e865cf0c_13 x = .allowed ↔ established check_3652e865cf0c_13 x :=
  basis_iff check_3652e865cf0c_13 x
example : tests check_3652e865cf0c_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第六十一条（节选）　任何单位和个人有权举报防震减灾活动中的违法行为。
主体权利行使
-/
def check_6f8d478bc6cb_61 : Rule := ⟨.right, none, some "任何单位和个人", "举报防震减灾活动中的违法行为"⟩
theorem rule_6f8d478bc6cb_61 (x : Request) :
    basis check_6f8d478bc6cb_61 x = .entitled ↔ established check_6f8d478bc6cb_61 x :=
  basis_iff check_6f8d478bc6cb_61 x
example : tests check_6f8d478bc6cb_61 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第十四条（节选）　协商代表损害被代表人利益、不履行职责、无法胜任工作的，可以撤销其代表资格。
条件许可行为
-/
def check_b260650b176f_14 : Rule := ⟨.may, some "协商代表损害被代表人利益、不履行职责、无法胜任工作的", none, "撤销其代表资格"⟩
theorem rule_b260650b176f_14 (x : Request) :
    basis check_b260650b176f_14 x = .allowed ↔ established check_b260650b176f_14 x :=
  basis_iff check_b260650b176f_14 x
example : tests check_b260650b176f_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四十八条（节选）　对仲裁裁决不服的，可以在法定期限内向人民法院提起诉讼。
条件许可行为
-/
def check_b260650b176f_48 : Rule := ⟨.may, some "对仲裁裁决不服的", none, "在法定期限内向人民法院提起诉讼"⟩
theorem rule_b260650b176f_48 (x : Request) :
    basis check_b260650b176f_48 x = .allowed ↔ established check_b260650b176f_48 x :=
  basis_iff check_b260650b176f_48 x
example : tests check_b260650b176f_48 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第十条（节选）　县级以上人民政府其他有关部门可以对其工作领域内的非物质文化遗产进行调查。
主体许可行为
-/
def check_3ff8b573fae6_10 : Rule := ⟨.may, none, some "县级以上人民政府其他有关部门", "对其工作领域内的非物质文化遗产进行调查"⟩
theorem rule_3ff8b573fae6_10 (x : Request) :
    basis check_3ff8b573fae6_10 x = .allowed ↔ established check_3ff8b573fae6_10 x :=
  basis_iff check_3ff8b573fae6_10 x
example : tests check_3ff8b573fae6_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第十四条（节选）　公民、法人和其他组织可以向县级以上人民政府文化和旅游主管部门提出列入非物质文化遗产代表性项目名录的建议。
主体许可行为
-/
def check_3ff8b573fae6_14 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向县级以上人民政府文化和旅游主管部门提出列入非物质文化遗产代表性项目名录的建议"⟩
theorem rule_3ff8b573fae6_14 (x : Request) :
    basis check_3ff8b573fae6_14 x = .allowed ↔ established check_3ff8b573fae6_14 x :=
  basis_iff check_3ff8b573fae6_14 x
example : tests check_3ff8b573fae6_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第二十九条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_1e1f4e18ed9e_29 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1e1f4e18ed9e_29 (x : Request) :
    basis check_1e1f4e18ed9e_29 x = .allowed ↔ established check_1e1f4e18ed9e_29 x :=
  basis_iff check_1e1f4e18ed9e_29 x
example : tests check_1e1f4e18ed9e_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
