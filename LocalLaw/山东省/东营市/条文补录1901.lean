import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第十八条（节选）　支持油田勘探开发和增储上产，加强油气开发项目规划选址、手续办理、要素保障等服务联动。
政策表述与事项
-/
def check_23826127f011_18 : Rule := ⟨"", [.support], .none, "油田勘探开发和增储上产，加强油气开发项目规划选址、手续办理、要素保障等服务联动"⟩
theorem rule_23826127f011_18 (e : Evidence) (cs : List Claim) :
    review check_23826127f011_18 e cs = .matchesText ↔ applies check_23826127f011_18 e cs :=
  matches_iff check_23826127f011_18 e cs
example : tests check_23826127f011_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第七条（节选）　鼓励公民树立和践行科学健身理念，主动学习健身知识，积极参加健身活动。
政策表述与事项
-/
def check_0bd4a23a317b_7 : Rule := ⟨"", [.encourage], .none, "公民树立和践行科学健身理念，主动学习健身知识，积极参加健身活动"⟩
theorem rule_0bd4a23a317b_7 (e : Evidence) (cs : List Claim) :
    review check_0bd4a23a317b_7 e cs = .matchesText ↔ applies check_0bd4a23a317b_7 e cs :=
  matches_iff check_0bd4a23a317b_7 e cs
example : tests check_0bd4a23a317b_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第十二条（节选）　支持结合湿地景观和沿海风光，打造集健身、观光、休闲于一体的慢行系统。
政策表述与事项
-/
def check_0bd4a23a317b_12 : Rule := ⟨"", [.support], .none, "结合湿地景观和沿海风光，打造集健身、观光、休闲于一体的慢行系统"⟩
theorem rule_0bd4a23a317b_12 (e : Evidence) (cs : List Claim) :
    review check_0bd4a23a317b_12 e cs = .matchesText ↔ applies check_0bd4a23a317b_12 e cs :=
  matches_iff check_0bd4a23a317b_12 e cs
example : tests check_0bd4a23a317b_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b356bfe890b46
原文节选
第四十四条（节选）　鼓励社会力量投资体育健身产业，推动全民健身与商业、文化、旅游、卫生、康养等产业融合发展。
政策表述与事项
-/
def check_0bd4a23a317b_44 : Rule := ⟨"", [.encourage], .none, "社会力量投资体育健身产业，推动全民健身与商业、文化、旅游、卫生、康养等产业融合发展"⟩
theorem rule_0bd4a23a317b_44 (e : Evidence) (cs : List Claim) :
    review check_0bd4a23a317b_44 e cs = .matchesText ↔ applies check_0bd4a23a317b_44 e cs :=
  matches_iff check_0bd4a23a317b_44 e cs
example : tests check_0bd4a23a317b_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第八条（节选）　鼓励基层群众性自治组织、社会组织、生态环境保护志愿者等开展生态环境法律法规和生态环境保护知识的宣传，营造保护生态环境、建设生态文明的良好风气。
政策表述与事项
-/
def check_5c5dc70739f4_8 : Rule := ⟨"", [.encourage], .none, "基层群众性自治组织、社会组织、生态环境保护志愿者等开展生态环境法律法规和生态环境保护知识的宣传，营造保护生态环境、建设生态文明的良好风气"⟩
theorem rule_5c5dc70739f4_8 (e : Evidence) (cs : List Claim) :
    review check_5c5dc70739f4_8 e cs = .matchesText ↔ applies check_5c5dc70739f4_8 e cs :=
  matches_iff check_5c5dc70739f4_8 e cs
example : tests check_5c5dc70739f4_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市危险废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0239b56066619
原文节选
第二十二条（节选）　鼓励危险废物经营单位选用先进技术，优化危险废物利用、处置能力，减少次生危险废物的产生量。
政策表述与事项
-/
def check_5c5dc70739f4_22 : Rule := ⟨"", [.encourage], .none, "危险废物经营单位选用先进技术，优化危险废物利用、处置能力，减少次生危险废物的产生量"⟩
theorem rule_5c5dc70739f4_22 (e : Evidence) (cs : List Claim) :
    review check_5c5dc70739f4_22 e cs = .matchesText ↔ applies check_5c5dc70739f4_22 e cs :=
  matches_iff check_5c5dc70739f4_22 e cs
example : tests check_5c5dc70739f4_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第十八条（节选）　鼓励行政机关、事业单位、国有企业、社会团体和其他组织，采用临时停放、错时停放等方式向社会开放共享停车场所（设施）。
政策表述与事项
-/
def check_3d281de1720f_18 : Rule := ⟨"", [.encourage], .none, "行政机关、事业单位、国有企业、社会团体和其他组织，采用临时停放、错时停放等方式向社会开放共享停车场所（设施）"⟩
theorem rule_3d281de1720f_18 (e : Evidence) (cs : List Claim) :
    review check_3d281de1720f_18 e cs = .matchesText ↔ applies check_3d281de1720f_18 e cs :=
  matches_iff check_3d281de1720f_18 e cs
example : tests check_3d281de1720f_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023874e3d6579
原文节选
第三十九条（节选）　鼓励和倡导采用鲜花祭扫、网络祭奠、家庭追思等低碳环保的方式开展文明祭祀，自觉维护城镇容貌和环境卫生。
政策表述与事项
-/
def check_3d281de1720f_39 : Rule := ⟨"", [.encourage, .advocate], .none, "采用鲜花祭扫、网络祭奠、家庭追思等低碳环保的方式开展文明祭祀，自觉维护城镇容貌和环境卫生"⟩
theorem rule_3d281de1720f_39 (e : Evidence) (cs : List Claim) :
    review check_3d281de1720f_39 e cs = .matchesText ↔ applies check_3d281de1720f_39 e cs :=
  matches_iff check_3d281de1720f_39 e cs
example : tests check_3d281de1720f_39 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第八条（节选）　鼓励、支持生活垃圾管理领域科技创新，促进新技术、新工艺、新材料和新设备的开发利用，提高生活垃圾管理的信息化、智能化水平。
政策表述与事项
-/
def check_6c99f1471f73_8 : Rule := ⟨"", [.encourage, .support], .none, "生活垃圾管理领域科技创新，促进新技术、新工艺、新材料和新设备的开发利用，提高生活垃圾管理的信息化、智能化水平"⟩
theorem rule_6c99f1471f73_8 (e : Evidence) (cs : List Claim) :
    review check_6c99f1471f73_8 e cs = .matchesText ↔ applies check_6c99f1471f73_8 e cs :=
  matches_iff check_6c99f1471f73_8 e cs
example : tests check_6c99f1471f73_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第二十五条（节选）　鼓励再生资源回收经营者在住宅小区、农村居住区、商场、超市、便利店等设置便民回收网点，开展定点回收和预约上门回收等服务。
政策表述与事项
-/
def check_6c99f1471f73_25 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者在住宅小区、农村居住区、商场、超市、便利店等设置便民回收网点，开展定点回收和预约上门回收等服务"⟩
theorem rule_6c99f1471f73_25 (e : Evidence) (cs : List Claim) :
    review check_6c99f1471f73_25 e cs = .matchesText ↔ applies check_6c99f1471f73_25 e cs :=
  matches_iff check_6c99f1471f73_25 e cs
example : tests check_6c99f1471f73_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第十七条（节选）　支持开展盐碱地农业技术研究，推广盐碱地改良节水技术。
政策表述与事项
-/
def check_106482520aac_17 : Rule := ⟨"", [.support], .none, "开展盐碱地农业技术研究，推广盐碱地改良节水技术"⟩
theorem rule_106482520aac_17 (e : Evidence) (cs : List Claim) :
    review check_106482520aac_17 e cs = .matchesText ↔ applies check_106482520aac_17 e cs :=
  matches_iff check_106482520aac_17 e cs
example : tests check_106482520aac_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第四十九条（节选）　鼓励各类社会主体投入生态保护与修复，对集中连片开展生态修复达到一定规模和预期目标的公民、法人和其他组织，允许依法取得一定份额的自然资源资产使用权，从事旅游、康养、体育、设施农业等产业开发。
政策表述与事项
-/
def check_5658314f30bb_49 : Rule := ⟨"", [.encourage], .none, "各类社会主体投入生态保护与修复，对集中连片开展生态修复达到一定规模和预期目标的公民、法人和其他组织，允许依法取得一定份额的自然资源资产使用权，从事旅游、康养、体育、设施农业等产业开发"⟩
theorem rule_5658314f30bb_49 (e : Evidence) (cs : List Claim) :
    review check_5658314f30bb_49 e cs = .matchesText ↔ applies check_5658314f30bb_49 e cs :=
  matches_iff check_5658314f30bb_49 e cs
example : tests check_5658314f30bb_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
