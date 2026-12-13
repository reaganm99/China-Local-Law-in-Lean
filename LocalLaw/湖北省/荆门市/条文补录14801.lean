import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《荆门市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452
原文节选
第十条（节选）　建筑垃圾运输行业发展实行规划管理。
制度运行与推行核对
-/
def check_7d02ce5c07da_10 : Rule :=
  ⟨"建筑垃圾运输行业发展", .stated, "", .operate, none, "规划管理"⟩
theorem rule_7d02ce5c07da_10 (e : Evidence) :
    review check_7d02ce5c07da_10 e = .matched ↔ confirmed check_7d02ce5c07da_10 e :=
  matched_iff check_7d02ce5c07da_10 e
example : tests check_7d02ce5c07da_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
