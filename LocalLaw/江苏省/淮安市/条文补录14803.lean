import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《淮安市乡村人居环境改善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf
原文节选
第二十二条（节选）　乡村生活垃圾管理实行责任区责任人制度。
制度运行与推行核对
-/
def check_cea68238e033_22 : Rule :=
  ⟨"乡村生活垃圾管理", .stated, "", .operate, none, "责任区责任人制度"⟩
theorem rule_cea68238e033_22 (e : Evidence) :
    review check_cea68238e033_22 e = .matched ↔ confirmed check_cea68238e033_22 e :=
  matched_iff check_cea68238e033_22 e
example : tests check_cea68238e033_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
