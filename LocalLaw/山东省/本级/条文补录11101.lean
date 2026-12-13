import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三条（节选）　农产品质量安全工作实行源头治理、风险管理、全程控制，建立科学、严格的监督管理制度，落实农产品生产经营者主体责任、政府属地管理责任和部门监督管理责任，构建协同、高效的社会共治体系。
并列措施记录核对
-/
def check_f1aa2e44d4e4_3 : Rule :=
  ⟨"农产品质量安全工作实行源头治理、风险管理、全程控制，建立科学、严格的监督管理制度，落实农产品生产经营者主体责任、政府属地管理责任和部门监督管理责任，构建协同、高效的社会共治体系。", ["源头治理", "风险管理", "全程控制"], .series⟩
theorem rule_f1aa2e44d4e4_3 (e : Evidence) :
    review check_f1aa2e44d4e4_3 e = .recorded ↔ e.scope check_f1aa2e44d4e4_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_f1aa2e44d4e4_3.items ≠ [] ∧ (∀ x ∈ check_f1aa2e44d4e4_3.items, e.item x = .yes) ∧
      relationFact check_f1aa2e44d4e4_3 e = .yes :=
  recorded_iff check_f1aa2e44d4e4_3 e
example : tests check_f1aa2e44d4e4_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省口岸综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871b6a72fc5
原文节选
第十九条（节选）　港口管理部门应当本着有序高效、安全畅通的原则组织船舶装卸作业，旅游船和定期客货班轮应当优先安排。
并列工作原则逐项记录
-/
def check_f9bad2dc8c42_19 : Rule :=
  ⟨"港口管理部门应当本着有序高效、安全畅通的原则组织船舶装卸作业，旅游船和定期客货班轮应当优先安排。", ["有序高效", "安全畅通"], .plain⟩
theorem rule_f9bad2dc8c42_19 (e : Evidence) :
    review check_f9bad2dc8c42_19 e = .recorded ↔ e.scope check_f9bad2dc8c42_19.passage = .yes ∧ e.sameCase = .yes ∧
      check_f9bad2dc8c42_19.items ≠ [] ∧ (∀ x ∈ check_f9bad2dc8c42_19.items, e.item x = .yes) ∧
      relationFact check_f9bad2dc8c42_19 e = .yes :=
  recorded_iff check_f9bad2dc8c42_19 e
example : tests check_f9bad2dc8c42_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第五条（节选）　国有林场实行以林为主、多种经营、综合开发、全面发展的方针。
并列工作原则逐项记录
-/
def check_da28f18c756f_5 : Rule :=
  ⟨"国有林场实行以林为主、多种经营、综合开发、全面发展的方针。", ["以林为主", "多种经营", "综合开发", "全面发展"], .plain⟩
theorem rule_da28f18c756f_5 (e : Evidence) :
    review check_da28f18c756f_5 e = .recorded ↔ e.scope check_da28f18c756f_5.passage = .yes ∧ e.sameCase = .yes ∧
      check_da28f18c756f_5.items ≠ [] ∧ (∀ x ∈ check_da28f18c756f_5.items, e.item x = .yes) ∧
      relationFact check_da28f18c756f_5 e = .yes :=
  recorded_iff check_da28f18c756f_5 e
example : tests check_da28f18c756f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第七十三条（节选）　省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
并列措施记录核对
-/
def check_0a3ad8d73c99_73 : Rule :=
  ⟨"省人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。", ["科学立法", "民主立法", "依法立法"], .series⟩
theorem rule_0a3ad8d73c99_73 (e : Evidence) :
    review check_0a3ad8d73c99_73 e = .recorded ↔ e.scope check_0a3ad8d73c99_73.passage = .yes ∧ e.sameCase = .yes ∧
      check_0a3ad8d73c99_73.items ≠ [] ∧ (∀ x ∈ check_0a3ad8d73c99_73.items, e.item x = .yes) ∧
      relationFact check_0a3ad8d73c99_73 e = .yes :=
  recorded_iff check_0a3ad8d73c99_73 e
example : tests check_0a3ad8d73c99_73 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第二条（节选）　居民委员会是居民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_4af06e34dada_2 : Rule :=
  ⟨"居民委员会是居民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_4af06e34dada_2 (e : Evidence) :
    review check_4af06e34dada_2 e = .recorded ↔ e.scope check_4af06e34dada_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_4af06e34dada_2.items ≠ [] ∧ (∀ x ∈ check_4af06e34dada_2.items, e.item x = .yes) ∧
      relationFact check_4af06e34dada_2 e = .yes :=
  recorded_iff check_4af06e34dada_2 e
example : tests check_4af06e34dada_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第二条（节选）　村民委员会是村民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_6b19ac689f38_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我服务、自我教育、自我监督的基层群众性自治组织，实行民主选举、民主协商、民主决策、民主管理、民主监督。", ["民主选举", "民主协商", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_6b19ac689f38_2 (e : Evidence) :
    review check_6b19ac689f38_2 e = .recorded ↔ e.scope check_6b19ac689f38_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_6b19ac689f38_2.items ≠ [] ∧ (∀ x ∈ check_6b19ac689f38_2.items, e.item x = .yes) ∧
      relationFact check_6b19ac689f38_2 e = .yes :=
  recorded_iff check_6b19ac689f38_2 e
example : tests check_6b19ac689f38_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第三条（节选）　文物保护工作坚持中国共产党的领导，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。
并列工作原则逐项记录
-/
def check_bf4fbe9dcf81_3 : Rule :=
  ⟨"文物保护工作坚持中国共产党的领导，贯彻落实保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求。", ["保护第一", "加强管理", "挖掘价值", "有效利用", "让文物活起来"], .plain⟩
theorem rule_bf4fbe9dcf81_3 (e : Evidence) :
    review check_bf4fbe9dcf81_3 e = .recorded ↔ e.scope check_bf4fbe9dcf81_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_bf4fbe9dcf81_3.items ≠ [] ∧ (∀ x ∈ check_bf4fbe9dcf81_3.items, e.item x = .yes) ∧
      relationFact check_bf4fbe9dcf81_3 e = .yes :=
  recorded_iff check_bf4fbe9dcf81_3 e
example : tests check_bf4fbe9dcf81_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第三十七条（节选）　入驻工业园区的工业企业排放的废水应当按照分类收集、分质处理的要求进行预处理，达到工业园区集中处理设施处理工艺要求后方可排放。
并列工作原则逐项记录
-/
def check_8979e7549857_37 : Rule :=
  ⟨"入驻工业园区的工业企业排放的废水应当按照分类收集、分质处理的要求进行预处理，达到工业园区集中处理设施处理工艺要求后方可排放。", ["分类收集", "分质处理"], .plain⟩
theorem rule_8979e7549857_37 (e : Evidence) :
    review check_8979e7549857_37 e = .recorded ↔ e.scope check_8979e7549857_37.passage = .yes ∧ e.sameCase = .yes ∧
      check_8979e7549857_37.items ≠ [] ∧ (∀ x ∈ check_8979e7549857_37.items, e.item x = .yes) ∧
      relationFact check_8979e7549857_37 e = .yes :=
  recorded_iff check_8979e7549857_37 e
example : tests check_8979e7549857_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
