import Std

/- 《广西壮族自治区气象灾害防御条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区气象灾害防御条例»

/- 原文
第十一条　新建、改建、扩建机场、铁路、高速公路、大型桥隧、配置大型港口机械的港口以及人工运河、航道等大型交通设施和项目，应当完善防范暴雨（雪）、雷电、大风等气象灾害的设计和论证，将气象灾害监测、预警设施纳入建设项目统一建设。
-/

/- 大型交通设施新建、改建、扩建。同时要求防灾设计与论证，并将监测与预警设施纳入统一建设。 -/
def article11Compliant (largeTransport newOrAlteredOrExpanded design review monitoring warning : Bool) :
    Prop :=
  (largeTransport = true ∧ newOrAlteredOrExpanded = true) →
    design = true ∧ review = true ∧ monitoring = true ∧ warning = true

theorem coveredTransportRequiresAll {design review monitoring warning : Bool} :
    article11Compliant true true design review monitoring warning ↔
      design = true ∧ review = true ∧ monitoring = true ∧ warning = true := by
  simp [article11Compliant]

example : article11Compliant true true true true true true := by
  simp [article11Compliant]
example : ¬ article11Compliant true true true true true false := by
  simp [article11Compliant]

/- 原文
第二十一条　县级以上人民政府应当根据气象灾害防御的需要，加强气象监测设施建设与维护，完善气象灾害监测体系，加强跨部门、跨地区信息共享。
气象监测设施应当符合国家气象技术标准、规范和规程，按照规定进行计量检定，确保监测数据准确。
气象监测设施实行统一规划、建设和管理，具体办法由自治区气象主管机构会同有关部门提出，报自治区人民政府批准并公布实施。
-/

/- 气象监测设施技术与计量管理。监测设施既应符合国家气象技术标准、规范和规程，也应按照规定进行计量检定。 -/
def article21TechnicalCompliance (technicalStandards verifiedAsRequired : Bool) : Prop :=
  technicalStandards = true ∧ verifiedAsRequired = true

theorem missingVerificationFails (technicalStandards : Bool) :
    ¬ article21TechnicalCompliance technicalStandards false := by
  simp [article21TechnicalCompliance]

example : article21TechnicalCompliance true true := by
  simp [article21TechnicalCompliance]
example : ¬ article21TechnicalCompliance false true := by
  simp [article21TechnicalCompliance]

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区气象灾害防御条例»
