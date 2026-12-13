import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第四条（节选）　市人大常委会任命的国家机关工作人员，必须认真贯彻落实习近平新时代中国特色社会主义思想，
首项明确行为的履行义务
-/
def check_06b594e3f5ab_4 : Rule :=
  ⟨"市人大常委会任命的国家机关工作人员，", "本分句依上下文确定的适用主体", "", "认真贯彻落实习近平新时代中国特色社会主义思想", .duty⟩
theorem rule_06b594e3f5ab_4 (e : Evidence) :
    review check_06b594e3f5ab_4 e = outcome check_06b594e3f5ab_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_06b594e3f5ab_4.context = .yes ∧ e.party check_06b594e3f5ab_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06b594e3f5ab_4.action = .yes ∧ qualification check_06b594e3f5ab_4 e = .yes :=
  review_iff check_06b594e3f5ab_4 e
example : tests check_06b594e3f5ab_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二十条（节选）　市、区人民政府应当根据历史文化名城保护规划，
首项明确行为的履行义务
-/
def check_25f57fdafde8_20 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府", "", "根据历史文化名城保护规划", .duty⟩
theorem rule_25f57fdafde8_20 (e : Evidence) :
    review check_25f57fdafde8_20 e = outcome check_25f57fdafde8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_25f57fdafde8_20.context = .yes ∧ e.party check_25f57fdafde8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25f57fdafde8_20.action = .yes ∧ qualification check_25f57fdafde8_20 e = .yes :=
  review_iff check_25f57fdafde8_20 e
example : tests check_25f57fdafde8_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第二十六条（节选）　燃气经营企业运输燃气，必须办理有关手续，
首项明确行为的履行义务
-/
def check_101afdfa5aa6_26 : Rule :=
  ⟨"燃气经营企业运输燃气，", "本分句依上下文确定的适用主体", "", "办理有关手续", .duty⟩
theorem rule_101afdfa5aa6_26 (e : Evidence) :
    review check_101afdfa5aa6_26 e = outcome check_101afdfa5aa6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_101afdfa5aa6_26.context = .yes ∧ e.party check_101afdfa5aa6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_101afdfa5aa6_26.action = .yes ∧ qualification check_101afdfa5aa6_26 e = .yes :=
  review_iff check_101afdfa5aa6_26 e
example : tests check_101afdfa5aa6_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第二条（节选）　本市行政区域内的国家机关、社会团体、企业事业组织和个体工商户应当遵守本条例，
首项明确行为的履行义务
-/
def check_92a800910462_2 : Rule :=
  ⟨"本市行政区域内的国家机关、社会团体、企业事业组织和个体工商户", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_92a800910462_2 (e : Evidence) :
    review check_92a800910462_2 e = outcome check_92a800910462_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_92a800910462_2.context = .yes ∧ e.party check_92a800910462_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_92a800910462_2.action = .yes ∧ qualification check_92a800910462_2 e = .yes :=
  review_iff check_92a800910462_2 e
example : tests check_92a800910462_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第六条（节选）　市、县（市、区）文化主管部门应当制定并组织实施本级非物质文化遗产保护规划，
首项明确行为的履行义务
-/
def check_f3a21e21da68_6 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市、区）文化主管部门", "", "制定并组织实施本级非物质文化遗产保护规划", .duty⟩
theorem rule_f3a21e21da68_6 (e : Evidence) :
    review check_f3a21e21da68_6 e = outcome check_f3a21e21da68_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3a21e21da68_6.context = .yes ∧ e.party check_f3a21e21da68_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3a21e21da68_6.action = .yes ∧ qualification check_f3a21e21da68_6 e = .yes :=
  review_iff check_f3a21e21da68_6 e
example : tests check_f3a21e21da68_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
