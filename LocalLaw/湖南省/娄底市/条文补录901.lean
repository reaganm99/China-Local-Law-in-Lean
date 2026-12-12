import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第四十九条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作委员会可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_c7b1e84ae1de_49 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会法制工作委员会", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_c7b1e84ae1de_49 (x : Request) :
    basis check_c7b1e84ae1de_49 x = .allowed ↔ established check_c7b1e84ae1de_49 x :=
  basis_iff check_c7b1e84ae1de_49 x
example : tests check_c7b1e84ae1de_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《娄底市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f316b5653f54
原文节选
第三条（节选）　市、县（市、区）人民政府有关工作部门可以依法将与农村人居环境治理有关的行政处罚权委托乡镇人民政府行使。
主体许可行为
-/
def check_27f368b6d440_3 : Rule := ⟨.may, none, some "市、县（市、区）人民政府有关工作部门", "依法将与农村人居环境治理有关的行政处罚权委托乡镇人民政府行使"⟩
theorem rule_27f368b6d440_3 (x : Request) :
    basis check_27f368b6d440_3 x = .allowed ↔ established check_27f368b6d440_3 x :=
  basis_iff check_27f368b6d440_3 x
example : tests check_27f368b6d440_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第六条（节选）　村民委员会可以设立住房建设协管员。
主体许可行为
-/
def check_a48e59a5e5f7_6 : Rule := ⟨.may, none, some "村民委员会", "设立住房建设协管员"⟩
theorem rule_a48e59a5e5f7_6 (x : Request) :
    basis check_a48e59a5e5f7_6 x = .allowed ↔ established check_a48e59a5e5f7_6 x :=
  basis_iff check_a48e59a5e5f7_6 x
example : tests check_a48e59a5e5f7_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《娄底市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f3173e5b3f55
原文节选
第九条（节选）　市、县（市、区）人民政府可以在标准范围内制定宅基地户的认定及具体使用标准。
主体许可行为
-/
def check_a48e59a5e5f7_9 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "在标准范围内制定宅基地户的认定及具体使用标准"⟩
theorem rule_a48e59a5e5f7_9 (x : Request) :
    basis check_a48e59a5e5f7_9 x = .allowed ↔ established check_a48e59a5e5f7_9 x :=
  basis_iff check_a48e59a5e5f7_9 x
example : tests check_a48e59a5e5f7_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
