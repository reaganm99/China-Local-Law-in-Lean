import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第二条（节选）　乡镇（包括乡、民族乡、镇）人民代表大会是基层国家权力机关，是地方国家政权的重要基础，是实现基层民主的有效形式。
乡镇基层机关的明示范围
-/
-- 判定原文称为基层国家权力机关的三类乡镇人民代表大会。未列明项不作扩大推断。
def grassrootsBody_a5e50f10c443_2 (peoplesCongress : Bool) (item : String) : Bool :=
  peoplesCongress && (["乡", "民族乡", "镇"] : List String).contains item
theorem rule_a5e50f10c443_2 : grassrootsBody_a5e50f10c443_2 true "乡" = true ∧ grassrootsBody_a5e50f10c443_2 false "乡" = false := by decide
example : grassrootsBody_a5e50f10c443_2 true "乡" = true := by decide
example : grassrootsBody_a5e50f10c443_2 true "镇" = true := by decide
example : grassrootsBody_a5e50f10c443_2 false "乡" = false := by decide
example : grassrootsBody_a5e50f10c443_2 true "未列项目" = false := by decide

end LocalLaw.Supplement
