import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第二十二条（节选）　市、县（区）人民政府及其有关部门建立健全信用修复机制，
制度建立和完善分项核对
-/
def check_e2b28ad575cd_22 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", .stated, "", .establish, (some .strengthen), "信用修复机制"⟩
theorem rule_e2b28ad575cd_22 (e : Evidence) :
    review check_e2b28ad575cd_22 e = .matched ↔ confirmed check_e2b28ad575cd_22 e :=
  matched_iff check_e2b28ad575cd_22 e
example : tests check_e2b28ad575cd_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
