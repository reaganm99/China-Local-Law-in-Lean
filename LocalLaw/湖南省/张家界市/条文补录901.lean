import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四十九条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_97552dd6ac9a_49 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作委员会", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_97552dd6ac9a_49 (x : Request) :
    basis check_97552dd6ac9a_49 x = .allowed ↔ established check_97552dd6ac9a_49 x :=
  basis_iff check_97552dd6ac9a_49 x
example : tests check_97552dd6ac9a_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家界市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9d00c02065b
原文节选
第九条（节选）　捐资、认养古树名木的单位和个人可以享有认养期限内的署名权。
主体许可行为
-/
def check_2a9fef91f002_9 : Rule := ⟨.may, none, some "捐资、认养古树名木的单位和个人", "享有认养期限内的署名权"⟩
theorem rule_2a9fef91f002_9 (x : Request) :
    basis check_2a9fef91f002_9 x = .allowed ↔ established check_2a9fef91f002_9 x :=
  basis_iff check_2a9fef91f002_9 x
example : tests check_2a9fef91f002_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第四条（节选）　投资、捐资、认养的单位或者个人可以依照有关规定享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_2a96f01a021d_4 : Rule := ⟨.may, none, some "投资、捐资、认养的单位或者个人", "依照有关规定享有绿地、树木一定期限的冠名权"⟩
theorem rule_2a96f01a021d_4 (x : Request) :
    basis check_2a96f01a021d_4 x = .allowed ↔ established check_2a96f01a021d_4 x :=
  basis_iff check_2a96f01a021d_4 x
example : tests check_2a96f01a021d_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
