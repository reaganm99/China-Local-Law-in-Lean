import Std

/- 《通辽市政务服务便民热线条例》
通辽市人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市政务服务便民热线条例»

/- 原文
第八条　诉求人可以通过语音、文字、图片、视频等形式向热线提出诉求并有权了解诉求办理情况。
诉求人提出诉求不受非法干预、压制和打击报复，涉及的个人信息、个人隐私、商业秘密等依法受到保护。
诉求人对热线工作人员的服务态度、工作效率和工作作风等，有权如实进行评价、投诉和举报。
-/

/- 热线工作人员服务评价。诉求人有权就热线工作人员的服务态度、工作效率和工作作风如实进行评价、投诉和举报。 -/
inductive FeedbackTopic
  | serviceAttitude | efficiency | workingStyle | other
  deriving DecidableEq

def ListedFeedbackTopic : FeedbackTopic → Bool
  | .serviceAttitude | .efficiency | .workingStyle => true
  | .other => false

def ListedStaffFeedbackProtected
    (isRequester truthful : Bool) (topic : FeedbackTopic) : Prop :=
  isRequester = true ∧ truthful = true ∧ ListedFeedbackTopic topic = true

theorem truthfulFeedbackOnListedTopic {requester truthful : Bool} {topic : FeedbackTopic}
    (hr : requester = true) (ht : truthful = true)
    (listed : ListedFeedbackTopic topic = true) :
    ListedStaffFeedbackProtected requester truthful topic :=
  ⟨hr, ht, listed⟩

example : ListedStaffFeedbackProtected true true .efficiency := by
  unfold ListedStaffFeedbackProtected
  decide
example : ¬ ListedStaffFeedbackProtected true false .workingStyle := by
  unfold ListedStaffFeedbackProtected
  decide

/- 原文
第十一条　下列事项热线不予受理，热线工作机构应当向诉求人做好合理引导和解释：
（一）不属于本市行政管辖范围的；
（二）已经或者依法应当通过诉讼、仲裁、纪检监察、行政复议、政府信息公开等程序解决的；
（三）已经进入信访渠道的；
（四）涉及国家秘密、商业秘密、个人隐私的；
（五）违背公序良俗的；
（六）正在办理过程中或者已经办理完毕的诉求，同一诉求人无新情况、新理由重复提出相同诉求的；
（七）其他违反法律、法规和规章规定的事项。
-/

/- 同一诉求人重复诉求的不受理及引导解释。正在办理或已经办理完毕的相同诉求，同一诉求人无新情况和新理由重复提出时，热线不予受理，热线工作机构应当合理引导和解释。 -/
def RepeatRequestGuidanceRequired
    (pending resolved sameRequester sameRequest newCircumstances newReason : Bool) : Prop :=
  (pending = true ∨ resolved = true) ∧ sameRequester = true ∧
    sameRequest = true ∧ newCircumstances = false ∧ newReason = false

theorem repeatWithNewReasonOutsideThisGround
    {pending resolved sameRequester sameRequest newCircumstances : Bool} :
    ¬ RepeatRequestGuidanceRequired pending resolved sameRequester sameRequest
      newCircumstances true := by
  intro excluded
  exact Bool.noConfusion excluded.2.2.2.2

example : RepeatRequestGuidanceRequired false true true true false false := by
  unfold RepeatRequestGuidanceRequired
  decide
example : ¬ RepeatRequestGuidanceRequired true false true true false true := by
  unfold RepeatRequestGuidanceRequired
  decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市政务服务便民热线条例»


/- 《通辽市政务服务便民热线条例》
通辽市人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市政务服务便民热线条例».Extra10

/- 原文
第十条　热线受理本市行政管辖范围内的政务服务、经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的各类非紧急诉求。
-/

/- 热线受理范围。属于本市行政管辖且属于相关政务领域的非紧急诉求纳入受理范围。条文领域列举为开放式。 -/
inductive HotlineField where
  | governmentServices | economicRegulation | marketOversight | socialAdministration
  | publicServices | environmentalProtection | other (withinScope : Bool)

def hotlineFieldCovered : HotlineField → Bool
  | .other withinScope => withinScope
  | _ => true

def hotlineAccepts (localJurisdiction urgent : Bool) (field : HotlineField) : Bool :=
  localJurisdiction && !urgent && hotlineFieldCovered field

theorem localNonEmergencyEnvironmentalRequestQualifies :
    hotlineAccepts true false .environmentalProtection = true := rfl

example : hotlineAccepts true true .publicServices = false := by decide
example : hotlineAccepts false false .marketOversight = false := by decide
example : hotlineAccepts true false (.other true) = true := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市政务服务便民热线条例».Extra10
