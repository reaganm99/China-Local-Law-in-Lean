import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第九条（节选）　公民、法人或者其他组织可以向常务委员会提出立法建议。
主体许可行为
-/
def check_c0867edde735_9 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向常务委员会提出立法建议"⟩
theorem rule_c0867edde735_9 (x : Request) :
    basis check_c0867edde735_9 x = .allowed ↔ established check_c0867edde735_9 x :=
  basis_iff check_c0867edde735_9 x
example : tests check_c0867edde735_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昭通市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18
原文节选
第五十七条（节选）　有关委员会可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_c0867edde735_57 : Rule := ⟨.may, none, some "有关委员会", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_c0867edde735_57 (x : Request) :
    basis check_c0867edde735_57 x = .allowed ↔ established check_c0867edde735_57 x :=
  basis_iff check_c0867edde735_57 x
example : tests check_c0867edde735_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昭通市城市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528
原文节选
第七条（节选）　任何单位和个人有权对破坏城市河道及其配套设施、危害城市河道安全的行为进行劝阻、制止和举报。
主体权利行使
-/
def check_92702e30a3cb_7 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏城市河道及其配套设施、危害城市河道安全的行为进行劝阻、制止和举报"⟩
theorem rule_92702e30a3cb_7 (x : Request) :
    basis check_92702e30a3cb_7 x = .entitled ↔ established check_92702e30a3cb_7 x :=
  basis_iff check_92702e30a3cb_7 x
example : tests check_92702e30a3cb_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《昭通市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890
原文节选
第二十三条（节选）　任何单位和个人有权投诉、举报扬尘污染行为。
主体权利行使
-/
def check_fa9499f38c15_23 : Rule := ⟨.right, none, some "任何单位和个人", "投诉、举报扬尘污染行为"⟩
theorem rule_fa9499f38c15_23 (x : Request) :
    basis check_fa9499f38c15_23 x = .entitled ↔ established check_fa9499f38c15_23 x :=
  basis_iff check_fa9499f38c15_23 x
example : tests check_fa9499f38c15_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
