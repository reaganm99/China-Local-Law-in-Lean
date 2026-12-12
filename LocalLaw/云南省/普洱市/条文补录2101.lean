import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第二十三条（节选）　有关委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_d7c735d0cee7_23 : Rule := ⟨.may, some "有关委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_d7c735d0cee7_23 (e : Evidence) :
    review check_d7c735d0cee7_23 e = .allowed ↔ established check_d7c735d0cee7_23 e :=
  established_iff check_d7c735d0cee7_23 e
example : tests check_d7c735d0cee7_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第三十四条（节选）　根据需要，可以要求有关机关、组织派人说明情况。
许可条件与完整事项
-/
def check_d7c735d0cee7_34 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派人说明情况"⟩
theorem rule_d7c735d0cee7_34 (e : Evidence) :
    review check_d7c735d0cee7_34 e = .allowed ↔ established check_d7c735d0cee7_34 e :=
  established_iff check_d7c735d0cee7_34 e
example : tests check_d7c735d0cee7_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《普洱市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04
原文节选
第五十二条（节选）　法制工作委员会可以对有关地方性法规具体问题的询问进行研究并予以答复，同时报常务委员会备案。
许可条件与完整事项
-/
def check_d7c735d0cee7_52 : Rule := ⟨.may, none, some "法制工作委员会", .none, "对有关地方性法规具体问题的询问进行研究并予以答复，同时报常务委员会备案"⟩
theorem rule_d7c735d0cee7_52 (e : Evidence) :
    review check_d7c735d0cee7_52 e = .allowed ↔ established check_d7c735d0cee7_52 e :=
  established_iff check_d7c735d0cee7_52 e
example : tests check_d7c735d0cee7_52 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第十条（节选）　市、县（区）人民政府可以通过购买、置换、租赁等方式，将本行政区域内闲置的设施，优先改造为养老服务设施。
许可条件与方式
-/
def check_0e62bd00764a_10 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "通过购买、置换、租赁等方式", "将本行政区域内闲置的设施，优先改造为养老服务设施"⟩
theorem rule_0e62bd00764a_10 (e : Evidence) :
    review check_0e62bd00764a_10 e = .allowed ↔ established check_0e62bd00764a_10 e :=
  established_iff check_0e62bd00764a_10 e
example : tests check_0e62bd00764a_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《普洱市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637
原文节选
第十三条（节选）　因重大公共基础设施建设等特殊需要，县（区）人民政府水行政主管部门可以在保留区内划定可采区，经市人民政府水行政主管部门审查同意，报本级人民政府批准后向社会公告。
许可条件与完整事项
-/
def check_4f12ed2a15e7_13 : Rule := ⟨.may, some "因重大公共基础设施建设等特殊需要", some "县（区）人民政府水行政主管部门", .none, "在保留区内划定可采区，经市人民政府水行政主管部门审查同意，报本级人民政府批准后向社会公告"⟩
theorem rule_4f12ed2a15e7_13 (e : Evidence) :
    review check_4f12ed2a15e7_13 e = .allowed ↔ established check_4f12ed2a15e7_13 e :=
  established_iff check_4f12ed2a15e7_13 e
example : tests check_4f12ed2a15e7_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
