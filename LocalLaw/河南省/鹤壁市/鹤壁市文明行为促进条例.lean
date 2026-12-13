import Std

/- 《鹤壁市文明行为促进条例》
鹤壁市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
-/

namespace LocalLaw.«河南省».«鹤壁市».«鹤壁市文明行为促进条例»

/- 原文
第十四条　公民应当文明饲养宠物，遵守以下规定：
（一）做好宠物日常管理，不干扰他人正常生活；
（二）携带宠物出户采取必要的安全和卫生措施；
（三）不携带宠物进入禁止宠物入内的公共场所；
（四）不饲养藏獒等烈性犬种和其他具有危险性的宠物。
-/

/- 携带宠物出户。出户须采取必要安全和卫生措施，且不得进入禁止宠物入内的公共场所。 -/
def outingCompliant (outside safety hygiene prohibitedVenue : Bool) : Bool :=
  !outside || (safety && hygiene && !prohibitedVenue)

theorem prohibitedVenueFails (safety hygiene : Bool) :
    outingCompliant true safety hygiene true = false := by
  cases safety <;> cases hygiene <;> decide

example : outingCompliant true true true false = true := by decide
example : outingCompliant true true false false = false := by decide

/- 原文
第三十九条　违反本条例规定应当受到行政处罚，违法行为人自愿参加并完成与文明行为促进工作相关社会服务的，行政执法部门可以依法从轻、减轻或者不予处罚。
-/

/- 完成文明行为促进社会服务后的行政处罚裁量。本应受行政处罚且自愿参加并完成相关社会服务的，可以依法从轻、减轻或不予处罚。 -/
def discretionaryRelief (punishable voluntary relevant finished : Bool) : Bool :=
  punishable && voluntary && relevant && finished

theorem unfinishedServiceInsufficient (punishable voluntary relevant : Bool) :
    discretionaryRelief punishable voluntary relevant false = false := by
  cases punishable <;> cases voluntary <;> cases relevant <;> decide

example : discretionaryRelief true true true true = true := by decide
example : discretionaryRelief true false true true = false := by decide

end LocalLaw.«河南省».«鹤壁市».«鹤壁市文明行为促进条例»
