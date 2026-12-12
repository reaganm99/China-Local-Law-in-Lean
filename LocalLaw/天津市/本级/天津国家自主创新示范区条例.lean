import Std

/- 《天津国家自主创新示范区条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-11-29，施行日 2021-11-29
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
-/

namespace LocalLaw.«天津市».«天津国家自主创新示范区条例»

/- 原文
第九条　市人民政府及其职能部门应当支持示范区自主发展，除依法应当由市人民政府管理或者需要全市统筹的重大事项以外，可以将市级管理权限授权或者委托管委会行使。具体事项由市人民政府规定。
除法律、行政法规规定实行垂直领导的以外，市级行政管理部门不向示范区派出机构。
-/

/- 第一款市级管理权限的授权或者委托。在市人民政府规定的具体事项中，依法由市人民政府管理的事项及需要全市统筹的重大事项不适用此授权或委托规则 -/
def mayDelegateCityPower (listed cityMustManage majorCitywideCoordination : Bool) : Bool :=
  listed && !(cityMustManage || majorCitywideCoordination)

theorem delegationBlockedByEitherException (listed cityMustManage majorCitywideCoordination : Bool)
    (h : (cityMustManage || majorCitywideCoordination) = true) :
    mayDelegateCityPower listed cityMustManage majorCitywideCoordination = false := by
  unfold mayDelegateCityPower
  rw [h]
  cases listed <;> decide

example : mayDelegateCityPower true false false = true := by decide
example : mayDelegateCityPower true false true = false := by decide
example : mayDelegateCityPower false false false = false := by decide

end LocalLaw.«天津市».«天津国家自主创新示范区条例»
