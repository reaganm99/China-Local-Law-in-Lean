import Std

/- 《广西北部湾经济区条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2020-07-24，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174423586e403ac
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西北部湾经济区条例»

/- 原文
第二条　经国家批准设立的广西北部湾经济区（以下简称北部湾经济区），范围包括南宁、北海、钦州、防城港四市所辖行政区域，以及根据北部湾经济区发展需要纳入《广西北部湾经济区发展规划》的玉林、崇左等市所辖行政区域。
-/

/- 经济区行政区域范围。南宁、北海、钦州、防城港所辖行政区域直接属于经济区，其他市所辖行政区域以按发展需要纳入发展规划为条件。 -/
inductive City where
  | nanning | beihai | qinzhou | fangchenggang | other
  deriving DecidableEq

def includedArea (city : City) (includedForDevelopmentNeeds : Bool) : Bool :=
  match city with
  | .other => includedForDevelopmentNeeds
  | _ => true

theorem includedArea_iff (city : City) (planned : Bool) :
    includedArea city planned = true ↔ city ≠ .other ∨ planned = true := by
  cases city <;> cases planned <;> decide

example : includedArea .qinzhou false = true := rfl
example : includedArea .other false = false := rfl
example : includedArea .other true = true := rfl

/- 原文
第二十五条　北部湾经济区简化企业名称登记程序，除涉及前置审批事项的以外，企业名称不再实行预先核准，实行企业名称自主申报。
企业登记机关应当开放企业名称数据库，建立企业名称申请查询比对系统。申请人可以自行登录查询比对系统，确认其拟使用的名称不违反企业名称登记规则，即可自主申报，并对申报的名称承担相应的法律责任。对违反企业名称登记规则的企业名称，登记机关不予登记；对已登记的不适宜名称，登记机关有权纠正，以统一社会信用代码代替。
-/

/- 企业名称自主申报条件。涉及前置审批事项的排除在本条简化程序之外，拟使用的名称应符合企业名称登记规则。 -/
def selfDeclaration (priorApproval nameConforms : Bool) : Bool :=
  !priorApproval && nameConforms

theorem selfDeclaration_iff (priorApproval nameConforms : Bool) :
    selfDeclaration priorApproval nameConforms = true ↔
      priorApproval = false ∧ nameConforms = true := by
  cases priorApproval <;> cases nameConforms <;> decide

example : selfDeclaration false true = true := rfl
example : selfDeclaration true true = false := rfl
example : selfDeclaration false false = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西北部湾经济区条例»
