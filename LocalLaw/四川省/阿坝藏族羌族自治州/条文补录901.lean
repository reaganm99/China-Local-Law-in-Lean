import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第九条（节选）　国家机关、社会团体、企业事业组织以及公民可以向常务委员会提出制定、修改或者废止地方性法规、自治条例和单行条例的建议。
主体许可行为
-/
def check_73c48b1aaf1b_9 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向常务委员会提出制定、修改或者废止地方性法规、自治条例和单行条例的建议"⟩
theorem rule_73c48b1aaf1b_9 (x : Request) :
    basis check_73c48b1aaf1b_9 x = .allowed ↔ established check_73c48b1aaf1b_9 x :=
  basis_iff check_73c48b1aaf1b_9 x
example : tests check_73c48b1aaf1b_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第四十七条（节选）　有关专门委员会、常务委员会工作机构可以组织自治州人民代表大会代表、专家学者、执法部门等对重点领域的法规或者法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_73c48b1aaf1b_47 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会工作机构", "组织自治州人民代表大会代表、专家学者、执法部门等对重点领域的法规或者法规中的重要制度进行立法后评估"⟩
theorem rule_73c48b1aaf1b_47 (x : Request) :
    basis check_73c48b1aaf1b_47 x = .allowed ↔ established check_73c48b1aaf1b_47 x :=
  basis_iff check_73c48b1aaf1b_47 x
example : tests check_73c48b1aaf1b_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第五十五条（节选）　召开审查会议或者联合审查会议时，可以要求自治州人民政府相关部门和单位到会说明情况、提供相关资料。
条件许可行为
-/
def check_73c48b1aaf1b_55 : Rule := ⟨.may, some "召开审查会议或者联合审查会议时", none, "要求自治州人民政府相关部门和单位到会说明情况、提供相关资料"⟩
theorem rule_73c48b1aaf1b_55 (x : Request) :
    basis check_73c48b1aaf1b_55 x = .allowed ↔ established check_73c48b1aaf1b_55 x :=
  basis_iff check_73c48b1aaf1b_55 x
example : tests check_73c48b1aaf1b_55 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十七条（节选）　当事人可以使用藏语言文字提起诉讼、上诉或者申诉。
主体许可行为
-/
def check_13bff76714e9_17 : Rule := ⟨.may, none, some "当事人", "使用藏语言文字提起诉讼、上诉或者申诉"⟩
theorem rule_13bff76714e9_17 (x : Request) :
    basis check_13bff76714e9_17 x = .allowed ↔ established check_13bff76714e9_17 x :=
  basis_iff check_13bff76714e9_17 x
example : tests check_13bff76714e9_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
