import Std

/- 《山西省气象灾害防御条例》
山西省人民代表大会常务委员会 · 索引公布日 2009-07-30，施行日 2009-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
-/

namespace LocalLaw.«山西省».«本级».«山西省气象灾害防御条例»

/- 原文
第八条　在气象灾害防御工作中做出突出贡献的单位和个人，县级以上人民政府应当给予表彰或者奖励。
-/

/- 突出贡献的表彰与奖励。县级以上人民政府应对气象灾害防御工作中的突出贡献单位或个人给予表彰或者奖励。 -/
def art8RecognitionDutyMet (isUnitOrPerson outstandingCommended rewarded : Bool)
    (outstandingContribution : Bool) : Bool :=
  !(isUnitOrPerson && outstandingContribution) || outstandingCommended || rewarded

theorem art8_reward_satisfies_recognition_duty (commended : Bool) :
    art8RecognitionDutyMet true commended true true = true := by
  cases commended <;> decide

example : art8RecognitionDutyMet true true false true = true := by decide
example : art8RecognitionDutyMet true false false true = false := by decide

/- 原文
第十七条　建（构）筑物，生产、储存易燃易爆物品的场所，计算机网络，通信和广播电视设施，电力设施等应当按照国家规定安装防雷装置。防雷装置的设计审核和竣工验收由县级以上气象主管机构负责。
从事防雷装置检测、防雷工程专业设计和施工的单位应当取得国家或者省气象主管机构颁发的资质证书。
防雷装置所有者应当按照国家和省的有关规定，委托具有防雷装置检测资质的单位对防雷装置实施定期检测。
-/

/- 相关单位的资质证书来源。从事条列业务的单位应持有国家或省气象主管机构颁发的资质证书。 -/
def art17QualificationMet (listedActivity nationalCertificate provincialCertificate : Bool) : Bool :=
  !listedActivity || nationalCertificate || provincialCertificate

theorem art17_missing_authorized_certificate_fails (national provincial : Bool)
    (h : art17QualificationMet true national provincial = true) :
    national = true ∨ provincial = true := by
  cases national <;> cases provincial <;> simp_all [art17QualificationMet]

example : art17QualificationMet true false true = true := by decide
example : art17QualificationMet true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省气象灾害防御条例»
