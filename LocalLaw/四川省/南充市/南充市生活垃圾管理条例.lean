import Std

/- 《南充市生活垃圾管理条例》
南充市人民代表大会常务委员会 · 索引公布日 2024-12-13，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
-/

namespace LocalLaw.«四川省».«南充市».«南充市生活垃圾管理条例»

/- 原文
第四条　生活垃圾管理坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，建立法治与德治相结合的治理模式，逐步提高生活垃圾减量化、资源化和无害化水平。
-/

/- 生活垃圾治理原则与治理模式。政府推动与全民参与并行，实行城乡统筹、因地制宜和简便易行，并结合法治与德治 -/
def wasteGovernance (government participation integrated adapted simple law moral : Bool) : Bool :=
  government && participation && integrated && adapted && simple && law && moral
theorem participationDoesNotReplaceGovernance (g i a s m : Bool) :
    wasteGovernance g true i a s false m = false := by simp [wasteGovernance]
example : wasteGovernance true true true true true true true = true := rfl
example : wasteGovernance true true true true true true false = false := rfl

/- 原文
第七条　农村地区的生活垃圾实行户分类投放、村分类收集、乡（镇）分类转运、区域分类处理的方式，纳入城镇生活垃圾管理系统。
农村家庭产生的厨余垃圾，鼓励因地制宜采用生物处理等方式综合利用。
-/

/- 农村生活垃圾分类管理链条。依次落实户分类投放、村分类收集、乡镇分类转运和区域分类处理，并纳入城镇系统 -/
def ruralWasteChain (household village township region urbanSystem : Bool) : Bool :=
  household && village && township && region && urbanSystem
theorem classificationStillRequiresIntegration :
    ruralWasteChain true true true true false = false := rfl
example : ruralWasteChain true true true true true = true := rfl
example : ruralWasteChain true true false true true = false := rfl

/- 原文
第二十四条　生活垃圾应当按照下列规定进行分类处理，防止造成二次污染：
（一）可回收物由再生资源回收利用单位进行回收利用；
（二）有害垃圾按照国家和省有关规定进行无害化处理；属于危险废物的，按照危险废物有关的规定处置；
（三）厨余垃圾由具备相应资质的单位或者采用产沼、堆肥等方式进行资源化利用或者无害化处理；
（四）其他垃圾由具有相应资质条件的生活垃圾处理单位采取焚烧发电等方式进行无害化处理；
（五）大件生活垃圾应当进行分拣、拆解，不能资源化利用的，应当进行无害化处理。
鼓励生活垃圾处理单位采用高于国家标准或者行业标准的先进处理技术。
-/

/- 可回收物与大件生活垃圾处理。再生资源回收利用单位回收利用可回收物，大件垃圾应分拣拆解，不能资源化的应无害化处理 -/
def recyclingCompliant (recyclingUnit reused : Bool) : Bool := recyclingUnit && reused
def bulkyDisposalCompliant (sorted dismantled recoverable harmless : Bool) : Bool :=
  sorted && dismantled && (recoverable || harmless)
theorem unrecoverableBulkyWasteRequiresSafeDisposal (s d : Bool) :
    bulkyDisposalCompliant s d false false = false := by simp [bulkyDisposalCompliant]
example : bulkyDisposalCompliant true true false true = true := rfl
example : bulkyDisposalCompliant true false false true = false := rfl
example : recyclingCompliant true true = true := rfl
example : recyclingCompliant false true = false := rfl

/- 原文
第二十六条　城市管理主管部门可以通过招标等公平竞争方式确定符合资质要求的单位参与辖区内生活垃圾经营性清扫、收集、运输、处理。
从事生活垃圾经营性清扫、收集、运输和处理的单位，应当按照国家有关规定取得收集、运输和处理服务许可，遵行有关技术标准、行业规范、操作规程以及服务协议约定。
-/

/- 经营性垃圾服务的单位选择与服务规范。城管主管部门可经公平竞争选定具备资质的单位，经营单位应依法取得许可并遵循适用规范及服务协议 -/
def selectionPermitted (fairCompetition qualified : Bool) : Bool := fairCompetition && qualified
def wasteServiceCompliant (licensed standards industryRules procedures agreement : Bool) : Bool :=
  licensed && standards && industryRules && procedures && agreement
theorem selectionDoesNotReplaceServiceLicense (s i p a : Bool) :
    selectionPermitted true true = true ∧ wasteServiceCompliant false s i p a = false :=
  ⟨rfl, rfl⟩
example : wasteServiceCompliant true true true true true = true := rfl
example : wasteServiceCompliant true true true true false = false := rfl

end LocalLaw.«四川省».«南充市».«南充市生活垃圾管理条例»
