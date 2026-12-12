import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《阳江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cb0c9785144
原文节选
第十九条（节选）　投标人可以选择银行保函、保证保险和融资性担保公司担保等方式提交投标保证金和履约保证金。
主体许可行为
-/
def check_04431e27f7f3_19 : Rule := ⟨.may, none, some "投标人", "选择银行保函、保证保险和融资性担保公司担保等方式提交投标保证金和履约保证金"⟩
theorem rule_04431e27f7f3_19 (x : Request) :
    basis check_04431e27f7f3_19 x = .allowed ↔ established check_04431e27f7f3_19 x :=
  basis_iff check_04431e27f7f3_19 x
example : tests check_04431e27f7f3_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e76c02800f8
原文节选
第十二条（节选）　生态环境等负有扬尘污染防治监督管理职责的部门可以组织开展联合执法检查。
主体许可行为
-/
def check_d72094e7abe1_12 : Rule := ⟨.may, none, some "生态环境等负有扬尘污染防治监督管理职责的部门", "组织开展联合执法检查"⟩
theorem rule_d72094e7abe1_12 (x : Request) :
    basis check_d72094e7abe1_12 x = .allowed ↔ established check_d72094e7abe1_12 x :=
  basis_iff check_d72094e7abe1_12 x
example : tests check_d72094e7abe1_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第二十八条（节选）　任何单位和个人有权向生态环境主管部门或者其他负有生态环境监督管理职责的部门举报畜禽养殖污染行为。
主体权利行使
-/
def check_7819ce498627_28 : Rule := ⟨.right, none, some "任何单位和个人", "向生态环境主管部门或者其他负有生态环境监督管理职责的部门举报畜禽养殖污染行为"⟩
theorem rule_7819ce498627_28 (x : Request) :
    basis check_7819ce498627_28 x = .entitled ↔ established check_7819ce498627_28 x :=
  basis_iff check_7819ce498627_28 x
example : tests check_7819ce498627_28 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
