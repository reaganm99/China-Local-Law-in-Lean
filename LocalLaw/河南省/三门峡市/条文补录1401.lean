import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文节选
第十一条（节选）　保护发展规划应当符合乡镇级国土空间总体规划，
规划方案核对
-/
def check_f9f1e2a64f0d_11 : Rule := ⟨.planning, "保护发展规划", "符合", "乡镇级国土空间总体规划", []⟩
theorem rule_f9f1e2a64f0d_11 (e : Evidence) :
    review check_f9f1e2a64f0d_11 e = .unmet ↔ gap check_f9f1e2a64f0d_11 e :=
  gap_iff check_f9f1e2a64f0d_11 e
example : tests check_f9f1e2a64f0d_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第十八条（节选）　新建建筑工程应当执行强制性节能标准，
标准规范核对
-/
def check_6706978b09b5_18 : Rule := ⟨.technical, "新建建筑工程", "执行", "强制性节能标准", []⟩
theorem rule_6706978b09b5_18 (e : Evidence) :
    review check_6706978b09b5_18 e = .unmet ↔ gap check_6706978b09b5_18 e :=
  gap_iff check_6706978b09b5_18 e
example : tests check_6706978b09b5_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第四条（节选）　山体保护应当坚持生态优先、统筹规划、分类保护、科学修复、损害担责的原则。
并列原则核对
-/
def check_1f33dbecf7bf_4 : Rule := ⟨.principles, "山体保护", "坚持", "生态优先", ["统筹规划", "分类保护", "科学修复", "损害担责"]⟩
theorem rule_1f33dbecf7bf_4 (e : Evidence) :
    review check_1f33dbecf7bf_4 e = .unmet ↔ gap check_1f33dbecf7bf_4 e :=
  gap_iff check_1f33dbecf7bf_4 e
example : tests check_1f33dbecf7bf_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十一条（节选）　修复治理山体应当遵循生态修复、自然修复、因山施治、防灾减灾的原则，
并列原则核对
-/
def check_1f33dbecf7bf_21 : Rule := ⟨.principles, "修复治理山体", "遵循", "生态修复", ["自然修复", "因山施治", "防灾减灾"]⟩
theorem rule_1f33dbecf7bf_21 (e : Evidence) :
    review check_1f33dbecf7bf_21 e = .unmet ↔ gap check_1f33dbecf7bf_21 e :=
  gap_iff check_1f33dbecf7bf_21 e
example : tests check_1f33dbecf7bf_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第十九条（节选）　既有住宅加装电梯应当遵循业主自愿、政府指导、保障安全的原则，
并列原则核对
-/
def check_15acfa3d6f96_19 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "业主自愿", ["政府指导", "保障安全"]⟩
theorem rule_15acfa3d6f96_19 (e : Evidence) :
    review check_15acfa3d6f96_19 e = .unmet ↔ gap check_15acfa3d6f96_19 e :=
  gap_iff check_15acfa3d6f96_19 e
example : tests check_15acfa3d6f96_19 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第二十五条（节选）　位于保护区内的单位和进入保护区的人员，应当遵守保护区的各项管理制度。
规定要求核对
-/
def check_2667b19caf67_25 : Rule := ⟨.provisions, "位于保护区内的单位和进入保护区的人员，", "遵守", "保护区的各项管理制度", []⟩
theorem rule_2667b19caf67_25 (e : Evidence) :
    review check_2667b19caf67_25 e = .unmet ↔ gap check_2667b19caf67_25 e :=
  gap_iff check_2667b19caf67_25 e
example : tests check_2667b19caf67_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第十六条（节选）　红色资源的修缮、修复，应当遵循尊重原貌、完整真实、最小干预、保护文化传统的原则。
并列原则核对
-/
def check_481235dcac19_16 : Rule := ⟨.principles, "红色资源的修缮、修复，", "遵循", "尊重原貌", ["完整真实", "最小干预", "保护文化传统"]⟩
theorem rule_481235dcac19_16 (e : Evidence) :
    review check_481235dcac19_16 e = .unmet ↔ gap check_481235dcac19_16 e :=
  gap_iff check_481235dcac19_16 e
example : tests check_481235dcac19_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第四条（节选）　小秦岭保护区的保护、建设和管理应当坚持生态优先、协调发展、统一规划、科学管理的原则。
并列原则核对
-/
def check_c3e40b26f7a9_4 : Rule := ⟨.principles, "小秦岭保护区的保护、建设和管理", "坚持", "生态优先", ["协调发展", "统一规划", "科学管理"]⟩
theorem rule_c3e40b26f7a9_4 (e : Evidence) :
    review check_c3e40b26f7a9_4 e = .unmet ↔ gap check_c3e40b26f7a9_4 e :=
  gap_iff check_c3e40b26f7a9_4 e
example : tests check_c3e40b26f7a9_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第十七条（节选）　在小秦岭保护区内的单位、居民和经批准进入小秦岭保护区的人员，应当遵守小秦岭保护区的各项管理规定，
规定要求核对
-/
def check_c3e40b26f7a9_17 : Rule := ⟨.provisions, "在小秦岭保护区内的单位、居民和经批准进入小秦岭保护区的人员，", "遵守", "小秦岭保护区的各项管理规定", []⟩
theorem rule_c3e40b26f7a9_17 (e : Evidence) :
    review check_c3e40b26f7a9_17 e = .unmet ↔ gap check_c3e40b26f7a9_17 e :=
  gap_iff check_c3e40b26f7a9_17 e
example : tests check_c3e40b26f7a9_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
