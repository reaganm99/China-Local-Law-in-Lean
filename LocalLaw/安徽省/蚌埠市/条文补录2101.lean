import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《蚌埠市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a2ed4380704
原文节选
第三十条（节选）　市、县（区）人民代表大会常务委员会可以采取听取和审议专项工作报告、开展执法检查、专题询问、质询、作出决议决定和组织人大代表视察等方式，督促同级人民政府及其有关部门依法履职，推动营商环境不断优化。
许可条件与方式
-/
def check_5888c4d61225_30 : Rule := ⟨.may, none, some "市、县（区）人民代表大会常务委员会", .method "采取听取和审议专项工作报告、开展执法检查、专题询问、质询、作出决议决定和组织人大代表视察等方式", "督促同级人民政府及其有关部门依法履职，推动营商环境不断优化"⟩
theorem rule_5888c4d61225_30 (e : Evidence) :
    review check_5888c4d61225_30 e = .allowed ↔ established check_5888c4d61225_30 e :=
  established_iff check_5888c4d61225_30 e
example : tests check_5888c4d61225_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第五条（节选）　市人民政府可以根据经济社会发展水平和生活垃圾特性，对生活垃圾分类投放、收集方式和处置利用予以调整。
许可条件与完整事项
-/
def check_d3ef94b8b963_5 : Rule := ⟨.may, none, some "市人民政府", .none, "根据经济社会发展水平和生活垃圾特性，对生活垃圾分类投放、收集方式和处置利用予以调整"⟩
theorem rule_d3ef94b8b963_5 (e : Evidence) :
    review check_d3ef94b8b963_5 e = .allowed ↔ established check_d3ef94b8b963_5 e :=
  established_iff check_d3ef94b8b963_5 e
example : tests check_d3ef94b8b963_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《蚌埠市城市管理执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba613c839601614621a1330016
原文节选
第十六条（节选）　城市管理行政执法部门和有关行政管理部门可以将当事人违法信息录入信用信息系统，根据国家有关规定进行失信惩戒。
许可条件与完整事项
-/
def check_4f39c0c07268_16 : Rule := ⟨.may, none, some "城市管理行政执法部门和有关行政管理部门", .none, "将当事人违法信息录入信用信息系统，根据国家有关规定进行失信惩戒"⟩
theorem rule_4f39c0c07268_16 (e : Evidence) :
    review check_4f39c0c07268_16 e = .allowed ↔ established check_4f39c0c07268_16 e :=
  established_iff check_4f39c0c07268_16 e
example : tests check_4f39c0c07268_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
