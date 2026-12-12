import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第十八条（节选）　常务委员会有权撤销市人民政府制定的不适当的规章。
主体权利行使
-/
def check_b49fe23c210b_18 : Rule := ⟨.right, none, some "常务委员会", "撤销市人民政府制定的不适当的规章"⟩
theorem rule_b49fe23c210b_18 (x : Request) :
    basis check_b49fe23c210b_18 x = .entitled ↔ established check_b49fe23c210b_18 x :=
  basis_iff check_b49fe23c210b_18 x
example : tests check_b49fe23c210b_18 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第七十六条（节选）　公民、法人及其他组织要求对地方性法规进行解释的，可以向常务委员会法制工作机构提出建议。
条件许可行为
-/
def check_b49fe23c210b_76 : Rule := ⟨.may, some "公民、法人及其他组织要求对地方性法规进行解释的", none, "向常务委员会法制工作机构提出建议"⟩
theorem rule_b49fe23c210b_76 (x : Request) :
    basis check_b49fe23c210b_76 x = .allowed ↔ established check_b49fe23c210b_76 x :=
  basis_iff check_b49fe23c210b_76 x
example : tests check_b49fe23c210b_76 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第十八条（节选）　涉及多部门执法的，可以开展联合执法。
条件许可行为
-/
def check_4fdea2e1b9e2_18 : Rule := ⟨.may, some "涉及多部门执法的", none, "开展联合执法"⟩
theorem rule_4fdea2e1b9e2_18 (x : Request) :
    basis check_4fdea2e1b9e2_18 x = .allowed ↔ established check_4fdea2e1b9e2_18 x :=
  basis_iff check_4fdea2e1b9e2_18 x
example : tests check_4fdea2e1b9e2_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十八条（节选）　单位和个人有权对不文明行为进行劝阻。
主体权利行使
-/
def check_4fdea2e1b9e2_28 : Rule := ⟨.right, none, some "单位和个人", "对不文明行为进行劝阻"⟩
theorem rule_4fdea2e1b9e2_28 (x : Request) :
    basis check_4fdea2e1b9e2_28 x = .entitled ↔ established check_4fdea2e1b9e2_28 x :=
  basis_iff check_4fdea2e1b9e2_28 x
example : tests check_4fdea2e1b9e2_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十九条（节选）　行政执法人员查处不文明行为时，有权要求行为人提供姓名、联系方式等基本信息。
条件权利行使
-/
def check_4fdea2e1b9e2_29 : Rule := ⟨.right, some "行政执法人员查处不文明行为时", none, "要求行为人提供姓名、联系方式等基本信息"⟩
theorem rule_4fdea2e1b9e2_29 (x : Request) :
    basis check_4fdea2e1b9e2_29 x = .entitled ↔ established check_4fdea2e1b9e2_29 x :=
  basis_iff check_4fdea2e1b9e2_29 x
example : tests check_4fdea2e1b9e2_29 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第三十一条（节选）　违法行为人参加并完成相应社会服务的，可以从轻处罚。
条件许可行为
-/
def check_4fdea2e1b9e2_31 : Rule := ⟨.may, some "违法行为人参加并完成相应社会服务的", none, "从轻处罚"⟩
theorem rule_4fdea2e1b9e2_31 (x : Request) :
    basis check_4fdea2e1b9e2_31 x = .allowed ↔ established check_4fdea2e1b9e2_31 x :=
  basis_iff check_4fdea2e1b9e2_31 x
example : tests check_4fdea2e1b9e2_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
