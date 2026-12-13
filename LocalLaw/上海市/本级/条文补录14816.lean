import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十八条（节选）　本市建立和完善知识产权保护行政执法和司法保护衔接机制，
制度建立和完善分项核对
-/
def check_e20ebd3c05f8_28 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .improve), "知识产权保护行政执法和司法保护衔接机制"⟩
theorem rule_e20ebd3c05f8_28 (e : Evidence) :
    review check_e20ebd3c05f8_28 e = .matched ↔ confirmed check_e20ebd3c05f8_28 e :=
  matched_iff check_e20ebd3c05f8_28 e
example : tests check_e20ebd3c05f8_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第二十八条（节选）　本市建立健全统计资料公布制度，
制度建立和完善分项核对
-/
def check_09241ef1afe9_28 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "统计资料公布制度"⟩
theorem rule_09241ef1afe9_28 (e : Evidence) :
    review check_09241ef1afe9_28 e = .matched ↔ confirmed check_09241ef1afe9_28 e :=
  matched_iff check_09241ef1afe9_28 e
example : tests check_09241ef1afe9_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
