import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《新乡市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851
原文节选
第十条（节选）　政务服务事项实行基本目录管理制度。
制度运行与推行核对
-/
def check_2ddb49be5c22_10 : Rule :=
  ⟨"政务服务事项", .stated, "", .operate, none, "基本目录管理制度"⟩
theorem rule_2ddb49be5c22_10 (e : Evidence) :
    review check_2ddb49be5c22_10 e = .matched ↔ confirmed check_2ddb49be5c22_10 e :=
  matched_iff check_2ddb49be5c22_10 e
example : tests check_2ddb49be5c22_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
