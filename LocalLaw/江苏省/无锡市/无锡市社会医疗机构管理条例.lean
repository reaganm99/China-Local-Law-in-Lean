import Std

/- 《无锡市社会医疗机构管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2020-12-09，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市社会医疗机构管理条例»

/- 原文
第二十条　社会医疗机构发生重大医疗纠纷，应当按照规定向所在地卫生健康部门报告，并采取封存、保留现场实物和资料等措施，不得伪造、涂改、销毁、隐匿证据及采取其他方式逃避责任。
-/

/- 重大医疗纠纷的报告和证据保全。发生重大医疗纠纷后，应依规向所在地卫生健康部门报告并采取规定的保全措施。 -/
def majorDisputeProceduresMet (major reportedLocally preserved : Bool) : Bool :=
  !major || (reportedLocally && preserved)

theorem majorDisputeMissingReport (preserved : Bool) :
    majorDisputeProceduresMet true false preserved = false := rfl

example : majorDisputeProceduresMet true true true = true := rfl
example : majorDisputeProceduresMet true true false = false := rfl

/- 原文
第二十六条　医疗保障、人力资源社会保障部门应当按照规定，将符合条件的社会医疗机构纳入基本医疗保险、生育保险、工伤保险定点医疗机构范围，并签订服务协议。
-/

/- 定点纳入和协议签订。有关部门应将符合条件的社会医疗机构按规定纳入定点医疗机构范围并签订服务协议。 -/
def designationDutiesMet (eligible designated agreementSigned : Bool) : Bool :=
  !eligible || (designated && agreementSigned)

theorem designationRequiresServiceAgreement (designated : Bool) :
    designationDutiesMet true designated false = false := by
  cases designated <;> rfl

example : designationDutiesMet true true true = true := rfl
example : designationDutiesMet true false true = false := rfl

end LocalLaw.«江苏省».«无锡市».«无锡市社会医疗机构管理条例»
