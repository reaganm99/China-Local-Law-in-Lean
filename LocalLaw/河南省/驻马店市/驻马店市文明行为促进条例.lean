import Std

/- 《驻马店市文明行为促进条例》
驻马店市人民代表大会常务委员会 · 索引公布日 2022-06-21，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e
-/

namespace LocalLaw.«河南省».«驻马店市».«驻马店市文明行为促进条例»

/- 原文
第九条　在执行公务活动中，应当遵守下列行为规范：
（一）语言文明规范、着装整洁得体；
（二）平等对待服务对象；
（三）按照规定主动出示工作证件或者其他执行公务证件，亮明身份；
（四）不拒绝、不推诿、不拖延、不敷衍属于职责范围内的事项；
（五）法律、法规的其他规定。
-/

/- 第一至第四项。执行公务须文明规范、平等对待，按规定主动亮证，不拒绝、推诿、拖延或敷衍职责内事项 -/
def meetsPublicServiceRules (civil equal credentialRequired credentialShown dutiesHandled : Bool) : Bool :=
  civil && equal && (!credentialRequired || credentialShown) && dutiesHandled

theorem missingRequiredCredentialFails (civil equal handled : Bool) :
    meetsPublicServiceRules civil equal true false handled = false := by
  simp [meetsPublicServiceRules]

example : meetsPublicServiceRules true true true true true = true := by decide
example : meetsPublicServiceRules true true false false false = false := by decide

/- 原文
第二十一条　市、县（区）精神文明建设指导委员会办事机构应当根据本辖区实际情况制定不文明行为重点治理清单，并根据本辖区文明行为促进工作的开展情况，适时调整不文明行为重点治理清单内容。清单制定时应当征求公众意见，报本级精神文明建设指导委员会批准后，向社会公布。
市、县（区）精神文明建设指导委员会办事机构应当根据重点治理清单，制定工作方案，并组织实施。
-/

/- 第一款清单制定程序。制定重点治理清单时须征求公众意见，并在本级委员会批准后向社会公布 -/
def meetsListProcedure (consulted approvedBeforePublication published : Bool) : Bool :=
  consulted && approvedBeforePublication && published

theorem consultationRequiredForList (approved published : Bool) :
    meetsListProcedure false approved published = false := by
  simp [meetsListProcedure]

example : meetsListProcedure true true true = true := by decide
example : meetsListProcedure true false true = false := by decide

end LocalLaw.«河南省».«驻马店市».«驻马店市文明行为促进条例»
