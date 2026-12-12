import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文节选
第三条（节选）　发展供热事业应当遵循政府主导、企业经营、统一规划、配套建设、保障安全、节能环保的原则。
并列原则核对
-/
def check_5d7cb166ef77_3 : Rule := ⟨.principles, "发展供热事业", "遵循", "政府主导", ["企业经营", "统一规划", "配套建设", "保障安全", "节能环保"]⟩
theorem rule_5d7cb166ef77_3 (e : Evidence) :
    review check_5d7cb166ef77_3 e = .unmet ↔ gap check_5d7cb166ef77_3 e :=
  gap_iff check_5d7cb166ef77_3 e
example : tests check_5d7cb166ef77_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文节选
第三条（节选）　冬枣产业发展应当坚持科学规划、协同推进、创新驱动、品牌引领、融合发展的原则。
并列原则核对
-/
def check_e613b7ffa3e3_3 : Rule := ⟨.principles, "冬枣产业发展", "坚持", "科学规划", ["协同推进", "创新驱动", "品牌引领", "融合发展"]⟩
theorem rule_e613b7ffa3e3_3 (e : Evidence) :
    review check_e613b7ffa3e3_3 e = .unmet ↔ gap check_e613b7ffa3e3_3 e :=
  gap_iff check_e613b7ffa3e3_3 e
example : tests check_e613b7ffa3e3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第四条（节选）　城市景观风貌保护应当遵循科学规划、整体保护、合理利用、永续发展的原则，
并列原则核对
-/
def check_6b1adc7dcc75_4 : Rule := ⟨.principles, "城市景观风貌保护", "遵循", "科学规划", ["整体保护", "合理利用", "永续发展"]⟩
theorem rule_6b1adc7dcc75_4 (e : Evidence) :
    review check_6b1adc7dcc75_4 e = .unmet ↔ gap check_6b1adc7dcc75_4 e :=
  gap_iff check_6b1adc7dcc75_4 e
example : tests check_6b1adc7dcc75_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《滨州市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf43c8300289
原文节选
第二十二条（节选）　城市建设应当符合城市景观风貌保护规划、专项规划、控制性详细规划和城市设计的要求。
规定要求核对
-/
def check_6b1adc7dcc75_22 : Rule := ⟨.provisions, "城市建设", "符合", "城市景观风貌保护规划、专项规划、控制性详细规划和城市设计的要求", []⟩
theorem rule_6b1adc7dcc75_22 (e : Evidence) :
    review check_6b1adc7dcc75_22 e = .unmet ↔ gap check_6b1adc7dcc75_22 e :=
  gap_iff check_6b1adc7dcc75_22 e
example : tests check_6b1adc7dcc75_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第十四条（节选）　城镇区域内的建筑物、构筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、水域、居住区等应当符合城镇容貌标准，
标准规范核对
-/
def check_2db1b8a357d7_14 : Rule := ⟨.technical, "城镇区域内的建筑物、构筑物、道路、园林绿化、公共设施、广告标识、照明、公共场所、水域、居住区等", "符合", "城镇容貌标准", []⟩
theorem rule_2db1b8a357d7_14 (e : Evidence) :
    review check_2db1b8a357d7_14 e = .unmet ↔ gap check_2db1b8a357d7_14 e :=
  gap_iff check_2db1b8a357d7_14 e
example : tests check_2db1b8a357d7_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第二十一条（节选）　在城镇道路上设置各种井盖、沟盖、雨箅等设施，应当符合国家规定的质量标准和技术规范，
标准规范核对
-/
def check_2db1b8a357d7_21 : Rule := ⟨.technical, "在城镇道路上设置各种井盖、沟盖、雨箅等设施，", "符合", "国家规定的质量标准和技术规范", []⟩
theorem rule_2db1b8a357d7_21 (e : Evidence) :
    review check_2db1b8a357d7_21 e = .unmet ↔ gap check_2db1b8a357d7_21 e :=
  gap_iff check_2db1b8a357d7_21 e
example : tests check_2db1b8a357d7_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文节选
第三十八条（节选）　车辆清洗场所应当符合城镇容貌和环境卫生标准，
标准规范核对
-/
def check_2db1b8a357d7_38 : Rule := ⟨.technical, "车辆清洗场所", "符合", "城镇容貌和环境卫生标准", []⟩
theorem rule_2db1b8a357d7_38 (e : Evidence) :
    review check_2db1b8a357d7_38 e = .unmet ↔ gap check_2db1b8a357d7_38 e :=
  gap_iff check_2db1b8a357d7_38 e
example : tests check_2db1b8a357d7_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文节选
第十条（节选）　海岸带范围内的生态保护及开发利用活动，应当符合专项规划的要求。
规划方案核对
-/
def check_f21cdff5701b_10 : Rule := ⟨.planning, "海岸带范围内的生态保护及开发利用活动，", "符合", "专项规划的要求", []⟩
theorem rule_f21cdff5701b_10 (e : Evidence) :
    review check_f21cdff5701b_10 e = .unmet ↔ gap check_f21cdff5701b_10 e :=
  gap_iff check_f21cdff5701b_10 e
example : tests check_f21cdff5701b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第四条（节选）　海洋牧场的发展应当遵循生态优先、科学规划、合理开发、依法监管的原则。
并列原则核对
-/
def check_32e6baa2528e_4 : Rule := ⟨.principles, "海洋牧场的发展", "遵循", "生态优先", ["科学规划", "合理开发", "依法监管"]⟩
theorem rule_32e6baa2528e_4 (e : Evidence) :
    review check_32e6baa2528e_4 e = .unmet ↔ gap check_32e6baa2528e_4 e :=
  gap_iff check_32e6baa2528e_4 e
example : tests check_32e6baa2528e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文节选
第十六条（节选）　海洋牧场平台应当符合有关法律、行政法规以及相关强制性标准和技术规范的要求，
规定要求核对
-/
def check_32e6baa2528e_16 : Rule := ⟨.provisions, "海洋牧场平台", "符合", "有关法律、行政法规以及相关强制性标准和技术规范的要求", []⟩
theorem rule_32e6baa2528e_16 (e : Evidence) :
    review check_32e6baa2528e_16 e = .unmet ↔ gap check_32e6baa2528e_16 e :=
  gap_iff check_32e6baa2528e_16 e
example : tests check_32e6baa2528e_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第四条（节选）　革命遗址遗迹保护管理应当遵循统一规划、分级保护、属地管理、合理利用的原则，
并列原则核对
-/
def check_c429629f25af_4 : Rule := ⟨.principles, "革命遗址遗迹保护管理", "遵循", "统一规划", ["分级保护", "属地管理", "合理利用"]⟩
theorem rule_c429629f25af_4 (e : Evidence) :
    review check_c429629f25af_4 e = .unmet ↔ gap check_c429629f25af_4 e :=
  gap_iff check_c429629f25af_4 e
example : tests check_c429629f25af_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文节选
第二十条（节选）　对革命遗址遗迹保护单位的修缮维护应当遵循不改变原状、最小干预的原则，
并列原则核对
-/
def check_c429629f25af_20 : Rule := ⟨.principles, "对革命遗址遗迹保护单位的修缮维护", "遵循", "不改变原状", ["最小干预"]⟩
theorem rule_c429629f25af_20 (e : Evidence) :
    review check_c429629f25af_20 e = .unmet ↔ gap check_c429629f25af_20 e :=
  gap_iff check_c429629f25af_20 e
example : tests check_c429629f25af_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
