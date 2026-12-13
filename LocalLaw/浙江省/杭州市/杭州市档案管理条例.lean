import Std

/- 《杭州市档案管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2008-01-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市档案管理条例»

/- 原文
第十七条　市级国家机关获得省级以上，区、县（市）国家机关获得市级以上荣誉称号的证书、奖牌、奖杯、锦旗，市或区、县（市）国家机关在对外交往中外方赠送的重要纪念品，实物所属部门应当拍照归档，并将目录及时报送同级综合档案馆。经档案行政管理部门认定具有长期保存价值的实物，应当在五年内移交同级综合档案馆。
-/

/- 具有长期保存价值的实物移交。对本条范围内实物检查认定后的五年期限及同级综合档案馆接收 -/
def physicalTransferMet (recognizedLongTerm : Bool) (elapsedYears : Nat)
    (toSameLevelArchive : Bool) : Bool :=
  !recognizedLongTerm || (decide (elapsedYears ≤ 5) && toSameLevelArchive)

theorem transferRequiresSameLevelArchive (elapsedYears : Nat) :
    physicalTransferMet true elapsedYears false = false := by
  simp [physicalTransferMet]

example : physicalTransferMet true 5 true = true := rfl
example : physicalTransferMet true 6 true = false := rfl

/- 原文
第十八条　国家机关、事业单位发生变更的，其档案管理按照下列规定处理：
（一）国家机关、事业单位撤销、终止的，其全部档案向同级综合档案馆移交；
（二）国家机关、事业单位合并的，其全部档案可以向同级综合档案馆移交，或者经征得同级档案行政管理部门同意，由合并后的单位单列全宗保管；
（三）国家机关、事业单位分立的，其全部档案可以向同级综合档案馆移交，或者经征得同级档案行政管理部门同意，由分立后承担原单位主要职能的单位单列全宗保管。
-/

/- 国家机关或事业单位变更后全部档案的处置。分别刻画撤销终止、合并、分立三种情形及保管条件 -/
inductive InstitutionalChange where
  | closure
  | merger
  | split

inductive ArchiveDisposition where
  | transferToSameLevelArchive
  | retainSeparateFondsAtMergedUnit
  | retainSeparateFondsAtMainFunctionsUnit

def dispositionAllowed (change : InstitutionalChange) (route : ArchiveDisposition)
    (sameLevelConsent : Bool) : Bool :=
  match change, route with
  | _, .transferToSameLevelArchive => true
  | .merger, .retainSeparateFondsAtMergedUnit => sameLevelConsent
  | .split, .retainSeparateFondsAtMainFunctionsUnit => sameLevelConsent
  | _, _ => false

theorem splitRetentionRequiresConsent (sameLevelConsent : Bool) :
    dispositionAllowed .split .retainSeparateFondsAtMainFunctionsUnit sameLevelConsent =
      sameLevelConsent := rfl

example : dispositionAllowed .merger .retainSeparateFondsAtMergedUnit true = true := rfl
example : dispositionAllowed .split .retainSeparateFondsAtMainFunctionsUnit false = false := rfl
example : dispositionAllowed .closure .retainSeparateFondsAtMergedUnit true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市档案管理条例»


/- 《杭州市档案管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2008-01-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市档案管理条例».Extra3

/- 原文
第三条　本条例所称档案,是指过去和现在的国家机构、社会组织以及个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的对国家和社会具有保存、利用价值的各种文字、图表、声像、实物、电子文件等不同形式的历史记录。
-/

/- 全文。档案是所列主体活动直接形成且对国家和社会有保存和利用价值的历史记录。 -/
def archivalRecord3 (historicalRecord coveredCreator directFormation preservationValue useValue : Bool) : Bool := historicalRecord && coveredCreator && directFormation && preservationValue && useValue
theorem archivalRecord3Positive : archivalRecord3 true true true true true = true := rfl
example : archivalRecord3 true true true true true = true := rfl
example : archivalRecord3 true true false true true = false := rfl

/- 原文
第七条　市、区、县（市）人民政府可根据实际工作需要，在机关集中办公地点设立机关文档中心，接收各集中办公机关的档案，对档案进行保管、鉴定和利用，并向同级综合档案馆移交已到进馆期限的档案。
-/

/- 全文。市、区、县（市）政府可按需要在机关集中办公地点设文档中心，文档中心须向同级综合档案馆移交到期档案。 -/
inductive ArchiveGovernment7 where
  | city | district | countyOrCountyCity | other

def archiveCenterAllowed7 (government : ArchiveGovernment7) (need sharedOfficeSite : Bool) : Bool :=
  need && sharedOfficeSite && (match government with
    | .city | .district | .countyOrCountyCity => true
    | .other => false)

def archiveTransferRequired7 (centerRecord due sameLevelComprehensiveArchive : Bool) : Bool :=
  centerRecord && due && sameLevelComprehensiveArchive

theorem cityCenterAllowed7 : archiveCenterAllowed7 .city true true = true := rfl
example : archiveCenterAllowed7 .district true true = true := rfl
example : archiveCenterAllowed7 .city false true = false := rfl
example : archiveTransferRequired7 true true true = true := rfl
example : archiveTransferRequired7 true false true = false := rfl

end LocalLaw.«浙江省».«杭州市».«杭州市档案管理条例».Extra3
