import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第二十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见；
许可条件与完整事项
-/
def check_465b776b4f52_24 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_465b776b4f52_24 (e : Evidence) :
    review check_465b776b4f52_24 e = .allowed ↔ established check_465b776b4f52_24 e :=
  established_iff check_465b776b4f52_24 e
example : tests check_465b776b4f52_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十一条（节选）　市、县（市、区）精神文明建设工作机构可以设立统一的不文明行为曝光平台，建立治理不文明行为的曝光机制，以适当的方式进行曝光。
许可条件与完整事项
-/
def check_d06fbeb054ee_21 : Rule := ⟨.may, none, some "市、县（市、区）精神文明建设工作机构", .none, "设立统一的不文明行为曝光平台，建立治理不文明行为的曝光机制，以适当的方式进行曝光"⟩
theorem rule_d06fbeb054ee_21 (e : Evidence) :
    review check_d06fbeb054ee_21 e = .allowed ↔ established check_d06fbeb054ee_21 e :=
  established_iff check_d06fbeb054ee_21 e
example : tests check_d06fbeb054ee_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第八条（节选）　湘潭市人民政府可以与长沙市人民政府、娄底市人民政府建立维修养护、水资源配置、水源水域保护、划界确权、联合执法、文化旅游等区域协同机制，促进灌区工程管理保护的统一性和科学性。
许可条件与完整事项
-/
def check_21aae30947d7_8 : Rule := ⟨.may, none, some "湘潭市人民政府", .none, "与长沙市人民政府、娄底市人民政府建立维修养护、水资源配置、水源水域保护、划界确权、联合执法、文化旅游等区域协同机制，促进灌区工程管理保护的统一性和科学性"⟩
theorem rule_21aae30947d7_8 (e : Evidence) :
    review check_21aae30947d7_8 e = .allowed ↔ established check_21aae30947d7_8 e :=
  established_iff check_21aae30947d7_8 e
example : tests check_21aae30947d7_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
