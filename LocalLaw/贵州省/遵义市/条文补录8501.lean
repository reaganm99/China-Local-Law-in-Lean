import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二条（节选）　遵义历史文化名城的规划、保护、管理、利用等活动，适用本条例。
直接适用与事项核对
-/
def check_44cd8f29d895_2 : Rule :=
  ⟨none, "遵义历史文化名城的规划、保护、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_44cd8f29d895_2 (e : Evidence) :
    review check_44cd8f29d895_2 e = expected check_44cd8f29d895_2 ↔ applies check_44cd8f29d895_2 e :=
  conclusion_iff check_44cd8f29d895_2 e
example : tests check_44cd8f29d895_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第二条（节选）　凤凰山公园的规划与建设、监督与管理、生态环境保护与利用、红色文化保护与传承等活动，适用本条例。
直接适用与事项核对
-/
def check_7f17e2c29315_2 : Rule :=
  ⟨none, "凤凰山公园的规划与建设、监督与管理、生态环境保护与利用、红色文化保护与传承等活动", .direct, "本条例", false⟩
theorem rule_7f17e2c29315_2 (e : Evidence) :
    review check_7f17e2c29315_2 e = expected check_7f17e2c29315_2 ↔ applies check_7f17e2c29315_2 e :=
  conclusion_iff check_7f17e2c29315_2 e
example : tests check_7f17e2c29315_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第五十六条（节选）　市人民代表大会及其常务委员会作出的有关法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_125278d274f5_56 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的有关法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_125278d274f5_56 (e : Evidence) :
    review check_125278d274f5_56 e = expected check_125278d274f5_56 ↔ applies check_125278d274f5_56 e :=
  conclusion_iff check_125278d274f5_56 e
example : tests check_125278d274f5_56 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第二条（节选）　本条例适用于本市市辖区集中式饮用水水源的保护与管理。
直接适用与事项核对
-/
def check_45ea263bbe27_2 : Rule :=
  ⟨none, "本市市辖区集中式饮用水水源的保护与管理", .direct, "本条例", false⟩
theorem rule_45ea263bbe27_2 (e : Evidence) :
    review check_45ea263bbe27_2 e = expected check_45ea263bbe27_2 ↔ applies check_45ea263bbe27_2 e :=
  conclusion_iff check_45ea263bbe27_2 e
example : tests check_45ea263bbe27_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第二条（节选）　本规定适用于本市红高粱生产环境的保护、规划和治理等活动。
直接适用与事项核对
-/
def check_784c67c78cf2_2 : Rule :=
  ⟨none, "本市红高粱生产环境的保护、规划和治理等活动", .direct, "本规定", false⟩
theorem rule_784c67c78cf2_2 (e : Evidence) :
    review check_784c67c78cf2_2 e = expected check_784c67c78cf2_2 ↔ applies check_784c67c78cf2_2 e :=
  conclusion_iff check_784c67c78cf2_2 e
example : tests check_784c67c78cf2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第二条（节选）　本市城乡规划区内违法建设的预防、巡查、发现、制止、认定和查处等治理活动适用本条例。
直接适用与事项核对
-/
def check_a47651b214d0_2 : Rule :=
  ⟨none, "本市城乡规划区内违法建设的预防、巡查、发现、制止、认定和查处等治理活动", .direct, "本条例", false⟩
theorem rule_a47651b214d0_2 (e : Evidence) :
    review check_a47651b214d0_2 e = expected check_a47651b214d0_2 ↔ applies check_a47651b214d0_2 e :=
  conclusion_iff check_a47651b214d0_2 e
example : tests check_a47651b214d0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
