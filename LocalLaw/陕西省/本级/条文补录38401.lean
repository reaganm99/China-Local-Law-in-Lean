import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十四条（节选）　〔披露方式与期限〕企业信用信息通过公开、共享和查询的方式披露。个人信用信息不予公开和共享，只通过查询方式披露。
企业和个人信用信息披露渠道
-/
-- 企业和个人信用信息披露渠道。按各渠道是否开放核对，不核验个案实际查询次数。
def disclosure_dc5012fa6e24_24 (personal published shared queried : Bool)  : Bool :=
  if personal then !published && !shared && queried else published && shared && queried
theorem rule_dc5012fa6e24_24 : disclosure_dc5012fa6e24_24 true false false true = true ∧ disclosure_dc5012fa6e24_24 true true false true = false := by decide
example : disclosure_dc5012fa6e24_24 true false false true = true := by decide
example : disclosure_dc5012fa6e24_24 false true true true = true := by decide
example : disclosure_dc5012fa6e24_24 true true false true = false := by decide
example : disclosure_dc5012fa6e24_24 true false true true = false := by decide
example : disclosure_dc5012fa6e24_24 false false true true = false := by decide

end LocalLaw.Supplement
