import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第十四条（节选）　乡村振兴应当以产业发展为重点，保障粮食和重要农产品有效供给和质量安全，坚持质量兴农、绿色兴农、品牌强农，加快高效种养业和绿色食品业转型升级，深化农业供给侧结构性改革，推进农业全产业链发展，提升农业规模化、产业化、集约化水平，形成以粮食产业、规模种养、高效生态循环农业、食品加工、冷链仓储物流和文化养老休闲旅游互为支撑的乡村振兴产业结构，培育农村新产业、新业态、新模式，推动一二三产业融合发展，突出优势特色，发展农业产业化集群，实现农业高质量发展。
并列措施记录核对
-/
def check_5f8b6588fa94_14 : Rule :=
  ⟨"乡村振兴应当以产业发展为重点，保障粮食和重要农产品有效供给和质量安全，坚持质量兴农、绿色兴农、品牌强农，加快高效种养业和绿色食品业转型升级，深化农业供给侧结构性改革，推进农业全产业链发展，提升农业规模化、产业化、集约化水平，形成以粮食产业、规模种养、高效生态循环农业、食品加工、冷链仓储物流和文化养老休闲旅游互为支撑的乡村振兴产业结构，培育农村新产业、新业态、新模式，推动一二三产业融合发展，突出优势特色，发展农业产业化集群，实现农业高质量发展。", ["质量兴农", "绿色兴农", "品牌强农"], .series⟩
theorem rule_5f8b6588fa94_14 (e : Evidence) :
    review check_5f8b6588fa94_14 e = .recorded ↔ e.scope check_5f8b6588fa94_14.passage = .yes ∧ e.sameCase = .yes ∧
      check_5f8b6588fa94_14.items ≠ [] ∧ (∀ x ∈ check_5f8b6588fa94_14.items, e.item x = .yes) ∧
      relationFact check_5f8b6588fa94_14 e = .yes :=
  recorded_iff check_5f8b6588fa94_14 e
example : tests check_5f8b6588fa94_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第二十九条（节选）　加快建设森林小镇、森林乡村，加强天然林、公益林和湿地保护，落实河长制、湖长制、林长制，依法管护乡村河湖水域岸线，改善乡村生态环境。
并列措施记录核对
-/
def check_5f8b6588fa94_29 : Rule :=
  ⟨"加快建设森林小镇、森林乡村，加强天然林、公益林和湿地保护，落实河长制、湖长制、林长制，依法管护乡村河湖水域岸线，改善乡村生态环境。", ["河长制", "湖长制", "林长制"], .series⟩
theorem rule_5f8b6588fa94_29 (e : Evidence) :
    review check_5f8b6588fa94_29 e = .recorded ↔ e.scope check_5f8b6588fa94_29.passage = .yes ∧ e.sameCase = .yes ∧
      check_5f8b6588fa94_29.items ≠ [] ∧ (∀ x ∈ check_5f8b6588fa94_29.items, e.item x = .yes) ∧
      relationFact check_5f8b6588fa94_29 e = .yes :=
  recorded_iff check_5f8b6588fa94_29 e
example : tests check_5f8b6588fa94_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二条（节选）　居民委员会是居民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_d2dd28b37cc8_2 : Rule :=
  ⟨"居民委员会是居民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_d2dd28b37cc8_2 (e : Evidence) :
    review check_d2dd28b37cc8_2 e = .recorded ↔ e.scope check_d2dd28b37cc8_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_d2dd28b37cc8_2.items ≠ [] ∧ (∀ x ∈ check_d2dd28b37cc8_2.items, e.item x = .yes) ∧
      relationFact check_d2dd28b37cc8_2 e = .yes :=
  recorded_iff check_d2dd28b37cc8_2 e
example : tests check_d2dd28b37cc8_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第二条（节选）　村民委员会是村民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_d0c5150030bb_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_d0c5150030bb_2 (e : Evidence) :
    review check_d0c5150030bb_2 e = .recorded ↔ e.scope check_d0c5150030bb_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_d0c5150030bb_2.items ≠ [] ∧ (∀ x ∈ check_d0c5150030bb_2.items, e.item x = .yes) ∧
      relationFact check_d0c5150030bb_2 e = .yes :=
  recorded_iff check_d0c5150030bb_2 e
example : tests check_d0c5150030bb_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
