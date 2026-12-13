import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第三条（节选）　本条例所称林木种苗，是指林木的种子和苗木，包括籽粒、果实、根、茎、苗、芽、叶、花等种植材料或者繁殖材料。
林木种苗的种植或繁殖材料
-/
-- 材料须属原文规定的林木种植或繁殖材料。未列明项不作扩大推断。
def treeMaterial_bf9b91065aed_3 (plantingOrPropagationOfTrees : Bool) (item : String) : Bool :=
  plantingOrPropagationOfTrees && (["籽粒", "果实", "根", "茎", "苗", "芽", "叶", "花"] : List String).contains item
theorem rule_bf9b91065aed_3 : treeMaterial_bf9b91065aed_3 true "籽粒" = true ∧ treeMaterial_bf9b91065aed_3 false "籽粒" = false := by decide
example : treeMaterial_bf9b91065aed_3 true "籽粒" = true := by decide
example : treeMaterial_bf9b91065aed_3 true "花" = true := by decide
example : treeMaterial_bf9b91065aed_3 false "籽粒" = false := by decide
example : treeMaterial_bf9b91065aed_3 true "未列项目" = false := by decide

end LocalLaw.Supplement
