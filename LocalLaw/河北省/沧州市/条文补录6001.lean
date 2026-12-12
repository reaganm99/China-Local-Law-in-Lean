import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《沧州市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26
原文节选
第十一条（节选）　居民家庭装饰装修垃圾应当袋装收集，并分类投放到物业服务企业、街道办事处或者镇人民政府指定的建筑垃圾临时堆放点。
同案两步履行核对
-/
def check_449bf207f876_11 : Rule :=
  ⟨"居民家庭装饰装修垃圾应当", "袋装收集", "并", "分类投放到物业服务企业、街道办事处或者镇人民政府指定的建筑垃圾临时堆放点", .must⟩
theorem rule_449bf207f876_11 (e : Evidence) :
    review check_449bf207f876_11 e = .met ↔ complete check_449bf207f876_11 e :=
  met_iff check_449bf207f876_11 e
example : tests check_449bf207f876_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第十三条（节选）　公园设计应当符合《公园设计规范》，并具备防灾避险功能。
同案两步履行核对
-/
def check_aa8f62a46f6d_13 : Rule :=
  ⟨"公园设计应当", "符合《公园设计规范》", "并", "具备防灾避险功能", .must⟩
theorem rule_aa8f62a46f6d_13 (e : Evidence) :
    review check_aa8f62a46f6d_13 e = .met ↔ complete check_aa8f62a46f6d_13 e :=
  met_iff check_aa8f62a46f6d_13 e
example : tests check_aa8f62a46f6d_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第三十一条（节选）　城市绿化行政执法部门应当对妨碍绿化或者破坏城市绿地和绿化设施的投诉和举报及时进行调查处理，并将处理情况反馈投诉人和举报人。
同案两步履行核对
-/
def check_aa8f62a46f6d_31 : Rule :=
  ⟨"城市绿化行政执法部门应当", "对妨碍绿化或者破坏城市绿地和绿化设施的投诉和举报及时进行调查处理", "并", "将处理情况反馈投诉人和举报人", .must⟩
theorem rule_aa8f62a46f6d_31 (e : Evidence) :
    review check_aa8f62a46f6d_31 e = .met ↔ complete check_aa8f62a46f6d_31 e :=
  met_iff check_aa8f62a46f6d_31 e
example : tests check_aa8f62a46f6d_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
