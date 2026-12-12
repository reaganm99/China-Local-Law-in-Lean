import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第二十八条（节选）　如果主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_ccda66aa0b63_28 : Rule := ⟨.may, some "如果主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_ccda66aa0b63_28 (x : Request) :
    basis check_ccda66aa0b63_28 x = .allowed ↔ established check_ccda66aa0b63_28 x :=
  basis_iff check_ccda66aa0b63_28 x
example : tests check_ccda66aa0b63_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第五十条（节选）　制定或者修改的地方性法规实施满两年的，市人民代表大会有关专门委员会、常务委员会有关工作机构可以向常务委员会主任会议提出进行立法后评估的建议意见。
条件许可行为
-/
def check_ccda66aa0b63_50 : Rule := ⟨.may, some "制定或者修改的地方性法规实施满两年的", some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "向常务委员会主任会议提出进行立法后评估的建议意见"⟩
theorem rule_ccda66aa0b63_50 (x : Request) :
    basis check_ccda66aa0b63_50 x = .allowed ↔ established check_ccda66aa0b63_50 x :=
  basis_iff check_ccda66aa0b63_50 x
example : tests check_ccda66aa0b63_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第五十九条（节选）　市人民代表大会法制委员会在审查中认为市人民政府规章同法律、法规相抵触的，可以向制定机关提出书面审查和研究意见；
条件许可行为
-/
def check_ccda66aa0b63_59 : Rule := ⟨.may, some "市人民代表大会法制委员会在审查中认为市人民政府规章同法律、法规相抵触的", none, "向制定机关提出书面审查和研究意见"⟩
theorem rule_ccda66aa0b63_59 (x : Request) :
    basis check_ccda66aa0b63_59 x = .allowed ↔ established check_ccda66aa0b63_59 x :=
  basis_iff check_ccda66aa0b63_59 x
example : tests check_ccda66aa0b63_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第六条（节选）　举报内容经查证属实的，有关部门可以给予举报人表彰或者奖励。
条件许可行为
-/
def check_75c11ec3df8f_6 : Rule := ⟨.may, some "举报内容经查证属实的", some "有关部门", "给予举报人表彰或者奖励"⟩
theorem rule_75c11ec3df8f_6 (x : Request) :
    basis check_75c11ec3df8f_6 x = .allowed ↔ established check_75c11ec3df8f_6 x :=
  basis_iff check_75c11ec3df8f_6 x
example : tests check_75c11ec3df8f_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第五十六条（节选）　业主和物业服务人可以采取包干制或者酬金制等形式约定物业服务费用。
主体许可行为
-/
def check_e39cb1f0f207_56 : Rule := ⟨.may, none, some "业主和物业服务人", "采取包干制或者酬金制等形式约定物业服务费用"⟩
theorem rule_e39cb1f0f207_56 (x : Request) :
    basis check_e39cb1f0f207_56 x = .allowed ↔ established check_e39cb1f0f207_56 x :=
  basis_iff check_e39cb1f0f207_56 x
example : tests check_e39cb1f0f207_56 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第七十四条（节选）　紧急情况下需要维修建筑物及其附属设施的，业主大会或者业主委员会或者业主可以凭应急使用确认书、维修工程造价审核报告及相关资料申请拨付住宅专项维修资金。
条件许可行为
-/
def check_e39cb1f0f207_74 : Rule := ⟨.may, some "紧急情况下需要维修建筑物及其附属设施的", some "业主大会或者业主委员会或者业主", "凭应急使用确认书、维修工程造价审核报告及相关资料申请拨付住宅专项维修资金"⟩
theorem rule_e39cb1f0f207_74 (x : Request) :
    basis check_e39cb1f0f207_74 x = .allowed ↔ established check_e39cb1f0f207_74 x :=
  basis_iff check_e39cb1f0f207_74 x
example : tests check_e39cb1f0f207_74 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第十四条（节选）　当事人对林业和草原、水务和生态环境主管部门作出的行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_bfba18517205_14 : Rule := ⟨.may, some "当事人对林业和草原、水务和生态环境主管部门作出的行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_bfba18517205_14 (x : Request) :
    basis check_bfba18517205_14 x = .allowed ↔ established check_bfba18517205_14 x :=
  basis_iff check_bfba18517205_14 x
example : tests check_bfba18517205_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
