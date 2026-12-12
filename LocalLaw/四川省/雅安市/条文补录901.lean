import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第八条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规。
主体许可行为
-/
def check_6a796ffe9ec2_8 : Rule := ⟨.may, none, some "市人民代表大会及其常务委员会", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规"⟩
theorem rule_6a796ffe9ec2_8 (x : Request) :
    basis check_6a796ffe9ec2_8 x = .allowed ↔ established check_6a796ffe9ec2_8 x :=
  basis_iff check_6a796ffe9ec2_8 x
example : tests check_6a796ffe9ec2_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第十三条（节选）　国家机关、社会团体、企业事业组织以及公民可以向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_6a796ffe9ec2_13 : Rule := ⟨.may, none, some "国家机关、社会团体、企业事业组织以及公民", "向市人民代表大会常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_6a796ffe9ec2_13 (x : Request) :
    basis check_6a796ffe9ec2_13 x = .allowed ↔ established check_6a796ffe9ec2_13 x :=
  basis_iff check_6a796ffe9ec2_13 x
example : tests check_6a796ffe9ec2_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第二十一条（节选）　市人民代表大会常务委员会主任会议提出地方性法规案的，可以决定交由有关的专门委员会或者常务委员会工作机构组织起草。
条件许可行为
-/
def check_6a796ffe9ec2_21 : Rule := ⟨.may, some "市人民代表大会常务委员会主任会议提出地方性法规案的", none, "决定交由有关的专门委员会或者常务委员会工作机构组织起草"⟩
theorem rule_6a796ffe9ec2_21 (x : Request) :
    basis check_6a796ffe9ec2_21 x = .allowed ↔ established check_6a796ffe9ec2_21 x :=
  basis_iff check_6a796ffe9ec2_21 x
example : tests check_6a796ffe9ec2_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第六十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中的重要制度进行立法后评估。
主体许可行为
-/
def check_6a796ffe9ec2_64 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中的重要制度进行立法后评估"⟩
theorem rule_6a796ffe9ec2_64 (x : Request) :
    basis check_6a796ffe9ec2_64 x = .allowed ↔ established check_6a796ffe9ec2_64 x :=
  basis_iff check_6a796ffe9ec2_64 x
example : tests check_6a796ffe9ec2_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第十条（节选）　自主管理委员会可以设主任、副主任。
主体许可行为
-/
def check_4242d7f52e37_10 : Rule := ⟨.may, none, some "自主管理委员会", "设主任、副主任"⟩
theorem rule_4242d7f52e37_10 (x : Request) :
    basis check_4242d7f52e37_10 x = .allowed ↔ established check_4242d7f52e37_10 x :=
  basis_iff check_4242d7f52e37_10 x
example : tests check_4242d7f52e37_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
