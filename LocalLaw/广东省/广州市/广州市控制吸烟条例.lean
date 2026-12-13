import Std

/- 《广州市控制吸烟条例》
广州市人民代表大会常务委员会 · 索引公布日 2020-08-20，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
-/

namespace LocalLaw.«广东省».«广州市».«广州市控制吸烟条例»

/- 原文
第七条　室内工作场所限制吸烟。
国家机关、企事业单位、社会团体和其他组织的办公室、会议室、礼堂、公共走廊、电梯以及本单位的餐厅、咖啡厅禁止吸烟，其他区域可以设置吸烟室或者划定吸烟区。
-/

/- 工作场所。用枚举区分单位禁烟场所和其他室内工作区域，给出设置吸烟室或划区的许可。 -/
inductive WorkplaceArea where
  | office | meetingRoom | auditorium | publicCorridor | lift | diningRoom | cafe | other
  deriving DecidableEq

def mayDesignateSmokingArea (area : WorkplaceArea) : Bool :=
  area == .other

theorem meetingRoomCannotBeDesignated : mayDesignateSmokingArea .meetingRoom = false := by decide

example : mayDesignateSmokingArea .other = true := by decide
example : mayDesignateSmokingArea .publicCorridor = false := by decide

/- 原文
第十一条　任何人不得在禁止吸烟场所或者区域内吸烟或者携带燃着的卷烟、雪茄烟、烟斗。
-/

/- 禁烟区域内行为。记录在禁烟场所或区域内吸烟或携带燃着的三类烟具的禁止情形。 -/
inductive SmokingConduct where
  | smoking | carryingLitCigarette | carryingLitCigar | carryingLitPipe | other

def conductProhibited (smokeFreeArea : Bool) (act : SmokingConduct) : Bool :=
  match act with
  | .smoking | .carryingLitCigarette | .carryingLitCigar | .carryingLitPipe => smokeFreeArea
  | .other => false

theorem litCigarProhibitedInSmokeFreeArea :
    conductProhibited true .carryingLitCigar = true := rfl

example : conductProhibited true .carryingLitPipe = true := rfl
example : conductProhibited false .carryingLitPipe = false := rfl

/- 原文
第十七条　在各类公务和大型公共活动中不吸烟、不备烟、不敬烟。
-/

/- 公务和大型公共活动。活动属于公务或大型公共活动时，不吸烟、不备烟、不敬烟。 -/
def eventTobaccoViolation (officialEvent largePublicEvent smoking preparing offering : Bool) : Bool :=
  (officialEvent || largePublicEvent) && (smoking || preparing || offering)

theorem preparingTobaccoViolatesAtLargePublicEvent :
    eventTobaccoViolation false true false true false = true := rfl

example : eventTobaccoViolation true false false false true = true := rfl
example : eventTobaccoViolation false true false false false = false := rfl

end LocalLaw.«广东省».«广州市».«广州市控制吸烟条例»
