import Std

/- 《大连市社会信用条例》
大连市人民代表大会 · 索引公布日 2024-10-09，施行日 2024-10-09
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市社会信用条例»

/- 原文
第十二条　失信信息主要包括下列内容：
（一）违反信用承诺制度受到责任追究的信息；
（二）欠缴依法应当缴纳的税款、社会保险费、行政事业性收费、政府性基金等信息；
（三）以欺骗、贿赂等不正当手段取得行政许可、行政确认、行政给付、行政奖励的信息；
（四）适用一般程序作出的行政处罚信息，但违法行为轻微或者主动消除、减轻违法行为危害后果的除外；
（五）不履行行政决定而被依法行政强制执行的，或者不履行生效的司法裁判文书和仲裁文书的信息；
（六）经人民法院生效判决认定构成犯罪的信息；
（七）法律、法规或者国家有关规定确定的其他失信信息。
-/

/- 第四项。一般程序行政处罚列入该项失信信息，轻微违法或主动消除、减轻危害后果的除外 -/
def generalProcedurePenaltyEntry
    (generalProcedure minor voluntaryElimination voluntaryMitigation : Bool) : Prop :=
  generalProcedure = true ∧ minor = false ∧
    voluntaryElimination = false ∧ voluntaryMitigation = false

theorem voluntaryMitigationExcludesPenaltyEntry (generalProcedure minor voluntaryElimination : Bool) :
    ¬ generalProcedurePenaltyEntry generalProcedure minor voluntaryElimination true := by
  intro entry
  cases entry.2.2.2

example : generalProcedurePenaltyEntry true false false false := by
  unfold generalProcedurePenaltyEntry
  decide

example : ¬ generalProcedurePenaltyEntry true true false false := by
  unfold generalProcedurePenaltyEntry
  decide

example : ¬ generalProcedurePenaltyEntry true false true false := by
  unfold generalProcedurePenaltyEntry
  decide

/- 原文
第十四条　公共信用信息提供主体负责记录本单位履行职责和提供服务过程中生成的公共信用信息，并按照公共信用信息目录要求，及时、准确、完整地向市公共信用信息管理平台进行归集。
公共信用信息提供主体应当保证所提供的信息真实有效，发现提供的信息不准确时，应当及时更正并通报市公共信用信息工作机构。
-/

/- 第二款发现提供的信息不准确时。提供主体发现信息不准确后须及时更正并通报市公共信用信息工作机构 -/
def inaccurateCreditInformationResponse
    (inaccuracyDiscovered timelyCorrection cityCreditAgencyNotified : Bool) : Prop :=
  inaccuracyDiscovered = true → timelyCorrection = true ∧ cityCreditAgencyNotified = true

theorem correctionAloneDoesNotSatisfyArticle14 :
    ¬ inaccurateCreditInformationResponse true true false := by
  intro response
  cases (response rfl).2

example : inaccurateCreditInformationResponse true true true := by
  unfold inaccurateCreditInformationResponse
  decide

example : ¬ inaccurateCreditInformationResponse true false true := by
  unfold inaccurateCreditInformationResponse
  decide

end LocalLaw.«辽宁省».«大连市».«大连市社会信用条例»
