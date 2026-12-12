import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第四十九条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_a4f0c10d137c_49 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作委员会", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_a4f0c10d137c_49 (x : Request) :
    basis check_a4f0c10d137c_49 x = .allowed ↔ established check_a4f0c10d137c_49 x :=
  basis_iff check_a4f0c10d137c_49 x
example : tests check_a4f0c10d137c_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郴州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390
原文节选
第二十三条（节选）　通过核实的，可以向不动产登记部门申请办理不动产登记。
条件许可行为
-/
def check_52d8074c8eb8_23 : Rule := ⟨.may, some "通过核实的", none, "向不动产登记部门申请办理不动产登记"⟩
theorem rule_52d8074c8eb8_23 (x : Request) :
    basis check_52d8074c8eb8_23 x = .allowed ↔ established check_52d8074c8eb8_23 x :=
  basis_iff check_52d8074c8eb8_23 x
example : tests check_52d8074c8eb8_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十六条（节选）　历史建筑保护责任人履行历史建筑保护责任的，可以向县（市、区）人民政府申请修缮补助。
条件许可行为
-/
def check_4b5aa0d8d87f_26 : Rule := ⟨.may, some "历史建筑保护责任人履行历史建筑保护责任的", none, "向县（市、区）人民政府申请修缮补助"⟩
theorem rule_4b5aa0d8d87f_26 (x : Request) :
    basis check_4b5aa0d8d87f_26 x = .allowed ↔ established check_4b5aa0d8d87f_26 x :=
  basis_iff check_4b5aa0d8d87f_26 x
example : tests check_4b5aa0d8d87f_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第九条（节选）　市、县（市、区）人民政府可以对提供居家养老服务的村民委员会、农村集体经济组织给予补贴。
主体许可行为
-/
def check_422c45febc0c_9 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "对提供居家养老服务的村民委员会、农村集体经济组织给予补贴"⟩
theorem rule_422c45febc0c_9 (x : Request) :
    basis check_422c45febc0c_9 x = .allowed ↔ established check_422c45febc0c_9 x :=
  basis_iff check_422c45febc0c_9 x
example : tests check_422c45febc0c_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郴州市苏仙岭—万华岩风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8
原文节选
第三十六条（节选）　有关部门可以依法委托苏仙岭―万华岩风景名胜区管理机构实施处罚。
主体许可行为
-/
def check_2e11101802d3_36 : Rule := ⟨.may, none, some "有关部门", "依法委托苏仙岭―万华岩风景名胜区管理机构实施处罚"⟩
theorem rule_2e11101802d3_36 (x : Request) :
    basis check_2e11101802d3_36 x = .allowed ↔ established check_2e11101802d3_36 x :=
  basis_iff check_2e11101802d3_36 x
example : tests check_2e11101802d3_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《郴州野外用火管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808
原文节选
第三条（节选）　县（市、区）人民政府可以委托乡镇人民政府、街道办事处审批森林防火区野外用火。
主体许可行为
-/
def check_195b8d762a95_3 : Rule := ⟨.may, none, some "县（市、区）人民政府", "委托乡镇人民政府、街道办事处审批森林防火区野外用火"⟩
theorem rule_195b8d762a95_3 (x : Request) :
    basis check_195b8d762a95_3 x = .allowed ↔ established check_195b8d762a95_3 x :=
  basis_iff check_195b8d762a95_3 x
example : tests check_195b8d762a95_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
