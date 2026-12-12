import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第二十四条（节选）　专利管理部门处理专利侵权纠纷、查处假冒专利行为时，可以依法登记保存与案件有关的可能灭失或者可能被销毁、被转移的合同、图纸、发票、帐簿、标记等资料以及有关物品和设施。
条件许可行为
-/
def check_c70014a067ec_24 : Rule := ⟨.may, some "专利管理部门处理专利侵权纠纷、查处假冒专利行为时", none, "依法登记保存与案件有关的可能灭失或者可能被销毁、被转移的合同、图纸、发票、帐簿、标记等资料以及有关物品和设施"⟩
theorem rule_c70014a067ec_24 (x : Request) :
    basis check_c70014a067ec_24 x = .allowed ↔ established check_c70014a067ec_24 x :=
  basis_iff check_c70014a067ec_24 x
example : tests check_c70014a067ec_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第三十七条（节选）　当事人认为人民防空主管部门等行政机关的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_be37a6e5850b_37 : Rule := ⟨.may, some "当事人认为人民防空主管部门等行政机关的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_be37a6e5850b_37 (x : Request) :
    basis check_be37a6e5850b_37 x = .allowed ↔ established check_be37a6e5850b_37 x :=
  basis_iff check_be37a6e5850b_37 x
example : tests check_be37a6e5850b_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四十二条（节选）　法定代表人因故不能参加协商的，可以书面委托其他协商代表担任。
条件许可行为
-/
def check_450c1c9ee4cc_42 : Rule := ⟨.may, some "法定代表人因故不能参加协商的", none, "书面委托其他协商代表担任"⟩
theorem rule_450c1c9ee4cc_42 (x : Request) :
    basis check_450c1c9ee4cc_42 x = .allowed ↔ established check_450c1c9ee4cc_42 x :=
  basis_iff check_450c1c9ee4cc_42 x
example : tests check_450c1c9ee4cc_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第四十四条（节选）　各级总工会和企业代表组织可以从熟悉经济、法律、工会、劳动工资、财务等专业人员中聘任工资集体协商指导员。
主体许可行为
-/
def check_450c1c9ee4cc_44 : Rule := ⟨.may, none, some "各级总工会和企业代表组织", "从熟悉经济、法律、工会、劳动工资、财务等专业人员中聘任工资集体协商指导员"⟩
theorem rule_450c1c9ee4cc_44 (x : Request) :
    basis check_450c1c9ee4cc_44 x = .allowed ↔ established check_450c1c9ee4cc_44 x :=
  basis_iff check_450c1c9ee4cc_44 x
example : tests check_450c1c9ee4cc_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第五十四条（节选）　对仲裁裁决不服的，可以依法向人民法院提起诉讼。
条件许可行为
-/
def check_450c1c9ee4cc_54 : Rule := ⟨.may, some "对仲裁裁决不服的", none, "依法向人民法院提起诉讼"⟩
theorem rule_450c1c9ee4cc_54 (x : Request) :
    basis check_450c1c9ee4cc_54 x = .allowed ↔ established check_450c1c9ee4cc_54 x :=
  basis_iff check_450c1c9ee4cc_54 x
example : tests check_450c1c9ee4cc_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第十四条（节选）　经营者取得线路经营权证书后未按照交通管理行政合同规定投入正常营运的，交通行政主管部门可以收回线路经营权证书。
条件许可行为
-/
def check_84ff438e164a_14 : Rule := ⟨.may, some "经营者取得线路经营权证书后未按照交通管理行政合同规定投入正常营运的", some "交通行政主管部门", "收回线路经营权证书"⟩
theorem rule_84ff438e164a_14 (x : Request) :
    basis check_84ff438e164a_14 x = .allowed ↔ established check_84ff438e164a_14 x :=
  basis_iff check_84ff438e164a_14 x
example : tests check_84ff438e164a_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第四十三条（节选）　当事人认为行政主管部门或者市交通运输管理机构的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_84ff438e164a_43 : Rule := ⟨.may, some "当事人认为行政主管部门或者市交通运输管理机构的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_84ff438e164a_43 (x : Request) :
    basis check_84ff438e164a_43 x = .allowed ↔ established check_84ff438e164a_43 x :=
  basis_iff check_84ff438e164a_43 x
example : tests check_84ff438e164a_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第二十条（节选）　当事人认为行政机关的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_214e34e24580_20 : Rule := ⟨.may, some "当事人认为行政机关的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_214e34e24580_20 (x : Request) :
    basis check_214e34e24580_20 x = .allowed ↔ established check_214e34e24580_20 x :=
  basis_iff check_214e34e24580_20 x
example : tests check_214e34e24580_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第二十九条（节选）　城乡建设档案管理机构可以通过社会征集、接受捐赠等方式丰富库藏档案。
主体许可行为
-/
def check_acc2d22a4989_29 : Rule := ⟨.may, none, some "城乡建设档案管理机构", "通过社会征集、接受捐赠等方式丰富库藏档案"⟩
theorem rule_acc2d22a4989_29 (x : Request) :
    basis check_acc2d22a4989_29 x = .allowed ↔ established check_acc2d22a4989_29 x :=
  basis_iff check_acc2d22a4989_29 x
example : tests check_acc2d22a4989_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第三十六条（节选）　当事人认为行政机关的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_367c357a3d58_36 : Rule := ⟨.may, some "当事人认为行政机关的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_367c357a3d58_36 (x : Request) :
    basis check_367c357a3d58_36 x = .allowed ↔ established check_367c357a3d58_36 x :=
  basis_iff check_367c357a3d58_36 x
example : tests check_367c357a3d58_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第二十九条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者向人民法院起诉；
条件许可行为
-/
def check_ec16154cc421_29 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_ec16154cc421_29 (x : Request) :
    basis check_ec16154cc421_29 x = .allowed ↔ established check_ec16154cc421_29 x :=
  basis_iff check_ec16154cc421_29 x
example : tests check_ec16154cc421_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3b81f22c2
原文节选
第二十九条（节选）　评标委员会可以设立负责人。
主体许可行为
-/
def check_c4f65ec0abb4_29 : Rule := ⟨.may, none, some "评标委员会", "设立负责人"⟩
theorem rule_c4f65ec0abb4_29 (x : Request) :
    basis check_c4f65ec0abb4_29 x = .allowed ↔ established check_c4f65ec0abb4_29 x :=
  basis_iff check_c4f65ec0abb4_29 x
example : tests check_c4f65ec0abb4_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第二十条（节选）　当事人认为行政机关的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a452a06586d9_20 : Rule := ⟨.may, some "当事人认为行政机关的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a452a06586d9_20 (x : Request) :
    basis check_a452a06586d9_20 x = .allowed ↔ established check_a452a06586d9_20 x :=
  basis_iff check_a452a06586d9_20 x
example : tests check_a452a06586d9_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第五十条（节选）　当事人认为行政机关的具体行政行为侵犯其合法权益的，可以依法提起行政复议或者行政诉讼。
条件许可行为
-/
def check_9dc7230bb69a_50 : Rule := ⟨.may, some "当事人认为行政机关的具体行政行为侵犯其合法权益的", none, "依法提起行政复议或者行政诉讼"⟩
theorem rule_9dc7230bb69a_50 (x : Request) :
    basis check_9dc7230bb69a_50 x = .allowed ↔ established check_9dc7230bb69a_50 x :=
  basis_iff check_9dc7230bb69a_50 x
example : tests check_9dc7230bb69a_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市林木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08173bd004b
原文节选
第三十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_bba5986f57b5_30 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_bba5986f57b5_30 (x : Request) :
    basis check_bba5986f57b5_30 x = .allowed ↔ established check_bba5986f57b5_30 x :=
  basis_iff check_bba5986f57b5_30 x
example : tests check_bba5986f57b5_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163c8d32d5f6c45
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_9dcdcd6e169b_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_9dcdcd6e169b_36 (x : Request) :
    basis check_9dcdcd6e169b_36 x = .allowed ↔ established check_9dcdcd6e169b_36 x :=
  basis_iff check_9dcdcd6e169b_36 x
example : tests check_9dcdcd6e169b_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第二十一条（节选）　当事人认为油区管理部门及其他行政管理部门的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者向人民法院提起诉讼。
条件许可行为
-/
def check_cf3ea7570375_21 : Rule := ⟨.may, some "当事人认为油区管理部门及其他行政管理部门的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者向人民法院提起诉讼"⟩
theorem rule_cf3ea7570375_21 (x : Request) :
    basis check_cf3ea7570375_21 x = .allowed ↔ established check_cf3ea7570375_21 x :=
  basis_iff check_cf3ea7570375_21 x
example : tests check_cf3ea7570375_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第五十三条（节选）　任何单位和个人有权对公安机关消防机构及其工作人员的违法、违纪行为进行检举、控告。
主体权利行使
-/
def check_7e20130375a1_53 : Rule := ⟨.right, none, some "任何单位和个人", "对公安机关消防机构及其工作人员的违法、违纪行为进行检举、控告"⟩
theorem rule_7e20130375a1_53 (x : Request) :
    basis check_7e20130375a1_53 x = .entitled ↔ established check_7e20130375a1_53 x :=
  basis_iff check_7e20130375a1_53 x
example : tests check_7e20130375a1_53 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市烟草专卖管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758d13d41459f9
原文节选
第二十三条（节选）　当事人认为行政机关的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_15b5ac0d291c_23 : Rule := ⟨.may, some "当事人认为行政机关的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_15b5ac0d291c_23 (x : Request) :
    basis check_15b5ac0d291c_23 x = .allowed ↔ established check_15b5ac0d291c_23 x :=
  basis_iff check_15b5ac0d291c_23 x
example : tests check_15b5ac0d291c_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第二十九条（节选）　当事人认为行政机关的具体行政行为侵犯其合法权益的，可以依法申请行政复议或者向人民法院起诉。
条件许可行为
-/
def check_6c90f1998add_29 : Rule := ⟨.may, some "当事人认为行政机关的具体行政行为侵犯其合法权益的", none, "依法申请行政复议或者向人民法院起诉"⟩
theorem rule_6c90f1998add_29 (x : Request) :
    basis check_6c90f1998add_29 x = .allowed ↔ established check_6c90f1998add_29 x :=
  basis_iff check_6c90f1998add_29 x
example : tests check_6c90f1998add_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第三十条（节选）　任何单位和个人有权对违反本办法的行为进行监督、检举和控告。
主体权利行使
-/
def check_6c90f1998add_30 : Rule := ⟨.right, none, some "任何单位和个人", "对违反本办法的行为进行监督、检举和控告"⟩
theorem rule_6c90f1998add_30 (x : Request) :
    basis check_6c90f1998add_30 x = .entitled ↔ established check_6c90f1998add_30 x :=
  basis_iff check_6c90f1998add_30 x
example : tests check_6c90f1998add_30 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第二十七条（节选）　因自然灾害、事故或者故障等紧急情况导致住宅电梯不能正常使用、需要立即修理的，使用管理单位可以向业主委员会、居民委员会提出列支住宅专项维修资金。
条件许可行为
-/
def check_67190466cbb5_27 : Rule := ⟨.may, some "因自然灾害、事故或者故障等紧急情况导致住宅电梯不能正常使用、需要立即修理的", some "使用管理单位", "向业主委员会、居民委员会提出列支住宅专项维修资金"⟩
theorem rule_67190466cbb5_27 (x : Request) :
    basis check_67190466cbb5_27 x = .allowed ↔ established check_67190466cbb5_27 x :=
  basis_iff check_67190466cbb5_27 x
example : tests check_67190466cbb5_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十六条（节选）　当事人可以通过线上、线下等方式向有关单位提出矛盾纠纷化解申请。
主体许可行为
-/
def check_20d9fd2edc59_26 : Rule := ⟨.may, none, some "当事人", "通过线上、线下等方式向有关单位提出矛盾纠纷化解申请"⟩
theorem rule_20d9fd2edc59_26 (x : Request) :
    basis check_20d9fd2edc59_26 x = .allowed ↔ established check_20d9fd2edc59_26 x :=
  basis_iff check_20d9fd2edc59_26 x
example : tests check_20d9fd2edc59_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第十六条（节选）　有条件的，可以配备急救辅助人员参与院前医疗急救服务工作。
条件许可行为
-/
def check_a3808cc90842_16 : Rule := ⟨.may, some "有条件的", none, "配备急救辅助人员参与院前医疗急救服务工作"⟩
theorem rule_a3808cc90842_16 (x : Request) :
    basis check_a3808cc90842_16 x = .allowed ↔ established check_a3808cc90842_16 x :=
  basis_iff check_a3808cc90842_16 x
example : tests check_a3808cc90842_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
