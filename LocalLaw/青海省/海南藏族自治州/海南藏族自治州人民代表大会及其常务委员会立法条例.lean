import Std

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
海南藏族自治州人民代表大会 · 索引公布日 2024-06-26，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
-/

namespace LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州人民代表大会及其常务委员会立法条例»

/- 原文
第十二条　州人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不与宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对自治州制定地方性法规的事项另有规定的，从其规定。
-/

/- 地方性法规制定事项。依本地具体情况和实际需要，在不抵触上位规范时，按列举事项或法律另定事项判断 -/
def localLegislationAllowed (localNeed conflict listedMatter : Bool)
    (specialLegalRule : Option Bool) : Bool :=
  localNeed && !conflict && specialLegalRule.getD listedMatter

theorem localLegislationScope (need listed : Bool) (rule : Option Bool) :
    localLegislationAllowed need true listed rule = false := by
  cases need <;> rfl

example : localLegislationAllowed true false false (some true) = true := by decide
example : localLegislationAllowed true false true (some false) = false := by decide

/- 原文
第二十六条　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果的报告和自治条例、单行条例、地方性法规草案修改稿，对重要的不同意见，应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。
-/

/- 列入议程后的统一审议与印发。法制委员会依据审议意见统一审议并向主席团提交报告和修改稿，报告需说明重要不同意见，经主席团会议通过后印发 -/
def billCirculationReady
    (onAgenda reviewedUsingOpinions reportSubmitted revisedDraftSubmitted
      importantDissent explained presidiumApproved : Bool) : Bool :=
  onAgenda && reviewedUsingOpinions && reportSubmitted && revisedDraftSubmitted &&
    (!importantDissent || explained) && presidiumApproved

theorem importantDissentMustBeExplained (approved : Bool) :
    billCirculationReady true true true true true false approved = false := by
  rfl

example : billCirculationReady true true true true true true true = true := by decide
example : billCirculationReady true true true true false false false = false := by decide

end LocalLaw.«青海省».«海南藏族自治州».«海南藏族自治州人民代表大会及其常务委员会立法条例»
