import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第五条（节选）　全省对殡葬行业实行统一管理。
制度运行与推行核对
-/
def check_9ebfc8ee6000_5 : Rule :=
  ⟨"全省对殡葬行业", .stated, "", .operate, none, "统一管理"⟩
theorem rule_9ebfc8ee6000_5 (e : Evidence) :
    review check_9ebfc8ee6000_5 e = .matched ↔ confirmed check_9ebfc8ee6000_5 e :=
  matched_iff check_9ebfc8ee6000_5 e
example : tests check_9ebfc8ee6000_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
