import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第五十九条（节选）　（一）养老服务组织，是指养老机构、从事社区居家养老服务的组织以及其他为老年人提供养老服务的组织。
分项释义同一对象核对
-/
def check_9fdd23174186_59 : Rule :=
  ⟨"养老服务组织", "养老机构、从事社区居家养老服务的组织以及其他为老年人提供养老服务", "组织", none⟩
theorem rule_9fdd23174186_59 (e : Evidence) :
    positive (review check_9fdd23174186_59 e) ↔ confirmed check_9fdd23174186_59 e :=
  positive_iff check_9fdd23174186_59 e
example : tests check_9fdd23174186_59 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《马鞍山市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ac0a44d07
原文节选
第二十二条（节选）　（三）城市更新片区，是指在城市建成区内，综合安全、生产、生活、生态、人文、交通等因素划定的具有城市更新价值的相对成片区域。
分项释义同一对象核对
-/
def check_3c89a3d34a41_22 : Rule :=
  ⟨"城市更新片区", "在城市建成区内，综合安全、生产、生活、生态、人文、交通等因素划定的具有城市更新价值", "相对成片区域", none⟩
theorem rule_3c89a3d34a41_22 (e : Evidence) :
    positive (review check_3c89a3d34a41_22 e) ↔ confirmed check_3c89a3d34a41_22 e :=
  positive_iff check_3c89a3d34a41_22 e
example : tests check_3c89a3d34a41_22 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第二十一条（节选）　（三）开展生活垃圾分类知识宣传，指导、监督单位、家庭和个人进行生活垃圾分类投放，对不符合分类投放要求的行为予以劝阻；
分项释义同一对象核对
-/
def check_4bf8addc7eae_21 : Rule :=
  ⟨"开展生活垃圾分类知识宣传", "导、监督单位、家庭和个人进行生活垃圾分类投放，对不符合分类投放要求", "行为予以劝阻", none⟩
theorem rule_4bf8addc7eae_21 (e : Evidence) :
    positive (review check_4bf8addc7eae_21 e) ↔ confirmed check_4bf8addc7eae_21 e :=
  positive_iff check_4bf8addc7eae_21 e
example : tests check_4bf8addc7eae_21 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
