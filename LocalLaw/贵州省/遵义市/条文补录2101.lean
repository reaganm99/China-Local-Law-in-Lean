import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十九条（节选）　对辖区内的文物保护单位、历史建筑开展日常巡查管护存在交通不便等情形的，乡镇人民政府和街道办事处可以通过购买服务等方式，聘用保护员，加强对辖区内文物保护单位、历史建筑的保护。
许可条件与方式
-/
def check_44cd8f29d895_29 : Rule := ⟨.may, some "对辖区内的文物保护单位、历史建筑开展日常巡查管护存在交通不便等情形的", some "乡镇人民政府和街道办事处", .method "通过购买服务等方式", "聘用保护员，加强对辖区内文物保护单位、历史建筑的保护"⟩
theorem rule_44cd8f29d895_29 (e : Evidence) :
    review check_44cd8f29d895_29 e = .allowed ↔ established check_44cd8f29d895_29 e :=
  established_iff check_44cd8f29d895_29 e
example : tests check_44cd8f29d895_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c7e10180260
原文节选
第二十六条（节选）　市、县级人民政府可以通过购买服务、运营补贴等方式，支持社会力量提供居家养老服务，重点安排生活照料、康复护理、医疗保健等项目，优先保障高龄、特殊困难老年人服务需求。
许可条件与方式
-/
def check_512b1c21eed5_26 : Rule := ⟨.may, none, some "市、县级人民政府", .method "通过购买服务、运营补贴等方式", "支持社会力量提供居家养老服务，重点安排生活照料、康复护理、医疗保健等项目，优先保障高龄、特殊困难老年人服务需求"⟩
theorem rule_512b1c21eed5_26 (e : Evidence) :
    review check_512b1c21eed5_26 e = .allowed ↔ established check_512b1c21eed5_26 e :=
  established_iff check_512b1c21eed5_26 e
example : tests check_512b1c21eed5_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第二十二条（节选）　自然资源、交通运输、文化和旅游（文物）等部门在制作路标指引、开发公众服务平台、建设公共交通站台时，可以融入并规范使用红色元素，传承弘扬红色文化。
许可条件与完整事项
-/
def check_450d4ff73c7e_22 : Rule := ⟨.may, some "自然资源、交通运输、文化和旅游（文物）等部门在制作路标指引、开发公众服务平台、建设公共交通站台时", none, .none, "融入并规范使用红色元素，传承弘扬红色文化"⟩
theorem rule_450d4ff73c7e_22 (e : Evidence) :
    review check_450d4ff73c7e_22 e = .allowed ↔ established check_450d4ff73c7e_22 e :=
  established_iff check_450d4ff73c7e_22 e
example : tests check_450d4ff73c7e_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
