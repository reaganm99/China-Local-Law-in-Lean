import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第三十一条（节选）　取水许可审批实行分级管理。
制度运行与推行核对
-/
def check_c2dd07cbd482_31 : Rule :=
  ⟨"取水许可审批", .stated, "", .operate, none, "分级管理"⟩
theorem rule_c2dd07cbd482_31 (e : Evidence) :
    review check_c2dd07cbd482_31 e = .matched ↔ confirmed check_c2dd07cbd482_31 e :=
  matched_iff check_c2dd07cbd482_31 e
example : tests check_c2dd07cbd482_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
