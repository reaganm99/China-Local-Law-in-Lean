import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十二条（节选）　提出质询案的人大常委会组成人员的过半数对质询答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_5da8a2c44507_52 : Rule :=
  ⟨"提出质询案的人大常委会组成人员的过半数对质询答复不满意", .condition, .option, "提出要求"⟩
theorem rule_5da8a2c44507_52 (e : Evidence) :
    review check_5da8a2c44507_52 e = present check_5da8a2c44507_52.mode ↔ matched check_5da8a2c44507_52 e :=
  present_iff check_5da8a2c44507_52 e
example : tests check_5da8a2c44507_52 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第十八条（节选）　未设立开发区管理机构的，可以依法探索在市、区县（自治县）人民政府领导下，
条件与行为同案核对
-/
def check_319d75fe0530_18 : Rule :=
  ⟨"未设立开发区管理机构", .condition, .option, "依法探索在市、区县（自治县）人民政府领导下"⟩
theorem rule_319d75fe0530_18 (e : Evidence) :
    review check_319d75fe0530_18 e = present check_319d75fe0530_18.mode ↔ matched check_319d75fe0530_18 e :=
  present_iff check_319d75fe0530_18 e
example : tests check_319d75fe0530_18 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第六十一条（节选）　道路运输和道路运输相关业务的经营者取得经营许可证后，因条件发生变化等原因不再具备规定的经营条件或者从业条件的，应当到道路运输机构办理相应的注销手续。
条件与行为同案核对
-/
def check_054a00526d21_61 : Rule :=
  ⟨"道路运输和道路运输相关业务的经营者取得经营许可证后，因条件发生变化等原因不再具备规定的经营条件或者从业条件", .condition, .duty, "到道路运输机构办理相应的注销手续"⟩
theorem rule_054a00526d21_61 (e : Evidence) :
    review check_054a00526d21_61 e = present check_054a00526d21_61.mode ↔ matched check_054a00526d21_61 e :=
  present_iff check_054a00526d21_61 e
example : tests check_054a00526d21_61 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第二十二条（节选）　风景名胜区规划经批准后，应当向社会公布，
参照事件与行动次序核对
-/
def check_582f013a7e63_22 : Rule :=
  ⟨"风景名胜区规划经批准", .after, .duty, "向社会公布"⟩
theorem rule_582f013a7e63_22 (e : Evidence) :
    review check_582f013a7e63_22 e = present check_582f013a7e63_22.mode ↔ matched check_582f013a7e63_22 e :=
  present_iff check_582f013a7e63_22 e
example : tests check_582f013a7e63_22 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .fulfilled] := by rfl

end LocalLaw.Supplement
