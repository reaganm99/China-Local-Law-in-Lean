import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十四条（节选）　涉及两个以上法律、法规规范同一事项的，市人大常委会可以对实施情况一并进行检查。
条件许可行为
-/
def check_a497df2b440f_14 : Rule := ⟨.may, some "涉及两个以上法律、法规规范同一事项的", some "市人大常委会", "对实施情况一并进行检查"⟩
theorem rule_a497df2b440f_14 (x : Request) :
    basis check_a497df2b440f_14 x = .allowed ↔ established check_a497df2b440f_14 x :=
  basis_iff check_a497df2b440f_14 x
example : tests check_a497df2b440f_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第二十六条（节选）　法律、法规实施机关不落实执法检查所提意见或者落实不力的，市人大常委会可以通过询问、质询、特定问题调查等方式加强监督。
条件许可行为
-/
def check_a497df2b440f_26 : Rule := ⟨.may, some "法律、法规实施机关不落实执法检查所提意见或者落实不力的", some "市人大常委会", "通过询问、质询、特定问题调查等方式加强监督"⟩
theorem rule_a497df2b440f_26 (x : Request) :
    basis check_a497df2b440f_26 x = .allowed ↔ established check_a497df2b440f_26 x :=
  basis_iff check_a497df2b440f_26 x
example : tests check_a497df2b440f_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十七条（节选）　测评结果不满意的，可以要求报告机关再次报告。
条件许可行为
-/
def check_f515d6b96ae2_27 : Rule := ⟨.may, some "测评结果不满意的", none, "要求报告机关再次报告"⟩
theorem rule_f515d6b96ae2_27 (x : Request) :
    basis check_f515d6b96ae2_27 x = .allowed ↔ established check_f515d6b96ae2_27 x :=
  basis_iff check_f515d6b96ae2_27 x
example : tests check_f515d6b96ae2_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第二十九条（节选）　常务委员会在审议议案和有关报告时，可以就相关工作开展专题询问。
条件许可行为
-/
def check_f515d6b96ae2_29 : Rule := ⟨.may, some "常务委员会在审议议案和有关报告时", none, "就相关工作开展专题询问"⟩
theorem rule_f515d6b96ae2_29 (x : Request) :
    basis check_f515d6b96ae2_29 x = .allowed ↔ established check_f515d6b96ae2_29 x :=
  basis_iff check_f515d6b96ae2_29 x
example : tests check_f515d6b96ae2_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第三十一条（节选）　专门委员会可以决定举行秘密会议。
主体许可行为
-/
def check_64f67de40245_31 : Rule := ⟨.may, none, some "专门委员会", "决定举行秘密会议"⟩
theorem rule_64f67de40245_31 (x : Request) :
    basis check_64f67de40245_31 x = .allowed ↔ established check_64f67de40245_31 x :=
  basis_iff check_64f67de40245_31 x
example : tests check_64f67de40245_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第五十一条（节选）　市人民代表大会可以组织关于特定问题的调查委员会。
主体许可行为
-/
def check_64f67de40245_51 : Rule := ⟨.may, none, some "市人民代表大会", "组织关于特定问题的调查委员会"⟩
theorem rule_64f67de40245_51 (x : Request) :
    basis check_64f67de40245_51 x = .allowed ↔ established check_64f67de40245_51 x :=
  basis_iff check_64f67de40245_51 x
example : tests check_64f67de40245_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第五十二条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_64f67de40245_52 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_64f67de40245_52 (x : Request) :
    basis check_64f67de40245_52 x = .allowed ↔ established check_64f67de40245_52 x :=
  basis_iff check_64f67de40245_52 x
example : tests check_64f67de40245_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第十七条（节选）　市、县（区）城乡规划主管部门、镇人民政府可以组织编制总体城市设计。
主体许可行为
-/
def check_0ad143170747_17 : Rule := ⟨.may, none, some "市、县（区）城乡规划主管部门、镇人民政府", "组织编制总体城市设计"⟩
theorem rule_0ad143170747_17 (x : Request) :
    basis check_0ad143170747_17 x = .allowed ↔ established check_0ad143170747_17 x :=
  basis_iff check_0ad143170747_17 x
example : tests check_0ad143170747_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e
原文节选
第五十五条（节选）　逾期不改正的，可以依法拆除。
条件许可行为
-/
def check_0ad143170747_55 : Rule := ⟨.may, some "逾期不改正的", none, "依法拆除"⟩
theorem rule_0ad143170747_55 (x : Request) :
    basis check_0ad143170747_55 x = .allowed ↔ established check_0ad143170747_55 x :=
  basis_iff check_0ad143170747_55 x
example : tests check_0ad143170747_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第五十一条（节选）　拒不改正的，可以并处警告、五百元以下罚款。
条件许可行为
-/
def check_1dd3474418d0_51 : Rule := ⟨.may, some "拒不改正的", none, "并处警告、五百元以下罚款"⟩
theorem rule_1dd3474418d0_51 (x : Request) :
    basis check_1dd3474418d0_51 x = .allowed ↔ established check_1dd3474418d0_51 x :=
  basis_iff check_1dd3474418d0_51 x
example : tests check_1dd3474418d0_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第三十二条（节选）　因用户原因造成结算计量水表损坏不能计量的，城镇供水企业可以根据用户近6个月的平均月用水量结算。
条件许可行为
-/
def check_ce05725505c1_32 : Rule := ⟨.may, some "因用户原因造成结算计量水表损坏不能计量的", some "城镇供水企业", "根据用户近6个月的平均月用水量结算"⟩
theorem rule_ce05725505c1_32 (x : Request) :
    basis check_ce05725505c1_32 x = .allowed ↔ established check_ce05725505c1_32 x :=
  basis_iff check_ce05725505c1_32 x
example : tests check_ce05725505c1_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二十条（节选）　业主可以通过选聘物业服务人或者自行管理等方式实施物业管理。
主体许可行为
-/
def check_b6f896f333dd_20 : Rule := ⟨.may, none, some "业主", "通过选聘物业服务人或者自行管理等方式实施物业管理"⟩
theorem rule_b6f896f333dd_20 (x : Request) :
    basis check_b6f896f333dd_20 x = .allowed ↔ established check_b6f896f333dd_20 x :=
  basis_iff check_b6f896f333dd_20 x
example : tests check_b6f896f333dd_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《日喀则市租赁住房管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3
原文节选
第十条（节选）　出租人未办理住房租赁合同备案的，承租人可以办理备案。
条件许可行为
-/
def check_9213a3460b02_10 : Rule := ⟨.may, some "出租人未办理住房租赁合同备案的", some "承租人", "办理备案"⟩
theorem rule_9213a3460b02_10 (x : Request) :
    basis check_9213a3460b02_10 x = .allowed ↔ established check_9213a3460b02_10 x :=
  basis_iff check_9213a3460b02_10 x
example : tests check_9213a3460b02_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
