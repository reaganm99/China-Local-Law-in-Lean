import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第十五条（节选）　在明中都城和明皇陵遗址建设控制地带内新建、改建、扩建、重建建设工程，其体量、高度、风格、色调等应当符合保护规划的相应要求，
规定要求核对
-/
def check_71b5291fa827_15 : Rule := ⟨.provisions, "在明中都城和明皇陵遗址建设控制地带内新建、改建、扩建、重建建设工程，其体量、高度、风格、色调等", "符合", "保护规划的相应要求", []⟩
theorem rule_71b5291fa827_15 (e : Evidence) :
    review check_71b5291fa827_15 e = .unmet ↔ gap check_71b5291fa827_15 e :=
  gap_iff check_71b5291fa827_15 e
example : tests check_71b5291fa827_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第十六条（节选）　在明中都城和明皇陵遗址环境控制区内，建设活动应当符合保护规划要求，
规划方案核对
-/
def check_71b5291fa827_16 : Rule := ⟨.planning, "在明中都城和明皇陵遗址环境控制区内，建设活动", "符合", "保护规划要求", []⟩
theorem rule_71b5291fa827_16 (e : Evidence) :
    review check_71b5291fa827_16 e = .unmet ↔ gap check_71b5291fa827_16 e :=
  gap_iff check_71b5291fa827_16 e
example : tests check_71b5291fa827_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《凤阳明中都城和明皇陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60f91d730101
原文节选
第二十一条（节选）　明中都城和明皇陵遗址的展示利用，应当符合保护规划及专项保护方案，
规划方案核对
-/
def check_71b5291fa827_21 : Rule := ⟨.planning, "明中都城和明皇陵遗址的展示利用，", "符合", "保护规划及专项保护方案", []⟩
theorem rule_71b5291fa827_21 (e : Evidence) :
    review check_71b5291fa827_21 e = .unmet ↔ gap check_71b5291fa827_21 e :=
  gap_iff check_71b5291fa827_21 e
example : tests check_71b5291fa827_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、严格保护、传承发展、合理利用的原则，
并列原则核对
-/
def check_1ee4ce11d046_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["严格保护", "传承发展", "合理利用"]⟩
theorem rule_1ee4ce11d046_3 (e : Evidence) :
    review check_1ee4ce11d046_3 e = .unmet ↔ gap check_1ee4ce11d046_3 e :=
  gap_iff check_1ee4ce11d046_3 e
example : tests check_1ee4ce11d046_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文节选
第十五条（节选）　传统村落内进行建设活动的，应当符合村规划和保护规划要求，
规划方案核对
-/
def check_1ee4ce11d046_15 : Rule := ⟨.planning, "传统村落内进行建设活动的，", "符合", "村规划和保护规划要求", []⟩
theorem rule_1ee4ce11d046_15 (e : Evidence) :
    review check_1ee4ce11d046_15 e = .unmet ↔ gap check_1ee4ce11d046_15 e :=
  gap_iff check_1ee4ce11d046_15 e
example : tests check_1ee4ce11d046_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《滁州市琅琊山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cf25506c6f65
原文节选
第三条（节选）　风景名胜区应当遵循科学规划、统一管理、严格保护、永续利用的原则。
并列原则核对
-/
def check_a247c38206bb_3 : Rule := ⟨.principles, "风景名胜区", "遵循", "科学规划", ["统一管理", "严格保护", "永续利用"]⟩
theorem rule_a247c38206bb_3 (e : Evidence) :
    review check_a247c38206bb_3 e = .unmet ↔ gap check_a247c38206bb_3 e :=
  gap_iff check_a247c38206bb_3 e
example : tests check_a247c38206bb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第九条（节选）　高标准农田建设应当遵循因地制宜、综合治理的原则，
并列原则核对
-/
def check_3e5cfa2a25a7_9 : Rule := ⟨.principles, "高标准农田建设", "遵循", "因地制宜", ["综合治理"]⟩
theorem rule_3e5cfa2a25a7_9 (e : Evidence) :
    review check_3e5cfa2a25a7_9 e = .unmet ↔ gap check_3e5cfa2a25a7_9 e :=
  gap_iff check_3e5cfa2a25a7_9 e
example : tests check_3e5cfa2a25a7_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
