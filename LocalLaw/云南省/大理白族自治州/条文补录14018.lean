import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第十条（节选）　名城保护实行保护责任人制度。
制度运行与推行核对
-/
def check_5fc6dee5a2ec_10 : Rule :=
  ⟨"名城保护", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_5fc6dee5a2ec_10 (e : Evidence) :
    review check_5fc6dee5a2ec_10 e = .matched ↔ confirmed check_5fc6dee5a2ec_10 e :=
  matched_iff check_5fc6dee5a2ec_10 e
example : tests check_5fc6dee5a2ec_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
