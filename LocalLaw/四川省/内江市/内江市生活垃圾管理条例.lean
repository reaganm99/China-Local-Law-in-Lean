import Std

/- 《内江市生活垃圾管理条例》
内江市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67
-/

namespace LocalLaw.«四川省».«内江市».«内江市生活垃圾管理条例»

/- 原文
第三条　生活垃圾管理工作遵循政府推动、全民参与、因地制宜、科学管理的原则，逐步提高生活垃圾减量化、资源化、无害化水平。
-/

/- 工作原则。以政府推动、全民参与、因地制宜和科学管理为原则 -/
def wastePrinciples (government participation localConditions science : Bool) : Bool := government && participation && localConditions && science

theorem wastePrinciplesRule (government participation localConditions science : Bool) (h : wastePrinciples government participation localConditions science = true) : government = true := by
  simp [wastePrinciples, Bool.and_eq_true] at h
  exact h.1.1.1

example : wastePrinciples true true true true = true := by decide
example : wastePrinciples false true true true = false := by decide

/- 原文
第六条　农村地区的生活垃圾实行户投放、村收集、镇转运、县处理的方式，纳入城镇生活垃圾管理系统。
农村家庭产生的厨余垃圾，因地制宜采用生物处理等方式就地或者集中处理。
-/

/- 农村生活垃圾一般管理链条。户投放、村收集、镇转运、县处理并纳入城镇管理系统 -/
def ruralWasteChain (household village town county integrated : Bool) : Bool := household && village && town && county && integrated

theorem ruralWasteChainRule (household village town county integrated : Bool) (h : ruralWasteChain household village town county integrated = true) : household = true := by
  simp [ruralWasteChain, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : ruralWasteChain true true true true true = true := by decide
example : ruralWasteChain false true true true true = false := by decide

/- 原文
第二十二条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
（一）法人和非法人组织委托物业服务人负责办公和生产经营场所环境卫生管理的，受委托的物业服务人为管理责任人；自行负责办公和生产经营场所环境卫生管理的，自行管理的单位为管理责任人；
（二）住宅小区委托物业服务人负责环境卫生管理的，受委托的物业服务人为管理责任人；业主自行管理环境卫生的，业主委员会为管理责任人，未成立业主委员会的，村（居）民委员会为管理责任人；
（三）风景名胜区、旅游景点、客运站、火车站、码头、影剧院、博物馆、体育场馆、公园、广场等公共场所，管理单位为管理责任人；
（四）宾馆、饭店、商场、超市、农贸市场、农产品批发市场、商用写字楼、食品加工场所及商铺等生产经营场所，经营管理单位为管理责任人；
（五）公路、城市道路、地下通道、公共水域等公共区域的管理单位为管理责任人；
（六）在建工程的施工单位、待建地块的管理单位为管理责任人。
按照前款规定不能确定管理责任人的，由所在地县（市、区）城市管理行政主管部门会同镇人民政府、街道办事处确定。
-/

/- 住宅小区管理责任人。委托物业时由物业负责，自行管理时依是否成立业委会确定 -/
def residentialManager (entrusted committee : Bool) : Nat := if entrusted then 1 else if committee then 2 else 3

theorem residentialManagerRule : residentialManager false false = 3 := rfl

example : residentialManager true false = 1 := by decide
example : residentialManager false true ≠ 3 := by decide

/- 原文
第二十八条　生活垃圾应当按照下列规定分类处理：
（一）可回收物由再生资源回收经营者进行资源化利用；
（二）有害垃圾采用无害化方式处理，其中，属于危险废物的，交由具有危险废物处置经营许可证的单位进行无害化处理；
（三）厨余垃圾采用生化处理等方式进行资源化利用、无害化处理；
（四）其他垃圾采用焚烧发电等方式进行无害化处理；
（五）大件生活垃圾应当进行分拣、拆解，不能资源化利用的，应当进行无害化处理。
-/

/- 可回收物和大件垃圾处理。可回收物由回收经营者利用，大件垃圾分拣拆解且不能利用的须无害化处理 -/
def ordinaryWasteTreatment (recycled sorted dismantled remainderSafelyTreated : Bool) : Bool := recycled && sorted && dismantled && remainderSafelyTreated

theorem ordinaryWasteTreatmentRule (recycled sorted dismantled remainderSafelyTreated : Bool) (h : ordinaryWasteTreatment recycled sorted dismantled remainderSafelyTreated = true) : recycled = true := by
  simp [ordinaryWasteTreatment, Bool.and_eq_true] at h
  exact h.1.1.1

example : ordinaryWasteTreatment true true true true = true := by decide
example : ordinaryWasteTreatment false true true true = false := by decide

/- 原文
第三十四条　本条例中下列用语的含义：
（一）生活垃圾收集设施，包括收集站点、场地、收集亭、垃圾房等设施。
（二）生活垃圾收集容器，包括废物箱、垃圾桶、垃圾箱等。
（三）大件生活垃圾是指在日常生活中或者为日常生活提供服务的活动中产生的，重量超过5公斤或者体积超过0.2立方米或者长度超过1米，且整体性强、需要拆解处理的废旧家具及其他生活废弃物。
-/

/- 大件生活垃圾定义。在生活或生活服务中产生，同时满足整体性、拆解需要及至少一个规格门槛 -/
def bulkyWaste (domestic integral needsDisassembly : Bool) (grams liters centimeters : Nat) : Prop := domestic = true ∧ integral = true ∧ needsDisassembly = true ∧ (5000 < grams ∨ 200 < liters ∨ 100 < centimeters)

theorem bulkyWasteRule (g l c : Nat) (h : 100 < c) : bulkyWaste true true true g l c := ⟨rfl, rfl, rfl, Or.inr (Or.inr h)⟩

example : bulkyWaste true true true 0 0 101 := by unfold bulkyWaste; decide
example : ¬ bulkyWaste true true true 5000 200 100 := by unfold bulkyWaste; decide

end LocalLaw.«四川省».«内江市».«内江市生活垃圾管理条例»
