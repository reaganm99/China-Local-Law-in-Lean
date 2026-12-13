import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《襄阳市汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc7f703d7d
原文节选
第十二条（节选）　汉江流域实施水环境重点保护区制度。
制度运行与推行核对
-/
def check_2abe3c5e78cf_12 : Rule :=
  ⟨"汉江流域", .stated, "", .implement, none, "水环境重点保护区制度"⟩
theorem rule_2abe3c5e78cf_12 (e : Evidence) :
    review check_2abe3c5e78cf_12 e = .matched ↔ confirmed check_2abe3c5e78cf_12 e :=
  matched_iff check_2abe3c5e78cf_12 e
example : tests check_2abe3c5e78cf_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
