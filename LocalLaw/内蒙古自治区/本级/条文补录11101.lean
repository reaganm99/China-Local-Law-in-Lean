import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区全方位建设模范自治区促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc57ba092640
原文节选
第四十一条（节选）　自治区坚持节约优先、保护优先、自然恢复为主的方针，牢固树立绿水青山就是金山银山的理念，围绕美丽中国建设，统筹推进绿色发展、循环发展、低碳发展，坚持山水林田湖草沙一体化保护和系统治理，以高品质生态环境支撑高质量发展，筑牢我国北方重要生态安全屏障。
并列工作原则逐项记录
-/
def check_930d1af38599_41 : Rule :=
  ⟨"自治区坚持节约优先、保护优先、自然恢复为主的方针，牢固树立绿水青山就是金山银山的理念，围绕美丽中国建设，统筹推进绿色发展、循环发展、低碳发展，坚持山水林田湖草沙一体化保护和系统治理，以高品质生态环境支撑高质量发展，筑牢我国北方重要生态安全屏障。", ["节约优先", "保护优先", "自然恢复为主"], .plain⟩
theorem rule_930d1af38599_41 (e : Evidence) :
    review check_930d1af38599_41 e = .recorded ↔ e.scope check_930d1af38599_41.passage = .yes ∧ e.sameCase = .yes ∧
      check_930d1af38599_41.items ≠ [] ∧ (∀ x ∈ check_930d1af38599_41.items, e.item x = .yes) ∧
      relationFact check_930d1af38599_41 e = .yes :=
  recorded_iff check_930d1af38599_41 e
example : tests check_930d1af38599_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第三条（节选）　公路工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护并重的原则。
原则的逐项及关联记录
-/
def check_4efbf2d4673e_3 : Rule :=
  ⟨"公路工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，遵循全面规划、合理布局、确保质量、保障畅通、保护环境、建设改造与养护并重的原则。", ["全面规划", "合理布局", "确保质量", "保障畅通", "保护环境", "建设改造与养护并重"], .link⟩
theorem rule_4efbf2d4673e_3 (e : Evidence) :
    review check_4efbf2d4673e_3 e = .recorded ↔ e.scope check_4efbf2d4673e_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_4efbf2d4673e_3.items ≠ [] ∧ (∀ x ∈ check_4efbf2d4673e_3.items, e.item x = .yes) ∧
      relationFact check_4efbf2d4673e_3 e = .yes :=
  recorded_iff check_4efbf2d4673e_3 e
example : tests check_4efbf2d4673e_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第二条（节选）　嘎查村民委员会是嘎查村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_701d4899eb57_2 : Rule :=
  ⟨"嘎查村民委员会是嘎查村民自我管理、自我教育、自我服务的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_701d4899eb57_2 (e : Evidence) :
    review check_701d4899eb57_2 e = .recorded ↔ e.scope check_701d4899eb57_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_701d4899eb57_2.items ≠ [] ∧ (∀ x ∈ check_701d4899eb57_2.items, e.item x = .yes) ∧
      relationFact check_701d4899eb57_2 e = .yes :=
  recorded_iff check_701d4899eb57_2 e
example : tests check_701d4899eb57_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
原文节选
第三条（节选）　矿产资源开发利用和保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻总体国家安全观，统筹发展和安全，坚持生态优先、绿色发展，坚持开发利用与保护并重，遵循保障安全、节约集约、循环利用、科技支撑的原则。
并列工作原则逐项记录
-/
def check_4b2c6d067d90_3 : Rule :=
  ⟨"矿产资源开发利用和保护工作坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，贯彻总体国家安全观，统筹发展和安全，坚持生态优先、绿色发展，坚持开发利用与保护并重，遵循保障安全、节约集约、循环利用、科技支撑的原则。", ["保障安全", "节约集约", "循环利用", "科技支撑"], .plain⟩
theorem rule_4b2c6d067d90_3 (e : Evidence) :
    review check_4b2c6d067d90_3 e = .recorded ↔ e.scope check_4b2c6d067d90_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_4b2c6d067d90_3.items ≠ [] ∧ (∀ x ∈ check_4b2c6d067d90_3.items, e.item x = .yes) ∧
      relationFact check_4b2c6d067d90_3 e = .yes :=
  recorded_iff check_4b2c6d067d90_3 e
example : tests check_4b2c6d067d90_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第四条（节选）　科协坚持科技是第一生产力、人才是第一资源、创新是第一动力，深入实施科教兴国战略、人才强国战略、创新驱动战略，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持为科技工作者服务、为创新驱动发展服务、为提高全民科学素质服务、为党和政府科学决策服务，坚定不移走中国特色社会主义群团发展道路，最广泛地把广大科技工作者团结凝聚在党的周围，弘扬科学家精神，涵养优良学风，自觉履行高水平科技自立自强的使命担当。
并列措施记录核对
-/
def check_f5fc88e3f300_4 : Rule :=
  ⟨"科协坚持科技是第一生产力、人才是第一资源、创新是第一动力，深入实施科教兴国战略、人才强国战略、创新驱动战略，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持为科技工作者服务、为创新驱动发展服务、为提高全民科学素质服务、为党和政府科学决策服务，坚定不移走中国特色社会主义群团发展道路，最广泛地把广大科技工作者团结凝聚在党的周围，弘扬科学家精神，涵养优良学风，自觉履行高水平科技自立自强的使命担当。", ["科技是第一生产力", "人才是第一资源", "创新是第一动力"], .series⟩
theorem rule_f5fc88e3f300_4 (e : Evidence) :
    review check_f5fc88e3f300_4 e = .recorded ↔ e.scope check_f5fc88e3f300_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_f5fc88e3f300_4.items ≠ [] ∧ (∀ x ∈ check_f5fc88e3f300_4.items, e.item x = .yes) ∧
      relationFact check_f5fc88e3f300_4 e = .yes :=
  recorded_iff check_f5fc88e3f300_4 e
example : tests check_f5fc88e3f300_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
