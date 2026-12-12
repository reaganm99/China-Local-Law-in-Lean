import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第二十条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_611093d40eb6_20 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_611093d40eb6_20 (e : Evidence) :
    review check_611093d40eb6_20 e = .allowed ↔ established check_611093d40eb6_20 e :=
  established_iff check_611093d40eb6_20 e
example : tests check_611093d40eb6_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第三十八条（节选）　根据需要，可以要求有关机关、组织派有关负责人说明情况。
许可条件与完整事项
-/
def check_611093d40eb6_38 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人说明情况"⟩
theorem rule_611093d40eb6_38 (e : Evidence) :
    review check_611093d40eb6_38 e = .allowed ↔ established check_611093d40eb6_38 e :=
  established_iff check_611093d40eb6_38 e
example : tests check_611093d40eb6_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第五十七条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究，予以答复。
许可条件与完整事项
-/
def check_611093d40eb6_57 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .none, "对地方性法规有关具体问题的询问进行研究，予以答复"⟩
theorem rule_611093d40eb6_57 (e : Evidence) :
    review check_611093d40eb6_57 e = .allowed ↔ established check_611093d40eb6_57 e :=
  established_iff check_611093d40eb6_57 e
example : tests check_611093d40eb6_57 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第七十二条（节选）　常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_611093d40eb6_72 : Rule := ⟨.may, some "常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_611093d40eb6_72 (e : Evidence) :
    review check_611093d40eb6_72 e = .allowed ↔ established check_611093d40eb6_72 e :=
  established_iff check_611093d40eb6_72 e
example : tests check_611093d40eb6_72 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
