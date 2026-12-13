import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十四条（节选）　红色物质资源实行保护责任人制度。
制度运行与推行核对
-/
def check_4236045c0ac9_24 : Rule :=
  ⟨"红色物质资源", .stated, "", .operate, none, "保护责任人制度"⟩
theorem rule_4236045c0ac9_24 (e : Evidence) :
    review check_4236045c0ac9_24 e = .matched ↔ confirmed check_4236045c0ac9_24 e :=
  matched_iff check_4236045c0ac9_24 e
example : tests check_4236045c0ac9_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
