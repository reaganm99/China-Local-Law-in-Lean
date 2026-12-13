import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《河南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd98e366cc3
原文节选
第二条（节选）　全省逐步推行母婴保健保偿制度。
制度运行与推行核对
-/
def check_e2026acef7d8_2 : Rule :=
  ⟨"全省", .stated, "逐步", .promote, none, "母婴保健保偿制度"⟩
theorem rule_e2026acef7d8_2 (e : Evidence) :
    review check_e2026acef7d8_2 e = .matched ↔ confirmed check_e2026acef7d8_2 e :=
  matched_iff check_e2026acef7d8_2 e
example : tests check_e2026acef7d8_2 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《河南省气候资源保护与开发利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164d43074736f9e
原文节选
第十四条（节选）　气候资源探测资料实行统一汇交制度。
制度运行与推行核对
-/
def check_aa763e748043_14 : Rule :=
  ⟨"气候资源探测资料", .stated, "", .operate, none, "统一汇交制度"⟩
theorem rule_aa763e748043_14 (e : Evidence) :
    review check_aa763e748043_14 e = .matched ↔ confirmed check_aa763e748043_14 e :=
  matched_iff check_aa763e748043_14 e
example : tests check_aa763e748043_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第三十四条（节选）　省产盐、盐卤水的运输实行准运证管理。
制度运行与推行核对
-/
def check_8dffd0848354_34 : Rule :=
  ⟨"省产盐、盐卤水的运输", .stated, "", .operate, none, "准运证管理"⟩
theorem rule_8dffd0848354_34 (e : Evidence) :
    review check_8dffd0848354_34 e = .matched ↔ confirmed check_8dffd0848354_34 e :=
  matched_iff check_8dffd0848354_34 e
example : tests check_8dffd0848354_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第十九条（节选）　高标准粮田建设实行验收认定制度。
制度运行与推行核对
-/
def check_5a858afb2679_19 : Rule :=
  ⟨"高标准粮田建设", .stated, "", .operate, none, "验收认定制度"⟩
theorem rule_5a858afb2679_19 (e : Evidence) :
    review check_5a858afb2679_19 e = .matched ↔ confirmed check_5a858afb2679_19 e :=
  matched_iff check_5a858afb2679_19 e
example : tests check_5a858afb2679_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
