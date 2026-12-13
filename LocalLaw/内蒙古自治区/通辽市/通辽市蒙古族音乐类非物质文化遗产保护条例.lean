import Std

/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
通辽市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙古族音乐类非物质文化遗产保护条例»

/- 原文
第三条　蒙古族音乐类非物质文化遗产是中华优秀传统文化的重要组成部分。
蒙古族音乐类非物质文化遗产的保护，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，充分挖掘文化遗产所承载蕴含的中华优秀传统文化精华，积极传播更多承载中华文化、中国精神的价值符号和文化产品。
-/

/- 蒙古族音乐类非物质文化遗产保护。将第二款四项要求作为合取。 -/
def protectionPrinciples (partyLeadership communityFocus culturalStudy dissemination : Bool) : Bool :=
  partyLeadership && communityFocus && culturalStudy && dissemination

theorem protectionRequiresCommunityFocus (leadership study spread : Bool) :
    protectionPrinciples leadership false study spread = false := by
  simp [protectionPrinciples]

example : protectionPrinciples true true true true = true := by decide
example : protectionPrinciples true true false true = false := by decide

/- 原文
第九条　蒙古族音乐类非物质文化遗产项目保护单位、传承人可以免费使用文化馆、文化站和文化室等公立文化场所，开展传承、传播等活动。
-/

/- 蒙古族音乐类非物质文化遗产项目。把免费使用资格建模为主体、场所与用途三项条件。 -/
def eligibleForFreeUse (protectionUnit inheritor publicVenue coveredActivity : Bool) : Bool :=
  (protectionUnit || inheritor) && publicVenue && coveredActivity

theorem freeUseRequiresPublicVenue (unit inheritor activity : Bool) :
    eligibleForFreeUse unit inheritor false activity = false := by
  simp [eligibleForFreeUse]

example : eligibleForFreeUse false true true true = true := by decide
example : eligibleForFreeUse true false true false = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙古族音乐类非物质文化遗产保护条例»


/- 《通辽市蒙古族音乐类非物质文化遗产保护条例》
通辽市人民代表大会常务委员会 · 索引公布日 2024-06-06，施行日 2024-06-06
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙古族音乐类非物质文化遗产保护条例».Extra10

/- 原文
第十条　对尚未列入名录的蒙古族音乐类非物质文化遗产项目，鼓励和扶持有条件的公民、法人和其他组织开展抢救、记录、传承等保护工作。
-/

/- 未列入名录的蒙古族音乐类非物质文化遗产项目。具备条件的公民、法人或者其他组织，对未列入名录的此类项目开展抢救、记录、传承等保护工作，属于本条鼓励和扶持的范围。 -/
inductive HeritageActor where
  | citizen | legalPerson | otherOrganization | outsideClasses

inductive ProtectionWork where
  | salvage | recording | transmission | other (protective : Bool)

def recognizedHeritageActor : HeritageActor → Bool
  | .outsideClasses => false
  | _ => true

def protectionWorkCovered : ProtectionWork → Bool
  | .other protective => protective
  | _ => true

def eligibleForHeritageSupport (mongolianMusicHeritage listed qualified : Bool)
    (actor : HeritageActor) (work : ProtectionWork) : Bool :=
  mongolianMusicHeritage && !listed && qualified &&
    recognizedHeritageActor actor && protectionWorkCovered work

theorem qualifiedCitizenRecordingQualifies :
    eligibleForHeritageSupport true false true .citizen .recording = true := rfl

example : eligibleForHeritageSupport true false true .legalPerson .transmission = true := by decide
example : eligibleForHeritageSupport true true true .legalPerson .transmission = false := by decide
example : eligibleForHeritageSupport true false false .otherOrganization .salvage = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市蒙古族音乐类非物质文化遗产保护条例».Extra10
