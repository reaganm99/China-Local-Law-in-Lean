import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第十一条（节选）　鼓励、支持普通高等学校、职业学校（含技工学校、技师学院，下同）和职业培训机构与企业联合开展职业教育和技能培训，促进产教深度融合。
政策表述与事项
-/
def check_9dd47e6b6c41_11 : Rule := ⟨"", [.encourage, .support], .none, "普通高等学校、职业学校（含技工学校、技师学院，下同）和职业培训机构与企业联合开展职业教育和技能培训，促进产教深度融合"⟩
theorem rule_9dd47e6b6c41_11 (e : Evidence) (cs : List Claim) :
    review check_9dd47e6b6c41_11 e cs = .matchesText ↔ applies check_9dd47e6b6c41_11 e cs :=
  matches_iff check_9dd47e6b6c41_11 e cs
example : tests check_9dd47e6b6c41_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第二十二条（节选）　鼓励、支持企业通过股权、期权、分红等激励方式，激发产业工人创业创新活力。
政策表述与事项
-/
def check_9dd47e6b6c41_22 : Rule := ⟨"", [.encourage, .support], .none, "企业通过股权、期权、分红等激励方式，激发产业工人创业创新活力"⟩
theorem rule_9dd47e6b6c41_22 (e : Evidence) (cs : List Claim) :
    review check_9dd47e6b6c41_22 e cs = .matchesText ↔ applies check_9dd47e6b6c41_22 e cs :=
  matches_iff check_9dd47e6b6c41_22 e cs
example : tests check_9dd47e6b6c41_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第二十九条（节选）　鼓励和支持在农村公路建设和路网管理中逐步应用智能感知、视频监控、高精度定位和卫星遥感等技术，建立农村公路大数据体系，建设规范、高效、安全、稳定、融合的农村公路管理服务系统。
政策表述与事项
-/
def check_0bdce701464a_29 : Rule := ⟨"", [.encourage, .support], .none, "在农村公路建设和路网管理中逐步应用智能感知、视频监控、高精度定位和卫星遥感等技术，建立农村公路大数据体系，建设规范、高效、安全、稳定、融合的农村公路管理服务系统"⟩
theorem rule_0bdce701464a_29 (e : Evidence) (cs : List Claim) :
    review check_0bdce701464a_29 e cs = .matchesText ↔ applies check_0bdce701464a_29 e cs :=
  matches_iff check_0bdce701464a_29 e cs
example : tests check_0bdce701464a_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第二十二条（节选）　鼓励和支持推行农村水体与道路、绿化、保洁、公共设施综合维修养护模式，实现管护工作的综合化和高效化。
政策表述与事项
-/
def check_29418b13b1a1_22 : Rule := ⟨"", [.encourage, .support], .none, "推行农村水体与道路、绿化、保洁、公共设施综合维修养护模式，实现管护工作的综合化和高效化"⟩
theorem rule_29418b13b1a1_22 (e : Evidence) (cs : List Claim) :
    review check_29418b13b1a1_22 e cs = .matchesText ↔ applies check_29418b13b1a1_22 e cs :=
  matches_iff check_29418b13b1a1_22 e cs
example : tests check_29418b13b1a1_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第二十三条（节选）　鼓励通过发展乡村旅游、生态农业、休闲渔业等，实现农村水体高品质利用和可持续发展。
政策表述与事项
-/
def check_29418b13b1a1_23 : Rule := ⟨"", [.encourage], .none, "通过发展乡村旅游、生态农业、休闲渔业等，实现农村水体高品质利用和可持续发展"⟩
theorem rule_29418b13b1a1_23 (e : Evidence) (cs : List Claim) :
    review check_29418b13b1a1_23 e cs = .matchesText ↔ applies check_29418b13b1a1_23 e cs :=
  matches_iff check_29418b13b1a1_23 e cs
example : tests check_29418b13b1a1_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第六条（节选）　鼓励农贸市场开办者、场内经营者利用物联网、人工智能等现代信息技术，进行交易溯源、计量监管、价格监测等智慧经营和管理。
政策表述与事项
-/
def check_713f456be461_6 : Rule := ⟨"", [.encourage], .none, "农贸市场开办者、场内经营者利用物联网、人工智能等现代信息技术，进行交易溯源、计量监管、价格监测等智慧经营和管理"⟩
theorem rule_713f456be461_6 (e : Evidence) (cs : List Claim) :
    review check_713f456be461_6 e cs = .matchesText ↔ applies check_713f456be461_6 e cs :=
  matches_iff check_713f456be461_6 e cs
example : tests check_713f456be461_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第七条（节选）　鼓励推广使用新技术、新工艺、新材料、新设备，推进管线信息化建设，提高管线集约利用与数字化、智能化、可视化管理水平。
政策表述与事项
-/
def check_2321b96cf4fd_7 : Rule := ⟨"", [.encourage], .none, "推广使用新技术、新工艺、新材料、新设备，推进管线信息化建设，提高管线集约利用与数字化、智能化、可视化管理水平"⟩
theorem rule_2321b96cf4fd_7 (e : Evidence) (cs : List Claim) :
    review check_2321b96cf4fd_7 e cs = .matchesText ↔ applies check_2321b96cf4fd_7 e cs :=
  matches_iff check_2321b96cf4fd_7 e cs
example : tests check_2321b96cf4fd_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第七条（节选）　鼓励和支持单位或者个人以投资、捐资、认养等形式，参与城市绿地的建设和保护工作。
政策表述与事项
-/
def check_bd5ad874cf01_7 : Rule := ⟨"", [.encourage, .support], .none, "单位或者个人以投资、捐资、认养等形式，参与城市绿地的建设和保护工作"⟩
theorem rule_bd5ad874cf01_7 (e : Evidence) (cs : List Claim) :
    review check_bd5ad874cf01_7 e cs = .matchesText ↔ applies check_bd5ad874cf01_7 e cs :=
  matches_iff check_bd5ad874cf01_7 e cs
example : tests check_bd5ad874cf01_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第二十四条（节选）　鼓励普通高等学校、职业院校与本市大运河沿线持有非物质文化遗产的社区、群体以及传承人合作，开展非物质文化遗产研究，建立非物质文化遗产教学和实训基地，拓展大运河非物质文化遗产传承途径。
政策表述与事项
-/
def check_d5a0f0e57234_24 : Rule := ⟨"", [.encourage], .none, "普通高等学校、职业院校与本市大运河沿线持有非物质文化遗产的社区、群体以及传承人合作，开展非物质文化遗产研究，建立非物质文化遗产教学和实训基地，拓展大运河非物质文化遗产传承途径"⟩
theorem rule_d5a0f0e57234_24 (e : Evidence) (cs : List Claim) :
    review check_d5a0f0e57234_24 e cs = .matchesText ↔ applies check_d5a0f0e57234_24 e cs :=
  matches_iff check_d5a0f0e57234_24 e cs
example : tests check_d5a0f0e57234_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第三十三条（节选）　鼓励采用新技术提高监测预警能力，及时发现和处置危害管线运行安全的行为，保障基础设施的安全运行。
政策表述与事项
-/
def check_e7605cb52c4c_33 : Rule := ⟨"", [.encourage], .none, "采用新技术提高监测预警能力，及时发现和处置危害管线运行安全的行为，保障基础设施的安全运行"⟩
theorem rule_e7605cb52c4c_33 (e : Evidence) (cs : List Claim) :
    review check_e7605cb52c4c_33 e cs = .matchesText ↔ applies check_e7605cb52c4c_33 e cs :=
  matches_iff check_e7605cb52c4c_33 e cs
example : tests check_e7605cb52c4c_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第六条（节选）　鼓励利用、处置工业固体废物的单位开展工业固体废物污染防治宣传教育场所建设，并定期向公众开放。
政策表述与事项
-/
def check_ba91a7143633_6 : Rule := ⟨"", [.encourage], .none, "利用、处置工业固体废物的单位开展工业固体废物污染防治宣传教育场所建设，并定期向公众开放"⟩
theorem rule_ba91a7143633_6 (e : Evidence) (cs : List Claim) :
    review check_ba91a7143633_6 e cs = .matchesText ↔ applies check_ba91a7143633_6 e cs :=
  matches_iff check_ba91a7143633_6 e cs
example : tests check_ba91a7143633_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第八条（节选）　鼓励城乡居民自觉践行社会主义核心价值观，遵守《宿迁文明二十条》、《人情新风宿九条》等文明公约，争做文明有礼宿迁人。
政策表述与事项
-/
def check_8c9cd573149f_8 : Rule := ⟨"", [.encourage], .none, "城乡居民自觉践行社会主义核心价值观，遵守《宿迁文明二十条》、《人情新风宿九条》等文明公约，争做文明有礼宿迁人"⟩
theorem rule_8c9cd573149f_8 (e : Evidence) (cs : List Claim) :
    review check_8c9cd573149f_8 e cs = .matchesText ↔ applies check_8c9cd573149f_8 e cs :=
  matches_iff check_8c9cd573149f_8 e cs
example : tests check_8c9cd573149f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第十一条（节选）　鼓励见义勇为行为。
政策表述与事项
-/
def check_8c9cd573149f_11 : Rule := ⟨"", [.encourage], .none, "见义勇为行为"⟩
theorem rule_8c9cd573149f_11 (e : Evidence) (cs : List Claim) :
    review check_8c9cd573149f_11 e cs = .matchesText ↔ applies check_8c9cd573149f_11 e cs :=
  matches_iff check_8c9cd573149f_11 e cs
example : tests check_8c9cd573149f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第三十二条（节选）　倡导绿色殡葬、文明祭扫，制止和纠正不文明行为。
政策表述与事项
-/
def check_8c9cd573149f_32 : Rule := ⟨"", [.advocate], .none, "绿色殡葬、文明祭扫，制止和纠正不文明行为"⟩
theorem rule_8c9cd573149f_32 (e : Evidence) (cs : List Claim) :
    review check_8c9cd573149f_32 e cs = .matchesText ↔ applies check_8c9cd573149f_32 e cs :=
  matches_iff check_8c9cd573149f_32 e cs
example : tests check_8c9cd573149f_32 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十七条（节选）　鼓励旅游经营者建立电子商务平台，开发网上信息查询、在线宣传、预订和支付等服务功能，推广和销售旅游产品。
政策表述与事项
-/
def check_7bd1d74e24e6_27 : Rule := ⟨"", [.encourage], .none, "旅游经营者建立电子商务平台，开发网上信息查询、在线宣传、预订和支付等服务功能，推广和销售旅游产品"⟩
theorem rule_7bd1d74e24e6_27 (e : Evidence) (cs : List Claim) :
    review check_7bd1d74e24e6_27 e cs = .matchesText ↔ applies check_7bd1d74e24e6_27 e cs :=
  matches_iff check_7bd1d74e24e6_27 e cs
example : tests check_7bd1d74e24e6_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十条（节选）　鼓励、支持社会力量开展消防宣传、火灾预防等志愿服务活动，依法对消防事业进行捐赠。
政策表述与事项
-/
def check_f98c956b8467_10 : Rule := ⟨"", [.encourage, .support], .none, "社会力量开展消防宣传、火灾预防等志愿服务活动，依法对消防事业进行捐赠"⟩
theorem rule_f98c956b8467_10 (e : Evidence) (cs : List Claim) :
    review check_f98c956b8467_10 e cs = .matchesText ↔ applies check_f98c956b8467_10 e cs :=
  matches_iff check_f98c956b8467_10 e cs
example : tests check_f98c956b8467_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第三十一条（节选）　支持和引导经营场所、公共场所的经营者、管理者或者群众性活动的组织者投保火灾公众责任保险。
政策表述与事项
-/
def check_f98c956b8467_31 : Rule := ⟨"", [.support, .guide], .none, "经营场所、公共场所的经营者、管理者或者群众性活动的组织者投保火灾公众责任保险"⟩
theorem rule_f98c956b8467_31 (e : Evidence) (cs : List Claim) :
    review check_f98c956b8467_31 e cs = .matchesText ↔ applies check_f98c956b8467_31 e cs :=
  matches_iff check_f98c956b8467_31 e cs
example : tests check_f98c956b8467_31 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第三十七条（节选）　鼓励从事快递、外卖等配送活动电动自行车配备充电行为监测装置，及时提示预警违规停放充电行为。
政策表述与事项
-/
def check_f98c956b8467_37 : Rule := ⟨"", [.encourage], .none, "从事快递、外卖等配送活动电动自行车配备充电行为监测装置，及时提示预警违规停放充电行为"⟩
theorem rule_f98c956b8467_37 (e : Evidence) (cs : List Claim) :
    review check_f98c956b8467_37 e cs = .matchesText ↔ applies check_f98c956b8467_37 e cs :=
  matches_iff check_f98c956b8467_37 e cs
example : tests check_f98c956b8467_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第二十五条（节选）　鼓励社会资本参与湿地保护、利用和修复活动，推动湿地生态产品价值实现。
政策表述与事项
-/
def check_9c2b30aeec61_25 : Rule := ⟨"", [.encourage], .none, "社会资本参与湿地保护、利用和修复活动，推动湿地生态产品价值实现"⟩
theorem rule_9c2b30aeec61_25 (e : Evidence) (cs : List Claim) :
    review check_9c2b30aeec61_25 e cs = .matchesText ↔ applies check_9c2b30aeec61_25 e cs :=
  matches_iff check_9c2b30aeec61_25 e cs
example : tests check_9c2b30aeec61_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十一条（节选）　鼓励电子商务经营者挖掘用户需求，推动社交电商、直播电商、内容电商、社区电商等新业态发展。
政策表述与事项
-/
def check_6b46de890ed9_11 : Rule := ⟨"", [.encourage], .none, "电子商务经营者挖掘用户需求，推动社交电商、直播电商、内容电商、社区电商等新业态发展"⟩
theorem rule_6b46de890ed9_11 (e : Evidence) (cs : List Claim) :
    review check_6b46de890ed9_11 e cs = .matchesText ↔ applies check_6b46de890ed9_11 e cs :=
  matches_iff check_6b46de890ed9_11 e cs
example : tests check_6b46de890ed9_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第十五条（节选）　支持金融机构依托跨境电子商务综合服务平台，为跨境电子商务经营者收汇、付汇提供便利服务。
政策表述与事项
-/
def check_6b46de890ed9_15 : Rule := ⟨"", [.support], .none, "金融机构依托跨境电子商务综合服务平台，为跨境电子商务经营者收汇、付汇提供便利服务"⟩
theorem rule_6b46de890ed9_15 (e : Evidence) (cs : List Claim) :
    review check_6b46de890ed9_15 e cs = .matchesText ↔ applies check_6b46de890ed9_15 e cs :=
  matches_iff check_6b46de890ed9_15 e cs
example : tests check_6b46de890ed9_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第二十四条（节选）　支持数字技术与电子商务深度融合，利用数字技术促进电子商务产业改造升级，推进大数据、物联网、人工智能、区块链、云计算等新一代信息技术在电子商务产业中的集成创新和融合应用。
政策表述与事项
-/
def check_6b46de890ed9_24 : Rule := ⟨"", [.support], .none, "数字技术与电子商务深度融合，利用数字技术促进电子商务产业改造升级，推进大数据、物联网、人工智能、区块链、云计算等新一代信息技术在电子商务产业中的集成创新和融合应用"⟩
theorem rule_6b46de890ed9_24 (e : Evidence) (cs : List Claim) :
    review check_6b46de890ed9_24 e cs = .matchesText ↔ applies check_6b46de890ed9_24 e cs :=
  matches_iff check_6b46de890ed9_24 e cs
example : tests check_6b46de890ed9_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第二十五条（节选）　鼓励电子商务经营者、电子商务产业载体加强数据融合共享，整合订单需求、物流、产能、供应链等数据，优化配置产业链资源。
政策表述与事项
-/
def check_6b46de890ed9_25 : Rule := ⟨"", [.encourage], .none, "电子商务经营者、电子商务产业载体加强数据融合共享，整合订单需求、物流、产能、供应链等数据，优化配置产业链资源"⟩
theorem rule_6b46de890ed9_25 (e : Evidence) (cs : List Claim) :
    review check_6b46de890ed9_25 e cs = .matchesText ↔ applies check_6b46de890ed9_25 e cs :=
  matches_iff check_6b46de890ed9_25 e cs
example : tests check_6b46de890ed9_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第二十八条（节选）　支持农村居民利用农副产品生产、手工艺品制作、生态休闲旅游等农村特色产业，开展多种形式的电子商务创业就业。
政策表述与事项
-/
def check_6b46de890ed9_28 : Rule := ⟨"", [.support], .none, "农村居民利用农副产品生产、手工艺品制作、生态休闲旅游等农村特色产业，开展多种形式的电子商务创业就业"⟩
theorem rule_6b46de890ed9_28 (e : Evidence) (cs : List Claim) :
    review check_6b46de890ed9_28 e cs = .matchesText ↔ applies check_6b46de890ed9_28 e cs :=
  matches_iff check_6b46de890ed9_28 e cs
example : tests check_6b46de890ed9_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第三十二条（节选）　鼓励电子商务经营、国际货运班列、跨境快递服务等企业在国际物流重要节点区域设置海外仓，为跨境电子商务经营者提供通关、仓储配送、营销展示、退换货和售后维修等服务，完善境外物流和快递服务网络。
政策表述与事项
-/
def check_6b46de890ed9_32 : Rule := ⟨"", [.encourage], .none, "电子商务经营、国际货运班列、跨境快递服务等企业在国际物流重要节点区域设置海外仓，为跨境电子商务经营者提供通关、仓储配送、营销展示、退换货和售后维修等服务，完善境外物流和快递服务网络"⟩
theorem rule_6b46de890ed9_32 (e : Evidence) (cs : List Claim) :
    review check_6b46de890ed9_32 e cs = .matchesText ↔ applies check_6b46de890ed9_32 e cs :=
  matches_iff check_6b46de890ed9_32 e cs
example : tests check_6b46de890ed9_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第八条（节选）　鼓励社会各方共同参与社会信用体系建设，提高诚实守信意识，营造守信光荣、失信可耻的社会环境。
政策表述与事项
-/
def check_5079ded6f420_8 : Rule := ⟨"", [.encourage], .none, "社会各方共同参与社会信用体系建设，提高诚实守信意识，营造守信光荣、失信可耻的社会环境"⟩
theorem rule_5079ded6f420_8 (e : Evidence) (cs : List Claim) :
    review check_5079ded6f420_8 e cs = .matchesText ↔ applies check_5079ded6f420_8 e cs :=
  matches_iff check_5079ded6f420_8 e cs
example : tests check_5079ded6f420_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二十七条（节选）　鼓励自然人、法人和非法人组织在开展金融活动、市场交易、企业管理、行业管理、社会公益等活动中，使用社会信用信息，购买信用服务。
政策表述与事项
-/
def check_5079ded6f420_27 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织在开展金融活动、市场交易、企业管理、行业管理、社会公益等活动中，使用社会信用信息，购买信用服务"⟩
theorem rule_5079ded6f420_27 (e : Evidence) (cs : List Claim) :
    review check_5079ded6f420_27 e cs = .matchesText ↔ applies check_5079ded6f420_27 e cs :=
  matches_iff check_5079ded6f420_27 e cs
example : tests check_5079ded6f420_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第五十条（节选）　鼓励社会信用服务机构利用大数据等技术开发具有自主知识产权的信用产品，开拓信用使用领域。
政策表述与事项
-/
def check_5079ded6f420_50 : Rule := ⟨"", [.encourage], .none, "社会信用服务机构利用大数据等技术开发具有自主知识产权的信用产品，开拓信用使用领域"⟩
theorem rule_5079ded6f420_50 (e : Evidence) (cs : List Claim) :
    review check_5079ded6f420_50 e cs = .matchesText ↔ applies check_5079ded6f420_50 e cs :=
  matches_iff check_5079ded6f420_50 e cs
example : tests check_5079ded6f420_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第五十一条（节选）　鼓励在重点行业管理中引入社会信用服务机构提供信用服务，为行业信用档案建设、备案、资质准入提供基础社会信用信息查询和核查服务，提供行业信用状况监测报告。
政策表述与事项
-/
def check_5079ded6f420_51 : Rule := ⟨"", [.encourage], .none, "在重点行业管理中引入社会信用服务机构提供信用服务，为行业信用档案建设、备案、资质准入提供基础社会信用信息查询和核查服务，提供行业信用状况监测报告"⟩
theorem rule_5079ded6f420_51 (e : Evidence) (cs : List Claim) :
    review check_5079ded6f420_51 e cs = .matchesText ↔ applies check_5079ded6f420_51 e cs :=
  matches_iff check_5079ded6f420_51 e cs
example : tests check_5079ded6f420_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
