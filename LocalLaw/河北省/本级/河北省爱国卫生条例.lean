import Std

/- 《河北省爱国卫生条例》
河北省人民代表大会常务委员会 · 索引公布日 2017-09-28，施行日 2017-09-28
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4ecca2232484
-/

namespace LocalLaw.«河北省».«本级».«河北省爱国卫生条例»

/- 原文
第十条　乡级人民政府、街道办事处和国家机关、社会团体、企业事业单位及其他组织，应当设立爱国卫生组织或者指定专（兼）职人员，负责本辖区、本单位的爱国卫生日常工作。
-/

/- 本辖区、本单位的爱国卫生日常工作安排。乡级政府、街道办及规定的机关和其他组织，应设立爱国卫生组织或者指定专兼职人员负责日常工作。 -/
def hasDailyWorkArrangement (organizationEstablished personnelDesignated : Bool) : Bool :=
  organizationEstablished || personnelDesignated

theorem organization_satisfies_staffing_requirement (personnelDesignated : Bool) :
    hasDailyWorkArrangement true personnelDesignated = true := rfl

example : hasDailyWorkArrangement false true = true := rfl
example : hasDailyWorkArrangement false false = false := rfl

/- 原文
第二十九条　对违反条例的行为，国家已有法律、法规规定的，由其规定的执法部门进行处罚；规定的执法部门未依法处理的，爱卫会应当督促其依法处理。
-/

/- 国家已有法律、法规规定时的督促处理。条例违法行为已有国家法律、法规规定的，由其规定的执法部门处罚。该部门未依法处理的，爱卫会应督促其依法处理。 -/
def mustUrgeLawfulHandling (violation nationalProvision departmentHandledLawfully : Bool) : Bool :=
  violation && nationalProvision && !departmentHandledLawfully

theorem supervision_when_designated_department_fails (departmentHandledLawfully : Bool) :
    mustUrgeLawfulHandling true true departmentHandledLawfully = !departmentHandledLawfully := rfl

example : mustUrgeLawfulHandling true true false = true := rfl
example : mustUrgeLawfulHandling true true true = false := rfl
example : mustUrgeLawfulHandling true false false = false := rfl

end LocalLaw.«河北省».«本级».«河北省爱国卫生条例»
