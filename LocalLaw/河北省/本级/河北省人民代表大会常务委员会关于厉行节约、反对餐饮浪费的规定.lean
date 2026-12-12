import Std

/- 《河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定》
河北省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e24879d3f88
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定»

/- 原文
第三十条　违反本规定，单位和个人在公务接待、会议、培训、出差活动中造成餐饮浪费的，由有关部门依照国家关于厉行节约反对浪费的有关规定追究相关人员以及有关领导责任。
-/

/- 公务活动造成餐饮浪费的追责条件。单位或个人在列举的公务活动中违反规定并造成餐饮浪费时，触发对相关人员及领导的追责 -/
inductive OfficialActivity where
  | reception | meeting | training | travel | other

def officialActivityCovered : OfficialActivity → Bool
  | .other => false
  | _ => true

def officialAccountability (activity : OfficialActivity) (violates causesWaste : Bool) : Bool :=
  officialActivityCovered activity && violates && causesWaste

theorem officialAccountabilityRequiresWaste (activity : OfficialActivity) (violates : Bool) :
    officialAccountability activity violates false = false := by
  cases violates <;> cases activity <;> rfl

example : officialAccountability .training true true = true := rfl
example : officialAccountability .travel false true = false := rfl
example : officialAccountability .other true true = false := rfl

/- 原文
第三十一条　违反本规定，机关、学校、企业事业单位等食堂造成餐饮浪费的，由有关部门依照国家关于厉行节约反对浪费的有关规定追究相关人员以及有关领导责任。
-/

/- 食堂造成餐饮浪费的追责条件。单位食堂违反规定并造成餐饮浪费时触发对相关人员和有关领导的追责 -/
def canteenAccountability (isInstitutionalCanteen violates causesWaste : Bool) : Bool :=
  isInstitutionalCanteen && violates && causesWaste

theorem canteenAccountabilityRequiresViolation
    (isInstitutionalCanteen causesWaste : Bool) :
    canteenAccountability isInstitutionalCanteen false causesWaste = false := by
  cases isInstitutionalCanteen <;> cases causesWaste <;> rfl

example : canteenAccountability true true true = true := rfl
example : canteenAccountability true true false = false := rfl
example : canteenAccountability false true true = false := rfl

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于厉行节约、反对餐饮浪费的规定»
