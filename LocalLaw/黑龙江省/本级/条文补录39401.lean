import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第三十条（节选）　从事接触直接入口食品工作的食品生产经营人员、送餐人员，以及从事直接接触食品相关产品和餐具、饮具集中消毒的生产人员应当每年进行健康检查，取得健康证明后方可上岗工作，健康证明应当随身携带或者存放在生产经营场所。
健康证明的持有方式
-/
-- 健康证明的持有方式。主体按本条人员范围核定，逐年检查且上岗前获证后可随身携带或保存在经营场所。
def foodCertificate_0060519ef94d_30 (covered annuallyChecked certificate carried onSite : Bool)  : Bool :=
  covered && annuallyChecked && certificate && (carried || onSite)
theorem rule_0060519ef94d_30 : foodCertificate_0060519ef94d_30 true true true true false = true ∧ foodCertificate_0060519ef94d_30 true true true false false = false := by decide
example : foodCertificate_0060519ef94d_30 true true true true false = true := by decide
example : foodCertificate_0060519ef94d_30 true true true false true = true := by decide
example : foodCertificate_0060519ef94d_30 true true true false false = false := by decide
example : foodCertificate_0060519ef94d_30 true false true true false = false := by decide
example : foodCertificate_0060519ef94d_30 true true false false true = false := by decide

end LocalLaw.Supplement
