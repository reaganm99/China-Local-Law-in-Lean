import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第二十三条（节选）　职工代表大会根据需要，可以设立职工代表提案、劳动竞赛合理化建议、工资福利、劳动保护监督、民主评议、规章制度、平等协商等专门委员会（小组），组织职工代表开展民主管理专项活动，办理职工代表大会交办的事项。
许可条件与完整事项
-/
def check_450c1c9ee4cc_23 : Rule := ⟨.may, some "职工代表大会根据需要", none, .none, "设立职工代表提案、劳动竞赛合理化建议、工资福利、劳动保护监督、民主评议、规章制度、平等协商等专门委员会（小组），组织职工代表开展民主管理专项活动，办理职工代表大会交办的事项"⟩
theorem rule_450c1c9ee4cc_23 (e : Evidence) :
    review check_450c1c9ee4cc_23 e = .allowed ↔ established check_450c1c9ee4cc_23 e :=
  established_iff check_450c1c9ee4cc_23 e
example : tests check_450c1c9ee4cc_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第三十八条（节选）　企业工会提出协商要约确有困难的，可以由上级工会向企业方提出。
许可条件与完整事项
-/
def check_450c1c9ee4cc_38 : Rule := ⟨.may, some "企业工会提出协商要约确有困难的", none, .none, "由上级工会向企业方提出"⟩
theorem rule_450c1c9ee4cc_38 (e : Evidence) :
    review check_450c1c9ee4cc_38 e = .allowed ↔ established check_450c1c9ee4cc_38 e :=
  established_iff check_450c1c9ee4cc_38 e
example : tests check_450c1c9ee4cc_38 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《淄博市城乡规划管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e569622475
原文节选
第十条（节选）　市、区县、镇人民政府可以组织编制重要景观地段，以及历史文化街区、城市广场、商业文化中心、重要交通枢纽周边的城市设计，经市、县城乡规划委员会审议通过后，将有关内容纳入控制性详细规划。
许可条件与完整事项
-/
def check_06f1855bafa6_10 : Rule := ⟨.may, none, some "市、区县、镇人民政府", .none, "组织编制重要景观地段，以及历史文化街区、城市广场、商业文化中心、重要交通枢纽周边的城市设计，经市、县城乡规划委员会审议通过后，将有关内容纳入控制性详细规划"⟩
theorem rule_06f1855bafa6_10 (e : Evidence) :
    review check_06f1855bafa6_10 e = .allowed ↔ established check_06f1855bafa6_10 e :=
  established_iff check_06f1855bafa6_10 e
example : tests check_06f1855bafa6_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十条（节选）　市、区县人民政府可以通过培育国有养老服务企业、引导国有企业开展普惠养老服务、扶持民营养老服务组织发展等方式，增加养老服务供给。
许可条件与方式
-/
def check_027ede070cb1_20 : Rule := ⟨.may, none, some "市、区县人民政府", .method "通过培育国有养老服务企业、引导国有企业开展普惠养老服务、扶持民营养老服务组织发展等方式", "增加养老服务供给"⟩
theorem rule_027ede070cb1_20 (e : Evidence) :
    review check_027ede070cb1_20 e = .allowed ↔ established check_027ede070cb1_20 e :=
  established_iff check_027ede070cb1_20 e
example : tests check_027ede070cb1_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十二条（节选）　市、区县人民政府可以通过设立养老服务发展引导基金等方式，引导投资机构和社会资本投资养老服务领域。
许可条件与方式
-/
def check_027ede070cb1_32 : Rule := ⟨.may, none, some "市、区县人民政府", .method "通过设立养老服务发展引导基金等方式", "引导投资机构和社会资本投资养老服务领域"⟩
theorem rule_027ede070cb1_32 (e : Evidence) :
    review check_027ede070cb1_32 e = .allowed ↔ established check_027ede070cb1_32 e :=
  established_iff check_027ede070cb1_32 e
example : tests check_027ede070cb1_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十三条（节选）　养护管理单位可以根据实际需要，依法采取公开招标、竞争性谈判等公平竞争方式确定市政基础设施养护、维修单位。
许可条件与依据
-/
def check_a706f4520460_33 : Rule := ⟨.may, none, some "养护管理单位", .basis "根据实际需要", "依法采取公开招标、竞争性谈判等公平竞争方式确定市政基础设施养护、维修单位"⟩
theorem rule_a706f4520460_33 (e : Evidence) :
    review check_a706f4520460_33 e = .allowed ↔ established check_a706f4520460_33 e :=
  established_iff check_a706f4520460_33 e
example : tests check_a706f4520460_33 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《淄博市荣誉市民称号授予办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bf7ef2354c1
原文节选
第四条（节选）　本市行政区域内的机关、团体和企业事业单位可以依照本办法规定，根据本人申请，推荐荣誉市民人选。
许可条件与依据
-/
def check_e51f296a882d_4 : Rule := ⟨.may, none, some "本市行政区域内的机关、团体和企业事业单位", .basis "依照本办法规定", "根据本人申请，推荐荣誉市民人选"⟩
theorem rule_e51f296a882d_4 (e : Evidence) :
    review check_e51f296a882d_4 e = .allowed ↔ established check_e51f296a882d_4 e :=
  established_iff check_e51f296a882d_4 e
example : tests check_e51f296a882d_4 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
