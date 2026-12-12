import Std

/- 《苏州市慈善促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2024-06-13，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072afef173c3f
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市慈善促进条例»

/- 原文
第二十三条　广播、电视、报刊、互联网等媒体应当安排一定的时段或者版面，播放或者刊登慈善公益广告，普及慈善知识，宣传慈善事迹，弘扬慈善文化，营造有利于慈善事业发展的良好氛围。
-/

/- 媒体慈善公益广告投放。以至少安排时段或版面并实际播放或刊登公益广告来表示投放部分的落实 -/
def charityAdPlacement (airtime space broadcast publish : Bool) : Bool :=
  (airtime || space) && (broadcast || publish)

theorem charityAdPlacement_iff (airtime space broadcast publish : Bool) :
    charityAdPlacement airtime space broadcast publish = true ↔
      (airtime = true ∨ space = true) ∧ (broadcast = true ∨ publish = true) := by
  cases airtime <;> cases space <;> cases broadcast <;> cases publish <;>
    simp [charityAdPlacement]

example : charityAdPlacement false true false true = true := by decide
example : charityAdPlacement true false false false = false := by decide

/- 原文
第二十五条　慈善组织及其取得的收入依法享受税收优惠。
自然人、法人和非法人组织捐赠财产用于慈善活动的，依法享受税收优惠。
-/

/- 捐赠人税收优惠。仅建模财产捐赠用于慈善活动且符合法定优惠条件时的捐赠人优惠 -/
def donorRelief (donatedProperty charitableUse satisfiesTaxLaw : Bool) : Bool :=
  donatedProperty && charitableUse && satisfiesTaxLaw

theorem donorRelief_requiresCharitableUse (donatedProperty charitableUse satisfiesTaxLaw : Bool)
    (h : donorRelief donatedProperty charitableUse satisfiesTaxLaw = true) :
    charitableUse = true := by
  cases charitableUse <;> simp_all [donorRelief]

example : donorRelief true true true = true := by decide
example : donorRelief true false true = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市慈善促进条例»
