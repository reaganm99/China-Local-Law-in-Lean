import Std

/-
《广州早茶传承保护规定》第八条第二款（2026年1月21日市人大常委会通过，2026年3月26日省人大常委会批准）
https://wglj.gz.gov.cn/xxgk/gzdt/tzgsgg/content/post_10753247.html
建模范围　传统方式现场制作的早茶食品，从制成到提供食用通常不超过 24 小时。因传统技艺制作需要超时的，由市餐饮相关行业协会等明确。
假定食品属于以传统方式现场制作的早茶，起止时刻用同一时间轴的整数秒表示。
只检查一般时限。超时不自动认定违法，还须核对相关行业协会等明确的特殊情形。
此处不判断食品是否安全、明示义务是否履行或如何定价。
-/

namespace LocalLaw.«广州市».«广州早茶»

/- 原文 · 第八条（全条）
第八条　广州早茶经营者应当保障消费者的知情权和选择权，在菜单上或者以其他显著方式，向消费者明示早茶食品以传统方式现场制作或者非传统方式制作。销售以传统方式现场制作和非传统方式制作的同一种早茶食品，可以实行不同价格。
以传统方式现场制作的早茶食品，从食品制成到提供食用时间不超过二十四小时；因传统技艺制作需要超过二十四小时的，由市餐饮相关行业协会等予以明确。
广州早茶经营者应当通过设立透明式、开放式、视频监控式厨房或者参观通道等形式，向消费者展示广式点心等食品加工制作过程。
-/
def withinOrdinaryLimit (made served : Nat) : Prop :=
  made ≤ served ∧ served - made ≤ 24 * 60 * 60

theorem firstSecondOver (made served : Nat) (ordered : made ≤ served) :
    ¬ withinOrdinaryLimit made served ↔ made + 86401 ≤ served := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : withinOrdinaryLimit t (t + 86400) := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : ¬ withinOrdinaryLimit t (t + 86401) := by
  unfold withinOrdinaryLimit
  omega

example : ¬ withinOrdinaryLimit 100 99 := by unfold withinOrdinaryLimit; omega

end LocalLaw.«广州市».«广州早茶»
