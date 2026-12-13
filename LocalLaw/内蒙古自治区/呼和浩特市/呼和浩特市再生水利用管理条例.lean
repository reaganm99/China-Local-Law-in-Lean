import Std

/- 《呼和浩特市再生水利用管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-10-11
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市再生水利用管理条例»

/- 原文
第三条　本条例所称再生水，是指污水经净化处理后，水质达到国家再生水水质标准，可在一定范围内重复使用的非饮用水。
本条例所称再生水利用设施，是指再生水厂、输配水管网、加压泵站以及其他附属设施和自建再生水循环利用设施。
-/

/- 再生水定义。净化处理后的污水达到国家再生水水质标准，可在一定范围内重复使用且属于非饮用水 -/
def reclaimedWater (treatedSewage meetsStandard reusable nonPotable : Bool) : Bool :=
  treatedSewage && meetsStandard && reusable && nonPotable

theorem reclaimedWater_requiresStandard (treatedSewage reusable nonPotable : Bool) :
    reclaimedWater treatedSewage false reusable nonPotable = false := by
  cases treatedSewage <;> rfl

example : reclaimedWater true true true true = true := by decide
example : reclaimedWater true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市再生水利用管理条例»
