import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第七条（节选）　公园实行名录和分类、分级管理。
制度运行与推行核对
-/
def check_d5c8356ed507_7 : Rule :=
  ⟨"公园", .stated, "", .operate, none, "名录和分类、分级管理"⟩
theorem rule_d5c8356ed507_7 (e : Evidence) :
    review check_d5c8356ed507_7 e = .matched ↔ confirmed check_d5c8356ed507_7 e :=
  matched_iff check_d5c8356ed507_7 e
example : tests check_d5c8356ed507_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《焦作市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe
原文节选
第十八条（节选）　村（居）民委员会实行村（居）务公开和民主管理。
制度运行与推行核对
-/
def check_0adaa575d7d1_18 : Rule :=
  ⟨"村（居）民委员会", .stated, "", .operate, none, "村（居）务公开和民主管理"⟩
theorem rule_0adaa575d7d1_18 (e : Evidence) :
    review check_0adaa575d7d1_18 e = .matched ↔ confirmed check_0adaa575d7d1_18 e :=
  matched_iff check_0adaa575d7d1_18 e
example : tests check_0adaa575d7d1_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
