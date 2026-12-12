import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第二十四条（节选）　常务委员会审议地方性法规案时，可以采取分组会议、联组会议、全体会议的形式进行。
条件许可行为
-/
def check_236d998a8ac7_24 : Rule := ⟨.may, some "常务委员会审议地方性法规案时", none, "采取分组会议、联组会议、全体会议的形式进行"⟩
theorem rule_236d998a8ac7_24 (x : Request) :
    basis check_236d998a8ac7_24 x = .allowed ↔ established check_236d998a8ac7_24 x :=
  basis_iff check_236d998a8ac7_24 x
example : tests check_236d998a8ac7_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第四十三条（节选）　有关专门委员会、常务委员会工作机构可以组织对自治条例、单行条例、地方性法规或者其中的有关规定进行立法后评估。
主体许可行为
-/
def check_236d998a8ac7_43 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会工作机构", "组织对自治条例、单行条例、地方性法规或者其中的有关规定进行立法后评估"⟩
theorem rule_236d998a8ac7_43 (x : Request) :
    basis check_236d998a8ac7_43 x = .allowed ↔ established check_236d998a8ac7_43 x :=
  basis_iff check_236d998a8ac7_43 x
example : tests check_236d998a8ac7_43 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
