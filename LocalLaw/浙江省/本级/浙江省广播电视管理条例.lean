import Std

/- 《浙江省广播电视管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
-/

namespace LocalLaw.«浙江省».«本级».«浙江省广播电视管理条例»

/- 原文
第十八条　广播电视台（站）应当按照批准的办台宗旨和节目设置范围开办节目，不得擅自扩大节目设置范围、增加自办节目套数。
-/

/- 广播电视台（站）开办节目。节目应符合批准的办台宗旨及设置范围，扩大范围或增加自办套数须获授权 -/
def programOpeningCompliant (servesApprovedPurpose withinApprovedScope
    expandedScope addedOwnChannels authorizedExpansion authorizedAddition : Bool) : Bool :=
  servesApprovedPurpose && withinApprovedScope &&
    (!expandedScope || authorizedExpansion) && (!addedOwnChannels || authorizedAddition)

theorem unauthorizedExtraChannelFails (expandedScope authorizedExpansion : Bool) :
    programOpeningCompliant true true expandedScope true authorizedExpansion false = false := by
  cases expandedScope <;> cases authorizedExpansion <;> rfl

example : programOpeningCompliant true true false false false false = true := by decide
example : programOpeningCompliant true true true false false false = false := by decide

/- 原文
第二十七条　广播电视台（站）应当按时、按预告播出节目，除特殊情况外，不得擅自更换节目。
-/

/- 广播电视台（站）节目播出。应按时、按预告播出节目。特殊情况是擅自更换禁令的例外 -/
def replacementBarred (changed specialCircumstances authorized : Bool) : Bool :=
  changed && !specialCircumstances && !authorized

def broadcastDutiesMet (onTime followedAnnouncement changed specialCircumstances
    authorized : Bool) : Bool :=
  onTime && followedAnnouncement && !replacementBarred changed specialCircumstances authorized

theorem ordinaryUnapprovedReplacementBarred (onTime followedAnnouncement : Bool) :
    broadcastDutiesMet onTime followedAnnouncement true false false = false := by
  cases onTime <;> cases followedAnnouncement <;> rfl

example : replacementBarred true true false = false := by decide
example : replacementBarred true false false = true := by decide
example : broadcastDutiesMet true true false false false = true := by decide
example : broadcastDutiesMet false true false false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省广播电视管理条例»
