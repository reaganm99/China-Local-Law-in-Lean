import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二条（节选）　村民委员会是村民自我管理、自我教育、自我服务、自我监督的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。
并列措施记录核对
-/
def check_e485c6895669_2 : Rule :=
  ⟨"村民委员会是村民自我管理、自我教育、自我服务、自我监督的基层群众性自治组织，实行民主选举、民主决策、民主管理、民主监督。", ["民主选举", "民主决策", "民主管理", "民主监督"], .series⟩
theorem rule_e485c6895669_2 (e : Evidence) :
    review check_e485c6895669_2 e = .recorded ↔ e.scope check_e485c6895669_2.passage = .yes ∧ e.sameCase = .yes ∧
      check_e485c6895669_2.items ≠ [] ∧ (∀ x ∈ check_e485c6895669_2.items, e.item x = .yes) ∧
      relationFact check_e485c6895669_2 e = .yes :=
  recorded_iff check_e485c6895669_2 e
example : tests check_e485c6895669_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。
并列工作原则逐项记录
-/
def check_6442fbee8fb4_3 : Rule :=
  ⟨"水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针。", ["预防为主", "保护优先", "全面规划", "综合治理", "因地制宜", "突出重点", "科学管理", "注重效益"], .plain⟩
theorem rule_6442fbee8fb4_3 (e : Evidence) :
    review check_6442fbee8fb4_3 e = .recorded ↔ e.scope check_6442fbee8fb4_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_6442fbee8fb4_3.items ≠ [] ∧ (∀ x ∈ check_6442fbee8fb4_3.items, e.item x = .yes) ∧
      relationFact check_6442fbee8fb4_3 e = .yes :=
  recorded_iff check_6442fbee8fb4_3 e
example : tests check_6442fbee8fb4_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第三条（节选）　矿山安全工作贯彻安全第一、预防为主的方针，实行企业负责、行业管理、国家监察、群众监督的体制。
并列工作原则逐项记录
-/
def check_c96271d04ce1_3 : Rule :=
  ⟨"矿山安全工作贯彻安全第一、预防为主的方针，实行企业负责、行业管理、国家监察、群众监督的体制。", ["安全第一", "预防为主"], .plain⟩
theorem rule_c96271d04ce1_3 (e : Evidence) :
    review check_c96271d04ce1_3 e = .recorded ↔ e.scope check_c96271d04ce1_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_c96271d04ce1_3.items ≠ [] ∧ (∀ x ∈ check_c96271d04ce1_3.items, e.item x = .yes) ∧
      relationFact check_c96271d04ce1_3 e = .yes :=
  recorded_iff check_c96271d04ce1_3 e
example : tests check_c96271d04ce1_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四十八条（节选）　建设征地补偿和移民安置资金由移民管理机构实行专户存储、专账核算、专款专用，按照年度计划和实施进度逐级拨付、使用。
并列措施记录核对
-/
def check_eec87d4dc73c_48 : Rule :=
  ⟨"建设征地补偿和移民安置资金由移民管理机构实行专户存储、专账核算、专款专用，按照年度计划和实施进度逐级拨付、使用。", ["专户存储", "专账核算", "专款专用"], .series⟩
theorem rule_eec87d4dc73c_48 (e : Evidence) :
    review check_eec87d4dc73c_48 e = .recorded ↔ e.scope check_eec87d4dc73c_48.passage = .yes ∧ e.sameCase = .yes ∧
      check_eec87d4dc73c_48.items ≠ [] ∧ (∀ x ∈ check_eec87d4dc73c_48.items, e.item x = .yes) ∧
      relationFact check_eec87d4dc73c_48 e = .yes :=
  recorded_iff check_eec87d4dc73c_48 e
example : tests check_eec87d4dc73c_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第六条（节选）　天然林保护管理坚持保护天然林与培育人工林相结合;实行分类经营，合理利用;坚持生态效益、社会效益、经济效益相统一的原则。
原则的逐项及关联记录
-/
def check_0b15e21c1158_6 : Rule :=
  ⟨"天然林保护管理坚持保护天然林与培育人工林相结合;实行分类经营，合理利用;坚持生态效益、社会效益、经济效益相统一的原则。", ["生态效益", "社会效益", "经济效益相统一"], .link⟩
theorem rule_0b15e21c1158_6 (e : Evidence) :
    review check_0b15e21c1158_6 e = .recorded ↔ e.scope check_0b15e21c1158_6.passage = .yes ∧ e.sameCase = .yes ∧
      check_0b15e21c1158_6.items ≠ [] ∧ (∀ x ∈ check_0b15e21c1158_6.items, e.item x = .yes) ∧
      relationFact check_0b15e21c1158_6 e = .yes :=
  recorded_iff check_0b15e21c1158_6 e
example : tests check_0b15e21c1158_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .wrongRelation, .pending, .recorded, .recorded] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第三条（节选）　村务公开坚持全面、真实、及时的原则，实行村务事前、事中、事后全过程公开。
并列工作原则逐项记录
-/
def check_818dbe345820_3 : Rule :=
  ⟨"村务公开坚持全面、真实、及时的原则，实行村务事前、事中、事后全过程公开。", ["全面", "真实", "及时"], .plain⟩
theorem rule_818dbe345820_3 (e : Evidence) :
    review check_818dbe345820_3 e = .recorded ↔ e.scope check_818dbe345820_3.passage = .yes ∧ e.sameCase = .yes ∧
      check_818dbe345820_3.items ≠ [] ∧ (∀ x ∈ check_818dbe345820_3.items, e.item x = .yes) ∧
      relationFact check_818dbe345820_3 e = .yes :=
  recorded_iff check_818dbe345820_3 e
example : tests check_818dbe345820_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四条（节选）　绿化工作应坚持统一领导、统一规划、分类指导、各负其责、分期实施、限期绿化的方针，依靠科学技术，实行分类经营，树竹、灌木、花草相结合，生态效益优先，兼顾经济效益和社会效益。
并列工作原则逐项记录
-/
def check_1da57659e7a6_4 : Rule :=
  ⟨"绿化工作应坚持统一领导、统一规划、分类指导、各负其责、分期实施、限期绿化的方针，依靠科学技术，实行分类经营，树竹、灌木、花草相结合，生态效益优先，兼顾经济效益和社会效益。", ["统一领导", "统一规划", "分类指导", "各负其责", "分期实施", "限期绿化"], .plain⟩
theorem rule_1da57659e7a6_4 (e : Evidence) :
    review check_1da57659e7a6_4 e = .recorded ↔ e.scope check_1da57659e7a6_4.passage = .yes ∧ e.sameCase = .yes ∧
      check_1da57659e7a6_4.items ≠ [] ∧ (∀ x ∈ check_1da57659e7a6_4.items, e.item x = .yes) ∧
      relationFact check_1da57659e7a6_4 e = .yes :=
  recorded_iff check_1da57659e7a6_4 e
example : tests check_1da57659e7a6_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
