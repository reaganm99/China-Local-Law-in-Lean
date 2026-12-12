import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第十五条（节选）　对办理结果有异议或者逾期未收到回复的，有权要求作出说明；
条件权利行使
-/
def check_7cec47f9997d_15 : Rule := ⟨.right, some "对办理结果有异议或者逾期未收到回复的", none, "要求作出说明"⟩
theorem rule_7cec47f9997d_15 (x : Request) :
    basis check_7cec47f9997d_15 x = .entitled ↔ established check_7cec47f9997d_15 x :=
  basis_iff check_7cec47f9997d_15 x
example : tests check_7cec47f9997d_15 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第五十八条（节选）　有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_7c2358d84109_58 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_7c2358d84109_58 (x : Request) :
    basis check_7c2358d84109_58 x = .allowed ↔ established check_7c2358d84109_58 x :=
  basis_iff check_7c2358d84109_58 x
example : tests check_7c2358d84109_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第二十九条（节选）　生态环境部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测；
主体许可行为
-/
def check_0246cfbb068a_29 : Rule := ⟨.may, none, some "生态环境部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_0246cfbb068a_29 (x : Request) :
    basis check_0246cfbb068a_29 x = .allowed ↔ established check_0246cfbb068a_29 x :=
  basis_iff check_0246cfbb068a_29 x
example : tests check_0246cfbb068a_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第十一条（节选）　公民、法人和其他组织可以向县（区）人民政府文物行政部门申请认定不可移动文物。
主体许可行为
-/
def check_02008b6a3c1d_11 : Rule := ⟨.may, none, some "公民、法人和其他组织", "向县（区）人民政府文物行政部门申请认定不可移动文物"⟩
theorem rule_02008b6a3c1d_11 (x : Request) :
    basis check_02008b6a3c1d_11 x = .allowed ↔ established check_02008b6a3c1d_11 x :=
  basis_iff check_02008b6a3c1d_11 x
example : tests check_02008b6a3c1d_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第五十三条（节选）　物业服务人违反物业服务合同约定或者损害业主权益的，业主可以依法申请仲裁或者提起诉讼。
条件许可行为
-/
def check_72c390d7a7aa_53 : Rule := ⟨.may, some "物业服务人违反物业服务合同约定或者损害业主权益的", some "业主", "依法申请仲裁或者提起诉讼"⟩
theorem rule_72c390d7a7aa_53 (x : Request) :
    basis check_72c390d7a7aa_53 x = .allowed ↔ established check_72c390d7a7aa_53 x :=
  basis_iff check_72c390d7a7aa_53 x
example : tests check_72c390d7a7aa_53 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十八条（节选）　业主违反约定逾期不支付物业费的，物业服务人可以催告其在合理期限内支付；
条件许可行为
-/
def check_72c390d7a7aa_68 : Rule := ⟨.may, some "业主违反约定逾期不支付物业费的", some "物业服务人", "催告其在合理期限内支付"⟩
theorem rule_72c390d7a7aa_68 (x : Request) :
    basis check_72c390d7a7aa_68 x = .allowed ↔ established check_72c390d7a7aa_68 x :=
  basis_iff check_72c390d7a7aa_68 x
example : tests check_72c390d7a7aa_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第十四条（节选）　组织物业服务人安排督导员的，可以采用购买服务的方式。
条件许可行为
-/
def check_39147acbc030_14 : Rule := ⟨.may, some "组织物业服务人安排督导员的", none, "采用购买服务的方式"⟩
theorem rule_39147acbc030_14 (x : Request) :
    basis check_39147acbc030_14 x = .allowed ↔ established check_39147acbc030_14 x :=
  basis_iff check_39147acbc030_14 x
example : tests check_39147acbc030_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日照市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024103df7691a
原文节选
第三十八条（节选）　任何单位和个人有权对违反生活垃圾分类管理法律、法规的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_39147acbc030_38 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理法律、法规的行为进行劝阻、投诉和举报"⟩
theorem rule_39147acbc030_38 (x : Request) :
    basis check_39147acbc030_38 x = .entitled ↔ established check_39147acbc030_38 x :=
  basis_iff check_39147acbc030_38 x
example : tests check_39147acbc030_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
