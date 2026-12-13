import Std

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
按索引 2026-04-01 公布版本，2026-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于三十日。
各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«草案征求意见»


/- 《钦州市立法条例》
钦州市人民代表大会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«钦州市立法条例».Extra67

/- 原文
第六十七条　条例自2016年4月1日起施行。
-/

/- 施行日。在有效公历日期按 YYYYMMDD 编码的前提下，2016年4月1日起达到本条记载的施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachesCommencement (calendarDate : Nat) : Prop :=
  20160401 ≤ calendarDate

theorem commencement_monotone {date later : Nat}
    (reached : reachesCommencement date) (ordered : date ≤ later) :
    reachesCommencement later := by
  unfold reachesCommencement at *
  exact Nat.le_trans reached ordered

example : reachesCommencement 20160401 := by
  unfold reachesCommencement
  decide

example : ¬ reachesCommencement 20160331 := by
  unfold reachesCommencement
  decide

end LocalLaw.«广西壮族自治区».«钦州市».«钦州市立法条例».Extra67
