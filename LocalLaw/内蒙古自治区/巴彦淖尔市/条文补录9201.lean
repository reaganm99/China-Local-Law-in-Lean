import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《巴彦淖尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a
原文节选
第四十八条（节选）　本条例所称环境卫生设施，是指城市公共卫生设施和维护城市环境卫生作业的专业设施，包括公共厕所、废弃物收集容器、环境卫生专用标志、环境卫生专用车辆及其停车场、废弃物转运站、废弃物处理厂、投诉举报提示牌和环卫工作间等。
释义及其明列示例核对
-/
def check_08783636acd4_48 : Rule :=
  ⟨"环境卫生设施", "城市公共卫生设施和维护城市环境卫生作业", "专业设施", some "公共厕所、废弃物收集容器、环境卫生专用标志、环境卫生专用车辆及其停车场、废弃物转运站、废弃物处理厂、投诉举报提示牌和环卫工作间等"⟩
theorem rule_08783636acd4_48 (e : Evidence) :
    positive (review check_08783636acd4_48 e) ↔ confirmed check_08783636acd4_48 e :=
  positive_iff check_08783636acd4_48 e
example : tests check_08783636acd4_48 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

end LocalLaw.Supplement
