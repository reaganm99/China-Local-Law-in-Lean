import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四十一条（节选）　森林、林木、林地属国家所有，但法律规定属于集体所有的森林、林木、林地和个人所有的林木除外。
林木林地国家所有的例外
-/
-- 判断本条国有一般分支，法定集体所有权及个人林木权属由外部先核实。
def forestDefault_1c112990b7c6_41 (asset : String) (lawfulCollective privateTrees : Bool) : Bool :=
  (asset == "森林" || asset == "林木" || asset == "林地") && !lawfulCollective && !(asset == "林木" && privateTrees)
theorem rule_1c112990b7c6_41 : forestDefault_1c112990b7c6_41 "森林" false false = true ∧ forestDefault_1c112990b7c6_41 "林木" false true = false := by decide
example : forestDefault_1c112990b7c6_41 "森林" false false = true := by decide
example : forestDefault_1c112990b7c6_41 "林地" false false = true := by decide
example : forestDefault_1c112990b7c6_41 "林木" false false = true := by decide
example : forestDefault_1c112990b7c6_41 "林木" false true = false := by decide
example : forestDefault_1c112990b7c6_41 "林地" true false = false := by decide
example : forestDefault_1c112990b7c6_41 "其他" false false = false := by decide

end LocalLaw.Supplement
