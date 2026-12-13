import Std

/- 《来宾市忻城土司文化遗产保护条例》
来宾市人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«来宾市忻城土司文化遗产保护条例»

/- 原文
第三条　本条例所称忻城土司文化遗产，包括忻城土司文物和忻城土司非物质文化遗产。
忻城土司文物是指现今遗存的，体现忻城土司制度实施时期政治、经济、军事、文化、生产**、**生活等活动，具有历史、艺术、科学价值的文物。
忻城土司非物质文化遗产是指历史上形成的，与忻城土司文化相关联的非物质文化遗产。
-/

/- 土司非物质文化遗产认定。非物质文化遗产须历史上形成并与忻城土司文化关联。 -/
def isXinchengTusiIntangibleHeritage (intangible : Bool) (historicallyFormed : Bool) (relatedToTusiCulture : Bool) : Bool :=
  intangible && historicallyFormed && relatedToTusiCulture

theorem isXinchengTusiIntangibleHeritageRule (i h : Bool) : isXinchengTusiIntangibleHeritage i h false = false := by simp [isXinchengTusiIntangibleHeritage]

example : isXinchengTusiIntangibleHeritage true true true = true := by decide
example : isXinchengTusiIntangibleHeritage true true false = false := by decide

/- 原文
第五条　市人民政府加强对忻城土司文化遗产保护工作的领导，市人民政府文化（文物）行政部门加强对忻城土司文化遗产保护工作的指导和监督，其他有关部门按照各自职责共同做好忻城土司文化遗产保护的有关工作。
-/

/- 文物主管部门工作职责。市政府文化（文物）行政部门承担遗产保护指导和监督。 -/
def tusiHeritageDepartmentDuty (providedGuidance : Bool) (providedOversight : Bool) : Bool :=
  providedGuidance && providedOversight

theorem tusiHeritageDepartmentDutyRule (g : Bool) : tusiHeritageDepartmentDuty g false = false := by simp [tusiHeritageDepartmentDuty]

example : tusiHeritageDepartmentDuty true true = true := by decide
example : tusiHeritageDepartmentDuty true false = false := by decide

/- 原文
第十九条　莫土司衙署保护范围内不得进行与衙署保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在其保护范围进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法履行审批手续。
莫土司衙署保护范围内不符合保护规划要求的建筑物、构筑物或者其他设施，应当逐步改造或者拆除;违法建设的，应当依法拆除。
不得擅自在距离古建筑围墙边缘五米之内，现存官塘池岸周边二十米之内建设建筑物、构筑物或者其他设施。
-/

/- 保护范围内不符合规划要求的设施处置。保护范围内不符合保护规划要求的建筑物、构筑物或其他设施应逐步改造或拆除，违法建设的应依法拆除；这里只核对改造或拆除分支的合规性。 -/
def tusiNonconformingFacilityDisposition (unlawfulConstruction : Bool) (gradualAlteration : Bool) (lawfulRemoval : Bool) : Bool :=
  lawfulRemoval || (!unlawfulConstruction && gradualAlteration)

theorem tusiNonconformingFacilityDispositionRule : tusiNonconformingFacilityDisposition true true false = false := rfl

example : tusiNonconformingFacilityDisposition false true false = true := by decide
example : tusiNonconformingFacilityDisposition true true false = false := by decide

/- 原文
第二十四条　忻城县人民政府根据莫土司衙署保护的需要和经济社会发展的实际，鼓励莫土司衙署保护范围和建设控制地带内的人口外迁，除因婚姻关系等特殊情况外，严格控制外地居民的户口迁入莫土司衙署保护范围和建设控制地带内**，**减轻人口对文物保护造成的压力。
忻城县人民政府可以制定优惠政策，通过收购、置换产权等多种方式鼓励莫土司衙署保护范围和建设控制地带内的居民搬迁到保护范围和建设控制地带外居住**，**具体办法由忻城县人民政府依据相关法律法规和政策制定。
-/

/- 莫土司衙署保护范围和建设控制地带户口迁入。严格控制外地居民的户口迁入保护范围和建设控制地带，婚姻关系等特殊情况除外。 -/
def tusiInwardRegistrationRestricted (outsideResident : Bool) (toProtectionOrControlArea : Bool) (specialCircumstance : Bool) : Bool :=
  outsideResident && toProtectionOrControlArea && !specialCircumstance

theorem tusiInwardRegistrationRestrictedRule (r a : Bool) : tusiInwardRegistrationRestricted r a true = false := by simp [tusiInwardRegistrationRestricted]

example : tusiInwardRegistrationRestricted true true false = true := by decide
example : tusiInwardRegistrationRestricted true true true = false := by decide

/- 原文
第二十九条　忻城县人民政府应当组织文化行政部门对本行政区域内与忻城土司文化相关联的非物质文化遗产进行调查、登记，运用图片、文字、录音、录像、数字化多媒体等方式，对相关的非物质文化遗产进行真实、系统和全面的认定、记录、建档，建立忻城土司文化专题非物质文化遗产信息数据库，并妥善保存相关实物和资料。除依法应当保密的信息外，该数据库档案及相关数据信息向社会公开，便于公众查阅。
-/

/- 忻城土司非遗数据库的档案公开。数据库档案及相关数据信息依法应当保密的除外，其余向社会公开。 -/
def tusiHeritagePublicationRequired (archivalOrRelatedData : Bool) (legallyConfidential : Bool) : Bool :=
  archivalOrRelatedData && !legallyConfidential

theorem tusiHeritagePublicationRequiredRule (a : Bool) : tusiHeritagePublicationRequired a true = false := by simp [tusiHeritagePublicationRequired]

example : tusiHeritagePublicationRequired true false = true := by decide
example : tusiHeritagePublicationRequired true true = false := by decide

/- 原文
第三十三条　市人民政府、忻城县人民政府应当鼓励和支持下列与忻城土司文化相关联的非物质文化遗产保护活动：
(一)社会力量对民间传统文化艺术进行挖掘、整理、研究或者进行合作与交流;
(二)教育研究机构、有名望的老艺人对具有地方特色的民间传统工艺和民间手艺进行授徒、传艺、交流等;
(三)社会力量对非物质文化遗产进行宣传普及、传承保护和开发利用;
(四)其他非物质文化遗产保护活动。
-/

/- 传统文化艺术保护活动支持。有关政府应鼓励和支持社会力量对相关民间传统文化艺术进行挖掘、整理、研究，或者合作与交流。 -/
def tusiFolkArtsSupportRequired (socialActor : Bool) (relevantFolkArts : Bool) (excavation : Bool) (compilation : Bool) (research : Bool) (cooperativeExchange : Bool) : Bool :=
  socialActor && relevantFolkArts && (excavation || compilation || research || cooperativeExchange)

theorem tusiFolkArtsSupportRequiredRule : tusiFolkArtsSupportRequired true true false false false true = true := rfl

example : tusiFolkArtsSupportRequired true true false false false true = true := by decide
example : tusiFolkArtsSupportRequired true false true true true true = false := by decide

/- 原文
第三十八条　违反本条例第二十八条第一款规定，损坏文物保护设施或者刻划、涂污、损坏文物尚不严重的，由公安机关或者文物行政部门责令赔偿损失，处二百元以下罚款。
违反本条例第二十八条第二款第一项规定，破坏山形水系、地貌植被的，由忻城县人民政府文物行政部门责令改正、依法限期恢复原状，可以处一万元以上四万元以下罚款。
第**五**章 附 则
-/

/- 破坏山形水系及地貌植被的可处罚款。忻城县文物行政部门对违反所引规定破坏山形水系、地貌植被的行为，可处一万元以上四万元以下罚款。 -/
def tusiLandscapeFineAuthorized (coveredViolation : Bool) (amount : Nat) : Bool :=
  coveredViolation && decide (10000 ≤ amount ∧ amount ≤ 40000)

theorem tusiLandscapeFineAuthorizedRule : tusiLandscapeFineAuthorized true 40000 = true := by decide

example : tusiLandscapeFineAuthorized true 10000 = true := by decide
example : tusiLandscapeFineAuthorized true 40001 = false := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«来宾市忻城土司文化遗产保护条例»
