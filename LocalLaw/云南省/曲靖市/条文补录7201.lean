import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第七条（节选）　市、县（市、区）建立红色资源保护利用联席会议制度，
制度建设动作核对
-/
def check_aa0101900a5b_7 : Rule :=
  ⟨"市、县（市、区）", .stated, "", .establish, none, "红色资源保护利用联席会议制度"⟩
theorem rule_aa0101900a5b_7 (e : Evidence) :
    review check_aa0101900a5b_7 e = .matched ↔ confirmed check_aa0101900a5b_7 e :=
  matched_iff check_aa0101900a5b_7 e
example : tests check_aa0101900a5b_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第五条（节选）　集中式饮用水水源地实行饮用水水源保护区制度。
制度运行与推行核对
-/
def check_d30f74bd1776_5 : Rule :=
  ⟨"集中式饮用水水源地", .stated, "", .operate, none, "饮用水水源保护区制度"⟩
theorem rule_d30f74bd1776_5 (e : Evidence) :
    review check_d30f74bd1776_5 e = .matched ↔ confirmed check_d30f74bd1776_5 e :=
  matched_iff check_d30f74bd1776_5 e
example : tests check_d30f74bd1776_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
