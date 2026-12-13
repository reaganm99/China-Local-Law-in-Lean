import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《丽水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bb942b2609
原文节选
第八条（节选）　本市实行市容环境卫生责任区管理制度。
制度运行与推行核对
-/
def check_a584eab4605a_8 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "市容环境卫生责任区管理制度"⟩
theorem rule_a584eab4605a_8 (e : Evidence) :
    review check_a584eab4605a_8 e = .matched ↔ confirmed check_a584eab4605a_8 e :=
  matched_iff check_a584eab4605a_8 e
example : tests check_a584eab4605a_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第七条（节选）　本市建立健全人民调解、行业调解、行政调解、司法调解等衔接联动的物业纠纷多元化解机制，
制度建立和完善分项核对
-/
def check_515ba591fc22_7 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "人民调解、行业调解、行政调解、司法调解等衔接联动的物业纠纷多元化解机制"⟩
theorem rule_515ba591fc22_7 (e : Evidence) :
    review check_515ba591fc22_7 e = .matched ↔ confirmed check_515ba591fc22_7 e :=
  matched_iff check_515ba591fc22_7 e
example : tests check_515ba591fc22_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
