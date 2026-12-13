import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_2b25cd94db11_66 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_2b25cd94db11_66 (e : Evidence) :
    review check_2b25cd94db11_66 e = expected check_2b25cd94db11_66 ↔ applies check_2b25cd94db11_66 e :=
  conclusion_iff check_2b25cd94db11_66 e
example : tests check_2b25cd94db11_66 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《遂宁市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b31f2d75c66
原文节选
第二条（节选）　本市城市建成区农贸市场的规划建设、经营规范及其监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_e89975e9bbcb_2 : Rule :=
  ⟨none, "本市城市建成区农贸市场的规划建设、经营规范及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_e89975e9bbcb_2 (e : Evidence) :
    review check_e89975e9bbcb_2 e = expected check_e89975e9bbcb_2 ↔ applies check_e89975e9bbcb_2 e :=
  conclusion_iff check_e89975e9bbcb_2 e
example : tests check_e89975e9bbcb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第二条（节选）　遂宁市城市规划区和市、县（区）人民政府确定并公布实施城市管理的区域，适用本条例。
直接适用与事项核对
-/
def check_7a4e2b8569ae_2 : Rule :=
  ⟨none, "遂宁市城市规划区和市、县（区）人民政府确定并公布实施城市管理的区域", .direct, "本条例", false⟩
theorem rule_7a4e2b8569ae_2 (e : Evidence) :
    review check_7a4e2b8569ae_2 e = expected check_7a4e2b8569ae_2 ↔ applies check_7a4e2b8569ae_2 e :=
  conclusion_iff check_7a4e2b8569ae_2 e
example : tests check_7a4e2b8569ae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第二条（节选）　本条例适用于遂宁市城市规划区内海绵城市规划、设计、建设、运营维护和管理活动。
直接适用与事项核对
-/
def check_e854c666f069_2 : Rule :=
  ⟨none, "遂宁市城市规划区内海绵城市规划、设计、建设、运营维护和管理活动", .direct, "本条例", false⟩
theorem rule_e854c666f069_2 (e : Evidence) :
    review check_e854c666f069_2 e = expected check_e854c666f069_2 ↔ applies check_e854c666f069_2 e :=
  conclusion_iff check_e854c666f069_2 e
example : tests check_e854c666f069_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
