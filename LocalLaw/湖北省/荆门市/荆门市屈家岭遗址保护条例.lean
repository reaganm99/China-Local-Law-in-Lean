import Std

/- 《荆门市屈家岭遗址保护条例》
荆门市人民代表大会常务委员会 · 索引公布日 2022-10-27，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市屈家岭遗址保护条例»

/- 原文
第五条　市文物主管部门应当指导、监督屈家岭遗址保护工作，京山市文物主管部门应当协助做好屈家岭遗址保护工作。
市、京山市发展和改革、教育、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水利和湖泊、农业农村、应急管理、市场监督管理、乡村振兴等主管部门和屈家岭管理区管理委员会所属相关管理机构，应当在各自职责范围内，做好与屈家岭遗址保护相关的工作。
-/

/- 市文物主管部门职责。市文物主管部门承担指导和监督两项职责。 -/
def fulfillsMunicipalHeritageDuties (providesGuidance providesOversight : Bool) : Bool :=
  providesGuidance && providesOversight

theorem fulfillsMunicipalHeritageDutiesRequiresProvidesOversight (providesGuidance : Bool) :
    fulfillsMunicipalHeritageDuties providesGuidance false = false := by
  cases providesGuidance <;> rfl

example : fulfillsMunicipalHeritageDuties true true = true := by decide
example : fulfillsMunicipalHeritageDuties true false = false := by decide

/- 原文
第十四条　在屈家岭遗址保护范围内，禁止从事下列活动：
（一）擅自进行与屈家岭遗址保护无关的建设工程或者爆破、钻探、挖掘等作业；
（二）进行打井、挖塘、挖渠、取土、垦荒、深翻土地、平整土丘、建坟、立碑、焚烧等危害屈家岭遗址安全的活动；
（三）种植危害屈家岭遗址地下文物安全的植物；
（四）刻划、涂污或者以其他方式损坏文物；
（五）法律、法规禁止的其他活动。
-/

/- 损坏文物的禁令。在屈家岭遗址保护范围内实施损坏文物的行为，落入第四项禁令。 -/
def coveredByDamageProhibition (withinProtectedArea damagesRelic : Bool) : Bool :=
  withinProtectedArea && damagesRelic

theorem coveredByDamageProhibitionRequiresDamagesRelic (withinProtectedArea : Bool) :
    coveredByDamageProhibition withinProtectedArea false = false := by
  cases withinProtectedArea <;> rfl

example : coveredByDamageProhibition true true = true := by decide
example : coveredByDamageProhibition true false = false := by decide

end LocalLaw.«湖北省».«荆门市».«荆门市屈家岭遗址保护条例»
