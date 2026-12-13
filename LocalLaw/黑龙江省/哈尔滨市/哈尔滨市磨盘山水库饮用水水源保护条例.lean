import Std

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
哈尔滨市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612887bccd3f13
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市磨盘山水库饮用水水源保护条例»

/- 原文
第四十二条　违反本条例规定应当由其他有关行政管理部门处罚的，按照有关法律、法规、规章的规定执行。
-/

/- 跨部门处罚规则的适用。违反本条例规定且依法应当由其他有关行政管理部门处罚的，依有关法律、法规、规章执行。 -/
def applyOtherDepartmentPenaltyRules
    (ordinanceViolated otherDepartmentMustPenalize : Bool) : Bool :=
  ordinanceViolated && otherDepartmentMustPenalize

theorem noViolationDoesNotTriggerReferral (otherDepartmentMustPenalize : Bool) :
    applyOtherDepartmentPenaltyRules false otherDepartmentMustPenalize = false := rfl

example : applyOtherDepartmentPenaltyRules true true = true := rfl
example : applyOtherDepartmentPenaltyRules true false = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市磨盘山水库饮用水水源保护条例»
