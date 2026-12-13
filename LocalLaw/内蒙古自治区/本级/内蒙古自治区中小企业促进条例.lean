import Std

/- 《内蒙古自治区中小企业促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2019-09-26，施行日 2019-12-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区中小企业促进条例»

/- 原文
第五条　中小企业应当依法经营，遵守法律、法规，遵循诚信原则，规范内部管理，提高经营管理水平；不得损害劳动者合法权益，不得损害社会公共利益。
-/

/- 中小企业经营。分别检查守法、诚信、内部管理、管理水平提升以及两类不得损害的利益。 -/
def operationCompliant (lawful honest internalManagement improvement workerHarm publicHarm : Bool) : Bool :=
  lawful && honest && internalManagement && improvement && !workerHarm && !publicHarm

theorem workerRightsRequired (lawful honest managed improvement publicHarm : Bool) :
    operationCompliant lawful honest managed improvement true publicHarm = false := by
  simp [operationCompliant]

example : operationCompliant true true true true false false = true := by decide
example : operationCompliant true true true true false true = false := by decide

/- 原文
第五十四条　旗县级以上人民政府应当定期组织对中小企业促进工作情况的监督检查，对违反《中华人民共和国中小企业促进法》和本条例的行为及时予以纠正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
旗县级以上人民政府应当向同级人民代表大会常务委员会报告中小企业促进工作情况。
-/

/- 旗县级以上人民政府对中小企业促进工作的监督。定期组织监督检查并向同级人大常委会报告。发现违法行为时还需及时纠正，并依法处分直接负责的主管人员及其他直接责任人员。 -/
def oversightCompliant (regularInspection report violation corrected supervisorsDisciplined othersDisciplined : Bool) : Bool :=
  regularInspection && report && (!violation || (corrected && supervisorsDisciplined && othersDisciplined))

theorem violationRequiresCorrection (regular report supervisors others : Bool) :
    oversightCompliant regular report true false supervisors others = false := by
  simp [oversightCompliant]

example : oversightCompliant true true false false false false = true := by decide
example : oversightCompliant true true true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区中小企业促进条例»
