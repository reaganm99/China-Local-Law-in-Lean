import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第二十三条（节选）　历史城区应当实行严格的交通管理，
制度运行与推行核对
-/
def check_906544868dc1_23 : Rule :=
  ⟨"历史城区", .duty, "", .operate, none, "严格的交通管理"⟩
theorem rule_906544868dc1_23 (e : Evidence) :
    review check_906544868dc1_23 e = .matched ↔ confirmed check_906544868dc1_23 e :=
  matched_iff check_906544868dc1_23 e
example : tests check_906544868dc1_23 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第八条（节选）　本市建立市、县级市（区）、乡镇（街道）、村（居）四级河长体系。
制度建设动作核对
-/
def check_4aee7ae41467_8 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "市、县级市（区）、乡镇（街道）、村（居）四级河长体系"⟩
theorem rule_4aee7ae41467_8 (e : Evidence) :
    review check_4aee7ae41467_8 e = .matched ↔ confirmed check_4aee7ae41467_8 e :=
  matched_iff check_4aee7ae41467_8 e
example : tests check_4aee7ae41467_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
