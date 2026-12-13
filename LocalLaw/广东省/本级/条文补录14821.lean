import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第八条（节选）　食品小作坊实行登记管理。
制度运行与推行核对
-/
def check_3a2b557dc59b_8 : Rule :=
  ⟨"食品小作坊", .stated, "", .operate, none, "登记管理"⟩
theorem rule_3a2b557dc59b_8 (e : Evidence) :
    review check_3a2b557dc59b_8 e = .matched ↔ confirmed check_3a2b557dc59b_8 e :=
  matched_iff check_3a2b557dc59b_8 e
example : tests check_3a2b557dc59b_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
