import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_d3559e3e08d8_16 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_d3559e3e08d8_16 (x : Request) :
    basis check_d3559e3e08d8_16 x = .allowed ↔ established check_d3559e3e08d8_16 x :=
  basis_iff check_d3559e3e08d8_16 x
example : tests check_d3559e3e08d8_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三十条（节选）　常务委员会有关工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_008ac7551bd8_30 : Rule := ⟨.may, none, some "常务委员会有关工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_008ac7551bd8_30 (x : Request) :
    basis check_008ac7551bd8_30 x = .allowed ↔ established check_008ac7551bd8_30 x :=
  basis_iff check_008ac7551bd8_30 x
example : tests check_008ac7551bd8_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第十五条（节选）　对国家机关及其工作人员违法行使职权侵犯其合法权益造成损害的，可以依法申请赔偿。
条件许可行为
-/
def check_00995239f6f3_15 : Rule := ⟨.may, some "对国家机关及其工作人员违法行使职权侵犯其合法权益造成损害的", none, "依法申请赔偿"⟩
theorem rule_00995239f6f3_15 (x : Request) :
    basis check_00995239f6f3_15 x = .allowed ↔ established check_00995239f6f3_15 x :=
  basis_iff check_00995239f6f3_15 x
example : tests check_00995239f6f3_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十五条（节选）　凡违反前两款规定收费的，非公有制经济组织有权拒绝缴纳。
条件权利行使
-/
def check_00995239f6f3_35 : Rule := ⟨.right, some "凡违反前两款规定收费的", some "非公有制经济组织", "拒绝缴纳"⟩
theorem rule_00995239f6f3_35 (x : Request) :
    basis check_00995239f6f3_35 x = .entitled ↔ established check_00995239f6f3_35 x :=
  basis_iff check_00995239f6f3_35 x
example : tests check_00995239f6f3_35 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十八条（节选）　逾期未完成的，自然资源主管部门可以处未完成植树任务所需费用二倍以下的罚款。
条件许可行为
-/
def check_dee6175aa738_18 : Rule := ⟨.may, some "逾期未完成的", some "自然资源主管部门", "处未完成植树任务所需费用二倍以下的罚款"⟩
theorem rule_dee6175aa738_18 (x : Request) :
    basis check_dee6175aa738_18 x = .allowed ↔ established check_dee6175aa738_18 x :=
  basis_iff check_dee6175aa738_18 x
example : tests check_dee6175aa738_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
原文节选
第十九条（节选）　单位或者个人对行政处罚决定不服的，可以依法申请复议或者提起诉讼；
条件许可行为
-/
def check_dee6175aa738_19 : Rule := ⟨.may, some "单位或者个人对行政处罚决定不服的", none, "依法申请复议或者提起诉讼"⟩
theorem rule_dee6175aa738_19 (x : Request) :
    basis check_dee6175aa738_19 x = .allowed ↔ established check_dee6175aa738_19 x :=
  basis_iff check_dee6175aa738_19 x
example : tests check_dee6175aa738_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第二十八条（节选）　学校可以根据维持设施运营的需要向使用体育设施的公众收取必要的费用。
主体许可行为
-/
def check_4e84499d2e10_28 : Rule := ⟨.may, none, some "学校", "根据维持设施运营的需要向使用体育设施的公众收取必要的费用"⟩
theorem rule_4e84499d2e10_28 (x : Request) :
    basis check_4e84499d2e10_28 x = .allowed ↔ established check_4e84499d2e10_28 x :=
  basis_iff check_4e84499d2e10_28 x
example : tests check_4e84499d2e10_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
原文节选
第三十七条（节选）　企业、社会团体或者个人赞助全民健身活动中的比赛、表演的，可以享有冠名权。
条件许可行为
-/
def check_4e84499d2e10_37 : Rule := ⟨.may, some "企业、社会团体或者个人赞助全民健身活动中的比赛、表演的", none, "享有冠名权"⟩
theorem rule_4e84499d2e10_37 (x : Request) :
    basis check_4e84499d2e10_37 x = .allowed ↔ established check_4e84499d2e10_37 x :=
  basis_iff check_4e84499d2e10_37 x
example : tests check_4e84499d2e10_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第二十五条（节选）　市、县（市）区人民政府可以从保护资金中对历史建筑的维护和修缮给予补助。
主体许可行为
-/
def check_c0619fd4103b_25 : Rule := ⟨.may, none, some "市、县（市）区人民政府", "从保护资金中对历史建筑的维护和修缮给予补助"⟩
theorem rule_c0619fd4103b_25 (x : Request) :
    basis check_c0619fd4103b_25 x = .allowed ↔ established check_c0619fd4103b_25 x :=
  basis_iff check_c0619fd4103b_25 x
example : tests check_c0619fd4103b_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第四十条（节选）　当事人对行政执法部门做出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_0375b653bad7_40 : Rule := ⟨.may, some "当事人对行政执法部门做出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_0375b653bad7_40 (x : Request) :
    basis check_0375b653bad7_40 x = .allowed ↔ established check_0375b653bad7_40 x :=
  basis_iff check_0375b653bad7_40 x
example : tests check_0375b653bad7_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第三十二条（节选）　房屋租赁当事人对房产管理部门和其他管理部门的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_a5bef903a226_32 : Rule := ⟨.may, some "房屋租赁当事人对房产管理部门和其他管理部门的具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a5bef903a226_32 (x : Request) :
    basis check_a5bef903a226_32 x = .allowed ↔ established check_a5bef903a226_32 x :=
  basis_iff check_a5bef903a226_32 x
example : tests check_a5bef903a226_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
原文节选
第十五条（节选）　生态环境主管部门可以对机动车销售企业待销售的机动车进行排气污染检验。
主体许可行为
-/
def check_ea280a278b33_15 : Rule := ⟨.may, none, some "生态环境主管部门", "对机动车销售企业待销售的机动车进行排气污染检验"⟩
theorem rule_ea280a278b33_15 (x : Request) :
    basis check_ea280a278b33_15 x = .allowed ↔ established check_ea280a278b33_15 x :=
  basis_iff check_ea280a278b33_15 x
example : tests check_ea280a278b33_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第四十三条（节选）　物业服务企业可以根据业主的委托提供特约服务项目。
主体许可行为
-/
def check_c722dd296872_43 : Rule := ⟨.may, none, some "物业服务企业", "根据业主的委托提供特约服务项目"⟩
theorem rule_c722dd296872_43 (x : Request) :
    basis check_c722dd296872_43 x = .allowed ↔ established check_c722dd296872_43 x :=
  basis_iff check_c722dd296872_43 x
example : tests check_c722dd296872_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
原文节选
第十五条（节选）　街道办事处或者乡镇人民政府可以协助组织相关业主筹集落实资金。
主体许可行为
-/
def check_5d1210f9f77a_15 : Rule := ⟨.may, none, some "街道办事处或者乡镇人民政府", "协助组织相关业主筹集落实资金"⟩
theorem rule_5d1210f9f77a_15 (x : Request) :
    basis check_5d1210f9f77a_15 x = .allowed ↔ established check_5d1210f9f77a_15 x :=
  basis_iff check_5d1210f9f77a_15 x
example : tests check_5d1210f9f77a_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
原文节选
第二十五条（节选）　当事人对作出的行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_2057fc132fb9_25 : Rule := ⟨.may, some "当事人对作出的行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_2057fc132fb9_25 (x : Request) :
    basis check_2057fc132fb9_25 x = .allowed ↔ established check_2057fc132fb9_25 x :=
  basis_iff check_2057fc132fb9_25 x
example : tests check_2057fc132fb9_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
原文节选
第二十七条（节选）　青年志愿者协会承担民事责任后，可以向有故意或重大过失且有赔偿能力的青年志愿者追偿全部或者部分赔偿费用。
条件许可行为
-/
def check_c05034812ede_27 : Rule := ⟨.may, some "青年志愿者协会承担民事责任后", none, "向有故意或重大过失且有赔偿能力的青年志愿者追偿全部或者部分赔偿费用"⟩
theorem rule_c05034812ede_27 (x : Request) :
    basis check_c05034812ede_27 x = .allowed ↔ established check_c05034812ede_27 x :=
  basis_iff check_c05034812ede_27 x
example : tests check_c05034812ede_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
