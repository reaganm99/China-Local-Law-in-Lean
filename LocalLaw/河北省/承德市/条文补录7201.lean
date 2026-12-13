import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第十六条（节选）　城市供热实行经营许可证制度，
制度运行与推行核对
-/
def check_8bd86154a2e1_16 : Rule :=
  ⟨"城市供热", .stated, "", .operate, none, "经营许可证制度"⟩
theorem rule_8bd86154a2e1_16 (e : Evidence) :
    review check_8bd86154a2e1_16 e = .matched ↔ confirmed check_8bd86154a2e1_16 e :=
  matched_iff check_8bd86154a2e1_16 e
example : tests check_8bd86154a2e1_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第十条（节选）　非物质文化遗产代表性项目实行名录保护、属地管理。
制度运行与推行核对
-/
def check_e1996166b936_10 : Rule :=
  ⟨"非物质文化遗产代表性项目", .stated, "", .operate, none, "名录保护、属地管理"⟩
theorem rule_e1996166b936_10 (e : Evidence) :
    review check_e1996166b936_10 e = .matched ↔ confirmed check_e1996166b936_10 e :=
  matched_iff check_e1996166b936_10 e
example : tests check_e1996166b936_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
