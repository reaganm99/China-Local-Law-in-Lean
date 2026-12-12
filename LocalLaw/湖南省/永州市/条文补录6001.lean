import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第八条（节选）　县级人民政府每年应当安排农村居民住宅新增建设用地计划指标，保障村民住房建设的用地需求。
并列行动分别核对
-/
def check_60a7b5b6846c_8 : Rule :=
  ⟨"县级人民政府每年应当", "安排农村居民住宅新增建设用地计划指标", "", "保障村民住房建设的用地需求", .must⟩
theorem rule_60a7b5b6846c_8 (e : Evidence) :
    review check_60a7b5b6846c_8 e = .met ↔ complete check_60a7b5b6846c_8 e :=
  met_iff check_60a7b5b6846c_8 e
example : tests check_60a7b5b6846c_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《永州市舜帝陵保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93
原文节选
第十五条（节选）　以舜文化为核心的九嶷山景区旅游项目，应当遵守文物安全和生态环境保护等有关法律、法规的规定，尊重和维护舜帝陵历史风貌和传统文化习俗。
并列行动分别核对
-/
def check_cf17ff6df55b_15 : Rule :=
  ⟨"以舜文化为核心的九嶷山景区旅游项目，应当", "遵守文物安全和生态环境保护等有关法律、法规的规定", "", "尊重和维护舜帝陵历史风貌和传统文化习俗", .must⟩
theorem rule_cf17ff6df55b_15 (e : Evidence) :
    review check_cf17ff6df55b_15 e = .met ↔ complete check_cf17ff6df55b_15 e :=
  met_iff check_cf17ff6df55b_15 e
example : tests check_cf17ff6df55b_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
