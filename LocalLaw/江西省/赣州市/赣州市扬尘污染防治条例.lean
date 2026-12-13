import Std

/- 《赣州市扬尘污染防治条例》
赣州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市扬尘污染防治条例»

/- 原文
第六条　村（居）民委员会在乡（镇）人民政府、街道办事处指导下协助开展扬尘污染防治工作，发现区域内扬尘污染违法行为的，及时劝阻，并向乡（镇）人民政府、街道办事处或者有关部门报告。
-/

/- 区域内扬尘违法行为。村居委员会发现后应及时劝阻并向规定对象报告。 -/
def article6Response (dissuaded reportedToTown reportedToStreet reportedToDepartment : Bool) : Bool :=
  dissuaded && (reportedToTown || reportedToStreet || reportedToDepartment)

theorem article6_requires_both (town street department : Bool) :
    article6Response false town street department = false := rfl

example : article6Response true false true false = true := rfl
example : article6Response true false false false = false := rfl

/- 原文
第十四条　城市道路、地下管线等市政基础设施工程施工除符合本条例第十三条规定外，还应当采取分段开挖、分段回填的方式施工，对已回填的沟槽，采取覆盖或者洒水等防尘措施。
-/

/- 市政基础设施工程。除满足第十三条外应分段挖填，已回填的沟槽须采取防尘措施。 -/
def article14Compliance (baseline sectionExcavation sectionBackfill alreadyBackfilled dustControl : Bool) : Bool :=
  baseline && sectionExcavation && sectionBackfill && (!alreadyBackfilled || dustControl)

theorem article14_backfill_requires_dust_control (b e f : Bool) :
    article14Compliance b e f true false = false := by
  cases b <;> cases e <;> cases f <;> rfl

example : article14Compliance true true true true true = true := rfl
example : article14Compliance true false true false false = false := rfl

/- 原文
第十六条　拆除房屋或者其他建筑物、构筑物时，除符合本条例第十三条规定外，施工单位应当配备防风抑尘设备，采取持续加压喷淋等措施。需爆破作业的，应当在爆破作业区外围洒水喷淋。
-/

/- 拆除施工的一般防尘义务。满足第十三条并配备防风抑尘设备、采取持续加压喷淋等措施。 -/
def article16GeneralCompliance (baseline equipment dustMeasures : Bool) : Bool :=
  baseline && equipment && dustMeasures

theorem article16_baseline_still_required (equipment measures : Bool) :
    article16GeneralCompliance false equipment measures = false := rfl

example : article16GeneralCompliance true true true = true := rfl
example : article16GeneralCompliance true true false = false := rfl

/- 原文
第二十八条　市、县（市、区）人民政府应当将扬尘污染应急措施纳入重污染天气应急预案，在大气受到严重污染，发生或者可能发生危害人体健康和安全的紧急情况时，应当及时启动应急预案，并采取相应的应急措施。
-/

/- 市县政府扬尘污染应急。应急措施应纳入预案，严重污染且发生或可能发生健康安全紧急情况时须及时启动并采取措施。 -/
def article28Compliance (included severe actual possible activated measures : Bool) : Bool :=
  included && (!(severe && (actual || possible)) || (activated && measures))

theorem article28_possible_emergency_triggers (included : Bool) :
    article28Compliance included true false true false true = false := by
  cases included <;> rfl

example : article28Compliance true true false true true true = true := rfl
example : article28Compliance false false false false true true = false := rfl

end LocalLaw.«江西省».«赣州市».«赣州市扬尘污染防治条例»
