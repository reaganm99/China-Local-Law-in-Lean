import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第十九条（节选）　自治州人民代表大会举行全体会议时，可以设立旁听席。
条件许可行为
-/
def check_e565cc57b887_19 : Rule := ⟨.may, some "自治州人民代表大会举行全体会议时", none, "设立旁听席"⟩
theorem rule_e565cc57b887_19 (x : Request) :
    basis check_e565cc57b887_19 x = .allowed ↔ established check_e565cc57b887_19 x :=
  basis_iff check_e565cc57b887_19 x
example : tests check_e565cc57b887_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第三十五条（节选）　财政经济委员会进行初步审查时，可以邀请有关代表、专家学者参加。
条件许可行为
-/
def check_e565cc57b887_35 : Rule := ⟨.may, some "财政经济委员会进行初步审查时", none, "邀请有关代表、专家学者参加"⟩
theorem rule_e565cc57b887_35 (x : Request) :
    basis check_e565cc57b887_35 x = .allowed ↔ established check_e565cc57b887_35 x :=
  basis_iff check_e565cc57b887_35 x
example : tests check_e565cc57b887_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第五十四条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_e565cc57b887_54 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_e565cc57b887_54 (x : Request) :
    basis check_e565cc57b887_54 x = .allowed ↔ established check_e565cc57b887_54 x :=
  basis_iff check_e565cc57b887_54 x
example : tests check_e565cc57b887_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第六十一条（节选）　各民族代表有权使用本民族语言文字审议发言、提出议案和建议批评意见。
主体权利行使
-/
def check_e565cc57b887_61 : Rule := ⟨.right, none, some "各民族代表", "使用本民族语言文字审议发言、提出议案和建议批评意见"⟩
theorem rule_e565cc57b887_61 (x : Request) :
    basis check_e565cc57b887_61 x = .entitled ↔ established check_e565cc57b887_61 x :=
  basis_iff check_e565cc57b887_61 x
example : tests check_e565cc57b887_61 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
