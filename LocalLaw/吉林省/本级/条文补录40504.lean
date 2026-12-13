import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第四十一条（节选）　建设工程规划许可证和乡村建设规划许可证中规定应当拆除的原有建筑物、构筑物和其他因施工需要临时搭建的设施，建设单位或者个人应当在建设工程规划核实前予以拆除并清理场地。
建设工程规划核实前清理义务
-/
-- 限许可明定拆除的原建筑构筑物或施工临时设施，须在核实前拆除并清场。
def appliesTo_65f2c8c814b3_41 (permitRequiresRemoval temporaryForConstruction removed siteCleared beforeVerification : Bool) : Bool :=
  (permitRequiresRemoval || temporaryForConstruction) && removed && siteCleared && beforeVerification
theorem rule_65f2c8c814b3_41 : appliesTo_65f2c8c814b3_41 false true true true true = true ∧ appliesTo_65f2c8c814b3_41 false false true true true = false := by decide
example : appliesTo_65f2c8c814b3_41 false true true true true = true := by decide
example : appliesTo_65f2c8c814b3_41 true false true true true = true := by decide
example : appliesTo_65f2c8c814b3_41 false false true true true = false := by decide
example : appliesTo_65f2c8c814b3_41 false true false true true = false := by decide
example : appliesTo_65f2c8c814b3_41 false true true false true = false := by decide
example : appliesTo_65f2c8c814b3_41 false true true true false = false := by decide

end LocalLaw.Supplement
