import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第二十七条（节选）　核电厂核事故应急状态按照核事故严重程度由低到高分为应急待命、厂房应急、场区应急和场外应急四级，分别对应四级响应、三级响应、二级响应和一级响应。
核事故状态与法定响应等级的对应
-/
-- 核事故状态与法定响应等级的对应。状态编号一到四依次为应急待命、厂房应急、场区应急、场外应急，仅核对行政分级关系。
def responseClassification_933d4736365f_27 (stateRank level : Nat) : Bool :=
  decide (1 ≤ stateRank ∧ stateRank ≤ 4) && stateRank + level == 5
theorem rule_933d4736365f_27 : responseClassification_933d4736365f_27 1 4 = true ∧ responseClassification_933d4736365f_27 0 5 = false := by decide
example : responseClassification_933d4736365f_27 1 4 = true := by decide
example : responseClassification_933d4736365f_27 2 3 = true := by decide
example : responseClassification_933d4736365f_27 3 2 = true := by decide
example : responseClassification_933d4736365f_27 4 1 = true := by decide
example : responseClassification_933d4736365f_27 0 5 = false := by decide
example : responseClassification_933d4736365f_27 5 0 = false := by decide
example : responseClassification_933d4736365f_27 4 2 = false := by decide
example : responseClassification_933d4736365f_27 2 2 = false := by decide

end LocalLaw.Supplement
