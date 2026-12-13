import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第十六条（节选）　湿地实行分级保护制度。
制度运行与推行核对
-/
def check_11af47361a40_16 : Rule :=
  ⟨"湿地", .stated, "", .operate, none, "分级保护制度"⟩
theorem rule_11af47361a40_16 (e : Evidence) :
    review check_11af47361a40_16 e = .matched ↔ confirmed check_11af47361a40_16 e :=
  matched_iff check_11af47361a40_16 e
example : tests check_11af47361a40_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三条（节选）　本市依法实行无偿献血制度。
制度运行与推行核对
-/
def check_9dd445fd9ce9_3 : Rule :=
  ⟨"本市", .stated, "依法", .operate, none, "无偿献血制度"⟩
theorem rule_9dd445fd9ce9_3 (e : Evidence) :
    review check_9dd445fd9ce9_3 e = .matched ↔ confirmed check_9dd445fd9ce9_3 e :=
  matched_iff check_9dd445fd9ce9_3 e
example : tests check_9dd445fd9ce9_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
