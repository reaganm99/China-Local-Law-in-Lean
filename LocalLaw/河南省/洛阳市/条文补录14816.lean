import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第十四条（节选）　矿产资源勘查、开发实行年度报告制度。
制度运行与推行核对
-/
def check_5a6081d19124_14 : Rule :=
  ⟨"矿产资源勘查、开发", .stated, "", .operate, none, "年度报告制度"⟩
theorem rule_5a6081d19124_14 (e : Evidence) :
    review check_5a6081d19124_14 e = .matched ↔ confirmed check_5a6081d19124_14 e :=
  matched_iff check_5a6081d19124_14 e
example : tests check_5a6081d19124_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
