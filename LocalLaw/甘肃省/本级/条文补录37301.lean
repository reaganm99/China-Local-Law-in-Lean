import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三条（节选）　本条例所称林木种苗是指用于林业生产和国土绿化的籽粒、果实、根、茎、苗、芽、叶、花等种植材料或者繁殖材料。
林业生产和国土绿化材料
-/
-- 先核实林业生产和国土绿化的用途及种植或繁殖材料属性。未列明项不作扩大推断。
def treePlanting_72699bfb0296_3 (forestryGreeningMaterial : Bool) (item : String) : Bool :=
  forestryGreeningMaterial && (["籽粒", "果实", "根", "茎", "苗", "芽", "叶", "花"] : List String).contains item
theorem rule_72699bfb0296_3 : treePlanting_72699bfb0296_3 true "籽粒" = true ∧ treePlanting_72699bfb0296_3 false "籽粒" = false := by decide
example : treePlanting_72699bfb0296_3 true "籽粒" = true := by decide
example : treePlanting_72699bfb0296_3 true "花" = true := by decide
example : treePlanting_72699bfb0296_3 false "籽粒" = false := by decide
example : treePlanting_72699bfb0296_3 true "未列项目" = false := by decide

end LocalLaw.Supplement
