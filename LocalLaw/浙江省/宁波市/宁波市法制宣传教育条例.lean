import Std

/- 《宁波市法制宣传教育条例》
宁波市人民代表大会常务委员会 · 索引公布日 2010-04-12
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市法制宣传教育条例»

/- 原文
第二十一条　各部门各单位应当根据法制宣传教育工作的安排，在每年"12·4"全国法制宣传日期间开展法制宣传教育专题活动。
-/

/- 全国法制宣传日期间的专题活动。各部门各单位按照法制宣传教育工作安排，在年度全国法制宣传日期间开展专题活动。 -/
def countsAsPublicityDayActivity (coveredBody withinPublicityPeriod
    followsWorkArrangement isThemedActivity : Bool) : Bool :=
  withinPublicityPeriod && coveredBody && followsWorkArrangement && isThemedActivity

theorem activityOutsidePublicityPeriodDoesNotQualify
    (coveredBody followsWorkArrangement isThemedActivity : Bool) :
    countsAsPublicityDayActivity coveredBody false followsWorkArrangement isThemedActivity =
      false := rfl

example : countsAsPublicityDayActivity true true true true = true := by decide
example : countsAsPublicityDayActivity true true true false = false := by decide

/- 原文
第二十四条　法制宣传教育实行考核、考试制度。
法制宣传教育工作应当列入各地区各部门各单位年度工作目标管理考核内容。
司法行政部门对各单位法制宣传教育年度计划落实情况进行监督检查。
司法行政部门会同有关部门负责并组织实施本辖区的法制宣传教育考试工作。
公务员和社会团体、企事业单位及其他组织的管理人员应当参加法律知识考试，考试情况作为选拔任用、晋升、奖惩的条件之一。
-/

/- 法律知识考试的人员范围及结果用途。公务员和社会团体、企事业单位及其他组织的管理人员应参加法律知识考试，考试情况作为选拔任用、晋升、奖惩的条件之一。 -/
inductive PersonnelDecision where
  | selectionAndAppointment | promotion | rewardsAndSanctions | other

def mustTakeLegalKnowledgeExam (civilServant organizationManager : Bool) : Bool :=
  civilServant || organizationManager

def examResultIsOneFactor (decision : PersonnelDecision)
    (civilServant organizationManager : Bool) : Bool :=
  mustTakeLegalKnowledgeExam civilServant organizationManager && (match decision with
    | .other => false
    | _ => true)

theorem civilServantPromotionUsesExamResult :
    examResultIsOneFactor .promotion true false = true := rfl

example : examResultIsOneFactor .rewardsAndSanctions false true = true := by decide
example : examResultIsOneFactor .selectionAndAppointment false false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市法制宣传教育条例»
