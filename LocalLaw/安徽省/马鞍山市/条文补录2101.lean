import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十三条（节选）　市、县（区）人民政府可以通过购置、置换、租赁、收回等方式，将本行政区域内闲置的办公用房、厂房、学校、培训中心、宾馆、疗养院、医院、商业设施等场所，改造为养老服务设施。
许可条件与方式
-/
def check_9fdd23174186_13 : Rule := ⟨.may, none, some "市、县（区）人民政府", .method "通过购置、置换、租赁、收回等方式", "将本行政区域内闲置的办公用房、厂房、学校、培训中心、宾馆、疗养院、医院、商业设施等场所，改造为养老服务设施"⟩
theorem rule_9fdd23174186_13 (e : Evidence) :
    review check_9fdd23174186_13 e = .allowed ↔ established check_9fdd23174186_13 e :=
  established_iff check_9fdd23174186_13 e
example : tests check_9fdd23174186_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第三十条（节选）　村（居）民委员会、业主委员会、行业协会等在依法组织制定居民公约、村规民约、管理规约、行业协会章程时，可以对文明行为相关内容予以具体约定，督促成员共同遵守。
许可条件与完整事项
-/
def check_7a374cbff06e_30 : Rule := ⟨.may, some "村（居）民委员会、业主委员会、行业协会等在依法组织制定居民公约、村规民约、管理规约、行业协会章程时", none, .none, "对文明行为相关内容予以具体约定，督促成员共同遵守"⟩
theorem rule_7a374cbff06e_30 (e : Evidence) :
    review check_7a374cbff06e_30 e = .allowed ↔ established check_7a374cbff06e_30 e :=
  established_iff check_7a374cbff06e_30 e
example : tests check_7a374cbff06e_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二十二条（节选）　管理责任人可以聘请生活垃圾分类指导员，宣传生活垃圾分类知识，指导开展生活垃圾分类投放。
许可条件与完整事项
-/
def check_4bf8addc7eae_22 : Rule := ⟨.may, none, some "管理责任人", .none, "聘请生活垃圾分类指导员，宣传生活垃圾分类知识，指导开展生活垃圾分类投放"⟩
theorem rule_4bf8addc7eae_22 (e : Evidence) :
    review check_4bf8addc7eae_22 e = .allowed ↔ established check_4bf8addc7eae_22 e :=
  established_iff check_4bf8addc7eae_22 e
example : tests check_4bf8addc7eae_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
