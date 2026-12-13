import Std

/- 《“漳州110”发展促进条例》
漳州市人民代表大会常务委员会 · 索引公布日 2025-06-04，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a060495179f4
-/

namespace LocalLaw.«福建省».«漳州市».«“漳州110”发展促进条例»

/- 原文
第一条　为了发挥“漳州110”在基层社会治理中的辐射带动作用，创新社会治理方式，提高市域社会治理现代化能力，根据有关法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。发挥基层治理带动作用、创新治理方式并提升市域治理现代化能力 -/
def article1 (drivesLocalGovernance innovatesMethods improvesModernization : Bool) : Bool :=
  drivesLocalGovernance && innovatesMethods && improvesModernization

theorem purposesIncludeGovernanceInnovation (drivesLocalGovernance innovatesMethods improvesModernization : Bool)
    (h : article1 drivesLocalGovernance innovatesMethods improvesModernization = true) : innovatesMethods = true := by
  cases innovatesMethods <;> simp_all [article1, Bool.and_eq_true]

example : article1 true true true = true := by decide
example : article1 true false true = false := by decide

/- 原文
第三条　本条例所称“漳州110”，是指漳州市公安局设立的负责接警处警、巡逻应急的警察队伍，引领全国建立的110报警服务台和快速反应机制。
-/

/- 组织设立关系。“漳州110”所指队伍由漳州市公安局设立 -/
inductive Article3Founder where
  | municipalPublicSecurity
  | districtPublicSecurity
  | otherDepartment
  deriving DecidableEq

def article3FounderMatches (founder : Article3Founder) : Bool :=
  decide (founder = .municipalPublicSecurity)

theorem founderMustBeMunicipalPublicSecurity (founder : Article3Founder)
    (h : article3FounderMatches founder = true) :
    founder = .municipalPublicSecurity := by
  simpa [article3FounderMatches] using h

example : article3FounderMatches .municipalPublicSecurity = true := by decide
example : article3FounderMatches .districtPublicSecurity = false := by decide

/- 原文
第四条　“漳州110”发展促进工作应当守正创新、与时俱进，坚持以人民为中心，将忠诚为民、快速反应融入警务机制建设、对接联动协作和基层社会治理等领域，提升基层社会治理水平，构建共建共治共享的社会治理格局。
-/

/- 工作原则。发展促进工作应守正创新、与时俱进、坚持以人民为中心 -/
def article4 (upholdsAndInnovates peopleCentered keepsPace : Bool) : Bool :=
  upholdsAndInnovates && peopleCentered && keepsPace

theorem principlesRequirePeopleCenteredWork (upholdsAndInnovates peopleCentered keepsPace : Bool)
    (h : article4 upholdsAndInnovates peopleCentered keepsPace = true) : peopleCentered = true := by
  cases peopleCentered <;> simp_all [article4, Bool.and_eq_true]

example : article4 true true true = true := by decide
example : article4 true false true = false := by decide

/- 原文
第六条　市、县（区）公安机关负责指导、协调本行政区域内“漳州110”发展促进工作。
发展改革、教育、民政、司法行政、财政、人力资源和社会保障、生态环境、住房和城乡建设、交通运输、文化旅游、卫生健康、应急管理、市场监督管理、信访、城市管理等部门，在各自职责范围内协同开展“漳州110”发展促进工作。
-/

/- 本行政区域职责。市县区公安机关在本行政区域承担指导和协调职责 -/
def article6 (providesGuidance coordinates withinJurisdiction : Bool) : Bool :=
  providesGuidance && coordinates && withinJurisdiction

theorem guidanceDoesNotReplaceCoordination (providesGuidance coordinates withinJurisdiction : Bool)
    (h : article6 providesGuidance coordinates withinJurisdiction = true) : coordinates = true := by
  cases coordinates <;> simp_all [article6, Bool.and_eq_true]

example : article6 true true true = true := by decide
example : article6 true false true = false := by decide

/- 原文
第十条　以下安全防范责任主体负责组建社会治安防控最小应急单元，参与巡控值守，对突发事件进行先期处置和应急自救：
（一）机场、火车站、轨道交通站、汽车站、港口、码头等重点部位；
（二）学校、医院、公园、金融机构、大型商业中心、大型体育场馆、影剧院、重点文物保护单位等重点场所；
（三）其他需要建立最小应急单元的重点部位和重点场所，由市、县（区）人民政府明确并公布。
市、县（区）公安机关监督和指导本行政区域内重点部位和重点场所的社会治安防控最小应急单元建设，健全完善接警处警与最小应急单元联动的指挥调度机制，提高社会治安防控能力和应急处置水平。
-/

/- 第三项行政公布程序。其他重点部位和场所由相应人民政府明确并公布 -/
def article10 (governmentDesignated publiclyAnnounced : Bool) : Bool :=
  governmentDesignated && publiclyAnnounced

theorem designationRequiresPublication (governmentDesignated publiclyAnnounced : Bool)
    (h : article10 governmentDesignated publiclyAnnounced = true) : publiclyAnnounced = true := by
  cases publiclyAnnounced <;> simp_all [article10]

example : article10 true true  = true := by decide
example : article10 true false  = false := by decide

/- 原文
第十二条　鼓励和支持城乡社区建立网格员、民警（辅警、警务助理）、专门工作队伍共同参与的基层社会治理模式，健全快速反应机制，提升应急响应能力。
市、县（区）公安机关应当支持城乡社区建设以治保会、护村队、志愿者等为主体的巡防队伍，开展社区巡逻、治安防范、纠纷调处等工作。
-/

/- 第一款社区治理参与构成。鼓励网格员、民警等及专门工作队伍共同参与社区治理模式 -/
def article12 (gridWorkers policeParticipants dedicatedTeams : Bool) : Bool :=
  gridWorkers && policeParticipants && dedicatedTeams

theorem communityModelIncludesPoliceParticipants (gridWorkers policeParticipants dedicatedTeams : Bool)
    (h : article12 gridWorkers policeParticipants dedicatedTeams = true) : policeParticipants = true := by
  cases policeParticipants <;> simp_all [article12, Bool.and_eq_true]

example : article12 true true true = true := by decide
example : article12 true false true = false := by decide

/- 原文
第十四条　鼓励加强“漳州110”相关展览馆、品牌工作室、功能中心等文化阵地建设，强化阵地管理和活化利用。
-/

/- 文化阵地建设。鼓励建设文化阵地并强化管理和活化利用 -/
def article14 (developsSites promotesActiveUse improvesManagement : Bool) : Bool :=
  developsSites && promotesActiveUse && improvesManagement

theorem culturalSiteProgramIncludesActiveUse (developsSites promotesActiveUse improvesManagement : Bool)
    (h : article14 developsSites promotesActiveUse improvesManagement = true) : promotesActiveUse = true := by
  cases promotesActiveUse <;> simp_all [article14, Bool.and_eq_true]

example : article14 true true true = true := by decide
example : article14 true false true = false := by decide

/- 原文
第十五条　鼓励中小学校结合课堂教学、主题班会、国旗下讲话等形式，组织开展学习“漳州110”相关活动。
支持高等院校、科研机构梳理和挖掘“漳州110”历史价值和时代内涵，开展理论研究，加快优秀研究成果转化运用。
-/

/- 第一款中小学学习活动。鼓励中小学校组织相关学习活动 -/
def article15 (primaryOrSecondarySchool relevantLearning : Bool) : Bool :=
  primaryOrSecondarySchool && relevantLearning

theorem schoolProgramRequiresRelevantLearning (primaryOrSecondarySchool relevantLearning : Bool)
    (h : article15 primaryOrSecondarySchool relevantLearning = true) : relevantLearning = true := by
  cases relevantLearning <;> simp_all [article15]

example : article15 true true  = true := by decide
example : article15 true false  = false := by decide

/- 原文
第十六条　鼓励报刊、广播、电视、互联网等媒体通过新闻报道、专题专栏等方式，宣传推广“漳州110”发展促进工作。
-/

/- 媒体宣传推广。鼓励媒体通过新闻报道、专题专栏等方式宣传推广发展促进工作 -/
def article16 (mediaOutlet promotesDevelopmentWork : Bool) : Bool :=
  mediaOutlet && promotesDevelopmentWork

theorem mediaProgramConcernsPromotionWork (mediaOutlet promotesDevelopmentWork : Bool)
    (h : article16 mediaOutlet promotesDevelopmentWork = true) : promotesDevelopmentWork = true := by
  cases promotesDevelopmentWork <;> simp_all [article16]

example : article16 true true  = true := by decide
example : article16 true false  = false := by decide

/- 原文
第十七条　本条例关于县（区）人民政府职责的规定，适用于市属开发区（投资区）管理委员会。
-/

/- 开发区和投资区。有关县区人民政府职责的规定适用于市属开发区或投资区管委会 -/
def article17 (municipalZoneCommittee countyGovernmentDuty : Bool) : Bool :=
  municipalZoneCommittee && countyGovernmentDuty

theorem extensionConcernsCountyGovernmentDuties (municipalZoneCommittee countyGovernmentDuty : Bool)
    (h : article17 municipalZoneCommittee countyGovernmentDuty = true) : countyGovernmentDuty = true := by
  cases countyGovernmentDuty <;> simp_all [article17]

example : article17 true true  = true := by decide
example : article17 true false  = false := by decide

end LocalLaw.«福建省».«漳州市».«“漳州110”发展促进条例»
