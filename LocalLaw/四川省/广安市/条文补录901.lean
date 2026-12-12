import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第十四条（节选）　国家机关、社会组织、企业事业单位和公民可以向常务委员会提出制定、修改或者废止地方性法规的建议。
主体许可行为
-/
def check_a86f31bf00d7_14 : Rule := ⟨.may, none, some "国家机关、社会组织、企业事业单位和公民", "向常务委员会提出制定、修改或者废止地方性法规的建议"⟩
theorem rule_a86f31bf00d7_14 (x : Request) :
    basis check_a86f31bf00d7_14 x = .allowed ↔ established check_a86f31bf00d7_14 x :=
  basis_iff check_a86f31bf00d7_14 x
example : tests check_a86f31bf00d7_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六十四条（节选）　地方性法规实施两年后，有关专门委员会、常务委员会办事工作机构可以组织市人大代表、专家学者和执法部门等对地方性法规进行立法后评估。
条件许可行为
-/
def check_a86f31bf00d7_64 : Rule := ⟨.may, some "地方性法规实施两年后", some "有关专门委员会、常务委员会办事工作机构", "组织市人大代表、专家学者和执法部门等对地方性法规进行立法后评估"⟩
theorem rule_a86f31bf00d7_64 (x : Request) :
    basis check_a86f31bf00d7_64 x = .allowed ↔ established check_a86f31bf00d7_64 x :=
  basis_iff check_a86f31bf00d7_64 x
example : tests check_a86f31bf00d7_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广安市城市公共汽车客运安全规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422
原文节选
第六条（节选）　城市公共汽车运营企业可以在公共汽车车厢驾驶区附近设置安全劝导座位。
主体许可行为
-/
def check_8c036ffcaf24_6 : Rule := ⟨.may, none, some "城市公共汽车运营企业", "在公共汽车车厢驾驶区附近设置安全劝导座位"⟩
theorem rule_8c036ffcaf24_6 (x : Request) :
    basis check_8c036ffcaf24_6 x = .allowed ↔ established check_8c036ffcaf24_6 x :=
  basis_iff check_8c036ffcaf24_6 x
example : tests check_8c036ffcaf24_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第三十条（节选）　市、县级人民政府及有关部门可以通过购买服务、公开招募等方式组建文明行为劝导队伍。
主体许可行为
-/
def check_f7999c9f8478_30 : Rule := ⟨.may, none, some "市、县级人民政府及有关部门", "通过购买服务、公开招募等方式组建文明行为劝导队伍"⟩
theorem rule_f7999c9f8478_30 (x : Request) :
    basis check_f7999c9f8478_30 x = .allowed ↔ established check_f7999c9f8478_30 x :=
  basis_iff check_f7999c9f8478_30 x
example : tests check_f7999c9f8478_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
