import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第十三条（节选）　大运河岸线保护区的范围包括：（一）引起深泓变迁的节点段或者改变分汊河段分流态势的分汇流段等重要河势敏感区；（二）列入集中式饮用水水源地名录的水源地；
列举前两项归类核对
-/
def check_461c8651c8b6_13 : Rule :=
  ⟨"大运河岸线保护区的范围包括", .member, "引起深泓变迁的节点段或者改变分汊河段分流态势的分汇流段等重要河势敏感区", "列入集中式饮用水水源地名录的水源地"⟩
theorem rule_461c8651c8b6_13 (e : Evidence) (i : Position) :
    review check_461c8651c8b6_13 e i = .listed ↔
    e.applies check_461c8651c8b6_13 i (words check_461c8651c8b6_13 i) = .yes ∧
    e.fact check_461c8651c8b6_13 i (words check_461c8651c8b6_13 i) = .yes :=
  positive_iff check_461c8651c8b6_13 e i
example : tests check_461c8651c8b6_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第十四条（节选）　大运河岸线保留区的范围包括：（一）河势变化剧烈、岸线开发利用条件较差，暂不具备开发利用条件的岸段；（二）位于重要生态敏感区，但未纳入生态保护红线范围内的河湖岸线；
列举前两项归类核对
-/
def check_461c8651c8b6_14 : Rule :=
  ⟨"大运河岸线保留区的范围包括", .member, "河势变化剧烈、岸线开发利用条件较差，暂不具备开发利用条件的岸段", "位于重要生态敏感区，但未纳入生态保护红线范围内的河湖岸线"⟩
theorem rule_461c8651c8b6_14 (e : Evidence) (i : Position) :
    review check_461c8651c8b6_14 e i = .listed ↔
    e.applies check_461c8651c8b6_14 i (words check_461c8651c8b6_14 i) = .yes ∧
    e.fact check_461c8651c8b6_14 i (words check_461c8651c8b6_14 i) = .yes :=
  positive_iff check_461c8651c8b6_14 e i
example : tests check_461c8651c8b6_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济宁市大运河岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
原文节选
第十五条（节选）　大运河岸线控制利用区的范围包括：（一）岸线开发利用程度相对较高的岸段，为避免进一步开发可能对防洪安全、河势稳定、供水安全、航道稳定、遗产安全等带来不利影响，需要控制或者减少其开发利用强度的岸段；（二）重要险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区、水土流失严重区需要控制开发利用方式的岸段；
列举前两项归类核对
-/
def check_461c8651c8b6_15 : Rule :=
  ⟨"大运河岸线控制利用区的范围包括", .member, "岸线开发利用程度相对较高的岸段，为避免进一步开发可能对防洪安全、河势稳定、供水安全、航道稳定、遗产安全等带来不利影响，需要控制或者减少其开发利用强度的岸段", "重要险工险段、重要涉水工程及设施、河势变化敏感区、地质灾害易发区、水土流失严重区需要控制开发利用方式的岸段"⟩
theorem rule_461c8651c8b6_15 (e : Evidence) (i : Position) :
    review check_461c8651c8b6_15 e i = .listed ↔
    e.applies check_461c8651c8b6_15 i (words check_461c8651c8b6_15 i) = .yes ∧
    e.fact check_461c8651c8b6_15 i (words check_461c8651c8b6_15 i) = .yes :=
  positive_iff check_461c8651c8b6_15 e i
example : tests check_461c8651c8b6_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十二条（节选）　总体规划范围包括：（一）市域范围内泗河干流的流经区域；（二）支流与干流汇合口回延一千米的流经区域。
列举前两项归类核对
-/
def check_e4bb4907277a_12 : Rule :=
  ⟨"总体规划范围包括", .member, "市域范围内泗河干流的流经区域", "支流与干流汇合口回延一千米的流经区域"⟩
theorem rule_e4bb4907277a_12 (e : Evidence) (i : Position) :
    review check_e4bb4907277a_12 e i = .listed ↔
    e.applies check_e4bb4907277a_12 i (words check_e4bb4907277a_12 i) = .yes ∧
    e.fact check_e4bb4907277a_12 i (words check_e4bb4907277a_12 i) = .yes :=
  positive_iff check_e4bb4907277a_12 e i
example : tests check_e4bb4907277a_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十三条（节选）　水域管理区范围包括：（一）有堤防的河段为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防及背水堤脚外侧十米护堤地；（二）无堤防的河段为河口岸线向外十米以内的区域。
列举前两项归类核对
-/
def check_e4bb4907277a_13 : Rule :=
  ⟨"水域管理区范围包括", .member, "有堤防的河段为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防及背水堤脚外侧十米护堤地", "无堤防的河段为河口岸线向外十米以内的区域"⟩
theorem rule_e4bb4907277a_13 (e : Evidence) (i : Position) :
    review check_e4bb4907277a_13 e i = .listed ↔
    e.applies check_e4bb4907277a_13 i (words check_e4bb4907277a_13 i) = .yes ∧
    e.fact check_e4bb4907277a_13 i (words check_e4bb4907277a_13 i) = .yes :=
  positive_iff check_e4bb4907277a_13 e i
example : tests check_e4bb4907277a_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
