import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第十八条（节选）　本市重点管理区实行养犬登记收费制度，
制度运行与推行核对
-/
def check_c99f1a381330_18 : Rule :=
  ⟨"本市重点管理区", .stated, "", .operate, none, "养犬登记收费制度"⟩
theorem rule_c99f1a381330_18 (e : Evidence) :
    review check_c99f1a381330_18 e = .matched ↔ confirmed check_c99f1a381330_18 e :=
  matched_iff check_c99f1a381330_18 e
example : tests check_c99f1a381330_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文节选
第十条（节选）　大运河文化遗产保护实行预保护制度。
制度运行与推行核对
-/
def check_ac8b46ac042b_10 : Rule :=
  ⟨"大运河文化遗产保护", .stated, "", .operate, none, "预保护制度"⟩
theorem rule_ac8b46ac042b_10 (e : Evidence) :
    review check_ac8b46ac042b_10 e = .matched ↔ confirmed check_ac8b46ac042b_10 e :=
  matched_iff check_ac8b46ac042b_10 e
example : tests check_ac8b46ac042b_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
