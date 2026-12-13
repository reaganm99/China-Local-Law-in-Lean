import Std

/- 《阳泉市红色文化资源保护传承条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市红色文化资源保护传承条例»

/- 原文
第十条　市、县(区)人民政府文化和旅游行政主管部门会同同级退役军人事务行政主管部门、档案和史志研究机构根据红色文化资源调查认定的实际情况，确定备选名单，按照有关规定经批准后，由市、县（区）人民政府公布本级红色文化资源保护名录。
县（区）人民政府应当在列入保护名录的有关红色文化资源设置保护标志。
-/

/- 保护名录公布。候选名单以调查认定情况为依据，经有关批准后由本级政府公布 -/
def publicationTriggered (surveyBased jointlyIdentified approved : Bool) : Bool :=
  surveyBased && jointlyIdentified && approved

theorem approvalRequiredForPublication (surveyBased jointlyIdentified : Bool) :
    publicationTriggered surveyBased jointlyIdentified false = false := by
  cases surveyBased <;> cases jointlyIdentified <;> rfl

example : publicationTriggered true true true = true := rfl
example : publicationTriggered true true false = false := rfl

/- 原文
第十七条　国有红色文化资源应当向公众免费开放。
除法律规定不宜公开的外，红色文化资源档案和相关数据信息应当向社会公开，便于公众查询。
-/

/- 档案与相关数据公开。红色文化资源档案及相关数据应向社会公开，法律规定不宜公开的除外 -/
def disclosureRequired (resourceArchive relatedData legallyUnsuitable : Bool) : Bool :=
  (resourceArchive || relatedData) && !legallyUnsuitable

theorem statutoryExceptionBlocksDisclosure (resourceArchive relatedData : Bool) :
    disclosureRequired resourceArchive relatedData true = false := by
  cases resourceArchive <;> cases relatedData <;> rfl

example : disclosureRequired false true false = true := rfl
example : disclosureRequired true false true = false := rfl

end LocalLaw.«山西省».«阳泉市».«阳泉市红色文化资源保护传承条例»


/- 《阳泉市红色文化资源保护传承条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2021-12-09，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市红色文化资源保护传承条例».Extra6

/- 原文
第六条　文化和旅游、退役军人事务、规划和自然资源、公安、城市管理等部门和单位，按照各自职责做好红色文化资源保护传承工作。
-/

/- 各部门职责。列举主管部门及其他单位依职责承担保护传承工作。 -/
inductive PreservationBody where
  | cultureTourism | veteransAffairs | planningResources | publicSecurity | cityManagement | other
def preservationDuty (body : PreservationBody) (withinRemit otherRelevant : Bool) : Bool :=
  withinRemit && (match body with | .other => otherRelevant | _ => true)
theorem preservationFollowsRemit (body : PreservationBody) (otherRelevant : Bool) :
    preservationDuty body false otherRelevant = false := rfl
example : preservationDuty .cultureTourism true false = true := rfl
example : preservationDuty .other true false = false := rfl

/- 原文
第十二条　在列入保护名录的红色文化资源保护范围内，不得从事下列行为:
1.  在旧址、遗址、故居、旧居上刻划、涂抹；
2.  擅自设置、刻划、涂抹、损毁、移动、拆除红色文化资源保护标志；
（三）倾倒、焚烧垃圾和其他废弃物；
（四）采石、采矿、挖沙、开荒、砍伐、取土；
（五）生产、储存或者使用易燃、易爆、腐蚀性等物品；
（六）擅自进行建设工程或者爆破、钻探、挖掘等作业；
（七）擅自改建、扩建、迁移、损毁、拆除旧址、遗址、故居、旧居；
（八）以歪曲、贬损、丑化等方式利用红色文化资源；
（九）其他影响、危害、破坏红色文化资源的行为。
-/

/- 列名资源保护范围内的民事行政禁止。刻划涂抹、擅动保护标志、处置废弃物、采挖砍伐、擅建、擅改遗址及贬损性使用等列举行为受到禁止。 -/
inductive Article12Case where
  | defaceSite
  | tamperSigns
  | dumpOrBurnWaste
  | extractOrClear
  | unauthorizedConstruction
  | alterProtectedSite
  | derogatoryUse
  | other
def heritageConductProhibited (c : Article12Case) (withinScope otherQualifies : Bool) : Bool :=
  let listed := match c with
    | .defaceSite => true
    | .tamperSigns => true
    | .dumpOrBurnWaste => true
    | .extractOrClear => true
    | .unauthorizedConstruction => true
    | .alterProtectedSite => true
    | .derogatoryUse => true
    | .other => otherQualifies
  withinScope && listed
theorem heritageConductProhibitedListed : heritageConductProhibited .defaceSite true false = true := rfl
example : heritageConductProhibited .derogatoryUse true false = true := rfl
example : heritageConductProhibited .other true false = false := rfl

/- 原文
第三十一条　本条例所称红色文化资源，是指五四运动以来，中国共产党领导团结各族人民在革命、建设、改革过程中形成的具有历史价值、教育意义、纪念意义的下列资源：
（一）"中共创建第一城"、"百团大战"、"七亘大捷"等重大事件、会议、战役的旧址、遗址、纪念设施或者场所等；
（二）重要人物的故居、旧居、活动地、墓地、殉难地和遗物、事迹等；
（三）重要文献、手稿、文电、报刊、声像资料和代表性实物等档案；
（四）其他具有代表性的红色文化资源。
-/

/- 资源定义。资源须具备历史时期、形成背景及原文所定价值或意义，并属于列举类别或有代表性的其他资源。 -/
inductive HeritageResource where
  | eventSite | personMaterial | archive | other
def qualifiesHeritage (category : HeritageResource)
    (sinceMayFourth historicalContext significance representative : Bool) : Bool :=
  sinceMayFourth && historicalContext && significance &&
    (match category with | .other => representative | _ => true)
theorem heritageNeedsContext (category : HeritageResource) (period significance representative : Bool) :
    qualifiesHeritage category period false significance representative = false := by
  cases period <;> rfl
example : qualifiesHeritage .archive true true true false = true := rfl
example : qualifiesHeritage .other true true true false = false := rfl

end LocalLaw.«山西省».«阳泉市».«阳泉市红色文化资源保护传承条例».Extra6
