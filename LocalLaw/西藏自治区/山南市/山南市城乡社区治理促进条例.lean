import Std

/- 《山南市城乡社区治理促进条例》
山南市人民代表大会常务委员会 · 索引公布日 2023-04-03，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
-/

namespace LocalLaw.«西藏自治区».«山南市».«山南市城乡社区治理促进条例»

/- 原文
第四条　城乡社区治理建立健全党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体制和自治、法治、德治相结合的社会治理体系，提高社会治理社会化、法治化、智能化、专业化水平。
-/

/- 自治、法治、德治相结合的治理体系。检验城乡社区治理体系是否同时包含自治、法治与德治。 -/
def article4CombinedGovernance (autonomy ruleOfLaw virtue : Bool) : Bool :=
  autonomy && ruleOfLaw && virtue

theorem governanceRequiresRuleOfLaw (autonomy virtue : Bool) :
    article4CombinedGovernance autonomy false virtue = false := by
  cases autonomy <;> rfl

example : article4CombinedGovernance true true true = true := rfl
example : article4CombinedGovernance false true true = false := rfl

/- 原文
第十二条　市、县（区）人民政府应当坚持和发展新时代“枫桥经验”，整合应急管理、网络理政、公共安全等方面资源，加强乡（镇）人民政府、街道办事处综治中心规范化建设，健全完善矛盾纠纷一站式、多元化解决机制，实现社区安全稳定问题和风险隐患的分级排查、呼叫响应、协同整治。
司法行政等有关部门指导乡（镇）人民政府、街道办事处建立人民调解组织网络，引导人民调解员、基层法律工作者、社会工作者等专业人员，开展物业、土地、家庭、邻里纠纷和信访投诉等领域的矛盾纠纷排查和化解活动。
-/

/- 人民调解组织网络的指导。司法行政等有关部门指导乡镇人民政府和街道办事处建立人民调解组织网络。 -/
def article12ReceivesMediationNetworkGuidance (townshipGovernment subdistrictOffice : Bool) : Bool :=
  townshipGovernment || subdistrictOffice

theorem bothLocalBodiesReceiveGuidance :
    article12ReceivesMediationNetworkGuidance true false = true ∧
    article12ReceivesMediationNetworkGuidance false true = true := by decide

example : article12ReceivesMediationNetworkGuidance false true = true := rfl
example : article12ReceivesMediationNetworkGuidance false false = false := rfl

/- 原文
第十三条　市、县（区）人民政府、乡（镇）人民政府、街道办事处依法管理宗教事务，加强社会流动从事民俗宗教服务人员的管理，教育引导村（居）民自觉抵制利用宗教进行危害国家安全、破坏民族团结、扰乱社会秩序等违法犯罪活动。
-/

/- 依法管理宗教事务的机关。按本条枚举识别承担宗教事务管理职责的机关。 -/
def article13ReligiousAffairsAuthority (cityGovernment countyOrDistrictGovernment townshipGovernment subdistrictOffice : Bool) : Bool :=
  cityGovernment || countyOrDistrictGovernment || townshipGovernment || subdistrictOffice

theorem subdistrictOfficeIsListed :
    article13ReligiousAffairsAuthority false false false true = true := rfl

example : article13ReligiousAffairsAuthority false false true false = true := rfl
example : article13ReligiousAffairsAuthority false false false false = false := rfl

/- 原文
第十九条　县（区）人民政府有关部门、乡（镇）人民政府、街道办事处、村（居）民委员会、驻社区单位和物业服务人应当共建互补，加强城乡社区环境综合治理，做好公共绿地、卫生保洁、污染防治和垃圾分类处理等工作，美化城乡社区人居环境。 
-/

/- 城乡社区环境综合治理事项。检验公共绿地、卫生保洁、污染防治及垃圾分类处理是否均已覆盖。 -/
def article19EnvironmentalWork (greenSpace sanitation pollutionControl wasteSorting : Bool) : Bool :=
  greenSpace && sanitation && pollutionControl && wasteSorting

theorem environmentalWorkRequiresWasteSorting (greenSpace sanitation pollutionControl : Bool) :
    article19EnvironmentalWork greenSpace sanitation pollutionControl false = false := by
  cases greenSpace <;> cases sanitation <;> cases pollutionControl <;> rfl

example : article19EnvironmentalWork true true true true = true := rfl
example : article19EnvironmentalWork true true true false = false := rfl

/- 原文
第二十三条　市、县（区）人民政府应当推进社区就业服务、社会保障服务、救助服务、公共卫生服务、文化教育体育服务、公益法律服务、流动人口管理服务、治安服务以及环境绿化服务等基本公共服务体系建设，完善线上线下服务机制，拓展村（居）民服务网点和服务业态，促进基本公共服务均等化。
-/

/- 基本公共服务渠道。完善线上线下服务机制要求覆盖两个渠道。 -/
def article23BothServiceChannels (online offline : Bool) : Bool :=
  online && offline

theorem onlineAloneDoesNotCoverBothChannels :
    article23BothServiceChannels true false = false := rfl

example : article23BothServiceChannels true true = true := rfl
example : article23BothServiceChannels false true = false := rfl

/- 原文
第二十四条　市、县（区）人民政府应当加快城乡社区供水、供电、供气、道路交通、环保、物流、文化、体育等基础设施和公共服务设施建设，办好就业、教育、社保、医疗、养老、托幼、住房等民生实事。
-/

/- 基础设施建设职责。对供水、供电、供气和道路交通四类建设事项，检验市、县（区）政府是否为推进建设的职责主体。 -/
inductive Article24Infrastructure where
  | water | electricity | gas | road | other

def article24InfrastructureDuty (cityGovernment countyOrDistrictGovernment : Bool)
    (facility : Article24Infrastructure) : Bool :=
  (cityGovernment || countyOrDistrictGovernment) &&
    (match facility with
     | .water | .electricity | .gas | .road => true
     | .other => false)

theorem countyGovernmentHasWaterInfrastructureDuty :
    article24InfrastructureDuty false true .water = true := rfl

example : article24InfrastructureDuty true false .road = true := rfl
example : article24InfrastructureDuty false false .electricity = false := rfl

end LocalLaw.«西藏自治区».«山南市».«山南市城乡社区治理促进条例»
