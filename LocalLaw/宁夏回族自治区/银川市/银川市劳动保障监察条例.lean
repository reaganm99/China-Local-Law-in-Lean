import Std

/- 《银川市劳动保障监察条例》
银川市人民代表大会常务委员会 · 索引公布日 2011-12-12，施行日 2011-12-12
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«银川市劳动保障监察条例»

/- 原文
第一条　为了加强和规范劳动保障监察工作，保障劳动者的合法权益，维护社会劳动秩序。根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》、国务院《劳动保障监察条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强和规范劳动保障监察，保护劳动者合法权益，维护社会劳动秩序。 -/
def laborPurposesMet1 (strengthensOversight standardizesOversight workerRights laborOrder : Bool) : Bool :=
  strengthensOversight && standardizesOversight && workerRights && laborOrder

theorem laborPurposesMet1_applies : laborPurposesMet1 true true true true = true := by decide

example : laborPurposesMet1 true true true true = true := by decide
example : laborPurposesMet1 true true false true = false := by decide

/- 原文
第四条　劳动保障监察应以事实为根据，以法律为准绳；坚持专门机关检查与群众监督相结合、教育与处罚相结合的原则。
-/

/- 监察原则。监察以事实为根据和法律为准绳，并结合专门检查与群众监督、教育与处罚。 -/
def oversightPrinciplesMet4 (factBased lawBased combinesPublicOversight combinesEducationPenalties : Bool) : Bool :=
  factBased && lawBased && combinesPublicOversight && combinesEducationPenalties

theorem oversightPrinciplesMet4_applies : oversightPrinciplesMet4 true true true true = true := by decide

example : oversightPrinciplesMet4 true true true true = true := by decide
example : oversightPrinciplesMet4 true false true true = false := by decide

/- 原文
第十三条　劳动保障监察机构及其监察员在执行公务时，可以进入用人单位和劳动中介与服务机构调查了解遵守劳动保障法律、法规情况，查阅、复制或者录制有关资料，询问有关当事人，检查用人单位的劳动场所，制止、纠正违反劳动保障法律、法规的行为。
-/

/- 执行公务时询问和资料调查。监察机构和监察员执行公务时可以查阅有关资料或询问有关当事人。 -/
def investigativeStepAvailable13 (authorizedInspector onDuty relevantRecord relevantInterview : Bool) : Bool :=
  authorizedInspector && onDuty && (relevantRecord || relevantInterview)

theorem investigativeStepAvailable13_applies : investigativeStepAvailable13 true true false true = true := by decide

example : investigativeStepAvailable13 true true false true = true := by decide
example : investigativeStepAvailable13 true false false true = false := by decide

/- 原文
第十六条　被检查的单位对超越监察职权的事项或者违反程序规定的检查，有权拒绝。
-/

/- 拒绝检查权。对于超越监察职权或违反检查程序的检查，被检查单位有权拒绝。 -/
def refusalAvailable16 (exceedsAuthority violatesProcedure : Bool) : Bool :=
  exceedsAuthority || violatesProcedure

theorem refusalAvailable16_applies : refusalAvailable16 false true = true := by decide

example : refusalAvailable16 false true = true := by decide
example : refusalAvailable16 false false = false := by decide

/- 原文
第十八条　劳动保障监察采取巡视监察、专项监察、举报案件专项查处和年度检查等方式进行。
-/

/- 监察方式。条文明列巡视、专项、举报案件专项查处和年度检查。 -/
def listedInspectionMode18 (patrol targeted complaint annual : Bool) : Bool :=
  patrol || targeted || complaint || annual

theorem listedInspectionMode18_applies : listedInspectionMode18 false false false true = true := by decide

example : listedInspectionMode18 false false false true = true := by decide
example : listedInspectionMode18 false false false false = false := by decide

/- 原文
第三十五条　当事人对人力资源和社会保障主管部门作出的行政处罚或者行政处理决定不服的，可依法申请行政复议或者提起行政诉讼；逾期不申请行政复议，也不提起诉讼，又不履行行政处理、处罚决定的，人力资源和社会保障主管部门可以申请人民法院强制执行。
-/

/- 申请法院强制执行。当事人逾期不申请复议、不提起诉讼且不履行决定时，主管部门可以申请法院强制执行。 -/
def enforcementApplicationAvailable35 (deadlineExpired reconsideration litigation fulfilled : Bool) : Bool :=
  deadlineExpired && !reconsideration && !litigation && !fulfilled

theorem enforcementApplicationAvailable35_applies : enforcementApplicationAvailable35 true false false false = true := by decide

example : enforcementApplicationAvailable35 true false false false = true := by decide
example : enforcementApplicationAvailable35 true false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«银川市».«银川市劳动保障监察条例»
