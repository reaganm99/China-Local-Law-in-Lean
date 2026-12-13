import Std

/- 《合肥市水工程管理条例》
合肥市人民代表大会常务委员会 · 施行日 2002-04-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市水工程管理条例»

/- 原文
第一条　为加强水工程管理，保障水工程安全和正常运行，发挥水工程综合效益，适应工农业生产及城乡人民生活需要，根据《中华人民共和国水法》、《中华人民共和国防洪法》等有关法律、法规规定，结合本市实际，制定本条例。
-/

/- 制定目的中的管理与民生目标。条例兼顾水工程管理、运行、综合效益和工农业及城乡生活需求 -/
def article1Purpose (management safeOperation benefits production living : Bool) : Bool :=
  management && safeOperation && benefits && production && living

theorem article1_needs (management safeOperation benefits production living : Bool)
    (h : article1Purpose management safeOperation benefits production living = true) :
    production = true ∧ living = true := by
  simp [article1Purpose] at h
  exact ⟨h.1.2, h.2⟩

example : article1Purpose true true true true true = true := rfl
example : article1Purpose true true true true false = false := rfl

/- 原文
第十一条　在水工程管理范围内禁止下列行为：
（一）在水库工程管理范围内的水域内炸鱼、毒鱼、电鱼和排放有毒污染物；
（二）爆破、打井、挖窑、立窖、埋坟、建筑、放牧、采石、取土、建池养鱼、修建围堤、围墙、沉置船只、种植高杆作物、开采地下资源、开展集市贸易等；
（三）倾倒土、石、矿渣、垃圾等废弃物；
（四）在输水渠道或管道决口、阻水、挖洞等；
（五）毁损堤坝、闸门、电站、渠道等水工程建筑物及观测、标志、通讯、防汛、交通等附属设施；
（六）非管理人员操作闸门及其他设施、干扰水工程正常运行；
（七）强行取水、用水、挖渠破闸。拦渠堵水，擅自增大或阻碍下泄流量；
（八）其他危害水工程安全的行为。
-/

/- 第二项集市贸易及第三项废弃物倾倒。在水工程管理范围内，禁止开展集市贸易或倾倒废弃物 -/
def article11Prohibited (withinManagementArea marketTrading wasteDumping : Bool) : Bool :=
  withinManagementArea && (marketTrading || wasteDumping)

theorem article11_local_prohibitions (marketTrading wasteDumping : Bool) :
    article11Prohibited true marketTrading wasteDumping = true ↔
      marketTrading = true ∨ wasteDumping = true := by
  simp [article11Prohibited]

example : article11Prohibited true false true = true := rfl
example : article11Prohibited false true true = false := rfl

/- 原文
第十四条　市、县（区）水行政主管部门对水库运行应按规定作出安全技术鉴定，对存在问题应及时研究论证，提出处理方案，并按管理权限报批后实施。
-/

/- 运行鉴定及问题处理的行政程序。市、县（区）水行政主管部门按规定鉴定水库运行，对发现的问题及时论证并提出处理方案，按权限报批后实施 -/
def article14Procedure (assessed problemFound timelyReviewed planProposed approved : Bool) : Bool :=
  assessed && (!problemFound || (timelyReviewed && planProposed && approved))

theorem article14_approval_required (timelyReviewed approved : Bool) :
    article14Procedure true true timelyReviewed true approved = true ↔
      timelyReviewed = true ∧ approved = true := by
  simp [article14Procedure]

example : article14Procedure true true true true true = true := rfl
example : article14Procedure true true true true false = false := rfl
example : article14Procedure true false false false false = true := rfl

/- 原文
第十五条　市、县（区）水行政主管部门对国家所有的水工程，应当根据工程规模、受益范围，按照分级管理原则进行管理，规模较大的灌区应当成立灌区管理委员会。
-/

/- 国家所有水工程的分级管理及灌区管理委员会。主管部门根据规模和受益范围分级管理国家所有水工程，规模较大的灌区还应成立委员会 -/
def article15Duties (stateOwned largerIrrigationDistrict : Bool) : Bool × Bool :=
  (stateOwned, stateOwned && largerIrrigationDistrict)

theorem article15_large_district (stateOwned largerIrrigationDistrict : Bool)
    (h : (article15Duties stateOwned largerIrrigationDistrict).2 = true) :
    (article15Duties stateOwned largerIrrigationDistrict).1 = true ∧
      largerIrrigationDistrict = true := by
  simpa [article15Duties] using h

example : article15Duties true true = (true, true) := rfl
example : article15Duties true false = (true, false) := rfl

/- 原文
第十六条　水工程管理要严格执行各项操作规程，建立健全岗位责任制。
水工程管理单位的负责人和工程管理技术人员，应当具备相应的管理能力和专业知识；未取得县级以上人民政府水行政主管部门认可的上岗资格，不得从事水工程管理工作。
-/

/- 岗位责任制和管理人员上岗资格。水工程管理单位建立健全岗位责任制，单位负责人及工程管理技术人员须具备相应能力、专业知识及经县级以上水行政主管部门认可的上岗资格 -/
def article16StaffQualified (managementAbility professionalKnowledge recognizedQualification : Bool) :
    Bool :=
  managementAbility && professionalKnowledge && recognizedQualification

theorem article16_qualification_required (ability knowledge : Bool) :
    article16StaffQualified ability knowledge false = false := by
  simp [article16StaffQualified]

example : article16StaffQualified true true true = true := rfl
example : article16StaffQualified true true false = false := rfl

/- 原文
第二十条　水工程管理单位应当依照水工程管理调度和保护的规定，在确保工程安全，保证农田灌溉和防汛抗旱的前提下，可以利用水土资源、设备、技术等优势，因地制宜积极发展多种经营，提高工程的经济效益。
-/

/- 管理单位开展多种经营的条件。开展多种经营应符合管理调度和保护规定，并确保工程安全、保证农田灌溉和防汛抗旱 -/
def article20MayDiversify (complies safe irrigation floodControl droughtRelief : Bool) : Bool :=
  complies && safe && irrigation && floodControl && droughtRelief

theorem article20_conditions (safe irrigation floodControl droughtRelief : Bool) :
    article20MayDiversify true safe irrigation floodControl droughtRelief = true ↔
      ((safe = true ∧ irrigation = true) ∧ floodControl = true) ∧ droughtRelief = true := by
  simp [article20MayDiversify]

example : article20MayDiversify true true true true true = true := rfl
example : article20MayDiversify true true false true true = false := rfl

/- 原文
第二十二条　国家所有的水工程通过租赁、承包和转让回收的资金，纳入水利建设基金管理，用于水工程建设；集体所有的水工程通过租赁、承包和转让回收的资金，应当用于当地水利基础设施建设。
-/

/- 租赁、承包、转让回收资金的用途。国家所有水工程回收资金纳入水利建设基金并用于水工程建设，集体所有水工程回收资金用于当地水利基础设施建设 -/
inductive Article22Ownership where
  | state
  | collective

inductive Article22Recovery where
  | lease
  | contract
  | transfer
  | other

inductive Article22Allocation where
  | constructionThroughWaterFund
  | localWaterInfrastructure
  deriving DecidableEq

def article22Allocation (owner : Article22Ownership) (recovery : Article22Recovery) :
    Option Article22Allocation :=
  match recovery with
  | .other => none
  | .lease | .contract | .transfer =>
    match owner with
    | .state => some .constructionThroughWaterFund
    | .collective => some .localWaterInfrastructure

theorem article22_collective_use (recovery : Article22Recovery)
    (h : recovery ≠ .other) :
    article22Allocation .collective recovery = some .localWaterInfrastructure := by
  cases recovery <;> simp_all [article22Allocation]

example : article22Allocation .state .lease = some .constructionThroughWaterFund := rfl
example : article22Allocation .collective .other = none := rfl

/- 原文
第二十八条　对拒缴水费的单位和个人，水工程管理**单位**可以向人民法院起诉，依法追缴水费。
-/

/- 追缴水费的民事起诉途径。单位或个人拒缴水费时，水工程管理单位可以向人民法院起诉追缴 -/
def article28MaySue (waterProjectManager organizationRefuses individualRefuses : Bool) : Bool :=
  waterProjectManager && (organizationRefuses || individualRefuses)

theorem article28_fee_recovery (organizationRefuses individualRefuses : Bool) :
    article28MaySue true organizationRefuses individualRefuses = true ↔
      organizationRefuses = true ∨ individualRefuses = true := by
  simp [article28MaySue]

example : article28MaySue true false true = true := rfl
example : article28MaySue false true true = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市水工程管理条例»
