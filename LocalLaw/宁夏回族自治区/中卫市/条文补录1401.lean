import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第九条（节选）　停车场专项规划应当符合本市国土空间总体规划和详细规划，
规划方案核对
-/
def check_be880f346a46_9 : Rule := ⟨.planning, "停车场专项规划", "符合", "本市国土空间总体规划和详细规划", []⟩
theorem rule_be880f346a46_9 (e : Evidence) :
    review check_be880f346a46_9 e = .unmet ↔ gap check_be880f346a46_9 e :=
  gap_iff check_be880f346a46_9 e
example : tests check_be880f346a46_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《中卫市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617
原文节选
第十二条（节选）　建设停车场应当符合国家和自治区规定的设计要求，
规定要求核对
-/
def check_be880f346a46_12 : Rule := ⟨.provisions, "建设停车场", "符合", "国家和自治区规定的设计要求", []⟩
theorem rule_be880f346a46_12 (e : Evidence) :
    review check_be880f346a46_12 e = .unmet ↔ gap check_be880f346a46_12 e :=
  gap_iff check_be880f346a46_12 e
example : tests check_be880f346a46_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第三条（节选）　城乡居民饮用水安全保护应当坚持保障公众健康、城乡统筹、高质量发展的原则。
并列原则核对
-/
def check_c4b1c1c3b9c8_3 : Rule := ⟨.principles, "城乡居民饮用水安全保护", "坚持", "保障公众健康", ["城乡统筹", "高质量发展"]⟩
theorem rule_c4b1c1c3b9c8_3 (e : Evidence) :
    review check_c4b1c1c3b9c8_3 e = .unmet ↔ gap check_c4b1c1c3b9c8_3 e :=
  gap_iff check_c4b1c1c3b9c8_3 e
example : tests check_c4b1c1c3b9c8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第十五条（节选）　城乡供水工程建设项目应当符合城乡供水发展规划，
规划方案核对
-/
def check_c4b1c1c3b9c8_15 : Rule := ⟨.planning, "城乡供水工程建设项目", "符合", "城乡供水发展规划", []⟩
theorem rule_c4b1c1c3b9c8_15 (e : Evidence) :
    review check_c4b1c1c3b9c8_15 e = .unmet ↔ gap check_c4b1c1c3b9c8_15 e :=
  gap_iff check_c4b1c1c3b9c8_15 e
example : tests check_c4b1c1c3b9c8_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第二十五条（节选）　城乡供水水质应当符合国家生活饮用水卫生标准。
标准规范核对
-/
def check_c4b1c1c3b9c8_25 : Rule := ⟨.technical, "城乡供水水质", "符合", "国家生活饮用水卫生标准", []⟩
theorem rule_c4b1c1c3b9c8_25 (e : Evidence) :
    review check_c4b1c1c3b9c8_25 e = .unmet ↔ gap check_c4b1c1c3b9c8_25 e :=
  gap_iff check_c4b1c1c3b9c8_25 e
example : tests check_c4b1c1c3b9c8_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第三条（节选）　清水河流域协同保护应当坚持生态优先、综合治理、因地制宜、协同推进的原则。
并列原则核对
-/
def check_0c516cd0c8c6_3 : Rule := ⟨.principles, "清水河流域协同保护", "坚持", "生态优先", ["综合治理", "因地制宜", "协同推进"]⟩
theorem rule_0c516cd0c8c6_3 (e : Evidence) :
    review check_0c516cd0c8c6_3 e = .unmet ↔ gap check_0c516cd0c8c6_3 e :=
  gap_iff check_0c516cd0c8c6_3 e
example : tests check_0c516cd0c8c6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第四条（节选）　湿地保护管理和利用应当遵循生态优先、严格管理、全面保护、科学修复、合理利用、绿色发展的原则。
并列原则核对
-/
def check_cbccb66906a4_4 : Rule := ⟨.principles, "湿地保护管理和利用", "遵循", "生态优先", ["严格管理", "全面保护", "科学修复", "合理利用", "绿色发展"]⟩
theorem rule_cbccb66906a4_4 (e : Evidence) :
    review check_cbccb66906a4_4 e = .unmet ↔ gap check_cbccb66906a4_4 e :=
  gap_iff check_cbccb66906a4_4 e
example : tests check_cbccb66906a4_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
