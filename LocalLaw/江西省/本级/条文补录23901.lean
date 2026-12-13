import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第二条（节选）　本规定适用本省各级人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、根本性、长远性的事项和与群众切身利益相关、社会普遍关注的重大事项。
本地文件明列的适用事项或地域
-/
def check_fb2e093ab1c9_2 : Rule :=
  ⟨none, "本省各级人民代表大会常务委员会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有全局性、根本性、长远性的事项和与群众切身利益相关、社会普遍关注的重大事项", .direct, "本规定", false⟩
theorem rule_fb2e093ab1c9_2 (e : Evidence) :
    review check_fb2e093ab1c9_2 e = expected check_fb2e093ab1c9_2 ↔ applies check_fb2e093ab1c9_2 e :=
  conclusion_iff check_fb2e093ab1c9_2 e
example : tests check_fb2e093ab1c9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a84c4b25336
原文节选
第二条（节选）　本条例适用于本省行政区域内突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动。
本地文件明列的适用事项或地域
-/
def check_1732def05704_2 : Rule :=
  ⟨some "本省行政区域内", "突发事件的预防与应急准备、监测与预警、应急处置与救援、事后恢复与重建等应对活动", .direct, "本条例", false⟩
theorem rule_1732def05704_2 (e : Evidence) :
    review check_1732def05704_2 e = expected check_1732def05704_2 ↔ applies check_1732def05704_2 e :=
  conclusion_iff check_1732def05704_2 e
example : tests check_1732def05704_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
