import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第二十二条（节选）　市、区人民政府可以依托城址建立遗址公园和遗址博物馆等，形成具有收藏、保护、参观、交流、教育、科研和服务等功能的公共空间。
许可条件与完整事项
-/
def check_ad708deb756c_22 : Rule := ⟨.may, none, some "市、区人民政府", .none, "依托城址建立遗址公园和遗址博物馆等，形成具有收藏、保护、参观、交流、教育、科研和服务等功能的公共空间"⟩
theorem rule_ad708deb756c_22 (e : Evidence) :
    review check_ad708deb756c_22 e = .allowed ↔ established check_ad708deb756c_22 e :=
  established_iff check_ad708deb756c_22 e
example : tests check_ad708deb756c_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第七条（节选）　市人民政府可以根据城市管理实际需要，依法对城市管理和执法有关事项进行调整，并向社会公布。
许可条件与依据
-/
def check_3bc1c66bd82d_7 : Rule := ⟨.may, none, some "市人民政府", .basis "根据城市管理实际需要", "依法对城市管理和执法有关事项进行调整，并向社会公布"⟩
theorem rule_3bc1c66bd82d_7 (e : Evidence) :
    review check_3bc1c66bd82d_7 e = .allowed ↔ established check_3bc1c66bd82d_7 e :=
  established_iff check_3bc1c66bd82d_7 e
example : tests check_3bc1c66bd82d_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
