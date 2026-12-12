import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四条（节选）　农村人居环境治理应当坚持政府引导、村民主体、因地制宜、分类施策、建管并重、长效运行的原则。
原则适用核对
-/
def check_3599a8bb4526_4 : Rule := ⟨"农村人居环境治理", none, .principle, "政府引导、村民主体、因地制宜、分类施策、建管并重、长效运行的原则",
    "政府引导、村民主体、因地制宜、分类施策、建管并重、长效运行的原则", [], none⟩
theorem rule_3599a8bb4526_4 (e : Evidence) :
    review check_3599a8bb4526_4 e = .unmet ↔ gap check_3599a8bb4526_4 e :=
  gap_iff check_3599a8bb4526_4 e
example : tests check_3599a8bb4526_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第三条（节选）　城市绿化应当遵循科学规划、因地制宜、适地适树、建管并重、严格保护的原则。
原则适用核对
-/
def check_27b322dc3cb1_3 : Rule := ⟨"城市绿化", none, .principle, "科学规划、因地制宜、适地适树、建管并重、严格保护的原则",
    "科学规划、因地制宜、适地适树、建管并重、严格保护的原则", [], none⟩
theorem rule_27b322dc3cb1_3 (e : Evidence) :
    review check_27b322dc3cb1_3 e = .unmet ↔ gap check_27b322dc3cb1_3 e :=
  gap_iff check_27b322dc3cb1_3 e
example : tests check_27b322dc3cb1_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《龙岩市汀江保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06
原文节选
第二条（节选）　在汀江流域开展生态环境保护和修复以及汀江流域各类生产生活、开发建设活动，应当遵守本条例。
遵守执行核对
-/
def check_e2176cbef33e_2 : Rule := ⟨"在汀江流域开展生态环境保护和修复以及汀江流域各类生产生活、开发建设活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e2176cbef33e_2 (e : Evidence) :
    review check_e2176cbef33e_2 e = .unmet ↔ gap check_e2176cbef33e_2 e :=
  gap_iff check_e2176cbef33e_2 e
example : tests check_e2176cbef33e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第三十七条（节选）　市、县人民政府应当根据水土流失区生态文明建设的主体功能定位，实行差别化考核制度；
办理依据核对
-/
def check_02ca895d971c_37 : Rule := ⟨"市、县人民政府", none, .basedOn, "水土流失区生态文明建设的主体功能定位",
    "水土流失区生态文明建设的主体功能定位", [], some "实行差别化考核制度"⟩
theorem rule_02ca895d971c_37 (e : Evidence) :
    review check_02ca895d971c_37 e = .unmet ↔ gap check_02ca895d971c_37 e :=
  gap_iff check_02ca895d971c_37 e
example : tests check_02ca895d971c_37 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第四条（节选）　饮用水水源保护，应当坚持科学规划、保护优先、综合治理、强化监管、公众参与、确保安全的原则。
原则适用核对
-/
def check_c2062644816b_4 : Rule := ⟨"饮用水水源保护，", none, .principle, "科学规划、保护优先、综合治理、强化监管、公众参与、确保安全的原则",
    "科学规划、保护优先、综合治理、强化监管、公众参与、确保安全的原则", [], none⟩
theorem rule_c2062644816b_4 (e : Evidence) :
    review check_c2062644816b_4 e = .unmet ↔ gap check_c2062644816b_4 e :=
  gap_iff check_c2062644816b_4 e
example : tests check_c2062644816b_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
