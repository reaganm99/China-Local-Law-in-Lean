import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《松原市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b9499b15c7
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当按照农村厕所建设改造标准，合理选择改厕模式。
依规办理核对
-/
def check_9ba7285563b9_25 : Rule := ⟨"市、县（市、区）人民政府", none, .applyRule, "农村厕所建设改造标准",
    "农村厕所建设改造标准", [], some "合理选择改厕模式"⟩
theorem rule_9ba7285563b9_25 (e : Evidence) :
    review check_9ba7285563b9_25 e = .unmet ↔ gap check_9ba7285563b9_25 e :=
  gap_iff check_9ba7285563b9_25 e
example : tests check_9ba7285563b9_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第二条（节选）　本市境内农村道路上车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，都应当遵守本条例。
遵守执行核对
-/
def check_76077ec60450_2 : Rule := ⟨"本市境内农村道路上车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，都", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_76077ec60450_2 (e : Evidence) :
    review check_76077ec60450_2 e = .unmet ↔ gap check_76077ec60450_2 e :=
  gap_iff check_76077ec60450_2 e
example : tests check_76077ec60450_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二条（节选）　在本市市区内从事城市供热规划、建设、经营、管理活动和用热的单位、个人，应当遵守本条例。
遵守执行核对
-/
def check_940757cafb8c_2 : Rule := ⟨"在本市市区内从事城市供热规划、建设、经营、管理活动和用热的单位、个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_940757cafb8c_2 (e : Evidence) :
    review check_940757cafb8c_2 e = .unmet ↔ gap check_940757cafb8c_2 e :=
  gap_iff check_940757cafb8c_2 e
example : tests check_940757cafb8c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《松原市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e9a64860c2b
原文节选
第二十四条（节选）　承担清除冰雪责任的单位和个人应当按照规定的时限、标准完成清除冰雪任务。
依规办理核对
-/
def check_aa906319a45d_24 : Rule := ⟨"承担清除冰雪责任的单位和个人", none, .applyRule, "规定的时限、标准",
    "规定的时限、标准", [], some "完成清除冰雪任务"⟩
theorem rule_aa906319a45d_24 (e : Evidence) :
    review check_aa906319a45d_24 e = .unmet ↔ gap check_aa906319a45d_24 e :=
  gap_iff check_aa906319a45d_24 e
example : tests check_aa906319a45d_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第十一条（节选）　市、县（市）人民政府应当根据绿地系统规划划定城市绿线并制定城市绿线管理办法。
办理依据核对
-/
def check_30543a89d603_11 : Rule := ⟨"市、县（市）人民政府", none, .basedOn, "绿地系统规划",
    "绿地系统规划", [], some "划定城市绿线并制定城市绿线管理办法"⟩
theorem rule_30543a89d603_11 (e : Evidence) :
    review check_30543a89d603_11 e = .unmet ↔ gap check_30543a89d603_11 e :=
  gap_iff check_30543a89d603_11 e
example : tests check_30543a89d603_11 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第三条（节选）　生活垃圾分类应当遵循政府推动、社会协同、全民参与、因地制宜、简便易行的原则。
原则适用核对
-/
def check_ce6447a3e0bb_3 : Rule := ⟨"生活垃圾分类", none, .principle, "政府推动、社会协同、全民参与、因地制宜、简便易行的原则",
    "政府推动、社会协同、全民参与、因地制宜、简便易行的原则", [], none⟩
theorem rule_ce6447a3e0bb_3 (e : Evidence) :
    review check_ce6447a3e0bb_3 e = .unmet ↔ gap check_ce6447a3e0bb_3 e :=
  gap_iff check_ce6447a3e0bb_3 e
example : tests check_ce6447a3e0bb_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第四条（节选）　饮用水水源保护应当遵循保护优先、科学规划、预防为主、防治结合、综合治理、公众参与、保障安全的原则。
原则适用核对
-/
def check_b01c60b5529a_4 : Rule := ⟨"饮用水水源保护", none, .principle, "保护优先、科学规划、预防为主、防治结合、综合治理、公众参与、保障安全的原则",
    "保护优先、科学规划、预防为主、防治结合、综合治理、公众参与、保障安全的原则", [], none⟩
theorem rule_b01c60b5529a_4 (e : Evidence) :
    review check_b01c60b5529a_4 e = .unmet ↔ gap check_b01c60b5529a_4 e :=
  gap_iff check_b01c60b5529a_4 e
example : tests check_b01c60b5529a_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
