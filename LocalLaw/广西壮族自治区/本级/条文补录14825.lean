import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《广西北部湾经济区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
原文节选
第四十九条（节选）　北部湾经济区建立健全激励机制和容错纠错机制，
制度建立和完善分项核对
-/
def check_2448ebc1a6ee_49 : Rule :=
  ⟨"北部湾经济区", .stated, "", .establish, (some .strengthen), "激励机制和容错纠错机制"⟩
theorem rule_2448ebc1a6ee_49 (e : Evidence) :
    review check_2448ebc1a6ee_49 e = .matched ↔ confirmed check_2448ebc1a6ee_49 e :=
  matched_iff check_2448ebc1a6ee_49 e
example : tests check_2448ebc1a6ee_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第五十六条（节选）　开发区建立健全激励机制和容错纠错机制，
制度建立和完善分项核对
-/
def check_be749c895b3d_56 : Rule :=
  ⟨"开发区", .stated, "", .establish, (some .strengthen), "激励机制和容错纠错机制"⟩
theorem rule_be749c895b3d_56 (e : Evidence) :
    review check_be749c895b3d_56 e = .matched ↔ confirmed check_be749c895b3d_56 e :=
  matched_iff check_be749c895b3d_56 e
example : tests check_be749c895b3d_56 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
