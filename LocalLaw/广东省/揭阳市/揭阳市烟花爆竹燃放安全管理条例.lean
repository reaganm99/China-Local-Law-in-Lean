import Std

/- 《揭阳市烟花爆竹燃放安全管理条例》
揭阳市人民代表大会常务委员会 · 索引公布日 2021-03-25，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
-/

namespace LocalLaw.«广东省».«揭阳市».«揭阳市烟花爆竹燃放安全管理条例»

/- 原文
第十条　县级以上人民政府按照本条例第七条、第八条、第九条的规定，划定或者规定其他需要禁止燃放烟花爆竹的区域、场所和时间的，应当科学论证，广泛征求社会公众意见，依照法定程序确定，并向社会公布。
-/

/- 划定或者规定其他禁放范围的程序。县级以上政府增加禁放区域、场所或时段时，应科学论证、广泛征求社会公众意见、依法定程序确定并向社会公布。 -/
def additionalDesignationCompliant (evaluated publicOpinions legalProcedure published : Bool) : Bool :=
  evaluated && publicOpinions && legalProcedure && published

theorem designationRequiresPublication :
    additionalDesignationCompliant true true true false = false := by decide

example : additionalDesignationCompliant true true true true = true := by decide
example : additionalDesignationCompliant true false true true = false := by decide

/- 原文
第十九条　负有烟花爆竹燃放安全管理工作职责的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
（一）违法实施行政许可的；
（二）不受理、不及时核查处理举报的；
（三）不依法查处违法燃放烟花爆竹行为的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 履职责任及刑事责任。负有管理职责的部门及其工作人员有列举失职情形时，对直接责任人员依法处分；构成犯罪的依法追究刑事责任。 -/
def administrativeAccountability (officialDuty listedMisconduct criminalOffense : Bool) : Bool × Bool :=
  (officialDuty && listedMisconduct, officialDuty && listedMisconduct && criminalOffense)

theorem criminalMisconductTriggersBoth :
    administrativeAccountability true true true = (true, true) := by decide

example : administrativeAccountability true true false = (true, false) := by decide
example : administrativeAccountability true false false = (false, false) := by decide

end LocalLaw.«广东省».«揭阳市».«揭阳市烟花爆竹燃放安全管理条例»
