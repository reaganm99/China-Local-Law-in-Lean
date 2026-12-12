import Std

/- 《嘉兴市秸秆露天禁烧和综合利用条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2016-04-11
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市秸秆露天禁烧和综合利用条例»

/- 原文
第十条　村民委员会应当根据本地的实际情况做好以下工作：
（一）制定秸秆露天禁烧公约，并组织实施；
（二）在本村范围内发现有秸秆露天焚烧的，应当予以劝阻，并及时报告；
（三）引导农业经营主体综合利用秸秆。
-/

/- 村委会对本村露天焚烧秸秆的处置。发现本村范围内露天焚烧秸秆时，应劝阻并及时报告 -/
def fulfillsBurningResponse (discoveredLocalBurning discouraged promptlyReported : Bool) : Bool :=
  !discoveredLocalBurning || (discouraged && promptlyReported)

theorem discouragementAloneInsufficient :
    fulfillsBurningResponse true true false = false := by decide

example : fulfillsBurningResponse true true true = true := by decide
example : fulfillsBurningResponse true false true = false := by decide
example : fulfillsBurningResponse false false false = true := by decide

/- 原文
第十五条　市、县（市、区）人民政府应当将下列秸秆综合利用的技术、设备、项目纳入政策优惠和资金补贴的扶持范围：
（一）购置秸秆综合利用机械的；
（二）设立秸秆收贮点的；
（三）研发和推广应用秸秆综合利用技术的；
（四）实施秸秆肥料化、能源化、原料化、饲料化、基料化利用项目的。
前款规定政府扶持的具体目录由市人民政府制定。
-/

/- 应纳入政策优惠和资金补贴的扶持范围。购置综合利用机械、设立收贮点、研发推广应用技术或实施列明的综合利用项目，任一分支成立即属于应纳入扶持范围的类型 -/
def listedSupportCategory (machinery collectionSite technicalWork listedUseProject : Bool) : Bool :=
  machinery || collectionSite || technicalWork || listedUseProject

theorem collectionSiteIndependentlyQualifies (machinery technicalWork listedUseProject : Bool) :
    listedSupportCategory machinery true technicalWork listedUseProject = true := by
  cases machinery <;> rfl

example : listedSupportCategory false true false false = true := by decide
example : listedSupportCategory false false false false = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市秸秆露天禁烧和综合利用条例»
