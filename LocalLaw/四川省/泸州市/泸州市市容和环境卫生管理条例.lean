import Std

/- 《泸州市市容和环境卫生管理条例》
泸州市人民代表大会常务委员会 · 索引公布日 2019-08-20，施行日 2019-08-20
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市市容和环境卫生管理条例»

/- 原文
第三条　泸州市市容和环境卫生管理实行统一领导、分级负责、属地管理、公众参与、社会监督的原则。
-/

/- 管理原则。统一领导、分级负责、属地管理、公众参与、社会监督共同纳入原则核验 -/
structure AppearancePrinciples where
  unifiedLeadership : Bool
  tieredResponsibility : Bool
  territorialManagement : Bool
  publicParticipation : Bool
  socialOversight : Bool
def appearancePrinciplesMet (p : AppearancePrinciples) : Bool :=
  p.unifiedLeadership && p.tieredResponsibility && p.territorialManagement &&
  p.publicParticipation && p.socialOversight
theorem social_oversight_required (p : AppearancePrinciples) (h : p.socialOversight = false) :
    appearancePrinciplesMet p = false := by simp [appearancePrinciplesMet, h]
example : appearancePrinciplesMet ⟨true, true, true, true, true⟩ = true := rfl
example : appearancePrinciplesMet ⟨true, true, true, true, false⟩ = false := rfl

/- 原文
第十条　任何单位和个人有享受良好市容和环境卫生秩序的权利，有维护市容和环境卫生秩序的义务，对损害市容和环境卫生的行为有权进行劝导、制止和举报。
市、县（区）人民政府市容环境卫生行政主管部门应当公布举报方式，及时受理举报，依法处理，将处理结果告知举报人，并为举报人保密。
-/

/- 举报及处理义务。针对损害市容环境卫生的行为，单位和个人有权劝导、制止与举报；受理机关应公布举报方式，及时受理并依法处理，告知结果及保密 -/
inductive PublicResponse where
  | dissuade | stop | report
def publicResponseAllowed (harmsCityAppearanceOrSanitation : Bool) : PublicResponse → Prop
  | .dissuade | .stop | .report => harmsCityAppearanceOrSanitation = true
def reportHandledAsRequired (channelsPublic acceptedPromptly processedLawfully
    resultCommunicated confidential : Bool) : Bool :=
  channelsPublic && acceptedPromptly && processedLawfully && resultCommunicated && confidential
theorem report_handling_requires_confidentiality (p a l n : Bool) :
    reportHandledAsRequired p a l n false = false := by simp [reportHandledAsRequired]
example : publicResponseAllowed true .report := rfl
example : ¬ publicResponseAllowed false .report := by unfold publicResponseAllowed; decide
example : reportHandledAsRequired true true true true true = true := rfl

/- 原文
第十三条　临街建筑物设置的防盗窗、防护网等防护设施不得超过建筑物外立面，其他区域设置的防盗窗、防护网等防护设施应当符合市容标准。
-/

/- 防护设施市容条件。临街建筑物的防护设施不得超过外立面，其他区域设施应符合市容标准 -/
def protectiveFixtureComplies (streetFacing protrudes meetsAppearanceStandard : Bool) : Bool :=
  if streetFacing then !protrudes else meetsAppearanceStandard
theorem street_facade_limit_applies (meetsAppearanceStandard : Bool) :
    protectiveFixtureComplies true true meetsAppearanceStandard = false := rfl
example : protectiveFixtureComplies true false true = true := rfl
example : protectiveFixtureComplies false false false = false := rfl

/- 原文
第十八条　需要占用城市道路、广场等公共场地设置停车场、停车位的，由市、县人民政府市容环境卫生行政主管部门会同公安机关交通管理部门共同规划，统一设置，报经市、县人民政府批准后实施；禁止其他单位和个人擅自占用城市道路、广场等公共场地设置停车场、停车位。
经批准占用城市道路、广场等公共场地设置的停车场、停车位的管理人，应当规范停车行为，保持道路畅通、设施完好和场地整洁；在临街建筑退让红线区域内设置停车场、停车位的，按照本款的规定执行。
禁止在城市道路、广场等公共场地擅自设置隔离桩、隔离栏、地锁等隔离设施，但是经依法批准的除外。
鼓励临街单位在非工作日向社会开放停车场所。
-/

/- 第一款公共场地设置停车场位。公共场地设置停车场位由相关主管部门共同规划、统一设置，报市、县人民政府批准后实施 -/
def publicParkingMayBeImplemented (jointlyPlanned uniformlyInstalled governmentApproved : Bool) : Bool :=
  jointlyPlanned && uniformlyInstalled && governmentApproved
theorem parking_requires_government_approval (p u : Bool) :
    publicParkingMayBeImplemented p u false = false := by simp [publicParkingMayBeImplemented]
example : publicParkingMayBeImplemented true true true = true := rfl
example : publicParkingMayBeImplemented true true false = false := rfl

/- 原文
第三十一条　农贸市场和其他专业市场所有权人或者管理人应当按照专业市场要求，制定管理区域内的市容和环境卫生管理制度，督促经营者遵守管理规定，保持市场内以及周边环境整洁、卫生。
活禽、活畜宰杀点应当固定设置，配备完善的污物（水）处置和消毒设施，实施隔离屠宰，具体办法由市人民政府制定。
-/

/- 第一款市场管理。市场所有权人或管理人应依专业市场要求制定制度、督促经营者遵守规定，并保持市场内外卫生 -/
def marketDutiesMet (rulesMeetMarketRequirements supervisesOperators cleanInside
    cleanSurroundings : Bool) : Bool :=
  rulesMeetMarketRequirements && supervisesOperators && cleanInside && cleanSurroundings
theorem market_sanitation_covers_surroundings (r s : Bool) :
    marketDutiesMet r s true false = false := by simp [marketDutiesMet]
example : marketDutiesMet true true true true = true := rfl
example : marketDutiesMet true false true true = false := rfl

end LocalLaw.«四川省».«泸州市».«泸州市市容和环境卫生管理条例»
