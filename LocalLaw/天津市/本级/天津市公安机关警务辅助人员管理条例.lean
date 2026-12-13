import Std

/- 《天津市公安机关警务辅助人员管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
-/

namespace LocalLaw.«天津市».«本级».«天津市公安机关警务辅助人员管理条例»

/- 原文
第一条　为了规范公安机关警务辅助人员管理，保障警务辅助人员合法权益，发挥警务辅助人员协助公安机关维护社会治安、打击违法犯罪、开展行政管理和服务人民群众等方面的作用，根据有关法律、行政法规，结合本市实际情况，制定本条例。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：规范辅警管理、保障辅警权益。 -/
def article1Rule : String → Bool
  | "规范辅警管理" => true
  | "保障辅警权益" => true
  | _ => false
theorem article1Boundary : article1Rule "其他未列事项" = false := by decide
example : article1Rule "保障辅警权益" = true := by decide
example : article1Rule "其他未列事项" ≠ true := by decide

/- 原文
第二条　本市公安机关警务辅助人员的招聘、管理、监督和保障适用本条例。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：招聘、管理、监督、保障。 -/
def article2Rule : String → Bool
  | "招聘" => true
  | "管理" => true
  | "监督" => true
  | "保障" => true
  | _ => false
theorem article2Boundary : article2Rule "其他未列事项" = false := by decide
example : article2Rule "保障" = true := by decide
example : article2Rule "其他未列事项" ≠ true := by decide

/- 原文
第三条　本条例所称的警务辅助人员，是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
警务辅助人员的职责按照国家有关规定执行。
-/

/- 纳入辅警定义。同时满足以下条件，按参数顺序：面向社会招聘、提供辅助支持、非人民警察。 -/
def article3Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article3Boundary : article3Rule false true true = false := by decide
example : article3Rule true true true = true := by decide
example : article3Rule false true true ≠ true := by decide

/- 原文
第九条　获得国家或者本市见义勇为、精神文明、志愿服务等表彰的人员以及退役军人报考警务辅助人员的，在同等条件下优先聘用。
-/

/- 优先聘用。同时满足以下条件，按参数顺序：条件同等、报考人员获规定表彰或为退役军人。 -/
def article9Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article9Boundary : article9Rule false true = false := by decide
example : article9Rule true true = true := by decide
example : article9Rule false true ≠ true := by decide

/- 原文
第十一条　警务辅助人员招聘按照报名、考试、体检、考察、公示等程序实施。
公安机关应当与拟聘用警务辅助人员签订劳动合同。
-/

/- 与拟聘辅警签订劳动合同。同时满足以下条件，按参数顺序：公安机关、已确定拟聘辅警。 -/
def article11Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article11Boundary : article11Rule false true = false := by decide
example : article11Rule true true = true := by decide
example : article11Rule false true ≠ true := by decide

/- 原文
第十二条　公安机关对警务辅助人员实行分类分级管理，遵循谁使用、谁管理、谁负责的原则。
警务辅助人员分为文职辅警和勤务辅警。
警务辅助人员分级管理按照国家有关规定执行。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：文职辅警、勤务辅警。 -/
def article12Rule : String → Bool
  | "文职辅警" => true
  | "勤务辅警" => true
  | _ => false
theorem article12Boundary : article12Rule "其他未列事项" = false := by decide
example : article12Rule "勤务辅警" = true := by decide
example : article12Rule "其他未列事项" ≠ true := by decide

/- 原文
第十五条　警务辅助人员履行职责期间，应当持工作证件，着制式服装，佩戴标识。
-/

/- 满足履职期间证件服装标识要求。同时满足以下条件，按参数顺序：持有工作证件、着制式服装、佩戴标识。 -/
def article15Rule (condition1 condition2 condition3 : Bool) : Bool := condition1 && condition2 && condition3
theorem article15Boundary : article15Rule false true true = false := by decide
example : article15Rule true true true = true := by decide
example : article15Rule false true true ≠ true := by decide

/- 原文
第十八条　警务辅助人员履行职责应当接受社会监督。
单位和个人可以向公安机关举报和投诉警务辅助人员履行职责中涉嫌违法违纪的行为，受理举报和投诉的机关应当及时查处，并按照有关规定将查处结果告知举报人、投诉人。
-/

/- 受理机关及时查处并依法告知结果。同时满足以下条件，按参数顺序：履职涉嫌违法违纪、机关受理举报投诉。 -/
def article18Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article18Boundary : article18Rule false true = false := by decide
example : article18Rule true true = true := by decide
example : article18Rule false true ≠ true := by decide

/- 原文
第十九条　警务辅助人员在协助开展警务活动过程中，遇有可能影响其公正执行警务辅助活动的情形应当回避。当事人或者其法定代理人有权提出回避申请。
警务辅助人员的回避，由使用警务辅助人员的公安机关决定。
-/

/- 应当回避。同时满足以下条件，按参数顺序：协助警务活动中、可能影响公正执行。 -/
def article19Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article19Boundary : article19Rule false true = false := by decide
example : article19Rule true true = true := by decide
example : article19Rule false true ≠ true := by decide

/- 原文
第二十条　警务辅助人员享有下列权利：
（一）获得履行职责应当具有的工作条件；
（二）获得工作报酬、享受福利和保险待遇；
（三）参加培训；
（四）对公安机关工作提出意见和建议；
（五）提出申诉和控告；
（六）依法解除劳动合同；
（七）法律、法规规定和劳动合同约定的其他权利。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：工作条件、报酬福利保险、参加培训、提意见建议、申诉控告、依法解除劳动合同。 -/
def article20Rule : String → Bool
  | "工作条件" => true
  | "报酬福利保险" => true
  | "参加培训" => true
  | "提意见建议" => true
  | "申诉控告" => true
  | "依法解除劳动合同" => true
  | _ => false
theorem article20Boundary : article20Rule "其他未列事项" = false := by decide
example : article20Rule "依法解除劳动合同" = true := by decide
example : article20Rule "其他未列事项" ≠ true := by decide

/- 原文
第二十二条　本市建立符合警务辅助人员特点的薪酬制度，按照分类分级管理要求，按照上一年度全市职工平均工资水平，合理确定警务辅助人员薪酬标准，并根据经济社会发展情况、财政状况等因素实施动态调整。
-/

/- 核对本条所取范围内明确列举的事项。本模型匹配下列列举项：经济社会发展情况、财政状况。 -/
def article22Rule : String → Bool
  | "经济社会发展情况" => true
  | "财政状况" => true
  | _ => false
theorem article22Boundary : article22Rule "其他未列事项" = false := by decide
example : article22Rule "财政状况" = true := by decide
example : article22Rule "其他未列事项" ≠ true := by decide

/- 原文
第二十四条　警务辅助人员因工受伤、致残、死亡的，依照有关规定享受工伤等社会保险待遇；符合烈士评定条件的，依法评定为烈士，其遗属依照烈士褒扬的有关规定享受相关待遇。
-/

/- 享受规定的工伤等社会保险待遇。同时满足以下条件，按参数顺序：因工、受伤致残或死亡。 -/
def article24Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article24Boundary : article24Rule false true = false := by decide
example : article24Rule true true = true := by decide
example : article24Rule false true ≠ true := by decide

/- 原文
第二十五条　警务辅助人员在本职岗位有突出贡献的，按照国家有关规定给予表彰。
公安机关面向优秀警务辅助人员招录人民警察的，按照国家有关规定执行。
-/

/- 依国家规定给予表彰。同时满足以下条件，按参数顺序：警务辅助人员、本职岗位贡献突出。 -/
def article25Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article25Boundary : article25Rule false true = false := by decide
example : article25Rule true true = true := by decide
example : article25Rule false true ≠ true := by decide

/- 原文
第二十七条　警务辅助人员履行职责的后果，由使用警务辅助人员的公安机关承担；对公民、法人和其他组织合法权益造成损害的，由使用警务辅助人员的公安机关依法承担赔偿责任。
-/

/- 使用机关依法承担赔偿责任。同时满足以下条件，按参数顺序：辅警履职、损害合法权益。 -/
def article27Rule (condition1 condition2 : Bool) : Bool := condition1 && condition2
theorem article27Boundary : article27Rule false true = false := by decide
example : article27Rule true true = true := by decide
example : article27Rule false true ≠ true := by decide

/- 原文
第二十九条　本条例自2019年11月1日起施行。
- 7 -
-/

/- 施行日。施行日为 20191101，定理核对其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article29Rule (date : Nat) : Bool := decide (20191101 ≤ date)
theorem article29Boundary : article29Rule 20191031 = false := by decide
example : article29Rule 20191101 = true := by decide
example : article29Rule 20191031 ≠ true := by decide

end LocalLaw.«天津市».«本级».«天津市公安机关警务辅助人员管理条例»


/- 《天津市公安机关警务辅助人员管理条例》
天津市人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81ec07182f34
-/

namespace LocalLaw.«天津市».«本级».«天津市公安机关警务辅助人员管理条例».Extra16

/- 原文
第十六条　根据工作需要，警务辅助人员可以配备必要的执勤及安全防护装备，但不得配备或者使用武器、警械。
-/

/- 警务辅助人员配备使用的禁止类别。辅助人员按工作需要配备防护用品，但不得配备或使用法定禁止装备 -/
def policeAssistantStatutoryProhibition (policeAuxiliary equips uses statutorilyProhibitedEquipment : Bool) : Bool :=
  policeAuxiliary && (equips || uses) && statutorilyProhibitedEquipment

theorem policeAssistantStatutoryProhibitionBoundary :
    policeAssistantStatutoryProhibition true true true true = true ∧ policeAssistantStatutoryProhibition true true true false = false := by decide

example : policeAssistantStatutoryProhibition true true true true = true := by decide
example : policeAssistantStatutoryProhibition true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市公安机关警务辅助人员管理条例».Extra16
