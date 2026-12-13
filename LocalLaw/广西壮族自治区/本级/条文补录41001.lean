import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第四十条（节选）　巴马盘阳河干流沿岸山地自然地形中的第一层山脊以内或者沿岸平地五百米以内及其主要支流沿岸二百米以内的森林资源逐步以生态公益林为主，严格控制项目建设占用林地。
盘阳河沿岸森林资源政策范围
-/
-- 盘阳河沿岸森林资源政策范围。仅限巴马盘阳河干流沿岸平地或主要支流沿岸，按各自距离核对，山地区域另计。
def forestPolicy_43f787d9297f_40 (mainFlat tributary : Bool) (meters : Nat) : Bool :=
  (mainFlat && decide (meters ≤ 500)) || (tributary && decide (meters ≤ 200))
theorem rule_43f787d9297f_40 : forestPolicy_43f787d9297f_40 true false 500 = true ∧ forestPolicy_43f787d9297f_40 true false 501 = false := by decide
example : forestPolicy_43f787d9297f_40 true false 500 = true := by decide
example : forestPolicy_43f787d9297f_40 false true 200 = true := by decide
example : forestPolicy_43f787d9297f_40 true false 501 = false := by decide
example : forestPolicy_43f787d9297f_40 false true 201 = false := by decide
example : forestPolicy_43f787d9297f_40 false false 100 = false := by decide

end LocalLaw.Supplement
