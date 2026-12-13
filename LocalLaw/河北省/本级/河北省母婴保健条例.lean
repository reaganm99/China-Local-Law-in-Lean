import Std

/- 《河北省母婴保健条例》
河北省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
-/

namespace LocalLaw.«河北省».«本级».«河北省母婴保健条例»

/- 原文
第二十六条　县级以上人民政府设立母婴保健医学技术鉴定委员会（以下简称鉴定委员会），其成员由卫生行政部门提名，同级人民政府聘任。
鉴定委员会成员必须具有主治医师以上专业技术职称。设区的市和省级鉴定委员会成员应当具有副主任医师以上专业技术职称。
-/

/- 母婴保健医学技术鉴定委员会成员职称。县级要求主治医师以上，设区的市级和省级要求副主任医师以上。 -/
inductive CommitteeLevel where
  | county | cityWithDistricts | province

def rankSufficient (level : CommitteeLevel) (atLeastAttending atLeastAssociateChief : Bool) : Bool :=
  match level with
  | .county => atLeastAttending || atLeastAssociateChief
  | .cityWithDistricts | .province => atLeastAssociateChief

theorem cityRankMeetsCountyRank (attending senior : Bool)
    (qualified : rankSufficient .cityWithDistricts attending senior = true) :
    rankSufficient .county attending senior = true := by
  cases attending <;> cases senior <;> simp_all [rankSufficient]

example : rankSufficient .county true false = true := by decide
example : rankSufficient .province true false = false := by decide

/- 原文
第三十二条　县级以上人民政府卫生行政部门设专、兼职母婴保健监督员。
母婴保健监督员由卫生行政部门提名，同级人民政府颁发证书，并实行任期制。
母婴保健监督员负责母婴保健工作的监督和检查，并可以对违反《母婴保健法》和本条例的行为提出处罚意见。
-/

/- 母婴保健监督员任职程序。监督员由卫生行政部门提名，由同级人民政府颁发证书，实行任期制。 -/
def supervisorProcedure (healthDepartmentNomination peerGovernmentCertificate fixedTerm : Bool) : Bool :=
  healthDepartmentNomination && peerGovernmentCertificate && fixedTerm

theorem supervisionRequiresPeerGovernmentCertificate (nomination fixedTerm : Bool) :
    supervisorProcedure nomination false fixedTerm = false := by
  cases nomination <;> rfl

example : supervisorProcedure true true true = true := by decide
example : supervisorProcedure true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省母婴保健条例»
