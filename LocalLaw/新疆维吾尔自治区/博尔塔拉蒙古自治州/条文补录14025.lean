import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第三十四条（节选）　赛里木湖景区门票收入实行收支两条线管理，
制度运行与推行核对
-/
def check_3f5eb158991d_34 : Rule :=
  ⟨"赛里木湖景区门票收入", .stated, "", .operate, none, "收支两条线管理"⟩
theorem rule_3f5eb158991d_34 (e : Evidence) :
    review check_3f5eb158991d_34 e = .matched ↔ confirmed check_3f5eb158991d_34 e :=
  matched_iff check_3f5eb158991d_34 e
example : tests check_3f5eb158991d_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
