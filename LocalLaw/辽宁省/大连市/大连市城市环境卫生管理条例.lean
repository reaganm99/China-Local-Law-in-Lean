import Std

/- 《大连市城市环境卫生管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-04-08
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市城市环境卫生管理条例»

/- 原文
第十条　环境卫生维护实行责任区和责任人制度，责任区和责任人的确定依照下列规定：
（一）道路、桥梁、广场等公共区域，由环境卫生作业单位负责；
（二）住宅区实行物业管理的，由业主委托物业服务企业负责，未实行物业管理的，由居民委员会负责；
（三）文化、体育、娱乐、休闲、餐饮、住宿、游览、贸易等场所，以及机场、车站、码头和各类停车场，由经营管理者负责；
（四）机关、团体、部队、学校、企事业等单位及周边区域，由各单位自行负责；
（五）经批准临时占用的道路或者公共场所，由占用者负责；
（六）施工工地由施工单位负责，待建建设用地由使用权人或者管理者负责；
（七）山林、绿地、河道水域、港口水面、海水浴场水面和排污、泄洪沟渠，由管理者负责；
（八）公路和铁路、轨道交通线路沿线，以及城市地下通道，由经营管理者负责。
环境卫生维护的具体责任区和责任人，由街道办事处、镇人民政府按照市人民政府环境卫生主管部门规定的方法确定；城乡结合部或者行政辖区接壤地区责任不清，以及对责任人的确定存在争议的，由市人民政府环境卫生主管部门确定。
-/

/- 第一款第二项。住宅区按是否实行物业管理分配环境卫生维护责任 -/
inductive SanitationResponsibleParty where
  | ownerCommissionedPropertyService | residentsCommittee
  deriving DecidableEq

def residentialSanitationParty (hasPropertyManagement : Bool) : SanitationResponsibleParty :=
  if hasPropertyManagement then .ownerCommissionedPropertyService else .residentsCommittee

theorem residentialSanitationWithPropertyManagement :
    residentialSanitationParty true = .ownerCommissionedPropertyService := rfl

example : residentialSanitationParty false = .residentsCommittee := rfl
example : residentialSanitationParty false ≠ .ownerCommissionedPropertyService := by decide

/- 原文
第十六条　在室外举办大型文化、体育、娱乐、贸易、庆典、集会等活动的，应当在活动场所内设置符合规定要求的垃圾收集设施和活动式厕所，活动结束后应当及时移走垃圾收集设施和活动式厕所，清除垃圾，保持环境卫生整洁。
-/

/- 室外大型活动的设施设置和结束后清理。现场须设置合规的收集设施和活动式厕所，活动结束后及时移走两类设施、清除垃圾并保持环境卫生整洁 -/
structure OutdoorEventSanitation where
  compliantCollectionFacilitiesOnSite : Bool
  compliantPortableToiletsOnSite : Bool
  promptlyRemovedCollectionFacilities : Bool
  promptlyRemovedPortableToilets : Bool
  removedWaste : Bool
  premisesKeptClean : Bool

def outdoorEventSanitationMet (s : OutdoorEventSanitation) : Bool :=
  s.compliantCollectionFacilitiesOnSite && s.compliantPortableToiletsOnSite &&
    s.promptlyRemovedCollectionFacilities && s.promptlyRemovedPortableToilets &&
    s.removedWaste && s.premisesKeptClean

theorem outdoorEventRequiresBothPhases (s : OutdoorEventSanitation)
    (h : outdoorEventSanitationMet s = true) :
    s.compliantPortableToiletsOnSite = true ∧ s.promptlyRemovedPortableToilets = true := by
  simp [outdoorEventSanitationMet, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.1.2, h.1.1.2⟩

example : outdoorEventSanitationMet ⟨true, true, true, true, true, true⟩ = true := rfl
example : outdoorEventSanitationMet ⟨true, true, true, false, true, true⟩ = false := rfl

end LocalLaw.«辽宁省».«大连市».«大连市城市环境卫生管理条例»
