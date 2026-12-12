import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第十九条（节选）　职工可以逐年或者逐月使用住房公积金偿还购房贷款本息。
主体许可行为
-/
def check_e181b4e11718_19 : Rule := ⟨.may, none, some "职工", "逐年或者逐月使用住房公积金偿还购房贷款本息"⟩
theorem rule_e181b4e11718_19 (x : Request) :
    basis check_e181b4e11718_19 x = .allowed ↔ established check_e181b4e11718_19 x :=
  basis_iff check_e181b4e11718_19 x
example : tests check_e181b4e11718_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十条（节选）　代表可以用书面形式要求撤回本人提出的议案。
主体许可行为
-/
def check_17f5b6d06518_10 : Rule := ⟨.may, none, some "代表", "用书面形式要求撤回本人提出的议案"⟩
theorem rule_17f5b6d06518_10 (x : Request) :
    basis check_17f5b6d06518_10 x = .allowed ↔ established check_17f5b6d06518_10 x :=
  basis_iff check_17f5b6d06518_10 x
example : tests check_17f5b6d06518_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十一条（节选）　市人民代表大会有关专门委员会或者议案审查委员会审议议案时，可以把内容相同或者相近的议案并案处理；
条件许可行为
-/
def check_17f5b6d06518_11 : Rule := ⟨.may, some "市人民代表大会有关专门委员会或者议案审查委员会审议议案时", none, "把内容相同或者相近的议案并案处理"⟩
theorem rule_17f5b6d06518_11 (x : Request) :
    basis check_17f5b6d06518_11 x = .allowed ↔ established check_17f5b6d06518_11 x :=
  basis_iff check_17f5b6d06518_11 x
example : tests check_17f5b6d06518_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十五条（节选）　代表可以向市人民代表大会及其常务委员会提出对本市各方面工作的建议。
主体许可行为
-/
def check_17f5b6d06518_15 : Rule := ⟨.may, none, some "代表", "向市人民代表大会及其常务委员会提出对本市各方面工作的建议"⟩
theorem rule_17f5b6d06518_15 (x : Request) :
    basis check_17f5b6d06518_15 x = .allowed ↔ established check_17f5b6d06518_15 x :=
  basis_iff check_17f5b6d06518_15 x
example : tests check_17f5b6d06518_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第十八条（节选）　代表可以用书面形式要求撤回本人提出的建议。
主体许可行为
-/
def check_17f5b6d06518_18 : Rule := ⟨.may, none, some "代表", "用书面形式要求撤回本人提出的建议"⟩
theorem rule_17f5b6d06518_18 (x : Request) :
    basis check_17f5b6d06518_18 x = .allowed ↔ established check_17f5b6d06518_18 x :=
  basis_iff check_17f5b6d06518_18 x
example : tests check_17f5b6d06518_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十条（节选）　市人民代表大会法制委员会和有关的专门委员会可以根据需要提前参与起草工作。
主体许可行为
-/
def check_e5f148387d01_10 : Rule := ⟨.may, none, some "市人民代表大会法制委员会和有关的专门委员会", "根据需要提前参与起草工作"⟩
theorem rule_e5f148387d01_10 (x : Request) :
    basis check_e5f148387d01_10 x = .allowed ↔ established check_e5f148387d01_10 x :=
  basis_iff check_e5f148387d01_10 x
example : tests check_e5f148387d01_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第二十二条（节选）　当事人可以向其住所地、所在单位或者纠纷发生地的人民调解委员会口头或者书面申请调解。
主体许可行为
-/
def check_48547aa4c076_22 : Rule := ⟨.may, none, some "当事人", "向其住所地、所在单位或者纠纷发生地的人民调解委员会口头或者书面申请调解"⟩
theorem rule_48547aa4c076_22 (x : Request) :
    basis check_48547aa4c076_22 x = .allowed ↔ established check_48547aa4c076_22 x :=
  basis_iff check_48547aa4c076_22 x
example : tests check_48547aa4c076_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812425052d2
原文节选
第三十四条（节选）　公民、法人或者其他组织认为人民调解委员会、人民调解员在调解工作中损害了自己的合法权益或者有其他违法行为的，可以向司法行政部门举报、投诉。
条件许可行为
-/
def check_48547aa4c076_34 : Rule := ⟨.may, some "公民、法人或者其他组织认为人民调解委员会、人民调解员在调解工作中损害了自己的合法权益或者有其他违法行为的", none, "向司法行政部门举报、投诉"⟩
theorem rule_48547aa4c076_34 (x : Request) :
    basis check_48547aa4c076_34 x = .allowed ↔ established check_48547aa4c076_34 x :=
  basis_iff check_48547aa4c076_34 x
example : tests check_48547aa4c076_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十二条（节选）　单位可以委派科技人员到其他单位从事科技成果转化；
主体许可行为
-/
def check_ce65f8a77d3f_12 : Rule := ⟨.may, none, some "单位", "委派科技人员到其他单位从事科技成果转化"⟩
theorem rule_ce65f8a77d3f_12 (x : Request) :
    basis check_ce65f8a77d3f_12 x = .allowed ↔ established check_ce65f8a77d3f_12 x :=
  basis_iff check_ce65f8a77d3f_12 x
example : tests check_ce65f8a77d3f_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第十三条（节选）　农业科研机构、农业技术推广机构可以依法经营经过试验、审定的优良品种。
主体许可行为
-/
def check_ce65f8a77d3f_13 : Rule := ⟨.may, none, some "农业科研机构、农业技术推广机构", "依法经营经过试验、审定的优良品种"⟩
theorem rule_ce65f8a77d3f_13 (x : Request) :
    basis check_ce65f8a77d3f_13 x = .allowed ↔ established check_ce65f8a77d3f_13 x :=
  basis_iff check_ce65f8a77d3f_13 x
example : tests check_ce65f8a77d3f_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十条（节选）　符合减免税条件的，可以依法享受税收优惠。
条件许可行为
-/
def check_bb68b8c52b37_20 : Rule := ⟨.may, some "符合减免税条件的", none, "依法享受税收优惠"⟩
theorem rule_bb68b8c52b37_20 (x : Request) :
    basis check_bb68b8c52b37_20 x = .allowed ↔ established check_bb68b8c52b37_20 x :=
  basis_iff check_bb68b8c52b37_20 x
example : tests check_bb68b8c52b37_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十九条（节选）　社区居委会、村委会和有条件的单位可以聘请社会体育指导员。
主体许可行为
-/
def check_bb68b8c52b37_29 : Rule := ⟨.may, none, some "社区居委会、村委会和有条件的单位", "聘请社会体育指导员"⟩
theorem rule_bb68b8c52b37_29 (x : Request) :
    basis check_bb68b8c52b37_29 x = .allowed ↔ established check_bb68b8c52b37_29 x :=
  basis_iff check_bb68b8c52b37_29 x
example : tests check_bb68b8c52b37_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236b2b51265e
原文节选
第二十条（节选）　被处罚人对公安机关作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_b4bce7cf6378_20 : Rule := ⟨.may, some "被处罚人对公安机关作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_b4bce7cf6378_20 (x : Request) :
    basis check_b4bce7cf6378_20 x = .allowed ↔ established check_b4bce7cf6378_20 x :=
  basis_iff check_b4bce7cf6378_20 x
example : tests check_b4bce7cf6378_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第十一条（节选）　任何单位和个人有权对违法养犬行为进行劝阻、制止、举报、投诉。
主体权利行使
-/
def check_c6901a439bd2_11 : Rule := ⟨.right, none, some "任何单位和个人", "对违法养犬行为进行劝阻、制止、举报、投诉"⟩
theorem rule_c6901a439bd2_11 (x : Request) :
    basis check_c6901a439bd2_11 x = .entitled ↔ established check_c6901a439bd2_11 x :=
  basis_iff check_c6901a439bd2_11 x
example : tests check_c6901a439bd2_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第二十七条（节选）　居（村）民委员会、住宅小区业主委员会可以根据需要在管理范围内划定犬只活动区域。
主体许可行为
-/
def check_c6901a439bd2_27 : Rule := ⟨.may, none, some "居（村）民委员会、住宅小区业主委员会", "根据需要在管理范围内划定犬只活动区域"⟩
theorem rule_c6901a439bd2_27 (x : Request) :
    basis check_c6901a439bd2_27 x = .allowed ↔ established check_c6901a439bd2_27 x :=
  basis_iff check_c6901a439bd2_27 x
example : tests check_c6901a439bd2_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第十七条（节选）　再生资源回收经营者可以采取上门回收、固定地点回收等方式从事回收活动；
主体许可行为
-/
def check_365204189779_17 : Rule := ⟨.may, none, some "再生资源回收经营者", "采取上门回收、固定地点回收等方式从事回收活动"⟩
theorem rule_365204189779_17 (x : Request) :
    basis check_365204189779_17 x = .allowed ↔ established check_365204189779_17 x :=
  basis_iff check_365204189779_17 x
example : tests check_365204189779_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第二十一条（节选）　再生资源回收企业符合国家规定条件的，可以享受税收优惠政策。
条件许可行为
-/
def check_365204189779_21 : Rule := ⟨.may, some "再生资源回收企业符合国家规定条件的", none, "享受税收优惠政策"⟩
theorem rule_365204189779_21 (x : Request) :
    basis check_365204189779_21 x = .allowed ↔ established check_365204189779_21 x :=
  basis_iff check_365204189779_21 x
example : tests check_365204189779_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第十五条（节选）　捐资、认养古树、名木和古树后续资源的单位和个人可以在古树、名木和古树后续资源标牌中享有一定期限的署名权。
主体许可行为
-/
def check_c600f3dcce7b_15 : Rule := ⟨.may, none, some "捐资、认养古树、名木和古树后续资源的单位和个人", "在古树、名木和古树后续资源标牌中享有一定期限的署名权"⟩
theorem rule_c600f3dcce7b_15 (x : Request) :
    basis check_c600f3dcce7b_15 x = .allowed ↔ established check_c600f3dcce7b_15 x :=
  basis_iff check_c600f3dcce7b_15 x
example : tests check_c600f3dcce7b_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第三十九条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_1af9c50b099a_39 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1af9c50b099a_39 (x : Request) :
    basis check_1af9c50b099a_39 x = .allowed ↔ established check_1af9c50b099a_39 x :=
  basis_iff check_1af9c50b099a_39 x
example : tests check_1af9c50b099a_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第十八条（节选）　城市更新项目涉及单一物业权利人的，物业权利人可以自行确定实施主体。
条件许可行为
-/
def check_88e8154fb0b1_18 : Rule := ⟨.may, some "城市更新项目涉及单一物业权利人的", some "物业权利人", "自行确定实施主体"⟩
theorem rule_88e8154fb0b1_18 (x : Request) :
    basis check_88e8154fb0b1_18 x = .allowed ↔ established check_88e8154fb0b1_18 x :=
  basis_iff check_88e8154fb0b1_18 x
example : tests check_88e8154fb0b1_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十四条（节选）　采取有偿使用方式配置国有建设用地且符合国家有关规定的，可以采用协议方式办理用地手续。
条件许可行为
-/
def check_88e8154fb0b1_24 : Rule := ⟨.may, some "采取有偿使用方式配置国有建设用地且符合国家有关规定的", none, "采用协议方式办理用地手续"⟩
theorem rule_88e8154fb0b1_24 (x : Request) :
    basis check_88e8154fb0b1_24 x = .allowed ↔ established check_88e8154fb0b1_24 x :=
  basis_iff check_88e8154fb0b1_24 x
example : tests check_88e8154fb0b1_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十四条（节选）　城市更新项目因历史风貌保护需要而容积率受到限制的，可以按照规划和国家有关规定实施容积率转移。
条件许可行为
-/
def check_88e8154fb0b1_44 : Rule := ⟨.may, some "城市更新项目因历史风貌保护需要而容积率受到限制的", none, "按照规划和国家有关规定实施容积率转移"⟩
theorem rule_88e8154fb0b1_44 (x : Request) :
    basis check_88e8154fb0b1_44 x = .allowed ↔ established check_88e8154fb0b1_44 x :=
  basis_iff check_88e8154fb0b1_44 x
example : tests check_88e8154fb0b1_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第四十六条（节选）　物业权利人可以按照有关规定提取住房公积金或者利用公积金贷款用于危旧房改造。
主体许可行为
-/
def check_88e8154fb0b1_46 : Rule := ⟨.may, none, some "物业权利人", "按照有关规定提取住房公积金或者利用公积金贷款用于危旧房改造"⟩
theorem rule_88e8154fb0b1_46 (x : Request) :
    basis check_88e8154fb0b1_46 x = .allowed ↔ established check_88e8154fb0b1_46 x :=
  basis_iff check_88e8154fb0b1_46 x
example : tests check_88e8154fb0b1_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第四十六条（节选）　超出区人民政府职权范围的，可以报市人民政府确定。
条件许可行为
-/
def check_3af3303b7a9b_46 : Rule := ⟨.may, some "超出区人民政府职权范围的", none, "报市人民政府确定"⟩
theorem rule_3af3303b7a9b_46 (x : Request) :
    basis check_3af3303b7a9b_46 x = .allowed ↔ established check_3af3303b7a9b_46 x :=
  basis_iff check_3af3303b7a9b_46 x
example : tests check_3af3303b7a9b_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第六条（节选）　认建、认养的单位或者个人可以享有一定期限的绿地、树木冠名权。
主体许可行为
-/
def check_141d63126827_6 : Rule := ⟨.may, none, some "认建、认养的单位或者个人", "享有一定期限的绿地、树木冠名权"⟩
theorem rule_141d63126827_6 (x : Request) :
    basis check_141d63126827_6 x = .allowed ↔ established check_141d63126827_6 x :=
  basis_iff check_141d63126827_6 x
example : tests check_141d63126827_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第十六条（节选）　非居民用水户对节水监管机构批准、核定的用水计划有异议的，可以向水行政主管部门申请复议。
条件许可行为
-/
def check_6282b8a740fe_16 : Rule := ⟨.may, some "非居民用水户对节水监管机构批准、核定的用水计划有异议的", none, "向水行政主管部门申请复议"⟩
theorem rule_6282b8a740fe_16 (x : Request) :
    basis check_6282b8a740fe_16 x = .allowed ↔ established check_6282b8a740fe_16 x :=
  basis_iff check_6282b8a740fe_16 x
example : tests check_6282b8a740fe_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第二十一条（节选）　在城市用水总量需求超过总供给能力或者局部地区用水紧张、需要确保城市居民生活用水时，市水行政主管部门可以决定对部分非居民用水户采取限制用水措施并提前予以公告。
条件许可行为
-/
def check_6282b8a740fe_21 : Rule := ⟨.may, some "在城市用水总量需求超过总供给能力或者局部地区用水紧张、需要确保城市居民生活用水时", some "市水行政主管部门", "决定对部分非居民用水户采取限制用水措施并提前予以公告"⟩
theorem rule_6282b8a740fe_21 (x : Request) :
    basis check_6282b8a740fe_21 x = .allowed ↔ established check_6282b8a740fe_21 x :=
  basis_iff check_6282b8a740fe_21 x
example : tests check_6282b8a740fe_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十二条（节选）　当事人就部分争议事项达成调解协议的，调解组织可以就该部分先行确认并制作调解协议。
条件许可行为
-/
def check_a15f76180be2_32 : Rule := ⟨.may, some "当事人就部分争议事项达成调解协议的", some "调解组织", "就该部分先行确认并制作调解协议"⟩
theorem rule_a15f76180be2_32 (x : Request) :
    basis check_a15f76180be2_32 x = .allowed ↔ established check_a15f76180be2_32 x :=
  basis_iff check_a15f76180be2_32 x
example : tests check_a15f76180be2_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三十九条（节选）　商事调解组织可以依据服务内容、服务标准等向当事人收取费用。
主体许可行为
-/
def check_a15f76180be2_39 : Rule := ⟨.may, none, some "商事调解组织", "依据服务内容、服务标准等向当事人收取费用"⟩
theorem rule_a15f76180be2_39 (x : Request) :
    basis check_a15f76180be2_39 x = .allowed ↔ established check_a15f76180be2_39 x :=
  basis_iff check_a15f76180be2_39 x
example : tests check_a15f76180be2_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第四十条（节选）　当事人对人民政府宗教事务部门或者管委会的具体行政行为不服的，可以依法申请行政复议；
条件许可行为
-/
def check_95f689ff31a6_40 : Rule := ⟨.may, some "当事人对人民政府宗教事务部门或者管委会的具体行政行为不服的", none, "依法申请行政复议"⟩
theorem rule_95f689ff31a6_40 (x : Request) :
    basis check_95f689ff31a6_40 x = .allowed ↔ established check_95f689ff31a6_40 x :=
  basis_iff check_95f689ff31a6_40 x
example : tests check_95f689ff31a6_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第九条（节选）　政府可以委托具备条件的行业协会、中介机构等社会组织开展促进循环经济发展的公共服务。
主体许可行为
-/
def check_f13be06f7fe1_9 : Rule := ⟨.may, none, some "政府", "委托具备条件的行业协会、中介机构等社会组织开展促进循环经济发展的公共服务"⟩
theorem rule_f13be06f7fe1_9 (x : Request) :
    basis check_f13be06f7fe1_9 x = .allowed ↔ established check_f13be06f7fe1_9 x :=
  basis_iff check_f13be06f7fe1_9 x
example : tests check_f13be06f7fe1_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第八条（节选）　公安交管部门可以聘用道路交通安全协管员参与道路交通安全管理。
主体许可行为
-/
def check_d0d85bf6baa2_8 : Rule := ⟨.may, none, some "公安交管部门", "聘用道路交通安全协管员参与道路交通安全管理"⟩
theorem rule_d0d85bf6baa2_8 (x : Request) :
    basis check_d0d85bf6baa2_8 x = .allowed ↔ established check_d0d85bf6baa2_8 x :=
  basis_iff check_d0d85bf6baa2_8 x
example : tests check_d0d85bf6baa2_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第五十条（节选）　符合公安交管部门规定的快速处理情形的，可以到交通事故快速处理点进行处理。
条件许可行为
-/
def check_d0d85bf6baa2_50 : Rule := ⟨.may, some "符合公安交管部门规定的快速处理情形的", none, "到交通事故快速处理点进行处理"⟩
theorem rule_d0d85bf6baa2_50 (x : Request) :
    basis check_d0d85bf6baa2_50 x = .allowed ↔ established check_d0d85bf6baa2_50 x :=
  basis_iff check_d0d85bf6baa2_50 x
example : tests check_d0d85bf6baa2_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第七十五条（节选）　当事人对公安交管部门采取的行政强制措施、作出的行政处罚决定等具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d0d85bf6baa2_75 : Rule := ⟨.may, some "当事人对公安交管部门采取的行政强制措施、作出的行政处罚决定等具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d0d85bf6baa2_75 (x : Request) :
    basis check_d0d85bf6baa2_75 x = .allowed ↔ established check_d0d85bf6baa2_75 x :=
  basis_iff check_d0d85bf6baa2_75 x
example : tests check_d0d85bf6baa2_75 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十三条（节选）　职工在二百人以下的,其工会组织可以设专职或者兼职工会主席、副主席。
主体许可行为
-/
def check_045fd4103b9f_13 : Rule := ⟨.may, none, some "职工在二百人以下的,其工会组织", "设专职或者兼职工会主席、副主席"⟩
theorem rule_045fd4103b9f_13 (x : Request) :
    basis check_045fd4103b9f_13 x = .allowed ↔ established check_045fd4103b9f_13 x :=
  basis_iff check_045fd4103b9f_13 x
example : tests check_045fd4103b9f_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三十六条（节选）　志愿者参加志愿服务的工时，可以换取一定的社区服务。
条件许可行为
-/
def check_365b5dc7a592_36 : Rule := ⟨.may, some "志愿者参加志愿服务的工时", none, "换取一定的社区服务"⟩
theorem rule_365b5dc7a592_36 (x : Request) :
    basis check_365b5dc7a592_36 x = .allowed ↔ established check_365b5dc7a592_36 x :=
  basis_iff check_365b5dc7a592_36 x
example : tests check_365b5dc7a592_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第五十一条（节选）　当事人对房屋主管部门以及相关职能部门作出的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_de65460be91e_51 : Rule := ⟨.may, some "当事人对房屋主管部门以及相关职能部门作出的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_de65460be91e_51 (x : Request) :
    basis check_de65460be91e_51 x = .allowed ↔ established check_de65460be91e_51 x :=
  basis_iff check_de65460be91e_51 x
example : tests check_de65460be91e_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第二十一条（节选）　技术合同生效后，当事人可以按照国家规定办理技术合同认定登记。
条件许可行为
-/
def check_95c40482375e_21 : Rule := ⟨.may, some "技术合同生效后", some "当事人", "按照国家规定办理技术合同认定登记"⟩
theorem rule_95c40482375e_21 (x : Request) :
    basis check_95c40482375e_21 x = .allowed ↔ established check_95c40482375e_21 x :=
  basis_iff check_95c40482375e_21 x
example : tests check_95c40482375e_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc0182236e6f8926a6
原文节选
第三十四条（节选）　合同没有约定仲裁条款或者事后没有达成仲裁协议的，当事人可以向人民法院提起诉讼。
条件许可行为
-/
def check_95c40482375e_34 : Rule := ⟨.may, some "合同没有约定仲裁条款或者事后没有达成仲裁协议的", some "当事人", "向人民法院提起诉讼"⟩
theorem rule_95c40482375e_34 (x : Request) :
    basis check_95c40482375e_34 x = .allowed ↔ established check_95c40482375e_34 x :=
  basis_iff check_95c40482375e_34 x
example : tests check_95c40482375e_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第十三条（节选）　符合科技创新和产业发展导向、规划控制和环境保护要求的，可以按照有关规定对土地用途、容积率、建筑高度等实行弹性调整。
条件许可行为
-/
def check_0a33ebb02b22_13 : Rule := ⟨.may, some "符合科技创新和产业发展导向、规划控制和环境保护要求的", none, "按照有关规定对土地用途、容积率、建筑高度等实行弹性调整"⟩
theorem rule_0a33ebb02b22_13 (x : Request) :
    basis check_0a33ebb02b22_13 x = .allowed ↔ established check_0a33ebb02b22_13 x :=
  basis_iff check_0a33ebb02b22_13 x
example : tests check_0a33ebb02b22_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第十六条（节选）　符合条件的国有科技型企业可以对重要技术人员和经营管理人员实施股权和分红激励。
主体许可行为
-/
def check_0a33ebb02b22_16 : Rule := ⟨.may, none, some "符合条件的国有科技型企业", "对重要技术人员和经营管理人员实施股权和分红激励"⟩
theorem rule_0a33ebb02b22_16 (x : Request) :
    basis check_0a33ebb02b22_16 x = .allowed ↔ established check_0a33ebb02b22_16 x :=
  basis_iff check_0a33ebb02b22_16 x
example : tests check_0a33ebb02b22_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第十八条（节选）　被审计单位对审计机关所作审计决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d6ecd238b10b_18 : Rule := ⟨.may, some "被审计单位对审计机关所作审计决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d6ecd238b10b_18 (x : Request) :
    basis check_d6ecd238b10b_18 x = .allowed ↔ established check_d6ecd238b10b_18 x :=
  basis_iff check_d6ecd238b10b_18 x
example : tests check_d6ecd238b10b_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三十六条（节选）　违法行为人拒不提供姓名、地址、联络电话号码或者拒绝出示身份证等有效证件证实其身份的，行政执法人员可以按照规定通知公安部门予以协助。
条件许可行为
-/
def check_5d0326d43d71_36 : Rule := ⟨.may, some "违法行为人拒不提供姓名、地址、联络电话号码或者拒绝出示身份证等有效证件证实其身份的", some "行政执法人员", "按照规定通知公安部门予以协助"⟩
theorem rule_5d0326d43d71_36 (x : Request) :
    basis check_5d0326d43d71_36 x = .allowed ↔ established check_5d0326d43d71_36 x :=
  basis_iff check_5d0326d43d71_36 x
example : tests check_5d0326d43d71_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第三十八条（节选）　旅游者在人身、财产安全遇有危险时，有权请求旅游经营者、当地政府和相关机构进行及时救助。
条件权利行使
-/
def check_8ae7d6606ffe_38 : Rule := ⟨.right, some "旅游者在人身、财产安全遇有危险时", none, "请求旅游经营者、当地政府和相关机构进行及时救助"⟩
theorem rule_8ae7d6606ffe_38 (x : Request) :
    basis check_8ae7d6606ffe_38 x = .entitled ↔ established check_8ae7d6606ffe_38 x :=
  basis_iff check_8ae7d6606ffe_38 x
example : tests check_8ae7d6606ffe_38 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第四十条（节选）　旅行社先行退赔后，有权向商品的销售者追偿。
条件权利行使
-/
def check_8ae7d6606ffe_40 : Rule := ⟨.right, some "旅行社先行退赔后", none, "向商品的销售者追偿"⟩
theorem rule_8ae7d6606ffe_40 (x : Request) :
    basis check_8ae7d6606ffe_40 x = .entitled ↔ established check_8ae7d6606ffe_40 x :=
  basis_iff check_8ae7d6606ffe_40 x
example : tests check_8ae7d6606ffe_40 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第五十八条（节选）　当事人对旅游主管部门或者其他有关部门的行政行为不服的，可以依法申请行政复议或者提起诉讼。
条件许可行为
-/
def check_8ae7d6606ffe_58 : Rule := ⟨.may, some "当事人对旅游主管部门或者其他有关部门的行政行为不服的", none, "依法申请行政复议或者提起诉讼"⟩
theorem rule_8ae7d6606ffe_58 (x : Request) :
    basis check_8ae7d6606ffe_58 x = .allowed ↔ established check_8ae7d6606ffe_58 x :=
  basis_iff check_8ae7d6606ffe_58 x
example : tests check_8ae7d6606ffe_58 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第三十七条（节选）　车辆所有人或者管理人履行赔偿责任后，可以依法向负有责任的相关主体追偿。
条件许可行为
-/
def check_b436d893e56e_37 : Rule := ⟨.may, some "车辆所有人或者管理人履行赔偿责任后", none, "依法向负有责任的相关主体追偿"⟩
theorem rule_b436d893e56e_37 (x : Request) :
    basis check_b436d893e56e_37 x = .allowed ↔ established check_b436d893e56e_37 x :=
  basis_iff check_b436d893e56e_37 x
example : tests check_b436d893e56e_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十二条（节选）　任何组织或者个人发现未成年人单独居住或者生活无着的，可以向公安机关、民政部门或者未成年人保护综合服务平台报告。
条件许可行为
-/
def check_486b456528a5_62 : Rule := ⟨.may, some "任何组织或者个人发现未成年人单独居住或者生活无着的", none, "向公安机关、民政部门或者未成年人保护综合服务平台报告"⟩
theorem rule_486b456528a5_62 (x : Request) :
    basis check_486b456528a5_62 x = .allowed ↔ established check_486b456528a5_62 x :=
  basis_iff check_486b456528a5_62 x
example : tests check_486b456528a5_62 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
原文节选
第九条（节选）　单位治安保卫工作责任人可以委托本单位其他负责人具体分管治安保卫工作。
主体许可行为
-/
def check_b0afc697cd86_9 : Rule := ⟨.may, none, some "单位治安保卫工作责任人", "委托本单位其他负责人具体分管治安保卫工作"⟩
theorem rule_b0afc697cd86_9 (x : Request) :
    basis check_b0afc697cd86_9 x = .allowed ↔ established check_b0afc697cd86_9 x :=
  basis_iff check_b0afc697cd86_9 x
example : tests check_b0afc697cd86_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
原文节选
第十三条（节选）　单位治安保卫人员执行勤务时，可以按有关规定携带、使用防卫器械和通讯、报警用具。
条件许可行为
-/
def check_b0afc697cd86_13 : Rule := ⟨.may, some "单位治安保卫人员执行勤务时", none, "按有关规定携带、使用防卫器械和通讯、报警用具"⟩
theorem rule_b0afc697cd86_13 (x : Request) :
    basis check_b0afc697cd86_13 x = .allowed ↔ established check_b0afc697cd86_13 x :=
  basis_iff check_b0afc697cd86_13 x
example : tests check_b0afc697cd86_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市机关、团体、企业、事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236de6f52370
原文节选
第二十条（节选）　被处罚人对公安机关作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_b0afc697cd86_20 : Rule := ⟨.may, some "被处罚人对公安机关作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_b0afc697cd86_20 (x : Request) :
    basis check_b0afc697cd86_20 x = .allowed ↔ established check_b0afc697cd86_20 x :=
  basis_iff check_b0afc697cd86_20 x
example : tests check_b0afc697cd86_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第二十三条（节选）　机动车所有人或者使用人有权自主选择检验机构和维修单位。
主体权利行使
-/
def check_3e1c0df76e8c_23 : Rule := ⟨.right, none, some "机动车所有人或者使用人", "自主选择检验机构和维修单位"⟩
theorem rule_3e1c0df76e8c_23 (x : Request) :
    basis check_3e1c0df76e8c_23 x = .entitled ↔ established check_3e1c0df76e8c_23 x :=
  basis_iff check_3e1c0df76e8c_23 x
example : tests check_3e1c0df76e8c_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十条（节选）　当事人对人民政府的处理决定不服的，可以向人民法院起诉。
条件许可行为
-/
def check_5119c85ef7da_10 : Rule := ⟨.may, some "当事人对人民政府的处理决定不服的", none, "向人民法院起诉"⟩
theorem rule_5119c85ef7da_10 (x : Request) :
    basis check_5119c85ef7da_10 x = .allowed ↔ established check_5119c85ef7da_10 x :=
  basis_iff check_5119c85ef7da_10 x
example : tests check_5119c85ef7da_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_5119c85ef7da_40 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_5119c85ef7da_40 (x : Request) :
    basis check_5119c85ef7da_40 x = .allowed ↔ established check_5119c85ef7da_40 x :=
  basis_iff check_5119c85ef7da_40 x
example : tests check_5119c85ef7da_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第二十四条（节选）　当事人对公安机关所作的处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_8cc97f50a3f3_24 : Rule := ⟨.may, some "当事人对公安机关所作的处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_8cc97f50a3f3_24 (x : Request) :
    basis check_8cc97f50a3f3_24 x = .allowed ↔ established check_8cc97f50a3f3_24 x :=
  basis_iff check_8cc97f50a3f3_24 x
example : tests check_8cc97f50a3f3_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第二十三条（节选）　人民法院不在其所在地审判的，可以将通知辩护公函和起诉书副本或者判决书副本送交审判地的法律援助机构。
条件许可行为
-/
def check_f08b8d734dc0_23 : Rule := ⟨.may, some "人民法院不在其所在地审判的", none, "将通知辩护公函和起诉书副本或者判决书副本送交审判地的法律援助机构"⟩
theorem rule_f08b8d734dc0_23 (x : Request) :
    basis check_f08b8d734dc0_23 x = .allowed ↔ established check_f08b8d734dc0_23 x :=
  basis_iff check_f08b8d734dc0_23 x
example : tests check_f08b8d734dc0_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第二十六条（节选）　任何单位和个人有权对填占、污染等侵害湖泊的行为进行举报、投诉。
主体权利行使
-/
def check_5f86a9b1f830_26 : Rule := ⟨.right, none, some "任何单位和个人", "对填占、污染等侵害湖泊的行为进行举报、投诉"⟩
theorem rule_5f86a9b1f830_26 (x : Request) :
    basis check_5f86a9b1f830_26 x = .entitled ↔ established check_5f86a9b1f830_26 x :=
  basis_iff check_5f86a9b1f830_26 x
example : tests check_5f86a9b1f830_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第五十四条（节选）　当事人对具体行政行为不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_6d4f35d209c5_54 : Rule := ⟨.may, some "当事人对具体行政行为不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_6d4f35d209c5_54 (x : Request) :
    basis check_6d4f35d209c5_54 x = .allowed ↔ established check_6d4f35d209c5_54 x :=
  basis_iff check_6d4f35d209c5_54 x
example : tests check_6d4f35d209c5_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第十四条（节选）　建设单位未通知专业经营单位参加竣工验收的，专业经营单位有权拒绝接收专业经营设施设备。
条件权利行使
-/
def check_e20e554c4e88_14 : Rule := ⟨.right, some "建设单位未通知专业经营单位参加竣工验收的", some "专业经营单位", "拒绝接收专业经营设施设备"⟩
theorem rule_e20e554c4e88_14 (x : Request) :
    basis check_e20e554c4e88_14 x = .entitled ↔ established check_e20e554c4e88_14 x :=
  basis_iff check_e20e554c4e88_14 x
example : tests check_e20e554c4e88_14 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第二十一条（节选）　业主可以书面委托物业使用人行使业主权利、履行业主义务。
主体许可行为
-/
def check_e20e554c4e88_21 : Rule := ⟨.may, none, some "业主", "书面委托物业使用人行使业主权利、履行业主义务"⟩
theorem rule_e20e554c4e88_21 (x : Request) :
    basis check_e20e554c4e88_21 x = .allowed ↔ established check_e20e554c4e88_21 x :=
  basis_iff check_e20e554c4e88_21 x
example : tests check_e20e554c4e88_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第二十二条（节选）　侵害业主合法权益的，受侵害的业主可以请求人民法院予以撤销。
条件许可行为
-/
def check_e20e554c4e88_22 : Rule := ⟨.may, some "侵害业主合法权益的", some "受侵害的业主", "请求人民法院予以撤销"⟩
theorem rule_e20e554c4e88_22 (x : Request) :
    basis check_e20e554c4e88_22 x = .allowed ↔ established check_e20e554c4e88_22 x :=
  basis_iff check_e20e554c4e88_22 x
example : tests check_e20e554c4e88_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市禁止生产销售使用含磷洗涤用品规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6155784201615685f4410217
原文节选
第十一条（节选）　任何单位和个人有权对违反本规定生产、销售和使用含磷洗涤用品的行为进行举报和投诉。
主体权利行使
-/
def check_4ed78de65167_11 : Rule := ⟨.right, none, some "任何单位和个人", "对违反本规定生产、销售和使用含磷洗涤用品的行为进行举报和投诉"⟩
theorem rule_4ed78de65167_11 (x : Request) :
    basis check_4ed78de65167_11 x = .entitled ↔ established check_4ed78de65167_11 x :=
  basis_iff check_4ed78de65167_11 x
example : tests check_4ed78de65167_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第三十四条（节选）　吸毒人员户籍所在地或者现居住地街道办事处、乡（镇）人民政府可以对无能力支付戒毒医疗费用的家庭困难吸毒人员提供戒毒治疗救助。
主体许可行为
-/
def check_88dc54c14d2b_34 : Rule := ⟨.may, none, some "吸毒人员户籍所在地或者现居住地街道办事处、乡（镇）人民政府", "对无能力支付戒毒医疗费用的家庭困难吸毒人员提供戒毒治疗救助"⟩
theorem rule_88dc54c14d2b_34 (x : Request) :
    basis check_88dc54c14d2b_34 x = .allowed ↔ established check_88dc54c14d2b_34 x :=
  basis_iff check_88dc54c14d2b_34 x
example : tests check_88dc54c14d2b_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第三十六条（节选）　吸毒人员自愿接受医疗约束性戒毒治疗的，可以向吸毒人员户籍所在地、现居住地公安机关或者街道办事处、乡（镇）人民政府提出申请。
条件许可行为
-/
def check_88dc54c14d2b_36 : Rule := ⟨.may, some "吸毒人员自愿接受医疗约束性戒毒治疗的", none, "向吸毒人员户籍所在地、现居住地公安机关或者街道办事处、乡（镇）人民政府提出申请"⟩
theorem rule_88dc54c14d2b_36 (x : Request) :
    basis check_88dc54c14d2b_36 x = .allowed ↔ established check_88dc54c14d2b_36 x :=
  basis_iff check_88dc54c14d2b_36 x
example : tests check_88dc54c14d2b_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四十二条（节选）　项目承担单位具备实施条件且在一年内无正当理由未实施的，项目管理部门可以无偿实施或者许可他人实施。
条件许可行为
-/
def check_7255433f243b_42 : Rule := ⟨.may, some "项目承担单位具备实施条件且在一年内无正当理由未实施的", some "项目管理部门", "无偿实施或者许可他人实施"⟩
theorem rule_7255433f243b_42 (x : Request) :
    basis check_7255433f243b_42 x = .allowed ↔ established check_7255433f243b_42 x :=
  basis_iff check_7255433f243b_42 x
example : tests check_7255433f243b_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第四十三条（节选）　当年不足抵扣的，可以在以后纳税年度结转抵扣。
条件许可行为
-/
def check_7255433f243b_43 : Rule := ⟨.may, some "当年不足抵扣的", none, "在以后纳税年度结转抵扣"⟩
theorem rule_7255433f243b_43 (x : Request) :
    basis check_7255433f243b_43 x = .allowed ↔ established check_7255433f243b_43 x :=
  basis_iff check_7255433f243b_43 x
example : tests check_7255433f243b_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第二十二条（节选）　心理咨询机构经依法注册登记后，可以按照执业规范开展心理咨询服务。
条件许可行为
-/
def check_61745e5b11f8_22 : Rule := ⟨.may, some "心理咨询机构经依法注册登记后", none, "按照执业规范开展心理咨询服务"⟩
theorem rule_61745e5b11f8_22 (x : Request) :
    basis check_61745e5b11f8_22 x = .allowed ↔ established check_61745e5b11f8_22 x :=
  basis_iff check_61745e5b11f8_22 x
example : tests check_61745e5b11f8_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第二十七条（节选）　被诊断为精神障碍者本人或者其监护人对诊断结论有异议的，可以向作出诊断的医疗机构申请诊断复核。
条件许可行为
-/
def check_61745e5b11f8_27 : Rule := ⟨.may, some "被诊断为精神障碍者本人或者其监护人对诊断结论有异议的", none, "向作出诊断的医疗机构申请诊断复核"⟩
theorem rule_61745e5b11f8_27 (x : Request) :
    basis check_61745e5b11f8_27 x = .allowed ↔ established check_61745e5b11f8_27 x :=
  basis_iff check_61745e5b11f8_27 x
example : tests check_61745e5b11f8_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第三条（节选）　没有近亲属的，可以指定其他具有完全民事行为能力的自然人或者有关组织担任。
条件许可行为
-/
def check_40e4c52f193b_3 : Rule := ⟨.may, some "没有近亲属的", none, "指定其他具有完全民事行为能力的自然人或者有关组织担任"⟩
theorem rule_40e4c52f193b_3 (x : Request) :
    basis check_40e4c52f193b_3 x = .allowed ↔ established check_40e4c52f193b_3 x :=
  basis_iff check_40e4c52f193b_3 x
example : tests check_40e4c52f193b_3 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第十四条（节选）　有条件的单位可以按照国家及省有关规定建立遗体利用组织库。
主体许可行为
-/
def check_40e4c52f193b_14 : Rule := ⟨.may, none, some "有条件的单位", "按照国家及省有关规定建立遗体利用组织库"⟩
theorem rule_40e4c52f193b_14 (x : Request) :
    basis check_40e4c52f193b_14 x = .allowed ↔ established check_40e4c52f193b_14 x :=
  basis_iff check_40e4c52f193b_14 x
example : tests check_40e4c52f193b_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第三十二条（节选）　代表性传承人和保护单位有权依法优先利用与非物质文化遗产代表性项目密切相关的天然原材料。
主体权利行使
-/
def check_4d444733aee1_32 : Rule := ⟨.right, none, some "代表性传承人和保护单位", "依法优先利用与非物质文化遗产代表性项目密切相关的天然原材料"⟩
theorem rule_4d444733aee1_32 (x : Request) :
    basis check_4d444733aee1_32 x = .entitled ↔ established check_4d444733aee1_32 x :=
  basis_iff check_4d444733aee1_32 x
example : tests check_4d444733aee1_32 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第三十三条（节选）　符合文化产业发展优惠政策的，可以使用文化产业发展专项资金予以扶持。
条件许可行为
-/
def check_4d444733aee1_33 : Rule := ⟨.may, some "符合文化产业发展优惠政策的", none, "使用文化产业发展专项资金予以扶持"⟩
theorem rule_4d444733aee1_33 (x : Request) :
    basis check_4d444733aee1_33 x = .allowed ↔ established check_4d444733aee1_33 x :=
  basis_iff check_4d444733aee1_33 x
example : tests check_4d444733aee1_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第四十条（节选）　市人大常委会可以要求市人民政府安排市审计机关对上一年度市级预算执行的重大问题、预算安排的重点资金、重大项目、部门预算执行情况、预算绩效和政策落实情况以及政府债务、国有资产管理等开展专项审计。
主体许可行为
-/
def check_335eeeeaddca_40 : Rule := ⟨.may, none, some "市人大常委会", "要求市人民政府安排市审计机关对上一年度市级预算执行的重大问题、预算安排的重点资金、重大项目、部门预算执行情况、预算绩效和政策落实情况以及政府债务、国有资产管理等开展专项审计"⟩
theorem rule_335eeeeaddca_40 (x : Request) :
    basis check_335eeeeaddca_40 x = .allowed ↔ established check_335eeeeaddca_40 x :=
  basis_iff check_335eeeeaddca_40 x
example : tests check_335eeeeaddca_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十二条（节选）　台湾同胞投资能源、交通、城市公用事业等基础设施项目或者农业基础设施建设项目的，可以依法取得该项目的特许经营权或者与该项目相应的配套性、补偿性的项目经营权。
条件许可行为
-/
def check_22888001b60e_12 : Rule := ⟨.may, some "台湾同胞投资能源、交通、城市公用事业等基础设施项目或者农业基础设施建设项目的", none, "依法取得该项目的特许经营权或者与该项目相应的配套性、补偿性的项目经营权"⟩
theorem rule_22888001b60e_12 (x : Request) :
    basis check_22888001b60e_12 x = .allowed ↔ established check_22888001b60e_12 x :=
  basis_iff check_22888001b60e_12 x
example : tests check_22888001b60e_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十五条（节选）　台湾同胞在本市投资的，可以享受国家促进中部地区发展的有关优惠待遇；
条件许可行为
-/
def check_22888001b60e_15 : Rule := ⟨.may, some "台湾同胞在本市投资的", none, "享受国家促进中部地区发展的有关优惠待遇"⟩
theorem rule_22888001b60e_15 (x : Request) :
    basis check_22888001b60e_15 x = .allowed ↔ established check_22888001b60e_15 x :=
  basis_iff check_22888001b60e_15 x
example : tests check_22888001b60e_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第三十七条（节选）　台湾同胞投资者和台湾同胞投资企业的合法权益因本市国家机关及其工作人员违法行使职权受到损害的，可以依法申请国家赔偿。
条件许可行为
-/
def check_22888001b60e_37 : Rule := ⟨.may, some "台湾同胞投资者和台湾同胞投资企业的合法权益因本市国家机关及其工作人员违法行使职权受到损害的", none, "依法申请国家赔偿"⟩
theorem rule_22888001b60e_37 (x : Request) :
    basis check_22888001b60e_37 x = .allowed ↔ established check_22888001b60e_37 x :=
  basis_iff check_22888001b60e_37 x
example : tests check_22888001b60e_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
