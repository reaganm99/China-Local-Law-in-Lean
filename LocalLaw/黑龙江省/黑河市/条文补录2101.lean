import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十四条（节选）　法制委员会统一审议法规案时，可以邀请有关专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_d1e809aaf680_44 : Rule := ⟨.may, some "法制委员会统一审议法规案时", none, .none, "邀请有关专门委员会的成员列席会议，发表意见"⟩
theorem rule_d1e809aaf680_44 (e : Evidence) :
    review check_d1e809aaf680_44 e = .allowed ↔ established check_d1e809aaf680_44 e :=
  established_iff check_d1e809aaf680_44 e
example : tests check_d1e809aaf680_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第四十九条（节选）　根据需要，可以要求有关机关、组织负责人到会听取意见，回答询问。
许可条件与完整事项
-/
def check_d1e809aaf680_49 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织负责人到会听取意见，回答询问"⟩
theorem rule_d1e809aaf680_49 (e : Evidence) :
    review check_d1e809aaf680_49 e = .allowed ↔ established check_d1e809aaf680_49 e :=
  established_iff check_d1e809aaf680_49 e
example : tests check_d1e809aaf680_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第五十一条（节选）　法制委员会和有关专门委员会可以就法规案的有关问题进行调研，采取座谈会、论证会、听证会等多种形式听取各方面的意见。
许可条件与完整事项
-/
def check_d1e809aaf680_51 : Rule := ⟨.may, none, some "法制委员会和有关专门委员会", .none, "就法规案的有关问题进行调研，采取座谈会、论证会、听证会等多种形式听取各方面的意见"⟩
theorem rule_d1e809aaf680_51 (e : Evidence) :
    review check_d1e809aaf680_51 e = .allowed ↔ established check_d1e809aaf680_51 e :=
  established_iff check_d1e809aaf680_51 e
example : tests check_d1e809aaf680_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第十八条（节选）　主任会议根据工作需要，可以委托常务委员会工作机构、办事机构起草议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_b1cd00625b3f_18 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会工作机构、办事机构起草议案草案，并向常务委员会会议作说明"⟩
theorem rule_b1cd00625b3f_18 (e : Evidence) :
    review check_b1cd00625b3f_18 e = .allowed ↔ established check_b1cd00625b3f_18 e :=
  established_iff check_b1cd00625b3f_18 e
example : tests check_b1cd00625b3f_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第二十四条（节选）　常务委员会联组会议可以听取和审议有关专门委员会对议案审议意见的汇报，对会议议题进行讨论。
许可条件与完整事项
-/
def check_b1cd00625b3f_24 : Rule := ⟨.may, none, some "常务委员会联组会议", .none, "听取和审议有关专门委员会对议案审议意见的汇报，对会议议题进行讨论"⟩
theorem rule_b1cd00625b3f_24 (e : Evidence) :
    review check_b1cd00625b3f_24 e = .allowed ↔ established check_b1cd00625b3f_24 e :=
  established_iff check_b1cd00625b3f_24 e
example : tests check_b1cd00625b3f_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《黑河市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043
原文节选
第三十五条（节选）　常务委员会全体会议听取报告后，可以由分组会议和联组会议进行审议。
许可条件与完整事项
-/
def check_b1cd00625b3f_35 : Rule := ⟨.may, some "常务委员会全体会议听取报告后", none, .none, "由分组会议和联组会议进行审议"⟩
theorem rule_b1cd00625b3f_35 (e : Evidence) :
    review check_b1cd00625b3f_35 e = .allowed ↔ established check_b1cd00625b3f_35 e :=
  established_iff check_b1cd00625b3f_35 e
example : tests check_b1cd00625b3f_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
