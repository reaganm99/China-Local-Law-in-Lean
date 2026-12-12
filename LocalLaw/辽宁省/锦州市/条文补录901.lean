import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第六十九条（节选）　有关的专门委员会和常务委员会工作机构、办事机构可以组织对地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_66e50e816a9c_69 : Rule := ⟨.may, none, some "有关的专门委员会和常务委员会工作机构、办事机构", "组织对地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_66e50e816a9c_69 (x : Request) :
    basis check_66e50e816a9c_69 x = .allowed ↔ established check_66e50e816a9c_69 x :=
  basis_iff check_66e50e816a9c_69 x
example : tests check_66e50e816a9c_69 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第六条（节选）　单位和个人有权对危害红色资源的行为进行劝阻、投诉、举报。
主体权利行使
-/
def check_5de7790272c4_6 : Rule := ⟨.right, none, some "单位和个人", "对危害红色资源的行为进行劝阻、投诉、举报"⟩
theorem rule_5de7790272c4_6 (x : Request) :
    basis check_5de7790272c4_6 x = .entitled ↔ established check_5de7790272c4_6 x :=
  basis_iff check_5de7790272c4_6 x
example : tests check_5de7790272c4_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《锦州市违法建设治理规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7
原文节选
第四条（节选）　当事人拒不停止建设、逾期不改正或者不拆除的，市、县（市、区）人民政府可以责成有关部门依法采取查封施工现场、强制拆除等措施。
条件许可行为
-/
def check_51c1307cb046_4 : Rule := ⟨.may, some "当事人拒不停止建设、逾期不改正或者不拆除的", some "市、县（市、区）人民政府", "责成有关部门依法采取查封施工现场、强制拆除等措施"⟩
theorem rule_51c1307cb046_4 (x : Request) :
    basis check_51c1307cb046_4 x = .allowed ↔ established check_51c1307cb046_4 x :=
  basis_iff check_51c1307cb046_4 x
example : tests check_51c1307cb046_4 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
