import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十四条（节选）　市、县级人民政府可以建立旅游民宿等级评定奖励机制，对获得等级的旅游民宿给予奖励。
许可条件与完整事项
-/
def check_9d97705d184e_14 : Rule := ⟨.may, none, some "市、县级人民政府", .none, "建立旅游民宿等级评定奖励机制，对获得等级的旅游民宿给予奖励"⟩
theorem rule_9d97705d184e_14 (e : Evidence) :
    review check_9d97705d184e_14 e = .allowed ↔ established check_9d97705d184e_14 e :=
  established_iff check_9d97705d184e_14 e
example : tests check_9d97705d184e_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第二十条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_95b01c94bf01_20 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_95b01c94bf01_20 (e : Evidence) :
    review check_95b01c94bf01_20 e = .allowed ↔ established check_95b01c94bf01_20 e :=
  established_iff check_95b01c94bf01_20 e
example : tests check_95b01c94bf01_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第五十六条（节选）　常务委员会法制工作机构可以对地方性法规有关适用中具体问题的询问进行研究，予以答复。
许可条件与完整事项
-/
def check_95b01c94bf01_56 : Rule := ⟨.may, none, some "常务委员会法制工作机构", .none, "对地方性法规有关适用中具体问题的询问进行研究，予以答复"⟩
theorem rule_95b01c94bf01_56 (e : Evidence) :
    review check_95b01c94bf01_56 e = .allowed ↔ established check_95b01c94bf01_56 e :=
  established_iff check_95b01c94bf01_56 e
example : tests check_95b01c94bf01_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第六十七条（节选）　市人民代表大会常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_95b01c94bf01_67 : Rule := ⟨.may, some "市人民代表大会常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_95b01c94bf01_67 (e : Evidence) :
    review check_95b01c94bf01_67 e = .allowed ↔ established check_95b01c94bf01_67 e :=
  established_iff check_95b01c94bf01_67 e
example : tests check_95b01c94bf01_67 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
