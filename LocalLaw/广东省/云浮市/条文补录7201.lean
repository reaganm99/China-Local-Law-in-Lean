import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第五条（节选）　生态环境主管部门对本行政区域内石材生产加工污染防治实施统一监督管理。
制度运行与推行核对
-/
def check_4f588c050059_5 : Rule :=
  ⟨"生态环境主管部门对本行政区域内石材生产加工污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_4f588c050059_5 (e : Evidence) :
    review check_4f588c050059_5 e = .matched ↔ confirmed check_4f588c050059_5 e :=
  matched_iff check_4f588c050059_5 e
example : tests check_4f588c050059_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
