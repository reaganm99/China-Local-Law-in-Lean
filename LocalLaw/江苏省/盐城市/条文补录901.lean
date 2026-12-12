import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第七条（节选）　举报内容经查证属实的，有关部门可以依法给予举报人表彰或者奖励。
条件许可行为
-/
def check_03b784ddc9c4_7 : Rule := ⟨.may, some "举报内容经查证属实的", some "有关部门", "依法给予举报人表彰或者奖励"⟩
theorem rule_03b784ddc9c4_7 (x : Request) :
    basis check_03b784ddc9c4_7 x = .allowed ↔ established check_03b784ddc9c4_7 x :=
  basis_iff check_03b784ddc9c4_7 x
example : tests check_03b784ddc9c4_7 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市农作物秸秆综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d84da52721
原文节选
第二十一条（节选）　公民、法人和其他组织有权向生态环境部门举报违法露天焚烧和随意弃置秸秆的行为。
主体权利行使
-/
def check_d2944538e56a_21 : Rule := ⟨.right, none, some "公民、法人和其他组织", "向生态环境部门举报违法露天焚烧和随意弃置秸秆的行为"⟩
theorem rule_d2944538e56a_21 (x : Request) :
    basis check_d2944538e56a_21 x = .entitled ↔ established check_d2944538e56a_21 x :=
  basis_iff check_d2944538e56a_21 x
example : tests check_d2944538e56a_21 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第二十三条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_3cc0e546483a_23 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_3cc0e546483a_23 (x : Request) :
    basis check_3cc0e546483a_23 x = .allowed ↔ established check_3cc0e546483a_23 x :=
  basis_iff check_3cc0e546483a_23 x
example : tests check_3cc0e546483a_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十八条（节选）　有关专门委员会、常务委员会工作机构可以组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_3cc0e546483a_68 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会工作机构", "组织或者委托第三方对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_3cc0e546483a_68 (x : Request) :
    basis check_3cc0e546483a_68 x = .allowed ↔ established check_3cc0e546483a_68 x :=
  basis_iff check_3cc0e546483a_68 x
example : tests check_3cc0e546483a_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第四十四条（节选）　任何单位和个人有权对不文明行为进行劝阻、制止、举报、投诉。
主体权利行使
-/
def check_cee220edd7db_44 : Rule := ⟨.right, none, some "任何单位和个人", "对不文明行为进行劝阻、制止、举报、投诉"⟩
theorem rule_cee220edd7db_44 (x : Request) :
    basis check_cee220edd7db_44 x = .entitled ↔ established check_cee220edd7db_44 x :=
  basis_iff check_cee220edd7db_44 x
example : tests check_cee220edd7db_44 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第四十五条（节选）　行政执法人员在依法查处违法的不文明行为时，有权要求违法行为人提供姓名、住址、联系方式等基本信息。
条件权利行使
-/
def check_cee220edd7db_45 : Rule := ⟨.right, some "行政执法人员在依法查处违法的不文明行为时", none, "要求违法行为人提供姓名、住址、联系方式等基本信息"⟩
theorem rule_cee220edd7db_45 (x : Request) :
    basis check_cee220edd7db_45 x = .entitled ↔ established check_cee220edd7db_45 x :=
  basis_iff check_cee220edd7db_45 x
example : tests check_cee220edd7db_45 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第五十条（节选）　国家机关工作人员因不文明行为受到行政处罚且拒不履行处罚决定的，作出处罚决定的部门可以将处罚决定告知其所在单位。
条件许可行为
-/
def check_cee220edd7db_50 : Rule := ⟨.may, some "国家机关工作人员因不文明行为受到行政处罚且拒不履行处罚决定的", some "作出处罚决定的部门", "将处罚决定告知其所在单位"⟩
theorem rule_cee220edd7db_50 (x : Request) :
    basis check_cee220edd7db_50 x = .allowed ↔ established check_cee220edd7db_50 x :=
  basis_iff check_cee220edd7db_50 x
example : tests check_cee220edd7db_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第十条（节选）　物业服务人可以按照有关规定享受优惠扶持政策。
主体许可行为
-/
def check_f185a5f37f86_10 : Rule := ⟨.may, none, some "物业服务人", "按照有关规定享受优惠扶持政策"⟩
theorem rule_f185a5f37f86_10 (x : Request) :
    basis check_f185a5f37f86_10 x = .allowed ↔ established check_f185a5f37f86_10 x :=
  basis_iff check_f185a5f37f86_10 x
example : tests check_f185a5f37f86_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第二十条（节选）　业主可以委托他人参加业主大会会议。
主体许可行为
-/
def check_f185a5f37f86_20 : Rule := ⟨.may, none, some "业主", "委托他人参加业主大会会议"⟩
theorem rule_f185a5f37f86_20 (x : Request) :
    basis check_f185a5f37f86_20 x = .allowed ↔ established check_f185a5f37f86_20 x :=
  basis_iff check_f185a5f37f86_20 x
example : tests check_f185a5f37f86_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十条（节选）　业主委员会可以委托物业服务人协助公告信息。
主体许可行为
-/
def check_f185a5f37f86_30 : Rule := ⟨.may, none, some "业主委员会", "委托物业服务人协助公告信息"⟩
theorem rule_f185a5f37f86_30 (x : Request) :
    basis check_f185a5f37f86_30 x = .allowed ↔ established check_f185a5f37f86_30 x :=
  basis_iff check_f185a5f37f86_30 x
example : tests check_f185a5f37f86_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第四十六条（节选）　任何单位和个人发现危害电梯安全违法行为的，可以向特种设备安全监督管理部门或者其他有关部门举报。
条件许可行为
-/
def check_47ce0af61449_46 : Rule := ⟨.may, some "任何单位和个人发现危害电梯安全违法行为的", none, "向特种设备安全监督管理部门或者其他有关部门举报"⟩
theorem rule_47ce0af61449_46 (x : Request) :
    basis check_47ce0af61449_46 x = .allowed ↔ established check_47ce0af61449_46 x :=
  basis_iff check_47ce0af61449_46 x
example : tests check_47ce0af61449_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
