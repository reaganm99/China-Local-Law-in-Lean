import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十八条（节选）　鼓励采用公司与农户、景区与农户相结合的多种经营模式，或者通过乡村旅游合作社，保障村民以土地使用权、房屋、村落资源、非物质文化遗产等入股方式参与乡村旅游并获得收益。
政策表述与事项
-/
def check_63da0db82e1a_18 : Rule := ⟨"", [.encourage], .none, "采用公司与农户、景区与农户相结合的多种经营模式，或者通过乡村旅游合作社，保障村民以土地使用权、房屋、村落资源、非物质文化遗产等入股方式参与乡村旅游并获得收益"⟩
theorem rule_63da0db82e1a_18 (e : Evidence) (cs : List Claim) :
    review check_63da0db82e1a_18 e cs = .matchesText ↔ applies check_63da0db82e1a_18 e cs :=
  matches_iff check_63da0db82e1a_18 e cs
example : tests check_63da0db82e1a_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十一条（节选）　鼓励利用富硒、富锗等区域独特的中藏药材和农产品资源，研发具有地方特色的药食同源食品、饮品、保健品等康养旅游产品，促进地方特色资源与康养旅游的融合发展。
政策表述与事项
-/
def check_63da0db82e1a_21 : Rule := ⟨"", [.encourage], .none, "利用富硒、富锗等区域独特的中藏药材和农产品资源，研发具有地方特色的药食同源食品、饮品、保健品等康养旅游产品，促进地方特色资源与康养旅游的融合发展"⟩
theorem rule_63da0db82e1a_21 (e : Evidence) (cs : List Claim) :
    review check_63da0db82e1a_21 e cs = .matchesText ↔ applies check_63da0db82e1a_21 e cs :=
  matches_iff check_63da0db82e1a_21 e cs
example : tests check_63da0db82e1a_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第二十四条（节选）　支持和鼓励旅游经营者挖掘地方传统特色美食与品牌，讲好传统美食故事，规范制作流程，重点推广打造拉面、手抓羊肉、牦牛肉、风味酿皮、尕面片、焜锅馍馍、柴火鸡、青稞酩馏酒、牦牛酸奶等特色制品和餐饮品牌。
政策表述与事项
-/
def check_63da0db82e1a_24 : Rule := ⟨"", [.support, .encourage], .none, "旅游经营者挖掘地方传统特色美食与品牌，讲好传统美食故事，规范制作流程，重点推广打造拉面、手抓羊肉、牦牛肉、风味酿皮、尕面片、焜锅馍馍、柴火鸡、青稞酩馏酒、牦牛酸奶等特色制品和餐饮品牌"⟩
theorem rule_63da0db82e1a_24 (e : Evidence) (cs : List Claim) :
    review check_63da0db82e1a_24 e cs = .matchesText ↔ applies check_63da0db82e1a_24 e cs :=
  matches_iff check_63da0db82e1a_24 e cs
example : tests check_63da0db82e1a_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第三十二条（节选）　鼓励乡村旅游经营者投保公众责任险和食品安全责任险，提高风险防范能力。
政策表述与事项
-/
def check_63da0db82e1a_32 : Rule := ⟨"", [.encourage], .none, "乡村旅游经营者投保公众责任险和食品安全责任险，提高风险防范能力"⟩
theorem rule_63da0db82e1a_32 (e : Evidence) (cs : List Claim) :
    review check_63da0db82e1a_32 e cs = .matchesText ↔ applies check_63da0db82e1a_32 e cs :=
  matches_iff check_63da0db82e1a_32 e cs
example : tests check_63da0db82e1a_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第七条（节选）　鼓励和支持管廊科技创新和新技术、新材料推广应用，推进管廊管理数字化、智能化。
政策表述与事项
-/
def check_b49acdd4bc7e_7 : Rule := ⟨"", [.encourage, .support], .none, "管廊科技创新和新技术、新材料推广应用，推进管廊管理数字化、智能化"⟩
theorem rule_b49acdd4bc7e_7 (e : Evidence) (cs : List Claim) :
    review check_b49acdd4bc7e_7 e cs = .matchesText ↔ applies check_b49acdd4bc7e_7 e cs :=
  matches_iff check_b49acdd4bc7e_7 e cs
example : tests check_b49acdd4bc7e_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第十二条（节选）　支持社会力量挖掘、整理、推广民族民间河湟文化艺术，繁荣少数民族文化。
政策表述与事项
-/
def check_1d37096abfea_12 : Rule := ⟨"", [.support], .none, "社会力量挖掘、整理、推广民族民间河湟文化艺术，繁荣少数民族文化"⟩
theorem rule_1d37096abfea_12 (e : Evidence) (cs : List Claim) :
    review check_1d37096abfea_12 e cs = .matchesText ↔ applies check_1d37096abfea_12 e cs :=
  matches_iff check_1d37096abfea_12 e cs
example : tests check_1d37096abfea_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第二十六条（节选）　鼓励和支持社会组织及个人以收藏、捐助、志愿服务、开发文化产品、设立文化保护基金和文化传习所等方式，参与河湟文化的保护工作。
政策表述与事项
-/
def check_1d37096abfea_26 : Rule := ⟨"", [.encourage, .support], .none, "社会组织及个人以收藏、捐助、志愿服务、开发文化产品、设立文化保护基金和文化传习所等方式，参与河湟文化的保护工作"⟩
theorem rule_1d37096abfea_26 (e : Evidence) (cs : List Claim) :
    review check_1d37096abfea_26 e cs = .matchesText ↔ applies check_1d37096abfea_26 e cs :=
  matches_iff check_1d37096abfea_26 e cs
example : tests check_1d37096abfea_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十八条（节选）　鼓励本行政区域内的公共建筑、公共场所、交通设施等，使用具有河湟文化特色的经典性元素、标志性符号。
政策表述与事项
-/
def check_1d37096abfea_48 : Rule := ⟨"", [.encourage], .none, "本行政区域内的公共建筑、公共场所、交通设施等，使用具有河湟文化特色的经典性元素、标志性符号"⟩
theorem rule_1d37096abfea_48 (e : Evidence) (cs : List Claim) :
    review check_1d37096abfea_48 e cs = .matchesText ↔ applies check_1d37096abfea_48 e cs :=
  matches_iff check_1d37096abfea_48 e cs
example : tests check_1d37096abfea_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十七条（节选）　鼓励、引导村民使用电能、天然气，以及太阳能、风能等清洁能源。
政策表述与事项
-/
def check_8935f8495fab_27 : Rule := ⟨"", [.encourage, .guide], .none, "村民使用电能、天然气，以及太阳能、风能等清洁能源"⟩
theorem rule_8935f8495fab_27 (e : Evidence) (cs : List Claim) :
    review check_8935f8495fab_27 e cs = .matchesText ↔ applies check_8935f8495fab_27 e cs :=
  matches_iff check_8935f8495fab_27 e cs
example : tests check_8935f8495fab_27 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第三十八条（节选）　支持保险机构在村庄建立基层服务站点，创新保险扶农机制，发展农业特色保险。
政策表述与事项
-/
def check_8935f8495fab_38 : Rule := ⟨"", [.support], .none, "保险机构在村庄建立基层服务站点，创新保险扶农机制，发展农业特色保险"⟩
theorem rule_8935f8495fab_38 (e : Evidence) (cs : List Claim) :
    review check_8935f8495fab_38 e cs = .matchesText ↔ applies check_8935f8495fab_38 e cs :=
  matches_iff check_8935f8495fab_38 e cs
example : tests check_8935f8495fab_38 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第五十一条（节选）　鼓励对美丽乡村建设情况委托第三方开展村民满意度调查，及时公开调查结果。
政策表述与事项
-/
def check_8935f8495fab_51 : Rule := ⟨"", [.encourage], .none, "对美丽乡村建设情况委托第三方开展村民满意度调查，及时公开调查结果"⟩
theorem rule_8935f8495fab_51 (e : Evidence) (cs : List Claim) :
    review check_8935f8495fab_51 e cs = .matchesText ↔ applies check_8935f8495fab_51 e cs :=
  matches_iff check_8935f8495fab_51 e cs
example : tests check_8935f8495fab_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
