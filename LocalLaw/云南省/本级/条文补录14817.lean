import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第六条（节选）　社会保险基金实行收支两条线管理。
制度运行与推行核对
-/
def check_86cf78450574_6 : Rule :=
  ⟨"社会保险基金", .stated, "", .operate, none, "收支两条线管理"⟩
theorem rule_86cf78450574_6 (e : Evidence) :
    review check_86cf78450574_6 e = .matched ↔ confirmed check_86cf78450574_6 e :=
  matched_iff check_86cf78450574_6 e
example : tests check_86cf78450574_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
