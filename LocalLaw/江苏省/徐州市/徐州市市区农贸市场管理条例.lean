import Std

/- 《徐州市市区农贸市场管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市市区农贸市场管理条例»

/- 原文
第十二条　配套建设的农贸市场项目，应当与主体项目同步设计、同步建设、同步验收、同步交付使用。
-/

/- 配套建设农贸市场的建设时序。设计、建设、验收及交付使用四个环节均应与主体项目同步 -/
def marketScheduleComplies (design build accept deliver : Bool) : Bool :=
  design && build && accept && deliver

theorem failsWithDelayedDelivery (design build accept : Bool) :
    marketScheduleComplies design build accept false = false := by
  simp [marketScheduleComplies]

example : marketScheduleComplies true true true true = true := by decide
example : marketScheduleComplies true true false true = false := by decide

/- 原文
第十三条　下列事项应当在土地出让招标、拍卖、挂牌文件中载明，并作为土地出让条件在合同中予以明确：
（一）新建或者配套建设的农贸市场的土地用途、面积、权属等内容；
（二）农贸市场的土地使用权以及房屋所有权不得擅自分割转让；
（三）不得擅自改变农贸市场的土地用途。
擅自将农贸市场土地使用权以及房屋所有权分割转让或者改变农贸市场土地用途的，相关部门不得办理权属登记。
-/

/- 第二款的权属登记限制。擅自分割转让农贸市场土地使用权及房屋所有权，或者擅自改变土地用途，均阻却相关权属登记 -/
def marketRegistrationBarred (unauthorizedSplitTransfer unauthorizedUseChange : Bool) : Bool :=
  unauthorizedSplitTransfer || unauthorizedUseChange

theorem useChangeBarsRegistration (unauthorizedSplitTransfer : Bool) :
    marketRegistrationBarred unauthorizedSplitTransfer true = true := by
  simp [marketRegistrationBarred]

example : marketRegistrationBarred true false = true := by decide
example : marketRegistrationBarred false false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市市区农贸市场管理条例»
