import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第三十三条（节选）　如果主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_2655412843ea_33 : Rule := ⟨.may, some "如果主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_2655412843ea_33 (x : Request) :
    basis check_2655412843ea_33 x = .allowed ↔ established check_2655412843ea_33 x :=
  basis_iff check_2655412843ea_33 x
example : tests check_2655412843ea_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第六十九条（节选）　市人民代表大会专门委员会在审查中认为市人民政府规章同市人民代表大会及其常务委员会制定的地方性法规相抵触的，可以向制定机关提出书面审查和研究意见；
条件许可行为
-/
def check_2655412843ea_69 : Rule := ⟨.may, some "市人民代表大会专门委员会在审查中认为市人民政府规章同市人民代表大会及其常务委员会制定的地方性法规相抵触的", none, "向制定机关提出书面审查和研究意见"⟩
theorem rule_2655412843ea_69 (x : Request) :
    basis check_2655412843ea_69 x = .allowed ↔ established check_2655412843ea_69 x :=
  basis_iff check_2655412843ea_69 x
example : tests check_2655412843ea_69 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第七十四条（节选）　常务委员会法规案审议期间，常委会组成人员、市人民代表大会代表可以要求组织视察、座谈或听证。
条件许可行为
-/
def check_2655412843ea_74 : Rule := ⟨.may, some "常务委员会法规案审议期间", some "常委会组成人员、市人民代表大会代表", "要求组织视察、座谈或听证"⟩
theorem rule_2655412843ea_74 (x : Request) :
    basis check_2655412843ea_74 x = .allowed ↔ established check_2655412843ea_74 x :=
  basis_iff check_2655412843ea_74 x
example : tests check_2655412843ea_74 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第八十条（节选）　制定或者修改的地方性法规实施满两年的，市人民代表大会有关专门委员会、常务委员会有关工作机构可以向常务委员会主任会议提出进行立法后评估的建议意见。
条件许可行为
-/
def check_2655412843ea_80 : Rule := ⟨.may, some "制定或者修改的地方性法规实施满两年的", some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "向常务委员会主任会议提出进行立法后评估的建议意见"⟩
theorem rule_2655412843ea_80 (x : Request) :
    basis check_2655412843ea_80 x = .allowed ↔ established check_2655412843ea_80 x :=
  basis_iff check_2655412843ea_80 x
example : tests check_2655412843ea_80 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《武威市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1
原文节选
第二十三条（节选）　任何单位和个人发现与电动车有关违法行为的，有权向有关单位投诉举报。
条件权利行使
-/
def check_c4522fdc9e03_23 : Rule := ⟨.right, some "任何单位和个人发现与电动车有关违法行为的", none, "向有关单位投诉举报"⟩
theorem rule_c4522fdc9e03_23 (x : Request) :
    basis check_c4522fdc9e03_23 x = .entitled ↔ established check_c4522fdc9e03_23 x :=
  basis_iff check_c4522fdc9e03_23 x
example : tests check_c4522fdc9e03_23 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
