import Std

/- 《龙岩市文明行为促进条例》
龙岩市人民代表大会常务委员会 · 索引公布日 2026-10-08，施行日 2026-10-08
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
-/

namespace LocalLaw.«福建省».«龙岩市».«龙岩市文明行为促进条例»

/- 原文
第十九条　城市建成区以及实行城市化管理区域内临街、临巷的单位和个人，应当对责任区范围内的市容市貌、环境卫生、绿化亮化履行“门前三包”的责任要求。
-/

/- 门前三包责任的适用范围。两类区域内临街或临巷的单位和个人承担该责任 -/
def frontageCareRequired (builtUp urbanManaged streetFacing alleyFacing : Bool) : Bool :=
  (builtUp || urbanManaged) && (streetFacing || alleyFacing)

theorem urbanManagedAlleyRequiresFrontageCare (builtUp streetFacing : Bool) :
    frontageCareRequired builtUp true streetFacing true = true := by
  cases builtUp <;> cases streetFacing <;> decide

example : frontageCareRequired true false true false = true := by decide
example : frontageCareRequired true true false false = false := by decide
example : frontageCareRequired false false true true = false := by decide

/- 原文
第三十一条　违反本条例规定，一年内被依照本条例行政处罚五次以上且情节严重，或者拒不履行处罚决定的，有关行政执法部门应当告知行为人所在单位或者社区，作为对行为人年度绩效考评和取消评先评优资格的依据，并依法纳入本市社会信用信息共享平台和综治诚信信息系统。
-/

/- 执法部门告知义务的触发条件。违反本条例且在一年内依本条例受罚至少五次、情节严重，或拒不履行相应处罚决定时触发 -/
def enforcementNoticeRequired (violated : Bool) (penaltiesWithinYear : Nat)
    (serious refused : Bool) : Bool :=
  violated && ((decide (5 ≤ penaltiesWithinYear) && serious) || refused)

theorem refusalTriggersNotice (penaltiesWithinYear : Nat) (serious : Bool) :
    enforcementNoticeRequired true penaltiesWithinYear serious true = true := by
  simp [enforcementNoticeRequired]

example : enforcementNoticeRequired true 5 true false = true := by decide
example : enforcementNoticeRequired true 4 true false = false := by decide
example : enforcementNoticeRequired true 5 false false = false := by decide

end LocalLaw.«福建省».«龙岩市».«龙岩市文明行为促进条例»
