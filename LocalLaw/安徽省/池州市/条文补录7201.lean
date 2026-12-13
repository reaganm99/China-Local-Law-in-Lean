import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第十四条（节选）　古建筑保护实行名录管理。
制度运行与推行核对
-/
def check_d8df5b731ae0_14 : Rule :=
  ⟨"古建筑保护", .stated, "", .operate, none, "名录管理"⟩
theorem rule_d8df5b731ae0_14 (e : Evidence) :
    review check_d8df5b731ae0_14 e = .matched ↔ confirmed check_d8df5b731ae0_14 e :=
  matched_iff check_d8df5b731ae0_14 e
example : tests check_d8df5b731ae0_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第十九条（节选）　古建筑保护实行责任人制度。
制度运行与推行核对
-/
def check_d8df5b731ae0_19 : Rule :=
  ⟨"古建筑保护", .stated, "", .operate, none, "责任人制度"⟩
theorem rule_d8df5b731ae0_19 (e : Evidence) :
    review check_d8df5b731ae0_19 e = .matched ↔ confirmed check_d8df5b731ae0_19 e :=
  matched_iff check_d8df5b731ae0_19 e
example : tests check_d8df5b731ae0_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
