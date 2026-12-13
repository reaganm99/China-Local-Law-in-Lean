import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第七条（节选）　本市依法对机动车实行登记管理制度。
制度运行与推行核对
-/
def check_aaa2613985c0_7 : Rule :=
  ⟨"本市依法对机动车", .stated, "", .operate, none, "登记管理制度"⟩
theorem rule_aaa2613985c0_7 (e : Evidence) :
    review check_aaa2613985c0_7 e = .matched ↔ confirmed check_aaa2613985c0_7 e :=
  matched_iff check_aaa2613985c0_7 e
example : tests check_aaa2613985c0_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
