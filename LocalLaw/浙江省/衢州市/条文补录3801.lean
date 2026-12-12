import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二条（节选）　本市行政区域内开展国际花园城市促进工作应当遵守本条例。
遵守执行核对
-/
def check_6479b605db2b_2 : Rule := ⟨"本市行政区域内开展国际花园城市促进工作", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6479b605db2b_2 (e : Evidence) :
    review check_6479b605db2b_2 e = .unmet ↔ gap check_6479b605db2b_2 e :=
  gap_iff check_6479b605db2b_2 e
example : tests check_6479b605db2b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第三条（节选）　城乡网格化服务管理工作应当坚持中国共产党的领导和政府负责、社会协同、公众参与、法治保障的原则。
原则适用核对
-/
def check_5846782de0c8_3 : Rule := ⟨"城乡网格化服务管理工作", none, .principle, "中国共产党的领导和政府负责、社会协同、公众参与、法治保障的原则",
    "中国共产党的领导和政府负责、社会协同、公众参与、法治保障的原则", [], none⟩
theorem rule_5846782de0c8_3 (e : Evidence) :
    review check_5846782de0c8_3 e = .unmet ↔ gap check_5846782de0c8_3 e :=
  gap_iff check_5846782de0c8_3 e
example : tests check_5846782de0c8_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第三条（节选）　城市绿化应当坚持政府主导、公众参与、因地制宜、科学规划、保护和管理并重的原则。
原则适用核对
-/
def check_18d95c5a4659_3 : Rule := ⟨"城市绿化", none, .principle, "政府主导、公众参与、因地制宜、科学规划、保护和管理并重的原则",
    "政府主导、公众参与、因地制宜、科学规划、保护和管理并重的原则", [], none⟩
theorem rule_18d95c5a4659_3 (e : Evidence) :
    review check_18d95c5a4659_3 e = .unmet ↔ gap check_18d95c5a4659_3 e :=
  gap_iff check_18d95c5a4659_3 e
example : tests check_18d95c5a4659_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府实施、社会共建、全民参与、奖惩结合的原则。
原则适用核对
-/
def check_96feec3a0e45_3 : Rule := ⟨"文明行为促进工作", none, .principle, "党委领导、政府实施、社会共建、全民参与、奖惩结合的原则",
    "党委领导、政府实施、社会共建、全民参与、奖惩结合的原则", [], none⟩
theorem rule_96feec3a0e45_3 (e : Evidence) :
    review check_96feec3a0e45_3 e = .unmet ↔ gap check_96feec3a0e45_3 e :=
  gap_iff check_96feec3a0e45_3 e
example : tests check_96feec3a0e45_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第三条（节选）　海绵城市建设应当遵循生态为本、自然循环、规划引领、因地制宜、政府主导、社会参与的原则。
原则适用核对
-/
def check_bf81089d071e_3 : Rule := ⟨"海绵城市建设", none, .principle, "生态为本、自然循环、规划引领、因地制宜、政府主导、社会参与的原则",
    "生态为本、自然循环、规划引领、因地制宜、政府主导、社会参与的原则", [], none⟩
theorem rule_bf81089d071e_3 (e : Evidence) :
    review check_bf81089d071e_3 e = .unmet ↔ gap check_bf81089d071e_3 e :=
  gap_iff check_bf81089d071e_3 e
example : tests check_bf81089d071e_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第三条（节选）　碳账户建设和应用工作应当遵循政府推动、社会参与、信息共享、强化应用、安全规范的原则。
原则适用核对
-/
def check_4d16a80d1738_3 : Rule := ⟨"碳账户建设和应用工作", none, .principle, "政府推动、社会参与、信息共享、强化应用、安全规范的原则",
    "政府推动、社会参与、信息共享、强化应用、安全规范的原则", [], none⟩
theorem rule_4d16a80d1738_3 (e : Evidence) :
    review check_4d16a80d1738_3 e = .unmet ↔ gap check_4d16a80d1738_3 e :=
  gap_iff check_4d16a80d1738_3 e
example : tests check_4d16a80d1738_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第四条（节选）　开发区（园区）管理机构应当根据职责范围负责科创平台建设发展工作。
办理依据核对
-/
def check_0cd8da420cc0_4 : Rule := ⟨"开发区（园区）管理机构", none, .basedOn, "职责范围",
    "职责范围", [], some "负责科创平台建设发展工作"⟩
theorem rule_0cd8da420cc0_4 (e : Evidence) :
    review check_0cd8da420cc0_4 e = .unmet ↔ gap check_0cd8da420cc0_4 e :=
  gap_iff check_0cd8da420cc0_4 e
example : tests check_0cd8da420cc0_4 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
