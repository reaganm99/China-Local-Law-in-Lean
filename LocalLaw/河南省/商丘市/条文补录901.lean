import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第四十条（节选）　逾期不移交的，可以依法申请人民法院强制执行。
条件许可行为
-/
def check_66a9bb86ca12_40 : Rule := ⟨.may, some "逾期不移交的", none, "依法申请人民法院强制执行"⟩
theorem rule_66a9bb86ca12_40 (x : Request) :
    basis check_66a9bb86ca12_40 x = .allowed ↔ established check_66a9bb86ca12_40 x :=
  basis_iff check_66a9bb86ca12_40 x
example : tests check_66a9bb86ca12_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第二十九条（节选）　用户对注册水表准确度有异议的，可以向当地人民政府市场监管行政主管部门申请检定。
条件许可行为
-/
def check_ec39fe8976c3_29 : Rule := ⟨.may, some "用户对注册水表准确度有异议的", none, "向当地人民政府市场监管行政主管部门申请检定"⟩
theorem rule_ec39fe8976c3_29 (x : Request) :
    basis check_ec39fe8976c3_29 x = .allowed ↔ established check_ec39fe8976c3_29 x :=
  basis_iff check_ec39fe8976c3_29 x
example : tests check_ec39fe8976c3_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
