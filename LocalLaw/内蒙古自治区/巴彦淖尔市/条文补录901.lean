import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第三条（节选）　市人民代表大会及其常务委员会可以就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_d40e41838301_3 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "就城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_d40e41838301_3 (x : Request) :
    basis check_d40e41838301_3 x = .allowed ↔ established check_d40e41838301_3 x :=
  basis_iff check_d40e41838301_3 x
example : tests check_d40e41838301_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第六十四条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_d40e41838301_64 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_d40e41838301_64 (x : Request) :
    basis check_d40e41838301_64 x = .allowed ↔ established check_d40e41838301_64 x :=
  basis_iff check_d40e41838301_64 x
example : tests check_d40e41838301_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
