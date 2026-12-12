import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第三条（节选）　乡村旅游应当遵循政府引导、市场运作、生态优先、因地制宜、融合发展、富民强村的原则，
并列原则核对
-/
def check_d7957285c5c0_3 : Rule := ⟨.principles, "乡村旅游", "遵循", "政府引导", ["市场运作", "生态优先", "因地制宜", "融合发展", "富民强村"]⟩
theorem rule_d7957285c5c0_3 (e : Evidence) :
    review check_d7957285c5c0_3 e = .unmet ↔ gap check_d7957285c5c0_3 e :=
  gap_iff check_d7957285c5c0_3 e
example : tests check_d7957285c5c0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第九条（节选）　乡村旅游发展规划应当遵循国土空间总体规划，
规划方案核对
-/
def check_d7957285c5c0_9 : Rule := ⟨.planning, "乡村旅游发展规划", "遵循", "国土空间总体规划", []⟩
theorem rule_d7957285c5c0_9 (e : Evidence) :
    review check_d7957285c5c0_9 e = .unmet ↔ gap check_d7957285c5c0_9 e :=
  gap_iff check_d7957285c5c0_9 e
example : tests check_d7957285c5c0_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《马鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a2c183d4d2e
原文节选
第九条（节选）　单位、家庭和个人应当遵守生活垃圾分类管理规定，
规定要求核对
-/
def check_4bf8addc7eae_9 : Rule := ⟨.provisions, "单位、家庭和个人", "遵守", "生活垃圾分类管理规定", []⟩
theorem rule_4bf8addc7eae_9 (e : Evidence) :
    review check_4bf8addc7eae_9 e = .unmet ↔ gap check_4bf8addc7eae_9 e :=
  gap_iff check_4bf8addc7eae_9 e
example : tests check_4bf8addc7eae_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第九条（节选）　电梯机房、井道、底坑、通道等土建工程和电梯供电的设计和施工，应当符合法律、法规的规定和电梯安全技术规范以及其他相关设计规范。
标准规范核对
-/
def check_65c545c4f346_9 : Rule := ⟨.technical, "电梯机房、井道、底坑、通道等土建工程和电梯供电的设计和施工，", "符合", "法律、法规的规定和电梯安全技术规范以及其他相关设计规范", []⟩
theorem rule_65c545c4f346_9 (e : Evidence) :
    review check_65c545c4f346_9 e = .unmet ↔ gap check_65c545c4f346_9 e :=
  gap_iff check_65c545c4f346_9 e
example : tests check_65c545c4f346_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第三条（节选）　风景名胜区的规划、建设、保护、利用和管理应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_0d0b2a2ed124_3 : Rule := ⟨.principles, "风景名胜区的规划、建设、保护、利用和管理", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_0d0b2a2ed124_3 (e : Evidence) :
    review check_0d0b2a2ed124_3 e = .unmet ↔ gap check_0d0b2a2ed124_3 e :=
  gap_iff check_0d0b2a2ed124_3 e
example : tests check_0d0b2a2ed124_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第二十九条（节选）　风景名胜区内涉及自然资源保护、利用、管理和文物保护的，还应当执行国家有关法律、法规的规定。
规定要求核对
-/
def check_0d0b2a2ed124_29 : Rule := ⟨.provisions, "风景名胜区内涉及自然资源保护、利用、管理和文物保护的，还", "执行", "国家有关法律、法规的规定", []⟩
theorem rule_0d0b2a2ed124_29 (e : Evidence) :
    review check_0d0b2a2ed124_29 e = .unmet ↔ gap check_0d0b2a2ed124_29 e :=
  gap_iff check_0d0b2a2ed124_29 e
example : tests check_0d0b2a2ed124_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
