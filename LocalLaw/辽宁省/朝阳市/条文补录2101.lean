import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第十八条（节选）　市人民代表大会法制委员会（以下简称法制委员会）和常务委员会法制工作机构可以提前介入，了解情况，掌握进度。
许可条件与完整事项
-/
def check_a4c7a87c16d3_18 : Rule := ⟨.may, none, some "市人民代表大会法制委员会（以下简称法制委员会）和常务委员会法制工作机构", .none, "提前介入，了解情况，掌握进度"⟩
theorem rule_a4c7a87c16d3_18 (e : Evidence) :
    review check_a4c7a87c16d3_18 e = .allowed ↔ established check_a4c7a87c16d3_18 e :=
  established_iff check_a4c7a87c16d3_18 e
example : tests check_a4c7a87c16d3_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第二十六条（节选）　有关的专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_a4c7a87c16d3_26 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_a4c7a87c16d3_26 (e : Evidence) :
    review check_a4c7a87c16d3_26 e = .allowed ↔ established check_a4c7a87c16d3_26 e :=
  established_iff check_a4c7a87c16d3_26 e
example : tests check_a4c7a87c16d3_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第七十条（节选）　市人民政府、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市）区人民代表大会常务委员会可以向常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_a4c7a87c16d3_70 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县（市）区人民代表大会常务委员会", .none, "向常务委员会提出地方性法规解释要求"⟩
theorem rule_a4c7a87c16d3_70 (e : Evidence) :
    review check_a4c7a87c16d3_70 e = .allowed ↔ established check_a4c7a87c16d3_70 e :=
  established_iff check_a4c7a87c16d3_70 e
example : tests check_a4c7a87c16d3_70 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第七十六条（节选）　地方性法规根据内容需要，可以分章、节、条、款、项、目。
许可条件与完整事项
-/
def check_a4c7a87c16d3_76 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分章、节、条、款、项、目"⟩
theorem rule_a4c7a87c16d3_76 (e : Evidence) :
    review check_a4c7a87c16d3_76 e = .allowed ↔ established check_a4c7a87c16d3_76 e :=
  established_iff check_a4c7a87c16d3_76 e
example : tests check_a4c7a87c16d3_76 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《朝阳市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bdb1983c7b3a
原文节选
第三十九条（节选）　市、县（市）区人民政府及其有关部门可以通过购买服务、政策指导等方式，支持社会信用服务组织参与社会信用体系建设。
许可条件与方式
-/
def check_a432044acb04_39 : Rule := ⟨.may, none, some "市、县（市）区人民政府及其有关部门", .method "通过购买服务、政策指导等方式", "支持社会信用服务组织参与社会信用体系建设"⟩
theorem rule_a432044acb04_39 (e : Evidence) :
    review check_a432044acb04_39 e = .allowed ↔ established check_a432044acb04_39 e :=
  established_iff check_a432044acb04_39 e
example : tests check_a432044acb04_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
