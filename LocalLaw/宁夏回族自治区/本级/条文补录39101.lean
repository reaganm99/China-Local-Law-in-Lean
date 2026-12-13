import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第三条（节选）　本条例所称引黄古灌区世界灌溉工程遗产（以下简称引黄古灌区遗产），是指传承延续历史一百年以上，由国际灌溉排水委员会列入《世界灌溉工程遗产名录》的"宁夏引黄古灌区"灌溉工程遗产，包括：（一）在用类古灌溉工程：仍然发挥灌溉功能的秦渠、汉渠、东干渠、西干渠、唐徕渠、汉延渠、惠农渠、大清渠、泰民渠、七星渠、跃进渠、美利渠、羚羊寿渠、羚羊角渠等古渠干渠及其支渠渠道以及水闸、涵洞、渡槽、水车等古灌溉工程；
引黄古灌区遗产的定义
-/
-- 引黄古灌区遗产的定义。项目名称、由国际灌溉排水委员会列入指定名录及传承年数需同时核对。
def historicIrrigation_12ea20c4d814_3 (ningxiaNamed listed : Bool) (years : Nat) : Bool :=
  ningxiaNamed && listed && decide (100 ≤ years)
theorem rule_12ea20c4d814_3 : historicIrrigation_12ea20c4d814_3 true true 100 = true ∧ historicIrrigation_12ea20c4d814_3 true true 99 = false := by decide
example : historicIrrigation_12ea20c4d814_3 true true 100 = true := by decide
example : historicIrrigation_12ea20c4d814_3 true true 99 = false := by decide
example : historicIrrigation_12ea20c4d814_3 true false 100 = false := by decide
example : historicIrrigation_12ea20c4d814_3 false true 100 = false := by decide

end LocalLaw.Supplement
