import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
原文节选
第二十三条（节选）　公民有权对不文明行为进行劝阻。
主体权利行使
-/
def check_fa826f46ec5b_23 : Rule := ⟨.right, none, some "公民", "对不文明行为进行劝阻"⟩
theorem rule_fa826f46ec5b_23 (x : Request) :
    basis check_fa826f46ec5b_23 x = .entitled ↔ established check_fa826f46ec5b_23 x :=
  basis_iff check_fa826f46ec5b_23 x
example : tests check_fa826f46ec5b_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第三十五条（节选）　常务委员会审议法规草案过程中，可以根据需要将法规草案及修改稿送省人民代表大会常务委员会法制工作机构征求意见。
条件许可行为
-/
def check_69034bfeb53f_35 : Rule := ⟨.may, some "常务委员会审议法规草案过程中", none, "根据需要将法规草案及修改稿送省人民代表大会常务委员会法制工作机构征求意见"⟩
theorem rule_69034bfeb53f_35 (x : Request) :
    basis check_69034bfeb53f_35 x = .allowed ↔ established check_69034bfeb53f_35 x :=
  basis_iff check_69034bfeb53f_35 x
example : tests check_69034bfeb53f_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第五十八条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_69034bfeb53f_58 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_69034bfeb53f_58 (x : Request) :
    basis check_69034bfeb53f_58 x = .allowed ↔ established check_69034bfeb53f_58 x :=
  basis_iff check_69034bfeb53f_58 x
example : tests check_69034bfeb53f_58 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
