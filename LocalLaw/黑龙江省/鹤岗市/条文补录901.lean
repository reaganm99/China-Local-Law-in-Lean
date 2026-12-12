import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第十七条（节选）　市人民代表大会有权改变常务委员会制定的不适当的地方性法规。
主体权利行使
-/
def check_b2cfa1cf6481_17 : Rule := ⟨.right, none, some "市人民代表大会", "改变常务委员会制定的不适当的地方性法规"⟩
theorem rule_b2cfa1cf6481_17 (x : Request) :
    basis check_b2cfa1cf6481_17 x = .entitled ↔ established check_b2cfa1cf6481_17 x :=
  basis_iff check_b2cfa1cf6481_17 x
example : tests check_b2cfa1cf6481_17 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第七十条（节选）　公民、法人及其他组织要求对地方性法规进行解释的，可以向常务委员会法制工作机构提出建议。
条件许可行为
-/
def check_b2cfa1cf6481_70 : Rule := ⟨.may, some "公民、法人及其他组织要求对地方性法规进行解释的", none, "向常务委员会法制工作机构提出建议"⟩
theorem rule_b2cfa1cf6481_70 (x : Request) :
    basis check_b2cfa1cf6481_70 x = .allowed ↔ established check_b2cfa1cf6481_70 x :=
  basis_iff check_b2cfa1cf6481_70 x
example : tests check_b2cfa1cf6481_70 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第七十六条（节选）　专门委员会、常务委员会工作机构在审查、研究中认为市人民政府制定的规章及规范性文件同宪法、法律、行政法规、本省省级地方性法规和本市地方性法规相抵触的，可以向制定机关提出书面审查意见、研究意见；
条件许可行为
-/
def check_b2cfa1cf6481_76 : Rule := ⟨.may, some "专门委员会、常务委员会工作机构在审查、研究中认为市人民政府制定的规章及规范性文件同宪法、法律、行政法规、本省省级地方性法规和本市地方性法规相抵触的", none, "向制定机关提出书面审查意见、研究意见"⟩
theorem rule_b2cfa1cf6481_76 (x : Request) :
    basis check_b2cfa1cf6481_76 x = .allowed ↔ established check_b2cfa1cf6481_76 x :=
  basis_iff check_b2cfa1cf6481_76 x
example : tests check_b2cfa1cf6481_76 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第八十条（节选）　有关专门委员会、常务委员会法制工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_b2cfa1cf6481_80 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会法制工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_b2cfa1cf6481_80 (x : Request) :
    basis check_b2cfa1cf6481_80 x = .allowed ↔ established check_b2cfa1cf6481_80 x :=
  basis_iff check_b2cfa1cf6481_80 x
example : tests check_b2cfa1cf6481_80 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤岗市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487
原文节选
第十八条（节选）　对重要区域内的建筑、公共空间的形态、布局和景观控制等需要作出特别规定的，城乡规划主管部门可以组织编制详细规划层次的城市设计。
条件许可行为
-/
def check_f83da281729f_18 : Rule := ⟨.may, some "对重要区域内的建筑、公共空间的形态、布局和景观控制等需要作出特别规定的", some "城乡规划主管部门", "组织编制详细规划层次的城市设计"⟩
theorem rule_f83da281729f_18 (x : Request) :
    basis check_f83da281729f_18 x = .allowed ↔ established check_f83da281729f_18 x :=
  basis_iff check_f83da281729f_18 x
example : tests check_f83da281729f_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《鹤岗市城市公共厕所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
原文节选
第十八条（节选）　城市公厕行政主管部门可以对城市公厕的服务质量进行评星定级。
主体许可行为
-/
def check_1f9db7944e8a_18 : Rule := ⟨.may, none, some "城市公厕行政主管部门", "对城市公厕的服务质量进行评星定级"⟩
theorem rule_1f9db7944e8a_18 (x : Request) :
    basis check_1f9db7944e8a_18 x = .allowed ↔ established check_1f9db7944e8a_18 x :=
  basis_iff check_1f9db7944e8a_18 x
example : tests check_1f9db7944e8a_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
