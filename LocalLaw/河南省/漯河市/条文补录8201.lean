import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第十五条（节选）　因公共利益需要等原因确需征收中小学校、幼儿园的，应当先安置后征收，
条件与行为同案核对
-/
def check_582952536ed1_15 : Rule :=
  ⟨"因公共利益需要等原因确需征收中小学校、幼儿园", .condition, .duty, "先安置后征收"⟩
theorem rule_582952536ed1_15 (e : Evidence) :
    review check_582952536ed1_15 e = present check_582952536ed1_15.mode ↔ matched check_582952536ed1_15 e :=
  present_iff check_582952536ed1_15 e
example : tests check_582952536ed1_15 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第三十六条（节选）　单位和个人具备相应条件的，可以开办城市生活垃圾清扫、收集、运输、无害化处理等专业性服务企业，
条件与行为同案核对
-/
def check_b10c271d7b12_36 : Rule :=
  ⟨"单位和个人具备相应条件", .condition, .option, "开办城市生活垃圾清扫、收集、运输、无害化处理等专业性服务企业"⟩
theorem rule_b10c271d7b12_36 (e : Evidence) :
    review check_b10c271d7b12_36 e = present check_b10c271d7b12_36.mode ↔ matched check_b10c271d7b12_36 e :=
  present_iff check_b10c271d7b12_36 e
example : tests check_b10c271d7b12_36 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
