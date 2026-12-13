import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第五十条（节选）　本办法所指近亲属包括：配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。
近亲属关系的明示范围
-/
-- 给定相对本人的属实关系，核对是否为列明的近亲属。未列明项不作扩大推断。
def kinship_a93a589f7836_50 (relationToPerson : Bool) (item : String) : Bool :=
  relationToPerson && (["配偶", "父母", "子女", "兄弟姐妹", "祖父母", "外祖父母", "孙子女", "外孙子女"] : List String).contains item
theorem rule_a93a589f7836_50 : kinship_a93a589f7836_50 true "配偶" = true ∧ kinship_a93a589f7836_50 false "配偶" = false := by decide
example : kinship_a93a589f7836_50 true "配偶" = true := by decide
example : kinship_a93a589f7836_50 true "外孙子女" = true := by decide
example : kinship_a93a589f7836_50 false "配偶" = false := by decide
example : kinship_a93a589f7836_50 true "未列项目" = false := by decide

end LocalLaw.Supplement
