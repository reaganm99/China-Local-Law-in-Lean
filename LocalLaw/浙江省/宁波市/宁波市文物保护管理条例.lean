import Std

/- 《宁波市文物保护管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2009-04-10
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市文物保护管理条例»

/- 原文
第十三条　文物保护单位的修缮、保养、迁移等文物保护工程应当按照国家文物保护和工程建设的有关规定办理。\
建设单位应当自文物保护工程通过竣工验收之日起六个月内，向所在地文物行政部门提交有关文物保护工程的文件资料。
-/

/- 工程验收后的资料提交期限。通过竣工验收后六个月内向所在地文物行政部门提交资料，以距验收所经过的整月数及是否晚于对应月期限日表示期限 -/
def heritageFilingWithinDeadline (elapsedMonths : Nat) (afterCorrespondingDay : Bool) : Bool :=
  decide (elapsedMonths < 6) || (decide (elapsedMonths = 6) && !afterCorrespondingDay)

theorem six_month_deadline_includes_boundary :
    heritageFilingWithinDeadline 6 false = true ∧
    heritageFilingWithinDeadline 6 true = false := ⟨rfl, rfl⟩

example : heritageFilingWithinDeadline 5 true = true := rfl
example : heritageFilingWithinDeadline 7 false = false := rfl

/- 原文
第十四条　文物保护单位应当按下列情形确定保护管理责任人：
（一）文物保护单位为国有的，管理单位和使用人为责任人；无管理单位和使用人的，由所在地县（市）区人民政府确定责任人；
（二）文物保护单位为非国有的，所有人为责任人；所有人无法履行保护管理责任的，使用人为责任人。
-/

/- 保护管理责任人的选定。国有文物保护单位以存在的管理单位和使用人为责任人，两者均无时由所在地县级人民政府确定；非国有单位由所有人负责，所有人无法履责时由使用人负责 -/
inductive HeritageResponsibility where
  | managerAndUser | manager | user | localGovernmentDesignation | owner
  deriving DecidableEq

inductive HeritageOwnership where
  | stateOwned (hasManager hasUser : Bool)
  | nonStateOwned (ownerCanPerform : Bool)

def heritageResponsibility : HeritageOwnership → HeritageResponsibility
  | .stateOwned true true => .managerAndUser
  | .stateOwned true false => .manager
  | .stateOwned false true => .user
  | .stateOwned false false => .localGovernmentDesignation
  | .nonStateOwned true => .owner
  | .nonStateOwned false => .user

theorem responsibility_fallbacks_depend_on_ownership :
    heritageResponsibility (.stateOwned false false) = .localGovernmentDesignation ∧
    heritageResponsibility (.nonStateOwned false) = .user := ⟨rfl, rfl⟩

example : heritageResponsibility (.stateOwned true true) = .managerAndUser := rfl
example : heritageResponsibility (.nonStateOwned true) ≠ .user := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市文物保护管理条例»
