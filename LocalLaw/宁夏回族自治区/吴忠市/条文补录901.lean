import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第四十二条（节选）　市人民代表大会有关专门委员会、市人民代表大会常务委员会工作机构可以组织法规草案起草的有关调研论证活动。
主体许可行为
-/
def check_de56739a2c3a_42 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、市人民代表大会常务委员会工作机构", "组织法规草案起草的有关调研论证活动"⟩
theorem rule_de56739a2c3a_42 (x : Request) :
    basis check_de56739a2c3a_42 x = .allowed ↔ established check_de56739a2c3a_42 x :=
  basis_iff check_de56739a2c3a_42 x
example : tests check_de56739a2c3a_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第四十六条（节选）　有关专门委员会、常务委员会工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_de56739a2c3a_46 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_de56739a2c3a_46 (x : Request) :
    basis check_de56739a2c3a_46 x = .allowed ↔ established check_de56739a2c3a_46 x :=
  basis_iff check_de56739a2c3a_46 x
example : tests check_de56739a2c3a_46 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第四十六条（节选）　行为人完成相应社会服务的，可以依法从轻、减轻或者不予处罚。
条件许可行为
-/
def check_04fb399c6b68_46 : Rule := ⟨.may, some "行为人完成相应社会服务的", none, "依法从轻、减轻或者不予处罚"⟩
theorem rule_04fb399c6b68_46 (x : Request) :
    basis check_04fb399c6b68_46 x = .allowed ↔ established check_04fb399c6b68_46 x :=
  basis_iff check_04fb399c6b68_46 x
example : tests check_04fb399c6b68_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
