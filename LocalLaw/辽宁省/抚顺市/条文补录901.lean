import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第七条（节选）　本行政区域的其他国家机关、政党、社会团体、企业事业单位和公民可以向常务委员会、市人民政府、专门委员会提出立法建议。
主体许可行为
-/
def check_b5313527971d_7 : Rule := ⟨.may, none, some "本行政区域的其他国家机关、政党、社会团体、企业事业单位和公民", "向常务委员会、市人民政府、专门委员会提出立法建议"⟩
theorem rule_b5313527971d_7 (x : Request) :
    basis check_b5313527971d_7 x = .allowed ↔ established check_b5313527971d_7 x :=
  basis_iff check_b5313527971d_7 x
example : tests check_b5313527971d_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第三十九条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对地方性法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_b5313527971d_39 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对地方性法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_b5313527971d_39 (x : Request) :
    basis check_b5313527971d_39 x = .allowed ↔ established check_b5313527971d_39 x :=
  basis_iff check_b5313527971d_39 x
example : tests check_b5313527971d_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第四十四条（节选）　市人民政府、市中级人民法院、市人民检察院、各专门委员会和县（区）人民代表大会常务委员会可以向常务委员会提出地方性法规解释的要求。
主体许可行为
-/
def check_b5313527971d_44 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、各专门委员会和县（区）人民代表大会常务委员会", "向常务委员会提出地方性法规解释的要求"⟩
theorem rule_b5313527971d_44 (x : Request) :
    basis check_b5313527971d_44 x = .allowed ↔ established check_b5313527971d_44 x :=
  basis_iff check_b5313527971d_44 x
example : tests check_b5313527971d_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第二十五条（节选）　劝阻、调解无效的，可以向乡镇人民政府、街道办事处或者12345政务服务便民热线投诉。
条件许可行为
-/
def check_eddb072bf372_25 : Rule := ⟨.may, some "劝阻、调解无效的", none, "向乡镇人民政府、街道办事处或者12345政务服务便民热线投诉"⟩
theorem rule_eddb072bf372_25 (x : Request) :
    basis check_eddb072bf372_25 x = .allowed ↔ established check_eddb072bf372_25 x :=
  basis_iff check_eddb072bf372_25 x
example : tests check_eddb072bf372_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第四十九条（节选）　任何单位和个人有权就涉及其利害关系的建设活动是否符合规划的要求向城乡规划主管部门查询。
主体权利行使
-/
def check_65f26fa73389_49 : Rule := ⟨.right, none, some "任何单位和个人", "就涉及其利害关系的建设活动是否符合规划的要求向城乡规划主管部门查询"⟩
theorem rule_65f26fa73389_49 (x : Request) :
    basis check_65f26fa73389_49 x = .entitled ↔ established check_65f26fa73389_49 x :=
  basis_iff check_65f26fa73389_49 x
example : tests check_65f26fa73389_49 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第三十四条（节选）　无正当理由拒不缴纳水费的，供水企业可以暂停供水。
条件许可行为
-/
def check_80292d0d0b18_34 : Rule := ⟨.may, some "无正当理由拒不缴纳水费的", some "供水企业", "暂停供水"⟩
theorem rule_80292d0d0b18_34 (x : Request) :
    basis check_80292d0d0b18_34 x = .allowed ↔ established check_80292d0d0b18_34 x :=
  basis_iff check_80292d0d0b18_34 x
example : tests check_80292d0d0b18_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第三十三条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_06e405dce61d_33 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_06e405dce61d_33 (x : Request) :
    basis check_06e405dce61d_33 x = .allowed ↔ established check_06e405dce61d_33 x :=
  basis_iff check_06e405dce61d_33 x
example : tests check_06e405dce61d_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f
原文节选
第三十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_f6ee7d367eff_30 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_f6ee7d367eff_30 (x : Request) :
    basis check_f6ee7d367eff_30 x = .allowed ↔ established check_f6ee7d367eff_30 x :=
  basis_iff check_f6ee7d367eff_30 x
example : tests check_f6ee7d367eff_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741
原文节选
第三十条（节选）　乘客对提供车辆、收费有争议时，可以到道路运输管理机构处理。
条件许可行为
-/
def check_b84f5c8a54a7_30 : Rule := ⟨.may, some "乘客对提供车辆、收费有争议时", none, "到道路运输管理机构处理"⟩
theorem rule_b84f5c8a54a7_30 (x : Request) :
    basis check_b84f5c8a54a7_30 x = .allowed ↔ established check_b84f5c8a54a7_30 x :=
  basis_iff check_b84f5c8a54a7_30 x
example : tests check_b84f5c8a54a7_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第十七条（节选）　注册志愿者需要他人提供志愿服务时，可以优先享受我市志愿服务范围内的相关服务。
条件许可行为
-/
def check_50f6d1ab0b4c_17 : Rule := ⟨.may, some "注册志愿者需要他人提供志愿服务时", none, "优先享受我市志愿服务范围内的相关服务"⟩
theorem rule_50f6d1ab0b4c_17 (x : Request) :
    basis check_50f6d1ab0b4c_17 x = .allowed ↔ established check_50f6d1ab0b4c_17 x :=
  basis_iff check_50f6d1ab0b4c_17 x
example : tests check_50f6d1ab0b4c_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第二十四条（节选）　志愿服务组织可以按照国家有关规定开展国内外志愿服务组织间的交流活动。
主体许可行为
-/
def check_50f6d1ab0b4c_24 : Rule := ⟨.may, none, some "志愿服务组织", "按照国家有关规定开展国内外志愿服务组织间的交流活动"⟩
theorem rule_50f6d1ab0b4c_24 (x : Request) :
    basis check_50f6d1ab0b4c_24 x = .allowed ↔ established check_50f6d1ab0b4c_24 x :=
  basis_iff check_50f6d1ab0b4c_24 x
example : tests check_50f6d1ab0b4c_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十七条（节选）　市、县（区）人民政府可以向社会组织购买适合市场化方式提供的未成年人公共服务事项。
主体许可行为
-/
def check_010531181eae_17 : Rule := ⟨.may, none, some "市、县（区）人民政府", "向社会组织购买适合市场化方式提供的未成年人公共服务事项"⟩
theorem rule_010531181eae_17 (x : Request) :
    basis check_010531181eae_17 x = .allowed ↔ established check_010531181eae_17 x :=
  basis_iff check_010531181eae_17 x
example : tests check_010531181eae_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第八条（节选）　森林防火指挥机构可以对本行政区域内的森林防火扑救队伍和物资进行统一调度。
主体许可行为
-/
def check_6de4a3562e15_8 : Rule := ⟨.may, none, some "森林防火指挥机构", "对本行政区域内的森林防火扑救队伍和物资进行统一调度"⟩
theorem rule_6de4a3562e15_8 (x : Request) :
    basis check_6de4a3562e15_8 x = .allowed ↔ established check_6de4a3562e15_8 x :=
  basis_iff check_6de4a3562e15_8 x
example : tests check_6de4a3562e15_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第三十七条（节选）　被处罚当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_7540a8dd8169_37 : Rule := ⟨.may, some "被处罚当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_7540a8dd8169_37 (x : Request) :
    basis check_7540a8dd8169_37 x = .allowed ↔ established check_7540a8dd8169_37 x :=
  basis_iff check_7540a8dd8169_37 x
example : tests check_7540a8dd8169_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第二十二条（节选）　对交纳诉讼费确有困难的，可以缓交、减交或者免交。
条件许可行为
-/
def check_1d737ae02982_22 : Rule := ⟨.may, some "对交纳诉讼费确有困难的", none, "缓交、减交或者免交"⟩
theorem rule_1d737ae02982_22 (x : Request) :
    basis check_1d737ae02982_22 x = .allowed ↔ established check_1d737ae02982_22 x :=
  basis_iff check_1d737ae02982_22 x
example : tests check_1d737ae02982_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第八条（节选）　非税收入管理机构不能直接收缴的，可以委托有关部门、单位收缴。
条件许可行为
-/
def check_4b58b5f2d0f0_8 : Rule := ⟨.may, some "非税收入管理机构不能直接收缴的", none, "委托有关部门、单位收缴"⟩
theorem rule_4b58b5f2d0f0_8 (x : Request) :
    basis check_4b58b5f2d0f0_8 x = .allowed ↔ established check_4b58b5f2d0f0_8 x :=
  basis_iff check_4b58b5f2d0f0_8 x
example : tests check_4b58b5f2d0f0_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
