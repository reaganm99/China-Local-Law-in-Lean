import Std

/- 《辽宁省防范和处置金融风险条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省防范和处置金融风险条例»

/- 原文
第二十六条　地方金融从业机构违反本条例规定，不履行风险防范业务规则和管理制度的，由省地方金融监管部门视情节轻重，对其实施约谈、限期整改，并依法采取相应的监管措施。
-/

/- 仅核对监管主体和约谈、限期整改环节，情节及其他监管措施另核。地方金融从业机构存在本项违规时，由省地方金融监管部门视情节轻重实施约谈、限期整改。 -/
def regulatorySteps (localOperator specifiedBreach provincialOffice assessed interviewed correctionDeadline : Bool) : Bool :=
  localOperator && specifiedBreach && provincialOffice && assessed && interviewed && correctionDeadline

theorem bothMeasures (a b c d : Bool) : regulatorySteps a b c d true false = false := by
  simp [regulatorySteps]
example : regulatorySteps true true true true true true = true := rfl
example : regulatorySteps true true false true true true = false := rfl
example : regulatorySteps true true true false true true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省防范和处置金融风险条例»
