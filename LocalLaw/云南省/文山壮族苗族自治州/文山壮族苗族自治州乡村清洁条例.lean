import Std

/- 《文山壮族苗族自治州乡村清洁条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州乡村清洁条例»

/- 原文
第九条　村（居）民委员会、村（居）民小组可以通过村规民约（居民公约）约定乡村清洁内容，制定乡村清洁管理制度，鼓励通过“一事一议”等方式，确定保洁方式、保洁人员聘用、清洁费用收支等事项。
村（居）民委员会、村（居）民小组收取的清洁费应专款专用，定期公布清洁费收支使用情况，接受群众监督。
-/

/- 村（居）民委员会和村（居）民小组已收取的清洁费。已收取的清洁费需专款专用，定期公布收支使用情况，并接受群众监督。 -/
def cleaningFeeCompliant (dedicatedUse periodicDisclosure publicOversight : Bool) : Bool :=
  dedicatedUse && periodicDisclosure && publicOversight

theorem dedicatedSpendingCannotReplaceDisclosure (publicOversight : Bool) :
    cleaningFeeCompliant true false publicOversight = false := by
  cases publicOversight <;> decide

example : cleaningFeeCompliant true true true = true := by decide
example : cleaningFeeCompliant true true false = false := by decide

/- 原文
第十三条　鼓励村（居）民委员会、村（居）民小组委托市场主体承接垃圾的清扫、收集、转运和处理工作。
从事收集、贮存、运输、利用、处理垃圾和废弃物的单位、个人应当采取符合技术规范的措施，防止发生扬散、流失、渗漏等造成二次污染。
-/

/- 垃圾和废弃物作业中的二次污染防止。从事收集、贮存、运输、利用或处理的单位、个人，应当采取符合技术规范的措施。本模型检查条文列举的扬散、流失及渗漏三项。 -/
inductive WasteOperation where
  | collect | store | transport | utilize | treat | other
  deriving DecidableEq

def wasteControlsCompliant (operation : WasteOperation)
    (technicalConformity preventsDispersion preventsLoss preventsLeakage : Bool) : Bool :=
  match operation with
  | .other => true
  | _ => technicalConformity && preventsDispersion && preventsLoss && preventsLeakage

theorem transportControlsRequireTechnicalConformity
    (dispersion loss leakage : Bool) :
    wasteControlsCompliant .transport false dispersion loss leakage = false := by
  cases dispersion <;> cases loss <;> cases leakage <;> decide

example : wasteControlsCompliant .store true true true true = true := by decide
example : wasteControlsCompliant .treat true true true false = false := by decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州乡村清洁条例»


/- 《文山壮族苗族自治州乡村清洁条例》
文山壮族苗族自治州人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8
-/

namespace LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州乡村清洁条例».Extra20

/- 原文
第二十条　乡村清洁主管单位和国家工作人员在乡村清洁工作中违反本条例规定，不履行或者不正确履行乡村清洁管理职责的依法给予处理，构成犯罪的依法追究刑事责任。
-/

/- 乡村清洁职责违反后的处理。主管单位及国家工作人员不履行或不正确履行乡村清洁管理职责时依法处理 -/
def ruralSanitationDutyBreach (competentRuralCleaningBody stateEmployee ruralCleaningDuty nonperformance improperPerformance : Bool) : Bool :=
  (competentRuralCleaningBody || stateEmployee) && ruralCleaningDuty && (nonperformance || improperPerformance)

theorem ruralSanitationDutyBreachBoundary :
    ruralSanitationDutyBreach true true true true true = true ∧ ruralSanitationDutyBreach true true false true true = false := by decide

example : ruralSanitationDutyBreach true true true true true = true := by decide
example : ruralSanitationDutyBreach true true false true true = false := by decide

end LocalLaw.«云南省».«文山壮族苗族自治州».«文山壮族苗族自治州乡村清洁条例».Extra20
