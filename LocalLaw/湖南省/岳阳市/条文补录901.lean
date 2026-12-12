import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第五十一条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_0cdb35d78054_51 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作委员会", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_0cdb35d78054_51 (x : Request) :
    basis check_0cdb35d78054_51 x = .allowed ↔ established check_0cdb35d78054_51 x :=
  basis_iff check_0cdb35d78054_51 x
example : tests check_0cdb35d78054_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《岳阳市危险货物道路运输站场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce
原文节选
第四条（节选）　市、县（市、区）人民政府可以采取政策优惠、财政补贴、与企业合作等方式引导社会资本投资建设危货站（场）。
主体许可行为
-/
def check_8054b392227b_4 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "采取政策优惠、财政补贴、与企业合作等方式引导社会资本投资建设危货站（场）"⟩
theorem rule_8054b392227b_4 (x : Request) :
    basis check_8054b392227b_4 x = .allowed ↔ established check_8054b392227b_4 x :=
  basis_iff check_8054b392227b_4 x
example : tests check_8054b392227b_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《岳阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963becf24ace
原文节选
第三十一条（节选）　市人民政府确定的行政执法部门可以委托具有管理公共事务职能的组织实施处罚。
主体许可行为
-/
def check_b11a3c6d4e53_31 : Rule := ⟨.may, none, some "市人民政府确定的行政执法部门", "委托具有管理公共事务职能的组织实施处罚"⟩
theorem rule_b11a3c6d4e53_31 (x : Request) :
    basis check_b11a3c6d4e53_31 x = .allowed ↔ established check_b11a3c6d4e53_31 x :=
  basis_iff check_b11a3c6d4e53_31 x
example : tests check_b11a3c6d4e53_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
