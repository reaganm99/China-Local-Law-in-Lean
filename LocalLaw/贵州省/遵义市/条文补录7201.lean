import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第十一条（节选）　历史文化名城实行保护名录制度。
制度运行与推行核对
-/
def check_44cd8f29d895_11 : Rule :=
  ⟨"历史文化名城", .stated, "", .operate, none, "保护名录制度"⟩
theorem rule_44cd8f29d895_11 (e : Evidence) :
    review check_44cd8f29d895_11 e = .matched ↔ confirmed check_44cd8f29d895_11 e :=
  matched_iff check_44cd8f29d895_11 e
example : tests check_44cd8f29d895_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四十二条（节选）　湘江沿岸企业事业单位和其他生产经营者应当依法建立完善环境保护责任制度，
制度建立和完善分项核对
-/
def check_1c72648fcff6_42 : Rule :=
  ⟨"湘江沿岸企业事业单位和其他生产经营者", .duty, "依法", .establish, (some .improve), "环境保护责任制度"⟩
theorem rule_1c72648fcff6_42 (e : Evidence) :
    review check_1c72648fcff6_42 e = .matched ↔ confirmed check_1c72648fcff6_42 e :=
  matched_iff check_1c72648fcff6_42 e
example : tests check_1c72648fcff6_42 =
    [.matched, .outside, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing, .matched, .missing, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
