import Std

/- 《巴音郭楞蒙古自治州人民代表大会议事规则》
巴音郭楞蒙古自治州人民代表大会 · 索引公布日 2024-06-12，施行日 2024-06-12
https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州人民代表大会议事规则»

/- 原文
第三条　自治州人民代表大会行使职权，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，贯彻落实习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想，坚持党的领导、人民当家作主、依法治国有机统一。
自治州人民代表大会议事活动，坚持以人民为中心，坚持和发展全过程人民民主，实行民主集中制原则，充分发扬民主，集体行使职权。
-/

/- 第三条第二款。议事活动实行民主集中制，充分发扬民主，集体行使职权。 -/
def deliberationPrinciplesRule (democraticCentralism fullDemocracy collectiveExercise : Bool) : Bool :=
  democraticCentralism && fullDemocracy && collectiveExercise

theorem deliberationPrinciples : deliberationPrinciplesRule true true false = false := by
  decide

example : deliberationPrinciplesRule true true true = true := by decide
example : deliberationPrinciplesRule false true true = false := by decide

/- 原文
第二十二条　自治州人民代表大会会议运用现代信息技术，推进会议文件资料电子化，采用网络视频等方式为代表履职提供便利和服务。
-/

/- 第二十二条。会议运用现代信息技术推进资料电子化，以网络视频等方式服务代表履职。 -/
def meetingTechnologyRule (digitization video otherTechnologyService : Bool) : Bool :=
  digitization && (video || otherTechnologyService)

theorem meetingTechnology : meetingTechnologyRule true false true = true := by
  decide

example : meetingTechnologyRule true true false = true := by decide
example : meetingTechnologyRule true false false = false := by decide

/- 原文
第三十七条　自治州国民经济和社会发展计划、自治州预算经自治州人民代表大会批准后，在执行过程中必须作部分调整的，自治州人民政府应当将调整方案提请自治州人民代表大会常务委员会审查和批准。
-/

/- 第三十七条。经大会批准的计划或预算在执行中必须部分调整时，州人民政府应将调整方案提请常委会审查和批准。 -/
def adjustmentSubmissionRule (plan budget approved inExecution partialAdjustmentRequired : Bool) : Bool :=
  (plan || budget) && approved && inExecution && partialAdjustmentRequired

theorem adjustmentSubmission : adjustmentSubmissionRule true false true true true = true ∧ adjustmentSubmissionRule false true true true true = true := by
  decide

example : adjustmentSubmissionRule true false true true true = true := by decide
example : adjustmentSubmissionRule true false true true false = false := by decide

/- 原文
第四十七条　自治州人民代表大会常务委员会组成人员、专门委员会组成人员，辞去自治州人民代表大会代表职务的请求被接受的，其常务委员会组成人员、专门委员会组成人员的职务相应终止。
-/

/- 第四十七条。代表辞职请求获接受时，其担任的常委会或专门委员会组成人员职务相应终止。 -/
def committeeOfficeTerminationRule (resignationAccepted standingCommittee specialCommittee : Bool) : Bool :=
  resignationAccepted && (standingCommittee || specialCommittee)

theorem committeeOfficeTermination : committeeOfficeTerminationRule true true false = true ∧ committeeOfficeTerminationRule true false true = true := by
  decide

example : committeeOfficeTerminationRule true false true = true := by decide
example : committeeOfficeTerminationRule false true true = false := by decide

/- 原文
第六十条　自治州人民代表大会会议使用国家通用语言文字和蒙古、维吾尔语言文字。
-/

/- 第六十条。大会会议使用国家通用语言文字、蒙古语言文字和维吾尔语言文字。 -/
def meetingLanguagesRule (nationalCommon mongolian uyghur : Bool) : Bool :=
  nationalCommon && mongolian && uyghur

theorem meetingLanguages : meetingLanguagesRule true true false = false := by
  decide

example : meetingLanguagesRule true true true = true := by decide
example : meetingLanguagesRule true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州人民代表大会议事规则»
