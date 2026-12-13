import Std

/- 《上海市预防未成年人犯罪条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-02-18，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
-/

namespace LocalLaw.«上海市».«上海市预防未成年人犯罪条例»

/- 原文
第十七条　乡镇人民政府、街道办事处应当统筹辖区内的社区服务中心、党群服务中心、青少年活动中心、法治教育实践基地、商贸市场、企业事业单位等资源，设置至少一处预防未成年人犯罪服务站点，为专业服务机构等开展预防未成年人犯罪工作提供条件。
-/

/- 乡镇人民政府和街道办事处设置服务站点的数量要求。每个适用辖区至少设置一处预防未成年人犯罪服务站点，以下只建模站点数量。 -/
def stationMinimum (stationCount : Nat) : Prop :=
  1 ≤ stationCount

theorem stationMinimum_iff_nonzero (stationCount : Nat) :
    stationMinimum stationCount ↔ stationCount ≠ 0 := by
  cases stationCount with
  | zero => unfold stationMinimum; decide
  | succ n =>
    unfold stationMinimum
    simp

example : stationMinimum 1 := by unfold stationMinimum; decide
example : ¬ stationMinimum 0 := by unfold stationMinimum; decide

end LocalLaw.«上海市».«上海市预防未成年人犯罪条例»


/- 《上海市预防未成年人犯罪条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-02-18，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
-/

namespace LocalLaw.«上海市».«本级».«上海市预防未成年人犯罪条例».Extra34

/- 原文
第三十四条　本市探索青少年事务社会工作者驻校或者联系学校工作机制，依托青少年事务社会工作站点及青少年事务社会工作者协助中小学校开展道德法治教育、生命教育、心理健康教育、毒品预防教育、行为矫治等活动。
-/

/- 行政协作。探索青少年社工驻校或联系机制，协助学校开展各类教育。 -/
def youthWorkerSchoolRole34 (youthSocialWorker stationedAtSchool schoolContact assistsSchoolWithEducation : Bool) : Bool := youthSocialWorker && (stationedAtSchool || schoolContact) && assistsSchoolWithEducation
theorem youthWorkerSchoolRole34Positive : youthWorkerSchoolRole34 true false true true = true := rfl
example : youthWorkerSchoolRole34 true false true true = true := rfl
example : youthWorkerSchoolRole34 true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市预防未成年人犯罪条例».Extra34
