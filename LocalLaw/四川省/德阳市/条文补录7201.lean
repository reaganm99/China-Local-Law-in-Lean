import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文节选
第四十条（节选）　本市健全知识产权保护机制，
制度建设动作核对
-/
def check_493a3e7989c6_40 : Rule :=
  ⟨"本市", .stated, "", .strengthen, none, "知识产权保护机制"⟩
theorem rule_493a3e7989c6_40 (e : Evidence) :
    review check_493a3e7989c6_40 e = .matched ↔ confirmed check_493a3e7989c6_40 e :=
  matched_iff check_493a3e7989c6_40 e
example : tests check_493a3e7989c6_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十二条（节选）　列入保护名录的孝文化物质资源保护实行管理责任人制度。
制度运行与推行核对
-/
def check_14dd5fec70dc_12 : Rule :=
  ⟨"列入保护名录的孝文化物质资源保护", .stated, "", .operate, none, "管理责任人制度"⟩
theorem rule_14dd5fec70dc_12 (e : Evidence) :
    review check_14dd5fec70dc_12 e = .matched ↔ confirmed check_14dd5fec70dc_12 e :=
  matched_iff check_14dd5fec70dc_12 e
example : tests check_14dd5fec70dc_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
