import Std

/- 《周口市淮阳龙湖保护条例》
周口市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
-/

namespace LocalLaw.«河南省».«周口市».«周口市淮阳龙湖保护条例»

/- 原文
第十五条　淮阳龙湖保护区内的违法建（构）筑物应当依照《中华人民共和国土地管理法》《中华人民共和国城乡规划法》等法律、法规和本条例相关规定限期予以处理。
-/

/- 违法建（构）筑物的处理期限。保护区内的违法建（构）筑物应依法限期处理。处理期限由适用规定确定。 -/
def structureDispositionTimely (inProtectedArea unlawful : Bool)
    (completionDay deadline : Nat) : Prop :=
  inProtectedArea = true → unlawful = true → completionDay ≤ deadline

theorem lateStructureDispositionFails {completionDay deadline : Nat}
    (late : deadline < completionDay) :
    ¬ structureDispositionTimely true true completionDay deadline := by
  intro timely
  exact Nat.not_lt_of_ge (timely rfl rfl) late

example : structureDispositionTimely true true 7 7 := by
  intro _ _
  decide
example : ¬ structureDispositionTimely true true 8 7 :=
  lateStructureDispositionFails (by decide)
example : structureDispositionTimely false true 8 7 := by
  intro outside _
  cases outside

/- 原文
第三十三条　淮阳龙湖管理机构可以根据淮阳龙湖保护区环境容量和实际需要，合理确定游览接待容量、年可游天数和游览线路；可以限制或者调整部分区域游览线路，但是应当提前公示限制或者调整内容。
-/

/- 游览线路限制、调整的提前公示。对部分区域游览线路采取限制或调整措施，应提前公示对应内容。 -/
def routeNoticeSatisfied (restricts adjusts noticeGivenInAdvance : Bool) : Bool :=
  !(restricts || adjusts) || noticeGivenInAdvance

theorem routeAdjustmentRequiresNotice :
    routeNoticeSatisfied false true false = false := rfl

example : routeNoticeSatisfied true false true = true := rfl
example : routeNoticeSatisfied true false false = false := rfl
example : routeNoticeSatisfied false false false = true := rfl

/- 原文
第四十六条　违反本条例规定，相关行政主管部门已经给予罚款处罚的，淮阳龙湖管理机构不再给予罚款的行政处罚。
同一个违法行为违反多个法律规范应当给予罚款处罚的，按照罚款数额高的规定处罚。
-/

/- 罚款避免重复及数额选择。对已由相关主管部门处以罚款的同一违反条例行为，管理机构不得再罚款。同一违法行为同时触发两项罚款规定时，按数额较高的规定处罚。 -/
def managementFineBarred (ordinanceViolation priorDepartmentFine : Bool) : Bool :=
  ordinanceViolation && priorDepartmentFine

def higherFineAmount (first second : Nat) : Nat := max first second

theorem priorFineBarsManagementFine :
    managementFineBarred true true = true := rfl

example : managementFineBarred true true = true := rfl
example : managementFineBarred true false = false := rfl
example : higherFineAmount 50 80 = 80 := by decide
example : higherFineAmount 80 50 ≠ 50 := by decide

end LocalLaw.«河南省».«周口市».«周口市淮阳龙湖保护条例»


/- 《周口市淮阳龙湖保护条例》
周口市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
-/

namespace LocalLaw.«河南省».«周口市».«周口市淮阳龙湖保护条例».Extra10

/- 原文
第十条　《淮阳龙湖保护总体规划》《河南省淮阳龙湖国家湿地公园总体规划》是淮阳龙湖保护、管理和利用的依据。
-/

/- 淮阳龙湖保护、管理和利用的规划依据。两部列名总体规划作为保护、管理和利用三类活动的依据。 -/
inductive Plan where
  | lakeProtection | nationalWetlandPark | other
  deriving DecidableEq
inductive Activity where
  | protect | manage | use

def isBasis : Plan → Activity → Bool
  | .lakeProtection, _ => true
  | .nationalWetlandPark, _ => true
  | .other, _ => false

theorem namedPlansCoverAllUses (activity : Activity) :
    isBasis .lakeProtection activity = true ∧
    isBasis .nationalWetlandPark activity = true := ⟨rfl, rfl⟩

example : isBasis .nationalWetlandPark .manage = true := rfl
example : isBasis .other .use = false := rfl

end LocalLaw.«河南省».«周口市».«周口市淮阳龙湖保护条例».Extra10
