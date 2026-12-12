import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第十四条（节选）　自治州各级国家机关、其他组织和公民可以向自治州人民代表大会及其常务委员会提出立法项目建议书。
主体许可行为
-/
def check_e170ceb835b4_14 : Rule := ⟨.may, none, some "自治州各级国家机关、其他组织和公民", "向自治州人民代表大会及其常务委员会提出立法项目建议书"⟩
theorem rule_e170ceb835b4_14 (x : Request) :
    basis check_e170ceb835b4_14 x = .allowed ↔ established check_e170ceb835b4_14 x :=
  basis_iff check_e170ceb835b4_14 x
example : tests check_e170ceb835b4_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第五十五条（节选）　自治州人民代表大会专门委员会、常务委员会工作机构可以组织对有关单行条例和地方性法规或者其中的有关规定进行立法后评估。
主体许可行为
-/
def check_e170ceb835b4_55 : Rule := ⟨.may, none, some "自治州人民代表大会专门委员会、常务委员会工作机构", "组织对有关单行条例和地方性法规或者其中的有关规定进行立法后评估"⟩
theorem rule_e170ceb835b4_55 (x : Request) :
    basis check_e170ceb835b4_55 x = .allowed ↔ established check_e170ceb835b4_55 x :=
  basis_iff check_e170ceb835b4_55 x
example : tests check_e170ceb835b4_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
