import Std

/- 《杭州市机动车驾驶员培训管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-13
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市机动车驾驶员培训管理条例»

/- 原文
第二条　本市行政区域内从事机动车（拖拉机除外）驾驶员培训业务的机构（以下简称培训机构）和机动车驾驶培训教练员（以下简称教练员）、接受机动车驾驶员培训的人员（以下简称学员）及其相关活动，应当遵守本条例。
本条例所称机动车驾驶员培训业务，是指以培训学员的机动车驾驶能力、相关的理论知识或者以培训道路运输驾驶人员的从业能力为教学任务，为社会公众有偿提供驾驶培训服务的活动，包括对初学机动车驾驶人员、增加准驾车型的驾驶人员和道路运输驾驶人员所进行的驾驶培训、继续教育以及机动车驾驶员培训教练场经营等业务。
-/

/- 第一款的适用范围。本市行政区域内的相关培训机构、教练员、学员及其相关活动纳入适用范围，排除拖拉机驾驶员培训 -/
def inTrainingScope (inCity coveredPersonOrActivity tractorTraining : Bool) : Bool :=
  inCity && coveredPersonOrActivity && !tractorTraining

theorem tractorTrainingExcluded (inCity coveredPersonOrActivity : Bool) :
    inTrainingScope inCity coveredPersonOrActivity true = false := by
  cases inCity <;> cases coveredPersonOrActivity <;> decide

example : inTrainingScope true true false = true := by decide
example : inTrainingScope true true true = false := by decide

/- 原文
第十七条　教练员应当遵守下列执教规范：
（一）遵守法律、法规和职业道德；
（二）按照统一的教学大纲规范施教，按照规定使用培训计时装置，并如实填写教学日志和培训记录；
（三）不得为不属于受聘培训机构招收的人员提供机动车驾驶员培训教练；
（四）进行培训时，教练员应当随车教练，不得让学员单独驾驶，在教练场地利用智能辅助教学系统开展基础和场地驾驶培训除外；
（五）不得在未经备案的教练场地开展基础和场地驾驶培训；
（六）不得酒后教学；
（七）不得索取、收受或者变相索取、收受学员财物，或者向学员谋取其他利益；不得私自收取培训费用；
（八）法律、法规规定的其他执教规范。
-/

/- 第二项。规范施教、按规定使用计时装置、如实填写教学日志和培训记录均属本项要求 -/
def teachingRequirementsMet (followsSyllabus usesTimerAsRequired accurateLog accurateRecord : Bool) :
    Bool :=
  followsSyllabus && usesTimerAsRequired && accurateLog && accurateRecord

theorem instructionRequiresAccurateTrainingRecords :
    teachingRequirementsMet true true true false = false := by decide

example : teachingRequirementsMet true true true true = true := by decide
example : teachingRequirementsMet true false true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市机动车驾驶员培训管理条例»
