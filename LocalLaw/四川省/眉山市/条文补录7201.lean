import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第四十八条（节选）　本市建立健全多元化涉企纠纷解决机制，
制度建立和完善分项核对
-/
def check_3d593e3ad18e_48 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "多元化涉企纠纷解决机制"⟩
theorem rule_3d593e3ad18e_48 (e : Evidence) :
    review check_3d593e3ad18e_48 e = .matched ↔ confirmed check_3d593e3ad18e_48 e :=
  matched_iff check_3d593e3ad18e_48 e
example : tests check_3d593e3ad18e_48 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第五条（节选）　市、县（区）人民政府生态环境主管部门对大气污染防治实施统一监督管理；
制度运行与推行核对
-/
def check_5ab7482024a3_5 : Rule :=
  ⟨"市、县（区）人民政府生态环境主管部门对大气污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_5ab7482024a3_5 (e : Evidence) :
    review check_5ab7482024a3_5 e = .matched ↔ confirmed check_5ab7482024a3_5 e :=
  matched_iff check_5ab7482024a3_5 e
example : tests check_5ab7482024a3_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

end LocalLaw.Supplement
