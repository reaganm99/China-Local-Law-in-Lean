import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第一条（节选）　为了促进和保障江苏省产业技术研究院发展，推动科技创新与产业创新深度融合，培育发展新质生产力，助力江苏打造具有全球影响力的产业科技创新中心，根据《中华人民共和国科学技术进步法》、《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_ac22b8742974_1 : Rule :=
  ⟨"促进和保障江苏省产业技术研究院发展，推动科技创新与产业创新深度融合，培育发展新质生产力，助力江苏打造具有全球影响力的产业科技创新中心", ["中华人民共和国科学技术进步法", "中华人民共和国促进科技成果转化法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_ac22b8742974_1 (e : Point → Fact) :
    review check_ac22b8742974_1 e = .consistent ↔
    e (.aim check_ac22b8742974_1.purpose) = .yes ∧ e (.localFacts check_ac22b8742974_1.locality) = .yes ∧
    (∀ s ∈ check_ac22b8742974_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_ac22b8742974_1.general, e (.general s) = .yes) :=
  consistent_iff check_ac22b8742974_1 e
example : tests check_ac22b8742974_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第一条（节选）　为了规范和加强人民调解工作，化解矛盾纠纷，维护社会和谐稳定，根据《中华人民共和国人民调解法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_1ea037ef26d3_1 : Rule :=
  ⟨"规范和加强人民调解工作，化解矛盾纠纷，维护社会和谐稳定", ["中华人民共和国人民调解法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_1ea037ef26d3_1 (e : Point → Fact) :
    review check_1ea037ef26d3_1 e = .consistent ↔
    e (.aim check_1ea037ef26d3_1.purpose) = .yes ∧ e (.localFacts check_1ea037ef26d3_1.locality) = .yes ∧
    (∀ s ∈ check_1ea037ef26d3_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1ea037ef26d3_1.general, e (.general s) = .yes) :=
  consistent_iff check_1ea037ef26d3_1 e
example : tests check_1ea037ef26d3_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第一条（节选）　为了促进和规范科技成果转化，深化科技成果转化机制改革，推动科技创新与产业创新深度融合，培育发展新质生产力，打造具有全球影响力的产业科技创新中心，加快建设高水平科技强省，根据《中华人民共和国促进科技成果转化法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_dffa907e08c8_1 : Rule :=
  ⟨"促进和规范科技成果转化，深化科技成果转化机制改革，推动科技创新与产业创新深度融合，培育发展新质生产力，打造具有全球影响力的产业科技创新中心，加快建设高水平科技强省", ["中华人民共和国促进科技成果转化法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_dffa907e08c8_1 (e : Point → Fact) :
    review check_dffa907e08c8_1 e = .consistent ↔
    e (.aim check_dffa907e08c8_1.purpose) = .yes ∧ e (.localFacts check_dffa907e08c8_1.locality) = .yes ∧
    (∀ s ∈ check_dffa907e08c8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dffa907e08c8_1.general, e (.general s) = .yes) :=
  consistent_iff check_dffa907e08c8_1 e
example : tests check_dffa907e08c8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第一条（节选）　为了加强宜兴陶瓷文化保护传承，促进宜兴陶瓷产业持续健康发展，打造陶都城市品牌，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_31fb58e69907_1 : Rule :=
  ⟨"加强宜兴陶瓷文化保护传承，促进宜兴陶瓷产业持续健康发展，打造陶都城市品牌", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_31fb58e69907_1 (e : Point → Fact) :
    review check_31fb58e69907_1 e = .consistent ↔
    e (.aim check_31fb58e69907_1.purpose) = .yes ∧ e (.localFacts check_31fb58e69907_1.locality) = .yes ∧
    (∀ s ∈ check_31fb58e69907_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_31fb58e69907_1.general, e (.general s) = .yes) :=
  consistent_iff check_31fb58e69907_1 e
example : tests check_31fb58e69907_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第一条（节选）　为规范公证活动，保障公证机构和公证员依法履行职责，预防纠纷，保护自然人、法人或者其他组织的合法权益，根据《中华人民共和国公证法》等法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_0b7b3c3720a4_1 : Rule :=
  ⟨"规范公证活动，保障公证机构和公证员依法履行职责，预防纠纷，保护自然人、法人或者其他组织的合法权益", ["中华人民共和国公证法"], some "等法律、行政法规的规定", "结合本省实际"⟩
theorem rule_0b7b3c3720a4_1 (e : Point → Fact) :
    review check_0b7b3c3720a4_1 e = .consistent ↔
    e (.aim check_0b7b3c3720a4_1.purpose) = .yes ∧ e (.localFacts check_0b7b3c3720a4_1.locality) = .yes ∧
    (∀ s ∈ check_0b7b3c3720a4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_0b7b3c3720a4_1.general, e (.general s) = .yes) :=
  consistent_iff check_0b7b3c3720a4_1 e
example : tests check_0b7b3c3720a4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第一条（节选）　为了积极应对人口老龄化，促进养老服务高质量发展，规范养老服务行为，增进老年人福祉，满足老年人养老服务需求，实现老有所养、老有颐养，根据《中华人民共和国老年人权益保障法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_56e31841522b_1 : Rule :=
  ⟨"积极应对人口老龄化，促进养老服务高质量发展，规范养老服务行为，增进老年人福祉，满足老年人养老服务需求，实现老有所养、老有颐养", ["中华人民共和国老年人权益保障法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_56e31841522b_1 (e : Point → Fact) :
    review check_56e31841522b_1 e = .consistent ↔
    e (.aim check_56e31841522b_1.purpose) = .yes ∧ e (.localFacts check_56e31841522b_1.locality) = .yes ∧
    (∀ s ∈ check_56e31841522b_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_56e31841522b_1.general, e (.general s) = .yes) :=
  consistent_iff check_56e31841522b_1 e
example : tests check_56e31841522b_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第一条（节选）　为了规范农业综合开发行为，提升农业综合开发水平，促进农业和农村经济发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_10687ce7411d_1 : Rule :=
  ⟨"规范农业综合开发行为，提升农业综合开发水平，促进农业和农村经济发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_10687ce7411d_1 (e : Point → Fact) :
    review check_10687ce7411d_1 e = .consistent ↔
    e (.aim check_10687ce7411d_1.purpose) = .yes ∧ e (.localFacts check_10687ce7411d_1.locality) = .yes ∧
    (∀ s ∈ check_10687ce7411d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_10687ce7411d_1.general, e (.general s) = .yes) :=
  consistent_iff check_10687ce7411d_1 e
example : tests check_10687ce7411d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第一条（节选）　为稳定和完善农村土地承包经营制度，切实保障农民的土地承包经营权益，促进农业、农村经济发展和农村社会稳定，根据《中华人民共和国农村土地承包法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_39d80c234802_1 : Rule :=
  ⟨"稳定和完善农村土地承包经营制度，切实保障农民的土地承包经营权益，促进农业、农村经济发展和农村社会稳定", ["中华人民共和国农村土地承包法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_39d80c234802_1 (e : Point → Fact) :
    review check_39d80c234802_1 e = .consistent ↔
    e (.aim check_39d80c234802_1.purpose) = .yes ∧ e (.localFacts check_39d80c234802_1.locality) = .yes ∧
    (∀ s ∈ check_39d80c234802_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_39d80c234802_1.general, e (.general s) = .yes) :=
  consistent_iff check_39d80c234802_1 e
example : tests check_39d80c234802_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第一条（节选）　为了推进农村扶贫开发工作，规范农村扶贫开发行为，促进城乡和区域协调发展，实现共同富裕，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_bd0e0ea9d2b9_1 : Rule :=
  ⟨"推进农村扶贫开发工作，规范农村扶贫开发行为，促进城乡和区域协调发展，实现共同富裕", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_bd0e0ea9d2b9_1 (e : Point → Fact) :
    review check_bd0e0ea9d2b9_1 e = .consistent ↔
    e (.aim check_bd0e0ea9d2b9_1.purpose) = .yes ∧ e (.localFacts check_bd0e0ea9d2b9_1.locality) = .yes ∧
    (∀ s ∈ check_bd0e0ea9d2b9_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bd0e0ea9d2b9_1.general, e (.general s) = .yes) :=
  consistent_iff check_bd0e0ea9d2b9_1 e
example : tests check_bd0e0ea9d2b9_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第一条（节选）　为了规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社高质量发展，保护农民专业合作社及其成员的合法权益，促进乡村振兴，推进农业农村现代化，根据《中华人民共和国农民专业合作社法》《农民专业合作社登记管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_fdf7ffda665f_1 : Rule :=
  ⟨"规范农民专业合作社的组织和行为，鼓励、支持、引导农民专业合作社高质量发展，保护农民专业合作社及其成员的合法权益，促进乡村振兴，推进农业农村现代化", ["中华人民共和国农民专业合作社法", "农民专业合作社登记管理条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_fdf7ffda665f_1 (e : Point → Fact) :
    review check_fdf7ffda665f_1 e = .consistent ↔
    e (.aim check_fdf7ffda665f_1.purpose) = .yes ∧ e (.localFacts check_fdf7ffda665f_1.locality) = .yes ∧
    (∀ s ∈ check_fdf7ffda665f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fdf7ffda665f_1.general, e (.general s) = .yes) :=
  consistent_iff check_fdf7ffda665f_1 e
example : tests check_fdf7ffda665f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第一条（节选）　为了鼓励华侨捐赠，保护捐赠人、受赠人和受益人的合法权益，规范捐赠和受赠行为，促进公益事业的发展，根据《中华人民共和国公益事业捐赠法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_920ea95cbe14_1 : Rule :=
  ⟨"鼓励华侨捐赠，保护捐赠人、受赠人和受益人的合法权益，规范捐赠和受赠行为，促进公益事业的发展", ["中华人民共和国公益事业捐赠法"], some "等有关法律、行政法规", "结合本省实际"⟩
theorem rule_920ea95cbe14_1 (e : Point → Fact) :
    review check_920ea95cbe14_1 e = .consistent ↔
    e (.aim check_920ea95cbe14_1.purpose) = .yes ∧ e (.localFacts check_920ea95cbe14_1.locality) = .yes ∧
    (∀ s ∈ check_920ea95cbe14_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_920ea95cbe14_1.general, e (.general s) = .yes) :=
  consistent_iff check_920ea95cbe14_1 e
example : tests check_920ea95cbe14_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第一条（节选）　为了加强城市房地产交易管理，规范城市房地产交易行为，维护房地产交易当事人合法权益，根据《中华人民共和国城市房地产管理法》等法律、法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_6f9de4c4238f_1 : Rule :=
  ⟨"加强城市房地产交易管理，规范城市房地产交易行为，维护房地产交易当事人合法权益", ["中华人民共和国城市房地产管理法"], some "等法律、法规", "结合本省实际"⟩
theorem rule_6f9de4c4238f_1 (e : Point → Fact) :
    review check_6f9de4c4238f_1 e = .consistent ↔
    e (.aim check_6f9de4c4238f_1.purpose) = .yes ∧ e (.localFacts check_6f9de4c4238f_1.locality) = .yes ∧
    (∀ s ∈ check_6f9de4c4238f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_6f9de4c4238f_1.general, e (.general s) = .yes) :=
  consistent_iff check_6f9de4c4238f_1 e
example : tests check_6f9de4c4238f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第一条（节选）　为了促进城市绿化事业的发展，根据国家有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_bb839f39828d_1 : Rule :=
  ⟨"促进城市绿化事业的发展", [], some "国家有关法律、法规", "结合本省实际"⟩
theorem rule_bb839f39828d_1 (e : Point → Fact) :
    review check_bb839f39828d_1 e = .consistent ↔
    e (.aim check_bb839f39828d_1.purpose) = .yes ∧ e (.localFacts check_bb839f39828d_1.locality) = .yes ∧
    (∀ s ∈ check_bb839f39828d_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_bb839f39828d_1.general, e (.general s) = .yes) :=
  consistent_iff check_bb839f39828d_1 e
example : tests check_bb839f39828d_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第一条（节选）　为了保护归侨、侨眷的合法权益，根据《中华人民共和国归侨侨眷权益保护法》的规定，结合本省实际情况，制定本办法。
制定目的与具名依据核对
-/
def check_1b8f62231854_1 : Rule :=
  ⟨"保护归侨、侨眷的合法权益", ["中华人民共和国归侨侨眷权益保护法"], none, "结合本省实际情况"⟩
theorem rule_1b8f62231854_1 (e : Point → Fact) :
    review check_1b8f62231854_1 e = .consistent ↔
    e (.aim check_1b8f62231854_1.purpose) = .yes ∧ e (.localFacts check_1b8f62231854_1.locality) = .yes ∧
    (∀ s ∈ check_1b8f62231854_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_1b8f62231854_1.general, e (.general s) = .yes) :=
  consistent_iff check_1b8f62231854_1 e
example : tests check_1b8f62231854_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .consistent, .consistent] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第一条（节选）　为了促进家庭教育事业发展，引导全社会注重家庭、注重家教、注重家风，保障未成年人健康成长，增进家庭幸福、社会和谐，根据《中华人民共和国教育法》《中华人民共和国未成年人保护法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_fe8beeab724c_1 : Rule :=
  ⟨"促进家庭教育事业发展，引导全社会注重家庭、注重家教、注重家风，保障未成年人健康成长，增进家庭幸福、社会和谐", ["中华人民共和国教育法", "中华人民共和国未成年人保护法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_fe8beeab724c_1 (e : Point → Fact) :
    review check_fe8beeab724c_1 e = .consistent ↔
    e (.aim check_fe8beeab724c_1.purpose) = .yes ∧ e (.localFacts check_fe8beeab724c_1.locality) = .yes ∧
    (∀ s ∈ check_fe8beeab724c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fe8beeab724c_1.general, e (.general s) = .yes) :=
  consistent_iff check_fe8beeab724c_1 e
example : tests check_fe8beeab724c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第一条（节选）　为了保护劳动者取得劳动报酬的权利，规范用人单位的工资支付行为，加强对用人单位工资支付行为的监督管理，根据《中华人民共和国劳动法》和有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_3a48a7636af6_1 : Rule :=
  ⟨"保护劳动者取得劳动报酬的权利，规范用人单位的工资支付行为，加强对用人单位工资支付行为的监督管理", ["中华人民共和国劳动法"], some "和有关法律、行政法规", "结合本省实际"⟩
theorem rule_3a48a7636af6_1 (e : Point → Fact) :
    review check_3a48a7636af6_1 e = .consistent ↔
    e (.aim check_3a48a7636af6_1.purpose) = .yes ∧ e (.localFacts check_3a48a7636af6_1.locality) = .yes ∧
    (∀ s ∈ check_3a48a7636af6_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_3a48a7636af6_1.general, e (.general s) = .yes) :=
  consistent_iff check_3a48a7636af6_1 e
example : tests check_3a48a7636af6_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第一条（节选）　为了加强和规范市辖区、不设区的市人民代表大会常务委员会街道工作委员会的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_123c48696ff8_1 : Rule :=
  ⟨"加强和规范市辖区、不设区的市人民代表大会常务委员会街道工作委员会的工作", ["中华人民共和国地方各级人民代表大会和地方各级人民政府组织法", "中华人民共和国全国人民代表大会和地方各级人民代表大会代表法"], some "等法律规定", "结合本省实际"⟩
theorem rule_123c48696ff8_1 (e : Point → Fact) :
    review check_123c48696ff8_1 e = .consistent ↔
    e (.aim check_123c48696ff8_1.purpose) = .yes ∧ e (.localFacts check_123c48696ff8_1.locality) = .yes ∧
    (∀ s ∈ check_123c48696ff8_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_123c48696ff8_1.general, e (.general s) = .yes) :=
  consistent_iff check_123c48696ff8_1 e
example : tests check_123c48696ff8_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第一条（节选）　为了惩治生产、销售假冒伪劣商品行为，保护消费者和经营者的合法权益，维护社会经济秩序，根据《中华人民共和国产品质量法》等有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_afb0a8326d07_1 : Rule :=
  ⟨"惩治生产、销售假冒伪劣商品行为，保护消费者和经营者的合法权益，维护社会经济秩序", ["中华人民共和国产品质量法"], some "等有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_afb0a8326d07_1 (e : Point → Fact) :
    review check_afb0a8326d07_1 e = .consistent ↔
    e (.aim check_afb0a8326d07_1.purpose) = .yes ∧ e (.localFacts check_afb0a8326d07_1.locality) = .yes ∧
    (∀ s ∈ check_afb0a8326d07_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_afb0a8326d07_1.general, e (.general s) = .yes) :=
  consistent_iff check_afb0a8326d07_1 e
example : tests check_afb0a8326d07_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第一条（节选）　为了防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推动实现碳达峰碳中和，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_8efdf5b0b9d4_1 : Rule :=
  ⟨"防治机动车和非道路移动机械排气污染，保护和改善大气环境，保障公众健康，推动实现碳达峰碳中和，推进生态文明建设，促进经济社会高质量发展", ["中华人民共和国生态环境法典"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_8efdf5b0b9d4_1 (e : Point → Fact) :
    review check_8efdf5b0b9d4_1 e = .consistent ↔
    e (.aim check_8efdf5b0b9d4_1.purpose) = .yes ∧ e (.localFacts check_8efdf5b0b9d4_1.locality) = .yes ∧
    (∀ s ∈ check_8efdf5b0b9d4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_8efdf5b0b9d4_1.general, e (.general s) = .yes) :=
  consistent_iff check_8efdf5b0b9d4_1 e
example : tests check_8efdf5b0b9d4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第一条（节选）　为了规范机动车维修经营行为，维护机动车维修市场秩序，保障机动车维修质量和运行安全，保护机动车维修当事人的合法权益，促进机动车维修行业健康发展，根据《中华人民共和国道路运输条例》及有关法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_dfc0bd9a91ff_1 : Rule :=
  ⟨"规范机动车维修经营行为，维护机动车维修市场秩序，保障机动车维修质量和运行安全，保护机动车维修当事人的合法权益，促进机动车维修行业健康发展", ["中华人民共和国道路运输条例"], some "及有关法律、行政法规", "结合本省实际"⟩
theorem rule_dfc0bd9a91ff_1 (e : Point → Fact) :
    review check_dfc0bd9a91ff_1 e = .consistent ↔
    e (.aim check_dfc0bd9a91ff_1.purpose) = .yes ∧ e (.localFacts check_dfc0bd9a91ff_1.locality) = .yes ∧
    (∀ s ∈ check_dfc0bd9a91ff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_dfc0bd9a91ff_1.general, e (.general s) = .yes) :=
  consistent_iff check_dfc0bd9a91ff_1 e
example : tests check_dfc0bd9a91ff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_fa87354493a0_1 : Rule :=
  ⟨"维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果", ["中华人民共和国残疾人保障法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_fa87354493a0_1 (e : Point → Fact) :
    review check_fa87354493a0_1 e = .consistent ↔
    e (.aim check_fa87354493a0_1.purpose) = .yes ∧ e (.localFacts check_fa87354493a0_1.locality) = .yes ∧
    (∀ s ∈ check_fa87354493a0_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_fa87354493a0_1.general, e (.general s) = .yes) :=
  consistent_iff check_fa87354493a0_1 e
example : tests check_fa87354493a0_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第一条（节选）　为了动员全社会开展爱国卫生工作，保护人民健康，促进经济和社会协调可持续发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_2229c3ad0e74_1 : Rule :=
  ⟨"动员全社会开展爱国卫生工作，保护人民健康，促进经济和社会协调可持续发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_2229c3ad0e74_1 (e : Point → Fact) :
    review check_2229c3ad0e74_1 e = .consistent ↔
    e (.aim check_2229c3ad0e74_1.purpose) = .yes ∧ e (.localFacts check_2229c3ad0e74_1.locality) = .yes ∧
    (∀ s ∈ check_2229c3ad0e74_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2229c3ad0e74_1.general, e (.general s) = .yes) :=
  consistent_iff check_2229c3ad0e74_1 e
example : tests check_2229c3ad0e74_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第一条（节选）　为了加强生产经营单位安全风险管理，推动安全生产治理模式向事前预防转型，从源头上防范化解安全风险，根据《中华人民共和国安全生产法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_b926d136596c_1 : Rule :=
  ⟨"加强生产经营单位安全风险管理，推动安全生产治理模式向事前预防转型，从源头上防范化解安全风险", ["中华人民共和国安全生产法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_b926d136596c_1 (e : Point → Fact) :
    review check_b926d136596c_1 e = .consistent ↔
    e (.aim check_b926d136596c_1.purpose) = .yes ∧ e (.localFacts check_b926d136596c_1.locality) = .yes ∧
    (∀ s ∈ check_b926d136596c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_b926d136596c_1.general, e (.general s) = .yes) :=
  consistent_iff check_b926d136596c_1 e
example : tests check_b926d136596c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第一条（节选）　为保护和改善生态环境，防治环境污染和其他公害，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，加强生态文明建设，以美丽江苏建设全面推进人与自然和谐共生的现代化，根据《中华人民共和国生态环境法典》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_494db03361b4_1 : Rule :=
  ⟨"保护和改善生态环境，防治环境污染和其他公害，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，加强生态文明建设，以美丽江苏建设全面推进人与自然和谐共生的现代化", ["中华人民共和国生态环境法典"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_494db03361b4_1 (e : Point → Fact) :
    review check_494db03361b4_1 e = .consistent ↔
    e (.aim check_494db03361b4_1.purpose) = .yes ∧ e (.localFacts check_494db03361b4_1.locality) = .yes ∧
    (∀ s ∈ check_494db03361b4_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_494db03361b4_1.general, e (.general s) = .yes) :=
  consistent_iff check_494db03361b4_1 e
example : tests check_494db03361b4_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第一条（节选）　为了保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，保护植物新品种权，维护种子生产经营者、使用者的合法权益，发展现代种业，保障供种安全和粮食安全，促进农业和林业发展，根据《中华人民共和国种子法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_29db3561825c_1 : Rule :=
  ⟨"保护和合理利用种质资源，规范品种选育、种子生产经营和管理行为，保护植物新品种权，维护种子生产经营者、使用者的合法权益，发展现代种业，保障供种安全和粮食安全，促进农业和林业发展", ["中华人民共和国种子法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_29db3561825c_1 (e : Point → Fact) :
    review check_29db3561825c_1 e = .consistent ↔
    e (.aim check_29db3561825c_1.purpose) = .yes ∧ e (.localFacts check_29db3561825c_1.locality) = .yes ∧
    (∀ s ∈ check_29db3561825c_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_29db3561825c_1.general, e (.general s) = .yes) :=
  consistent_iff check_29db3561825c_1 e
example : tests check_29db3561825c_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第一条（节选）　为加强科学技术普及工作，弘扬科学精神，培养创新意识，提高全民科学文化素质，实施科教兴省战略，促进社会主义物质文明和精神文明建设，根据有关法律、法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_612dcd9a0340_1 : Rule :=
  ⟨"加强科学技术普及工作，弘扬科学精神，培养创新意识，提高全民科学文化素质，实施科教兴省战略，促进社会主义物质文明和精神文明建设", [], some "有关法律、法规", "结合本省实际"⟩
theorem rule_612dcd9a0340_1 (e : Point → Fact) :
    review check_612dcd9a0340_1 e = .consistent ↔
    e (.aim check_612dcd9a0340_1.purpose) = .yes ∧ e (.localFacts check_612dcd9a0340_1.locality) = .yes ∧
    (∀ s ∈ check_612dcd9a0340_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_612dcd9a0340_1.general, e (.general s) = .yes) :=
  consistent_iff check_612dcd9a0340_1 e
example : tests check_612dcd9a0340_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第一条（节选）　为了规范行业协会组织和行为，保障行业协会依法开展活动，促进行业协会健康发展，根据有关法律、行政法规，结合本省实际，制定本条例。
制定目的与概括依据核对
-/
def check_13a0435d95ff_1 : Rule :=
  ⟨"规范行业协会组织和行为，保障行业协会依法开展活动，促进行业协会健康发展", [], some "有关法律、行政法规", "结合本省实际"⟩
theorem rule_13a0435d95ff_1 (e : Point → Fact) :
    review check_13a0435d95ff_1 e = .consistent ↔
    e (.aim check_13a0435d95ff_1.purpose) = .yes ∧ e (.localFacts check_13a0435d95ff_1.locality) = .yes ∧
    (∀ s ∈ check_13a0435d95ff_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_13a0435d95ff_1.general, e (.general s) = .yes) :=
  consistent_iff check_13a0435d95ff_1 e
example : tests check_13a0435d95ff_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .consistent, .consistent, .mismatch, .pending] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第一条（节选）　为了加强和规范财会监督工作，严肃财经纪律，维护市场经济秩序，促进经济社会健康发展，根据《中华人民共和国预算法》、《中华人民共和国会计法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_4f7a9ca15ba2_1 : Rule :=
  ⟨"加强和规范财会监督工作，严肃财经纪律，维护市场经济秩序，促进经济社会健康发展", ["中华人民共和国预算法", "中华人民共和国会计法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_4f7a9ca15ba2_1 (e : Point → Fact) :
    review check_4f7a9ca15ba2_1 e = .consistent ↔
    e (.aim check_4f7a9ca15ba2_1.purpose) = .yes ∧ e (.localFacts check_4f7a9ca15ba2_1.locality) = .yes ∧
    (∀ s ∈ check_4f7a9ca15ba2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_4f7a9ca15ba2_1.general, e (.general s) = .yes) :=
  consistent_iff check_4f7a9ca15ba2_1 e
example : tests check_4f7a9ca15ba2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省贸易计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074
原文节选
第一条（节选）　为了规范贸易计量行为，保障国家计量单位制的统一和量值的准确可靠，维护社会主义市场经济秩序，保护用户、消费者和经营者的合法权益，根据《中华人民共和国计量法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_cd12087beec2_1 : Rule :=
  ⟨"规范贸易计量行为，保障国家计量单位制的统一和量值的准确可靠，维护社会主义市场经济秩序，保护用户、消费者和经营者的合法权益", ["中华人民共和国计量法"], some "和有关法律、行政法规的规定", "结合本省实际"⟩
theorem rule_cd12087beec2_1 (e : Point → Fact) :
    review check_cd12087beec2_1 e = .consistent ↔
    e (.aim check_cd12087beec2_1.purpose) = .yes ∧ e (.localFacts check_cd12087beec2_1.locality) = .yes ∧
    (∀ s ∈ check_cd12087beec2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_cd12087beec2_1.general, e (.general s) = .yes) :=
  consistent_iff check_cd12087beec2_1 e
example : tests check_cd12087beec2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文节选
第一条（节选）　为了规范集体协商行为，建立健全集体协商制度，维护职工和用人单位合法权益，构建和发展和谐稳定的劳动关系，根据《中华人民共和国劳动法》《中华人民共和国劳动合同法》《中华人民共和国工会法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_7456336c1af2_1 : Rule :=
  ⟨"规范集体协商行为，建立健全集体协商制度，维护职工和用人单位合法权益，构建和发展和谐稳定的劳动关系", ["中华人民共和国劳动法", "中华人民共和国劳动合同法", "中华人民共和国工会法"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_7456336c1af2_1 (e : Point → Fact) :
    review check_7456336c1af2_1 e = .consistent ↔
    e (.aim check_7456336c1af2_1.purpose) = .yes ∧ e (.localFacts check_7456336c1af2_1.locality) = .yes ∧
    (∀ s ∈ check_7456336c1af2_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_7456336c1af2_1.general, e (.general s) = .yes) :=
  consistent_iff check_7456336c1af2_1 e
example : tests check_7456336c1af2_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第一条（节选）　为了规范食品小作坊和食品摊贩的生产经营行为，传承饮食文化，方便群众生活，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》和《中华人民共和国食品安全法实施条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与混合依据核对
-/
def check_2a254412145f_1 : Rule :=
  ⟨"规范食品小作坊和食品摊贩的生产经营行为，传承饮食文化，方便群众生活，保证食品安全，保障公众身体健康和生命安全", ["中华人民共和国食品安全法", "中华人民共和国食品安全法实施条例"], some "等法律、行政法规", "结合本省实际"⟩
theorem rule_2a254412145f_1 (e : Point → Fact) :
    review check_2a254412145f_1 e = .consistent ↔
    e (.aim check_2a254412145f_1.purpose) = .yes ∧ e (.localFacts check_2a254412145f_1.locality) = .yes ∧
    (∀ s ∈ check_2a254412145f_1.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_2a254412145f_1.general, e (.general s) = .yes) :=
  consistent_iff check_2a254412145f_1 e
example : tests check_2a254412145f_1 =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .mismatch, .pending] := by rfl

end LocalLaw.Supplement
