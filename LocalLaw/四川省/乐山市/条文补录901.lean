import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第五十八条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以对报送备案的市人民政府规章进行主动审查。
主体许可行为
-/
def check_30daabc5cd8f_58 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "对报送备案的市人民政府规章进行主动审查"⟩
theorem rule_30daabc5cd8f_58 (x : Request) :
    basis check_30daabc5cd8f_58 x = .allowed ↔ established check_30daabc5cd8f_58 x :=
  basis_iff check_30daabc5cd8f_58 x
example : tests check_30daabc5cd8f_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第六十三条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织市人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者地方性法规中的重要规定进行立法后评估。
主体许可行为
-/
def check_30daabc5cd8f_63 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织市人民代表大会代表、专家学者、执法部门等对重点领域的地方性法规或者地方性法规中的重要规定进行立法后评估"⟩
theorem rule_30daabc5cd8f_63 (x : Request) :
    basis check_30daabc5cd8f_63 x = .allowed ↔ established check_30daabc5cd8f_63 x :=
  basis_iff check_30daabc5cd8f_63 x
example : tests check_30daabc5cd8f_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第二十四条（节选）　单位和个人有权对扬尘污染违法行为进行举报和投诉。
主体权利行使
-/
def check_cedce146adaa_24 : Rule := ⟨.right, none, some "单位和个人", "对扬尘污染违法行为进行举报和投诉"⟩
theorem rule_cedce146adaa_24 (x : Request) :
    basis check_cedce146adaa_24 x = .entitled ↔ established check_cedce146adaa_24 x :=
  basis_iff check_cedce146adaa_24 x
example : tests check_cedce146adaa_24 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
