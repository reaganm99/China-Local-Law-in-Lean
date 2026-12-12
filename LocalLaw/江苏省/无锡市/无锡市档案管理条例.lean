import Std

/- 《无锡市档案管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2011-05-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市档案管理条例»

/- 原文
第二十条　综合档案馆可以为无锡籍或者曾经在无锡工作过且具有一定影响的下列人员建立人物档案：
（一）国际组织授予荣誉称号的；
（二）获得国家级荣誉称号的；
（三）在专业领域做出突出贡献的；
（四）全国著名的社会各界杰出人士；
（五）档案行政管理部门确定的其他人员。
-/

/- 综合档案馆建立人物档案。无锡籍人员或者曾在无锡工作且有一定影响的人员，属于五类人员之一的，可以建立人物档案。 -/
def profileCategory (international national outstanding famous designated : Bool) : Bool :=
  international || national || outstanding || famous || designated

def mayCreateProfile (wuxiNative workedInWuxi influential international national outstanding famous designated : Bool) : Bool :=
  (wuxiNative || (workedInWuxi && influential)) &&
    profileCategory international national outstanding famous designated

theorem mayCreateProfile_of_connection_and_category
    (wuxiNative workedInWuxi influential international national outstanding famous designated : Bool)
    (connection : (wuxiNative || (workedInWuxi && influential)) = true)
    (category : profileCategory international national outstanding famous designated = true) :
    mayCreateProfile wuxiNative workedInWuxi influential international national outstanding famous designated = true := by
  simp [mayCreateProfile, connection, category]

example : mayCreateProfile false true true false false true false false = true := by decide
example : mayCreateProfile false true false false true false false false = false := by decide
example : mayCreateProfile true false false false false false false false = false := by decide

/- 原文
第三十二条　寄存在档案馆的档案，未经所有者同意，档案馆不得提供他人利用或者擅自公布；利用或者公布捐赠的档案，不得违反有关法律规定。
-/

/- 档案馆提供他人利用或公布所寄存档案。寄存档案未经所有者同意，档案馆不得提供他人利用或者擅自公布。 -/
inductive DepositedArchiveAction where
  | provideToOthers
  | publish
  | preserve

def barsDepositedArchiveAction (ownerConsented : Bool) : DepositedArchiveAction → Bool
  | .provideToOthers => !ownerConsented
  | .publish => !ownerConsented
  | .preserve => false

theorem depositedArchive_bars_external_use_and_publication_without_consent :
    barsDepositedArchiveAction false .provideToOthers = true ∧
    barsDepositedArchiveAction false .publish = true := by decide

example : barsDepositedArchiveAction false .publish = true := by decide
example : barsDepositedArchiveAction true .provideToOthers = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市档案管理条例»
