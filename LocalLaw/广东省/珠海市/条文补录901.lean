import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第九条（节选）　个人提出立法建议的，可以只提交立项建议书和法规草案建议稿。
条件许可行为
-/
def check_4bf95396d49a_9 : Rule := ⟨.may, some "个人提出立法建议的", none, "只提交立项建议书和法规草案建议稿"⟩
theorem rule_4bf95396d49a_9 (x : Request) :
    basis check_4bf95396d49a_9 x = .allowed ↔ established check_4bf95396d49a_9 x :=
  basis_iff check_4bf95396d49a_9 x
example : tests check_4bf95396d49a_9 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第十九条（节选）　拒不改正的，可以没收其超出面积所摆卖的物品和设施。
条件许可行为
-/
def check_6fe909cd165b_19 : Rule := ⟨.may, some "拒不改正的", none, "没收其超出面积所摆卖的物品和设施"⟩
theorem rule_6fe909cd165b_19 (x : Request) :
    basis check_6fe909cd165b_19 x = .allowed ↔ established check_6fe909cd165b_19 x :=
  basis_iff check_6fe909cd165b_19 x
example : tests check_6fe909cd165b_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第四十条（节选）　当事人对行政处罚决定不服的，可以申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_4ad8bd349c7e_40 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "申请行政复议或者提起行政诉讼"⟩
theorem rule_4ad8bd349c7e_40 (x : Request) :
    basis check_4ad8bd349c7e_40 x = .allowed ↔ established check_4ad8bd349c7e_40 x :=
  basis_iff check_4ad8bd349c7e_40 x
example : tests check_4ad8bd349c7e_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第十一条（节选）　市社会保险行政部门有权检查社会保险经办机构与社会保险基金有关的会计凭证、会计帐簿、会计报表以及其他有关资料。
主体权利行使
-/
def check_dca747e4086d_11 : Rule := ⟨.right, none, some "市社会保险行政部门", "检查社会保险经办机构与社会保险基金有关的会计凭证、会计帐簿、会计报表以及其他有关资料"⟩
theorem rule_dca747e4086d_11 (x : Request) :
    basis check_dca747e4086d_11 x = .entitled ↔ established check_dca747e4086d_11 x :=
  basis_iff check_dca747e4086d_11 x
example : tests check_dca747e4086d_11 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
