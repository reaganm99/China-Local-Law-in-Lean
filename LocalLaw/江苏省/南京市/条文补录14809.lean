import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第六条（节选）　本市建立健全固体废物污染环境防治领域行政执法与刑事司法衔接机制，
制度建立和完善分项核对
-/
def check_121b064c85d5_6 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "固体废物污染环境防治领域行政执法与刑事司法衔接机制"⟩
theorem rule_121b064c85d5_6 (e : Evidence) :
    review check_121b064c85d5_6 e = .matched ↔ confirmed check_121b064c85d5_6 e :=
  matched_iff check_121b064c85d5_6 e
example : tests check_121b064c85d5_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
