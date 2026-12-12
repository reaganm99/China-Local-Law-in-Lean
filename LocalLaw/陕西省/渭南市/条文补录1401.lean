import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第十一条（节选）　传统村落保护规划应当符合国土空间总体规划、乡村振兴战略规划的要求，
规划方案核对
-/
def check_6bd8705c5241_11 : Rule := ⟨.planning, "传统村落保护规划", "符合", "国土空间总体规划、乡村振兴战略规划的要求", []⟩
theorem rule_6bd8705c5241_11 (e : Evidence) :
    review check_6bd8705c5241_11 e = .unmet ↔ gap check_6bd8705c5241_11 e :=
  gap_iff check_6bd8705c5241_11 e
example : tests check_6bd8705c5241_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第二十条（节选）　在传统村落保护范围内的建设活动，应当符合传统村落保护规划，
规划方案核对
-/
def check_6bd8705c5241_20 : Rule := ⟨.planning, "在传统村落保护范围内的建设活动，", "符合", "传统村落保护规划", []⟩
theorem rule_6bd8705c5241_20 (e : Evidence) :
    review check_6bd8705c5241_20 e = .unmet ↔ gap check_6bd8705c5241_20 e :=
  gap_iff check_6bd8705c5241_20 e
example : tests check_6bd8705c5241_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019352f168dd1de4
原文节选
第二十六条（节选）　公民进行健身活动，应当遵守公共秩序和健身活动场所的管理制度，
规定要求核对
-/
def check_c77e3f17aa62_26 : Rule := ⟨.provisions, "公民进行健身活动，", "遵守", "公共秩序和健身活动场所的管理制度", []⟩
theorem rule_c77e3f17aa62_26 (e : Evidence) :
    review check_c77e3f17aa62_26 e = .unmet ↔ gap check_c77e3f17aa62_26 e :=
  gap_iff check_c77e3f17aa62_26 e
example : tests check_c77e3f17aa62_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第十二条（节选）　涉及北部山区保护的各类专项规划，应当符合北部山区生态环境保护总体规划的要求，
规划方案核对
-/
def check_0373655375c3_12 : Rule := ⟨.planning, "涉及北部山区保护的各类专项规划，", "符合", "北部山区生态环境保护总体规划的要求", []⟩
theorem rule_0373655375c3_12 (e : Evidence) :
    review check_0373655375c3_12 e = .unmet ↔ gap check_0373655375c3_12 e :=
  gap_iff check_0373655375c3_12 e
example : tests check_0373655375c3_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十条（节选）　北部山区范围内的生产、生活和建设活动应当符合北部山区生态环境保护规划，
规划方案核对
-/
def check_0373655375c3_30 : Rule := ⟨.planning, "北部山区范围内的生产、生活和建设活动", "符合", "北部山区生态环境保护规划", []⟩
theorem rule_0373655375c3_30 (e : Evidence) :
    review check_0373655375c3_30 e = .unmet ↔ gap check_0373655375c3_30 e :=
  gap_iff check_0373655375c3_30 e
example : tests check_0373655375c3_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第三十一条（节选）　北部山区范围的建设活动，应当遵循先规划、后建设的原则。
并列原则核对
-/
def check_0373655375c3_31 : Rule := ⟨.principles, "北部山区范围的建设活动，", "遵循", "先规划", ["后建设"]⟩
theorem rule_0373655375c3_31 (e : Evidence) :
    review check_0373655375c3_31 e = .unmet ↔ gap check_0373655375c3_31 e :=
  gap_iff check_0373655375c3_31 e
example : tests check_0373655375c3_31 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四十条（节选）　在一般保护区进行房地产建设活动，应当遵守法律、法规的规定，
规定要求核对
-/
def check_0373655375c3_40 : Rule := ⟨.provisions, "在一般保护区进行房地产建设活动，", "遵守", "法律、法规的规定", []⟩
theorem rule_0373655375c3_40 (e : Evidence) :
    review check_0373655375c3_40 e = .unmet ↔ gap check_0373655375c3_40 e :=
  gap_iff check_0373655375c3_40 e
example : tests check_0373655375c3_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第四条（节选）　二次供水应当遵循统筹规划、科学管理、安全卫生、节能环保的原则。
并列原则核对
-/
def check_ce0b0a05f96d_4 : Rule := ⟨.principles, "二次供水", "遵循", "统筹规划", ["科学管理", "安全卫生", "节能环保"]⟩
theorem rule_ce0b0a05f96d_4 (e : Evidence) :
    review check_ce0b0a05f96d_4 e = .unmet ↔ gap check_ce0b0a05f96d_4 e :=
  gap_iff check_ce0b0a05f96d_4 e
example : tests check_ce0b0a05f96d_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第四条（节选）　沙苑保护应当遵循保护优先、科学修复、合理利用的原则。
并列原则核对
-/
def check_00025105e10a_4 : Rule := ⟨.principles, "沙苑保护", "遵循", "保护优先", ["科学修复", "合理利用"]⟩
theorem rule_00025105e10a_4 (e : Evidence) :
    review check_00025105e10a_4 e = .unmet ↔ gap check_00025105e10a_4 e :=
  gap_iff check_00025105e10a_4 e
example : tests check_00025105e10a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第十三条（节选）　在沙苑从事观光游览、拓展训练等经营活动的，应当符合相关规划，
规划方案核对
-/
def check_00025105e10a_13 : Rule := ⟨.planning, "在沙苑从事观光游览、拓展训练等经营活动的，", "符合", "相关规划", []⟩
theorem rule_00025105e10a_13 (e : Evidence) :
    review check_00025105e10a_13 e = .unmet ↔ gap check_00025105e10a_13 e :=
  gap_iff check_00025105e10a_13 e
example : tests check_00025105e10a_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第十九条（节选）　在湿地保护范围内从事生态展示、科普教育、生态旅游等活动，应当符合湿地保护规划，
规划方案核对
-/
def check_fa2fa2b150d9_19 : Rule := ⟨.planning, "在湿地保护范围内从事生态展示、科普教育、生态旅游等活动，", "符合", "湿地保护规划", []⟩
theorem rule_fa2fa2b150d9_19 (e : Evidence) :
    review check_fa2fa2b150d9_19 e = .unmet ↔ gap check_fa2fa2b150d9_19 e :=
  gap_iff check_fa2fa2b150d9_19 e
example : tests check_fa2fa2b150d9_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《渭南市潼关肉夹馍产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2145fad363cc
原文节选
第三条（节选）　潼关肉夹馍产业发展应当坚持政府引导、市场主导、质量保障、品牌引领、融合发展的原则，
并列原则核对
-/
def check_8836b28851b8_3 : Rule := ⟨.principles, "潼关肉夹馍产业发展", "坚持", "政府引导", ["市场主导", "质量保障", "品牌引领", "融合发展"]⟩
theorem rule_8836b28851b8_3 (e : Evidence) :
    review check_8836b28851b8_3 e = .unmet ↔ gap check_8836b28851b8_3 e :=
  gap_iff check_8836b28851b8_3 e
example : tests check_8836b28851b8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第三条（节选）　韩城古城保护应当遵循科学规划、严格保护、合理利用、融合发展的原则，
并列原则核对
-/
def check_8710586137b1_3 : Rule := ⟨.principles, "韩城古城保护", "遵循", "科学规划", ["严格保护", "合理利用", "融合发展"]⟩
theorem rule_8710586137b1_3 (e : Evidence) :
    review check_8710586137b1_3 e = .unmet ↔ gap check_8710586137b1_3 e :=
  gap_iff check_8710586137b1_3 e
example : tests check_8710586137b1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第二十一条（节选）　在韩城古城保护范围内从事建设活动，应当符合韩城古城保护规划和保护方案的要求，
规定要求核对
-/
def check_8710586137b1_21 : Rule := ⟨.provisions, "在韩城古城保护范围内从事建设活动，", "符合", "韩城古城保护规划和保护方案的要求", []⟩
theorem rule_8710586137b1_21 (e : Evidence) :
    review check_8710586137b1_21 e = .unmet ↔ gap check_8710586137b1_21 e :=
  gap_iff check_8710586137b1_21 e
example : tests check_8710586137b1_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
