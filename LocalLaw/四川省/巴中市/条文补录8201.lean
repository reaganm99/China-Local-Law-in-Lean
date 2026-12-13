import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十九条（节选）　制作出版物、电影、电视剧以及开展实景演出等活动需要拍摄、使用红军文物的，应当保障红军文物安全，
条件与行为同案核对
-/
def check_05d6aa0fa83f_39 : Rule :=
  ⟨"制作出版物、电影、电视剧以及开展实景演出等活动需要拍摄、使用红军文物", .condition, .duty, "保障红军文物安全"⟩
theorem rule_05d6aa0fa83f_39 (e : Evidence) :
    review check_05d6aa0fa83f_39 e = present check_05d6aa0fa83f_39.mode ↔ matched check_05d6aa0fa83f_39 e :=
  present_iff check_05d6aa0fa83f_39 e
example : tests check_05d6aa0fa83f_39 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
