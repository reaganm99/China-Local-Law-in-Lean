import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第八条（节选）　鼓励和支持社会各类投资主体参与固体废物利用、处置项目的建设和运营，促进固体废物污染环境防治产业的发展。
政策表述与事项
-/
def check_ed87aab0dcb2_8 : Rule := ⟨"", [.encourage, .support], .none, "社会各类投资主体参与固体废物利用、处置项目的建设和运营，促进固体废物污染环境防治产业的发展"⟩
theorem rule_ed87aab0dcb2_8 (e : Evidence) (cs : List Claim) :
    review check_ed87aab0dcb2_8 e cs = .matchesText ↔ applies check_ed87aab0dcb2_8 e cs :=
  matches_iff check_ed87aab0dcb2_8 e cs
example : tests check_ed87aab0dcb2_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第十三条（节选）　鼓励再生资源回收单位在住宅区、商场、超市、便利店等场所设置便民回收点或者回收设施，建立预约回收平台，公开交易目录以及价格，通过定点回收和上门回收等方式，提高可回收物的回收率。
政策表述与事项
-/
def check_266a91480f88_13 : Rule := ⟨"", [.encourage], .none, "再生资源回收单位在住宅区、商场、超市、便利店等场所设置便民回收点或者回收设施，建立预约回收平台，公开交易目录以及价格，通过定点回收和上门回收等方式，提高可回收物的回收率"⟩
theorem rule_266a91480f88_13 (e : Evidence) (cs : List Claim) :
    review check_266a91480f88_13 e cs = .matchesText ↔ applies check_266a91480f88_13 e cs :=
  matches_iff check_266a91480f88_13 e cs
example : tests check_266a91480f88_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第二十条（节选）　鼓励利用社会资本参与城市垃圾的清扫、收集、贮存、运输、利用、处置等工作，促进城市垃圾处理产业化发展。
政策表述与事项
-/
def check_266a91480f88_20 : Rule := ⟨"", [.encourage], .none, "利用社会资本参与城市垃圾的清扫、收集、贮存、运输、利用、处置等工作，促进城市垃圾处理产业化发展"⟩
theorem rule_266a91480f88_20 (e : Evidence) (cs : List Claim) :
    review check_266a91480f88_20 e cs = .matchesText ↔ applies check_266a91480f88_20 e cs :=
  matches_iff check_266a91480f88_20 e cs
example : tests check_266a91480f88_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第二十四条（节选）　鼓励和引导发展森林旅游新业态，通过租赁、特许经营等方式开发森林旅游、森林康养、自然教育等生态旅游产品，有序推进森林步道建设。
政策表述与事项
-/
def check_dc6d3b0dbf17_24 : Rule := ⟨"", [.encourage, .guide], .none, "发展森林旅游新业态，通过租赁、特许经营等方式开发森林旅游、森林康养、自然教育等生态旅游产品，有序推进森林步道建设"⟩
theorem rule_dc6d3b0dbf17_24 (e : Evidence) (cs : List Claim) :
    review check_dc6d3b0dbf17_24 e cs = .matchesText ↔ applies check_dc6d3b0dbf17_24 e cs :=
  matches_iff check_dc6d3b0dbf17_24 e cs
example : tests check_dc6d3b0dbf17_24 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第九条（节选）　鼓励、引导社会力量投资或者以其他方式参与神头泉域水资源的保护和合理开发利用，开展科技创新活动和泉域文化研究，促进泉域特色产业发展。
政策表述与事项
-/
def check_06ea2ab4fc2d_9 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量投资或者以其他方式参与神头泉域水资源的保护和合理开发利用，开展科技创新活动和泉域文化研究，促进泉域特色产业发展"⟩
theorem rule_06ea2ab4fc2d_9 (e : Evidence) (cs : List Claim) :
    review check_06ea2ab4fc2d_9 e cs = .matchesText ↔ applies check_06ea2ab4fc2d_9 e cs :=
  matches_iff check_06ea2ab4fc2d_9 e cs
example : tests check_06ea2ab4fc2d_9 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
