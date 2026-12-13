import Std

/- 《临沧市人民代表大会及其常务委员会立法条例》
临沧市人民代表大会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181968021090196cd9be2fb1005
-/

namespace LocalLaw.«云南省».«临沧市».«临沧市人民代表大会及其常务委员会立法条例»

/- 原文
第二条　临沧市地方性法规的制定、修改和废止，适用本条例。
-/

/- 条例适用范围。本市地方性法规的制定、修改、废止适用本条例 -/
def legislativeCoverage : String → String
  | "制定" => "适用本条例"
  | "修改" => "适用本条例"
  | "废止" => "适用本条例"
  | _ => "不适用"

theorem legislativeCoverageFirstCase : legislativeCoverage "制定" = "适用本条例" := by decide

example : legislativeCoverage "废止" = "适用本条例" := by decide
example : legislativeCoverage "未列举情形" = "不适用" := by decide

/- 原文
第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
-/

/- 有关委员会职权。市人大专门委员会和常委会工作委员会依法审议、研究法规案 -/
def legislativeCommitteePower : String → String
  | "市人大专门委员会" => "审议、研究法规案"
  | "常委会工作委员会" => "审议、研究法规案"
  | _ => "不适用"

theorem legislativeCommitteePowerFirstCase : legislativeCommitteePower "市人大专门委员会" = "审议、研究法规案" := by decide

example : legislativeCommitteePower "常委会工作委员会" = "审议、研究法规案" := by decide
example : legislativeCommitteePower "未列举情形" = "不适用" := by decide

/- 原文
第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。
-/

/- 年度立法计划。未列入年度立法计划的法规项目一般不列入常委会会议议程 -/
def annualPlanDefault : String → String
  | "未列入年度计划" => "一般不列入常委会会议议程"
  | _ => "本款默认规则未触发"

theorem annualPlanDefaultFirstCase : annualPlanDefault "未列入年度计划" = "一般不列入常委会会议议程" := by decide

example : annualPlanDefault "未列入年度计划" = "一般不列入常委会会议议程" := by decide
example : annualPlanDefault "未列举情形" = "本款默认规则未触发" := by decide

/- 原文
第三十一条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。
-/

/- 分组审议意见记录与简报。会议工作人员记录，常委会工作机构整理形成简报并分送指定单位 -/
def deliberationBulletin : String → String
  | "记录" => "会议工作人员"
  | "整理形成简报" => "常委会工作机构"
  | "发送" => "常委会会议"
  | "分送" => "法制委员会、法制工作委员会和其他有关委员会"
  | _ => "不适用"

theorem deliberationBulletinFirstCase : deliberationBulletin "记录" = "会议工作人员" := by decide

example : deliberationBulletin "分送" = "法制委员会、法制工作委员会和其他有关委员会" := by decide
example : deliberationBulletin "未列举情形" = "不适用" := by decide

/- 原文
第四十一条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 第三次及后续审议。第三次或多次审议包括法制委员会报告修改情况和分组审议修改稿 -/
def thirdReviewProcedure (thirdOrLater committeeReport groupReview : Bool) : Bool :=
  thirdOrLater && committeeReport && groupReview

theorem thirdReviewProcedureSatisfied : thirdReviewProcedure true true true = true := by decide

example : thirdReviewProcedure true true true = true := by decide
example : thirdReviewProcedure true false true = false := by decide

/- 原文
第四十四条　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 重新报请批准。按照省常委会修改意见审议修改并报告，经主任会议决定、市人大或常委会审议通过后重新报请批准 -/
def resubmitReturnedLegislation (returned revisedAndReported chairDecision cityAdoption : Bool) : Bool :=
  returned && revisedAndReported && chairDecision && cityAdoption

theorem resubmitReturnedLegislationSatisfied : resubmitReturnedLegislation true true true true = true := by decide

example : resubmitReturnedLegislation true true true true = true := by decide
example : resubmitReturnedLegislation true true true false = false := by decide

/- 原文
第四十七条　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。常务委员会对地方性法规的解释同法规具有同等效力。
-/

/- 法规解释。常委会拥有解释权，常委会解释与法规同等效力 -/
def localLegislationInterpretation : String → String
  | "解释权机关" => "市人大常委会"
  | "常委会解释效力" => "与法规同等效力"
  | _ => "不适用"

theorem localLegislationInterpretationFirstCase : localLegislationInterpretation "解释权机关" = "市人大常委会" := by decide

example : localLegislationInterpretation "常委会解释效力" = "与法规同等效力" := by decide
example : localLegislationInterpretation "未列举情形" = "不适用" := by decide

/- 原文
第五十八条　本条例自公布之日起施行。
-/

/- 施行日期。原文规定自公布之日起施行，以档案公布日为起点 -/
def reachedCommencement (dateCode : Nat) : Bool :=
  decide (20250328 ≤ dateCode)

theorem commencementBoundary :
    reachedCommencement 20250328 = true ∧ reachedCommencement 20250327 = false := by decide

example : reachedCommencement 20250328 = true := by decide
example : reachedCommencement 20250327 = false := by decide

end LocalLaw.«云南省».«临沧市».«临沧市人民代表大会及其常务委员会立法条例»
