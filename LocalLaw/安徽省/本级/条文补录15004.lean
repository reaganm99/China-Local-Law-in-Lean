import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第八条（节选）　湿地依法实行分级管理、名录管理。
制度运行与推行核对
-/
def check_cfc8f1578083_8 : Rule :=
  ⟨"湿地", .stated, "依法", .operate, none, "分级管理、名录管理"⟩
theorem rule_cfc8f1578083_8 (e : Evidence) :
    review check_cfc8f1578083_8 e = .matched ↔ confirmed check_cfc8f1578083_8 e :=
  matched_iff check_cfc8f1578083_8 e
example : tests check_cfc8f1578083_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
