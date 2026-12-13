import Std

/- 《内蒙古自治区各级人民代表大会常务委员会执法检查的规定》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2009-07-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1919e112e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区各级人民代表大会常务委员会执法检查的规定»

/- 原文
第九条　执法检查应当按照精干、效能的原则，组织执法检查组。常务委员会执法检查组的组成，由常务委员会主任会议确定。
执法检查组组成人员,从本级人民代表大会常务委员会组成人员以及本级人民代表大会有关专门委员会组成人员中确定，并可以邀请本级人民代表大会代表参加。但接受检查的法律、法规实施主管机关的本级人民代表大会代表除外。
执法检查组工作人员，从本级人民代表大会有关专门委员会或者常务委员会工作机构的工作人员中确定。根据需要，可以邀请下级人民代表大会常务委员会、苏木乡镇人民代表大会主席团相关人员，有关专家和法律、法规实施主管机关的人员参与具体工作。
-/

/- 第二款本级人大代表受邀条件。可以邀请本级人大代表参加执法检查组，但接受检查的法律、法规实施主管机关的本级人大代表除外。 -/
def representativeInvitation (sameLevel belongsToInspectedAgency : Bool) : Bool :=
  sameLevel && !belongsToInspectedAgency

theorem representativeInvitationIff (sameLevel memberOfAgency : Bool) :
    representativeInvitation sameLevel memberOfAgency = true ↔
      sameLevel = true ∧ memberOfAgency = false := by
  cases sameLevel <;> cases memberOfAgency <;> decide

example : representativeInvitation true false = true := by decide
example : representativeInvitation true true = false ∧
    representativeInvitation false false = false := by decide

/- 原文
第二十三条　执法检查中发现设立在本行政区域内负有执法责任的其他组织和单位在执法工作中存在问题的，常务委员会应当指出其执法工作中存在的问题，必要时向其上一级主管部门通报情况，同时可以向上一级人民代表大会常务委员会报告。
-/

/- 指出问题及必要时通报。执法检查发现本行政区域内设立的其他负有执法责任的组织和单位存在执法问题时，常委会应指出问题，必要时向其上一级主管部门通报。 -/
def mustIdentifyProblem (inJurisdiction otherEnforcementBody problemFound : Bool) : Bool :=
  inJurisdiction && otherEnforcementBody && problemFound

def mustNotifySuperior (inJurisdiction otherEnforcementBody problemFound necessary : Bool) : Bool :=
  mustIdentifyProblem inJurisdiction otherEnforcementBody problemFound && necessary

theorem notifySuperiorIff (inJurisdiction otherEnforcementBody problemFound necessary : Bool) :
    mustNotifySuperior inJurisdiction otherEnforcementBody problemFound necessary = true ↔
      inJurisdiction = true ∧ otherEnforcementBody = true ∧ problemFound = true ∧ necessary = true := by
  cases inJurisdiction <;> cases otherEnforcementBody <;> cases problemFound <;> cases necessary <;> decide

example : mustIdentifyProblem true true true = true ∧
    mustNotifySuperior true true true true = true := by decide
example : mustIdentifyProblem true true true = true ∧
    mustNotifySuperior true true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区各级人民代表大会常务委员会执法检查的规定»
