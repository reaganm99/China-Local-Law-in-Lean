import Std

/- 《内蒙古自治区老年人权益保障条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2018-10-13，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e98e8b9746ef
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区老年人权益保障条例»

/- 原文
第二十六条　司法行政、公安、房产、金融机构等提供公共服务、公共产品的部门和机构，应当对有特殊困难、行动不便的老年人提供特殊服务或者上门服务。
金融机构对老年人购买金融产品或者办理金融服务应当进行必要的风险提示。
-/

/- 公共服务和公共产品的特殊服务。提供公共服务、公共产品的部门和机构应当向有特殊困难或行动不便的老年人提供特殊服务或者上门服务。 -/
def specialServiceRequired (olderPerson specialDifficulty limitedMobility : Bool) : Bool :=
  olderPerson && (specialDifficulty || limitedMobility)

def meetsSpecialServiceDuty (required specialService homeVisit : Bool) : Bool :=
  !required || specialService || homeVisit

theorem specialServiceAlternatives (specialService homeVisit : Bool) :
    meetsSpecialServiceDuty true specialService homeVisit = true ↔
      specialService = true ∨ homeVisit = true := by
  cases specialService <;> cases homeVisit <;> decide

example : meetsSpecialServiceDuty (specialServiceRequired true false true) false true = true := rfl
example : meetsSpecialServiceDuty (specialServiceRequired true true false) false false = false := rfl
example : meetsSpecialServiceDuty (specialServiceRequired true false false) false false = true := rfl

/- 原文
第二十七条　旗县级以上人民政府有关部门、苏木乡镇人民政府、街道办事处应当经常开展针对老年人的预防诈骗知识宣传，有关部门应当及时制止、依法查处并严厉打击针对老年人的传销、非法集资、旅游诈骗、医疗保健诈骗、金融诈骗、信息诈骗和购物诈骗等非法活动。
-/

/- 针对老年人的非法活动处置。有关部门对本条列举的针对老年人的非法活动应当及时制止、依法查处并严厉打击。 -/
def meetsResponseDuty (timelyStop lawfulInvestigation forcefulEnforcement : Bool) : Bool :=
  timelyStop && lawfulInvestigation && forcefulEnforcement

theorem responseRequiresAllActions (timelyStop lawfulInvestigation forcefulEnforcement : Bool) :
    meetsResponseDuty timelyStop lawfulInvestigation forcefulEnforcement = true ↔
      timelyStop = true ∧ lawfulInvestigation = true ∧ forcefulEnforcement = true := by
  cases timelyStop <;> cases lawfulInvestigation <;> cases forcefulEnforcement <;> decide

example : meetsResponseDuty true true true = true := rfl
example : meetsResponseDuty false true true = false := rfl
example : meetsResponseDuty true false true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区老年人权益保障条例»
