import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第六条（节选）　制定优惠政策应当明确兑现条件、程序和时限，并向社会公开。
同案两步履行核对
-/
def check_be9b4bb2d1ff_6 : Rule :=
  ⟨"制定优惠政策应当", "明确兑现条件、程序和时限", "并", "向社会公开", .must⟩
theorem rule_be9b4bb2d1ff_6 (e : Evidence) :
    review check_be9b4bb2d1ff_6 e = .met ↔ complete check_be9b4bb2d1ff_6 e :=
  met_iff check_be9b4bb2d1ff_6 e
example : tests check_be9b4bb2d1ff_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第十三条（节选）　县文物行政部门对本行政区域内尚未核定为文物保护单位的辽代城址、塔、墓葬，应当予以登记、公布，并根据保护需要制定、公布和实施具体保护措施。
同案两步履行核对
-/
def check_4552e5af0e39_13 : Rule :=
  ⟨"县文物行政部门对本行政区域内尚未核定为文物保护单位的辽代城址、塔、墓葬，应当", "予以登记、公布", "并", "根据保护需要制定、公布和实施具体保护措施", .must⟩
theorem rule_4552e5af0e39_13 (e : Evidence) :
    review check_4552e5af0e39_13 e = .met ↔ complete check_4552e5af0e39_13 e :=
  met_iff check_4552e5af0e39_13 e
example : tests check_4552e5af0e39_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
