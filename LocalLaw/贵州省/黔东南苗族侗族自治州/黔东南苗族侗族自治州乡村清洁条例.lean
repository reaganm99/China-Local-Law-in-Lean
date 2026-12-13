import Std

/- 《黔东南苗族侗族自治州乡村清洁条例》
黔东南苗族侗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
-/

namespace LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州乡村清洁条例»

/- 原文
第十六条　乡村生产生活垃圾由住（用）户及时清扫、定点放置，村（居）民委员会负责收集，乡（镇）、街道办事处负责转运，县（市）人民政府负责处理。暂不具备转运条件的偏远乡村，可以因地制宜就近就地利用或者妥善处理。
-/

/- 偏远乡村生产生活垃圾的就近利用与处理。偏远乡村暂不具备转运条件时，可以因地制宜就近就地利用或者妥善处理。 -/
def localException (remote transferAvailable : Bool) : Prop :=
  remote = true ∧ transferAvailable = false

theorem localException_requires_no_transfer (remote transferAvailable : Bool)
    (h : localException remote transferAvailable) : transferAvailable = false :=
  h.2

example : localException true false := by
  unfold localException
  decide
example : ¬ localException true true := by
  unfold localException
  decide
example : ¬ localException false false := by
  unfold localException
  decide

/- 原文
第二十四条　根据产生者付费的原则，村（居）民委员会可以根据县级以上人民政府的有关规定，通过村规民约、卫生公约、“一事一议”确定适当收取保洁和垃圾、污水处理费。
保洁和垃圾、污水处理费应当专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督。
-/

/- 村（居）民委员会所收保洁及垃圾、污水处理费的使用和监督。所收费款须专用于乡村清洁，每年定期公布收支使用情况，并接受群众监督。 -/
def feeCompliance (dedicated annualDisclosure publicOversight : Bool) : Prop :=
  dedicated = true ∧ annualDisclosure = true ∧ publicOversight = true

theorem feeCompliance_requires_annual_disclosure (dedicated annualDisclosure publicOversight : Bool)
    (h : feeCompliance dedicated annualDisclosure publicOversight) : annualDisclosure = true :=
  h.2.1

example : feeCompliance true true true := by
  unfold feeCompliance
  decide
example : ¬ feeCompliance true false true := by
  unfold feeCompliance
  decide

end LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州乡村清洁条例»


/- 《黔东南苗族侗族自治州乡村清洁条例》
黔东南苗族侗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
-/

namespace LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州乡村清洁条例».Extra7

/- 原文
第七条　农贸市场、废旧物品收购站、旅游景区、餐馆、商店、酒店等场所的管理者、经营者，负责各自范围内的清洁卫生工作。
-/

/- 场所经营者管理者的属地清洁责任。对所列场所的管理者、经营者负责其各自范围清洁卫生 -/
def venueCleanlinessResponsibility (listedBusinessOrVenue manager operator withinOwnArea : Bool) : Bool :=
  listedBusinessOrVenue && (manager || operator) && withinOwnArea

theorem venueCleanlinessResponsibilityBoundary :
    venueCleanlinessResponsibility true true true true = true ∧ venueCleanlinessResponsibility true true true false = false := by decide

example : venueCleanlinessResponsibility true true true true = true := by decide
example : venueCleanlinessResponsibility true true true false = false := by decide

end LocalLaw.«贵州省».«黔东南苗族侗族自治州».«黔东南苗族侗族自治州乡村清洁条例».Extra7
