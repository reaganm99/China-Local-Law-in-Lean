import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第四十九条（节选）　支持业主为既有住宅加装电梯或者其他无障碍设施，改善居住条件。
政策表述与事项
-/
def check_2c1429b4073b_49 : Rule := ⟨"", [.support], .none, "业主为既有住宅加装电梯或者其他无障碍设施，改善居住条件"⟩
theorem rule_2c1429b4073b_49 (e : Evidence) (cs : List Claim) :
    review check_2c1429b4073b_49 e cs = .matchesText ↔ applies check_2c1429b4073b_49 e cs :=
  matches_iff check_2c1429b4073b_49 e cs
example : tests check_2c1429b4073b_49 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第十三条（节选）　鼓励单位和个人将收藏的恐龙化石捐赠给本市的博物馆收藏，或者委托本市的博物馆代为保管、展示。
政策表述与事项
-/
def check_3641c42cccde_13 : Rule := ⟨"", [.encourage], .none, "单位和个人将收藏的恐龙化石捐赠给本市的博物馆收藏，或者委托本市的博物馆代为保管、展示"⟩
theorem rule_3641c42cccde_13 (e : Evidence) (cs : List Claim) :
    review check_3641c42cccde_13 e cs = .matchesText ↔ applies check_3641c42cccde_13 e cs :=
  matches_iff check_3641c42cccde_13 e cs
example : tests check_3641c42cccde_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第九条（节选）　鼓励支持行业协会和有关企业制定、实施扬尘污染防治规范，加大新技术新工艺的研发投入，加强行业和企业自律。
政策表述与事项
-/
def check_9ac9a2dbc9d8_9 : Rule := ⟨"", [.encourage, .support], .none, "行业协会和有关企业制定、实施扬尘污染防治规范，加大新技术新工艺的研发投入，加强行业和企业自律"⟩
theorem rule_9ac9a2dbc9d8_9 (e : Evidence) (cs : List Claim) :
    review check_9ac9a2dbc9d8_9 e cs = .matchesText ↔ applies check_9ac9a2dbc9d8_9 e cs :=
  matches_iff check_9ac9a2dbc9d8_9 e cs
example : tests check_9ac9a2dbc9d8_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第二十六条（节选）　鼓励和支持公民采取适当的、与自身能力相适应的方式实施见义勇为行为。
政策表述与事项
-/
def check_5a029a726531_26 : Rule := ⟨"", [.encourage, .support], .none, "公民采取适当的、与自身能力相适应的方式实施见义勇为行为"⟩
theorem rule_5a029a726531_26 (e : Evidence) (cs : List Claim) :
    review check_5a029a726531_26 e cs = .matchesText ↔ applies check_5a029a726531_26 e cs :=
  matches_iff check_5a029a726531_26 e cs
example : tests check_5a029a726531_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第二十九条（节选）　鼓励和支持全社会广泛参与志愿服务活动，建立志愿服务团队，拓宽志愿服务领域，创新志愿服务方式，加快推进志愿之城建设。
政策表述与事项
-/
def check_5a029a726531_29 : Rule := ⟨"", [.encourage, .support], .none, "全社会广泛参与志愿服务活动，建立志愿服务团队，拓宽志愿服务领域，创新志愿服务方式，加快推进志愿之城建设"⟩
theorem rule_5a029a726531_29 (e : Evidence) (cs : List Claim) :
    review check_5a029a726531_29 e cs = .matchesText ↔ applies check_5a029a726531_29 e cs :=
  matches_iff check_5a029a726531_29 e cs
example : tests check_5a029a726531_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十条（节选）　倡导践行以家庭为基本单元的精神文明建设。
政策表述与事项
-/
def check_5a029a726531_30 : Rule := ⟨"", [.advocate], .none, "践行以家庭为基本单元的精神文明建设"⟩
theorem rule_5a029a726531_30 (e : Evidence) (cs : List Claim) :
    review check_5a029a726531_30 e cs = .matchesText ↔ applies check_5a029a726531_30 e cs :=
  matches_iff check_5a029a726531_30 e cs
example : tests check_5a029a726531_30 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第三十二条（节选）　鼓励和支持各类单位积极参与书香十堰建设，利用本单位场所设施设立公益阅读点、借阅点、漂流书箱等，帮助公民培养阅读习惯，促进公民文明素养的提升。
政策表述与事项
-/
def check_5a029a726531_32 : Rule := ⟨"", [.encourage, .support], .none, "各类单位积极参与书香十堰建设，利用本单位场所设施设立公益阅读点、借阅点、漂流书箱等，帮助公民培养阅读习惯，促进公民文明素养的提升"⟩
theorem rule_5a029a726531_32 (e : Evidence) (cs : List Claim) :
    review check_5a029a726531_32 e cs = .matchesText ↔ applies check_5a029a726531_32 e cs :=
  matches_iff check_5a029a726531_32 e cs
example : tests check_5a029a726531_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十一条（节选）　鼓励采用新技术、新材料、新方法进行海绵城市规划、建设和改造，减少城市地表硬化面积，提升水源涵养能力。
政策表述与事项
-/
def check_c55f873407d4_31 : Rule := ⟨"", [.encourage], .none, "采用新技术、新材料、新方法进行海绵城市规划、建设和改造，减少城市地表硬化面积，提升水源涵养能力"⟩
theorem rule_c55f873407d4_31 (e : Evidence) (cs : List Claim) :
    review check_c55f873407d4_31 e cs = .matchesText ↔ applies check_c55f873407d4_31 e cs :=
  matches_iff check_c55f873407d4_31 e cs
example : tests check_c55f873407d4_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十二条（节选）　鼓励县（市、区）人民政府、乡镇人民政府（街道办事处）根据资源禀赋和市场需求，发展生态文化旅游、健康养老、现代物流、金融保险、电子商务、信息咨询、文化创意等新兴服务业。
政策表述与事项
-/
def check_c55f873407d4_32 : Rule := ⟨"", [.encourage], .none, "县（市、区）人民政府、乡镇人民政府（街道办事处）根据资源禀赋和市场需求，发展生态文化旅游、健康养老、现代物流、金融保险、电子商务、信息咨询、文化创意等新兴服务业"⟩
theorem rule_c55f873407d4_32 (e : Evidence) (cs : List Claim) :
    review check_c55f873407d4_32 e cs = .matchesText ↔ applies check_c55f873407d4_32 e cs :=
  matches_iff check_c55f873407d4_32 e cs
example : tests check_c55f873407d4_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第三十九条（节选）　支持有利于生态文明建设的科技创新和管理创新，推动资源节约型、环境友好型技术和产品的示范、推广与应用，提高自主创新能力。
政策表述与事项
-/
def check_c55f873407d4_39 : Rule := ⟨"", [.support], .none, "有利于生态文明建设的科技创新和管理创新，推动资源节约型、环境友好型技术和产品的示范、推广与应用，提高自主创新能力"⟩
theorem rule_c55f873407d4_39 (e : Evidence) (cs : List Claim) :
    review check_c55f873407d4_39 e cs = .matchesText ↔ applies check_c55f873407d4_39 e cs :=
  matches_iff check_c55f873407d4_39 e cs
example : tests check_c55f873407d4_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第四十条（节选）　鼓励消费者购买和使用环保、再生产品，减少一次性用品使用。
政策表述与事项
-/
def check_c55f873407d4_40 : Rule := ⟨"", [.encourage], .none, "消费者购买和使用环保、再生产品，减少一次性用品使用"⟩
theorem rule_c55f873407d4_40 (e : Evidence) (cs : List Claim) :
    review check_c55f873407d4_40 e cs = .matchesText ↔ applies check_c55f873407d4_40 e cs :=
  matches_iff check_c55f873407d4_40 e cs
example : tests check_c55f873407d4_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a6a03602784
原文节选
第八条（节选）　支持国家机关、企业事业单位、人民团体、社会组织依托社会保障卡的基本功能，开发、融合其他便民服务，促进线上线下的跨领域、跨行业集成应用。
政策表述与事项
-/
def check_60a17cdb9197_8 : Rule := ⟨"", [.support], .none, "国家机关、企业事业单位、人民团体、社会组织依托社会保障卡的基本功能，开发、融合其他便民服务，促进线上线下的跨领域、跨行业集成应用"⟩
theorem rule_60a17cdb9197_8 (e : Evidence) (cs : List Claim) :
    review check_60a17cdb9197_8 e cs = .matchesText ↔ applies check_60a17cdb9197_8 e cs :=
  matches_iff check_60a17cdb9197_8 e cs
example : tests check_60a17cdb9197_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第十五条（节选）　鼓励和支持建立绿松石产品集中交易市场，在市场内配置必要的宝玉石检测鉴定机构，推动绿松石产业高质量发展。
政策表述与事项
-/
def check_b0528f446874_15 : Rule := ⟨"", [.encourage, .support], .none, "建立绿松石产品集中交易市场，在市场内配置必要的宝玉石检测鉴定机构，推动绿松石产业高质量发展"⟩
theorem rule_b0528f446874_15 (e : Evidence) (cs : List Claim) :
    review check_b0528f446874_15 e cs = .matchesText ↔ applies check_b0528f446874_15 e cs :=
  matches_iff check_b0528f446874_15 e cs
example : tests check_b0528f446874_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《十堰市绿松石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e34e2cb4e74
原文节选
第十六条（节选）　鼓励和支持绿松石资源开采、加工、销售等企业成立行业组织，发挥自律和监督作用，维护行业信誉。
政策表述与事项
-/
def check_b0528f446874_16 : Rule := ⟨"", [.encourage, .support], .none, "绿松石资源开采、加工、销售等企业成立行业组织，发挥自律和监督作用，维护行业信誉"⟩
theorem rule_b0528f446874_16 (e : Evidence) (cs : List Claim) :
    review check_b0528f446874_16 e cs = .matchesText ↔ applies check_b0528f446874_16 e cs :=
  matches_iff check_b0528f446874_16 e cs
example : tests check_b0528f446874_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
