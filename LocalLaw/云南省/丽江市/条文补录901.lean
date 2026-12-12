import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第九条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_ce7feb9a3e25_9 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_ce7feb9a3e25_9 (x : Request) :
    basis check_ce7feb9a3e25_9 x = .allowed ↔ established check_ce7feb9a3e25_9 x :=
  basis_iff check_ce7feb9a3e25_9 x
example : tests check_ce7feb9a3e25_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第五十八条（节选）　有关委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_ce7feb9a3e25_58 : Rule := ⟨.may, none, some "有关委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_ce7feb9a3e25_58 (x : Request) :
    basis check_ce7feb9a3e25_58 x = .allowed ↔ established check_ce7feb9a3e25_58 x :=
  basis_iff check_ce7feb9a3e25_58 x
example : tests check_ce7feb9a3e25_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第二十八条（节选）　生活垃圾收集、运输单位发现投放的生活垃圾不符合分类标准的，可以要求管理责任人改正；
条件许可行为
-/
def check_8aaffd0a314c_28 : Rule := ⟨.may, some "生活垃圾收集、运输单位发现投放的生活垃圾不符合分类标准的", none, "要求管理责任人改正"⟩
theorem rule_8aaffd0a314c_28 (x : Request) :
    basis check_8aaffd0a314c_28 x = .allowed ↔ established check_8aaffd0a314c_28 x :=
  basis_iff check_8aaffd0a314c_28 x
example : tests check_8aaffd0a314c_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
