import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《铁岭市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683
原文节选
第六条（节选）　电动车依法实行登记管理制度。
制度运行与推行核对
-/
def check_9eb4f95aee79_6 : Rule :=
  ⟨"电动车", .stated, "依法", .operate, none, "登记管理制度"⟩
theorem rule_9eb4f95aee79_6 (e : Evidence) :
    review check_9eb4f95aee79_6 e = .matched ↔ confirmed check_9eb4f95aee79_6 e :=
  matched_iff check_9eb4f95aee79_6 e
example : tests check_9eb4f95aee79_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
