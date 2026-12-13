import Std

/- 《长治市禁止燃放烟花爆竹规定》
长治市人民代表大会常务委员会 · 索引公布日 2019-01-31，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
-/

namespace LocalLaw.«山西省».«长治市».«长治市禁止燃放烟花爆竹规定»

/- 原文
第五条　各级人民政府负责本行政区域内禁止燃放烟花爆竹的工作。
公安机关负责烟花爆竹的公共安全管理，是禁止燃放烟花爆竹工作的主管部门，具体组织实施本规定。
应急管理、生态环境、市场监督管理、交通运输等部门按照法定职责，做好烟花爆竹安全管理相关工作。
城市管理、市容环境卫生、供销等单位和街道办事处、居民委员会、村民委员会以及物业服务企业，应当按照各自职责，配合相关部门做好禁止燃放烟花爆竹有关工作。
-/

/- 第一款。各级人民政府对本行政区域内的相关工作负有职责 -/
def localGovernmentDuty (peopleGovernment withinJurisdiction : Bool) : Prop :=
  peopleGovernment = true ∧ withinJurisdiction = true

theorem localGovernmentDuty_conditions (peopleGovernment withinJurisdiction : Bool)
    (duty : localGovernmentDuty peopleGovernment withinJurisdiction) :
    peopleGovernment = true ∧ withinJurisdiction = true :=
  ⟨duty.1, duty.2⟩

example : localGovernmentDuty true true := by unfold localGovernmentDuty; decide
example : ¬ localGovernmentDuty true false := by unfold localGovernmentDuty; decide

/- 原文
第八条　各级人民政府及其有关部门，街道办事处、居民委员会、村民委员会，社会团体，学校、医院等企业事业单位和其他组织，应当开展禁止燃放烟花爆竹的宣传教育活动。
未成年人的监护人应当对未成年人进行禁止燃放烟花爆竹的教育，制止未成年人在禁止燃放烟花爆竹的区域燃放烟花爆竹。
-/

/- 第二款教育义务。监护人对其监护的未成年人负有相关教育义务 -/
def guardianEducationDuty (isGuardian isMinor : Bool) : Prop :=
  isGuardian = true ∧ isMinor = true

theorem guardianEducation_required (isGuardian isMinor : Bool)
    (guardian : isGuardian = true) (minor : isMinor = true) :
    guardianEducationDuty isGuardian isMinor :=
  ⟨guardian, minor⟩

example : guardianEducationDuty true true := by unfold guardianEducationDuty; decide
example : ¬ guardianEducationDuty false true := by unfold guardianEducationDuty; decide

end LocalLaw.«山西省».«长治市».«长治市禁止燃放烟花爆竹规定»
