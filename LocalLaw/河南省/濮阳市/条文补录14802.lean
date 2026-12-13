import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第十九条（节选）　马颊河保护范围内实行排污许可管理制度。
制度运行与推行核对
-/
def check_64efa20cae60_19 : Rule :=
  ⟨"马颊河保护范围内", .stated, "", .operate, none, "排污许可管理制度"⟩
theorem rule_64efa20cae60_19 (e : Evidence) :
    review check_64efa20cae60_19 e = .matched ↔ confirmed check_64efa20cae60_19 e :=
  matched_iff check_64efa20cae60_19 e
example : tests check_64efa20cae60_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
