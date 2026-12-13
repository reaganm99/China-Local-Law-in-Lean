import Std

/- 《南宁市停车场管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2021-06-08，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市停车场管理条例»

/- 原文
第七条　市公安机关交通管理部门、自然资源、住房和城乡建设、市政园林、城市管理综合行政执法等有关部门按照各自职责，做好本条例的贯彻实施和宣传工作。
镇人民政府、街道办事处应当协助有关部门做好车辆停放的管理和宣传工作，指导村（居）民委员会、物业服务企业、停车场经营管理者开展停车场管理和服务工作。
-/

/- 第二款。镇街协助管理与宣传并指导基层主体 -/
def townshipSupport (management publicity guidance : Bool) : Bool :=
  management && publicity && guidance

theorem townshipSupportTest : townshipSupport true true true = true := by decide
example : townshipSupport true true true = true := by decide
example : townshipSupport true false true = false := by decide

/- 原文
第十五条　下列建筑物、场所进行改建、扩建的，应当按照现行配建标准建设停车场，确因客观条件限制无法建设的除外：
（一）火车站、客运码头、机场、公路客运站；
（二）体育场（馆）、影剧院、图书馆、医院、会展场所、旅游景点、商务办公楼以及对外承办行政事务的办公场所；
（三）建筑面积在5000平方米以上的商场、旅馆、餐饮、娱乐等经营性场所；
（四）建筑面积在5000平方米以上的住宅建设项目。
规划改造老旧居住区，在不违反规划且征得居民等同意的前提下，允许利用小区及周边存量土地建设停车场。
申请改变建筑物使用性质的，建筑物的停车场应当符合改变后建筑物的停车位配建指标，不符合的，不予批准。
-/

/- 第一款。列举公共场所改扩建须按现行标准配建，经营或住宅场所须达到五千平方米，客观无法建设除外 -/
def largeProjectParking (listedPublic commercialOrHousing renovation objectivelyImpossible : Bool)
    (squareMeters : Nat) : Bool :=
  renovation && !objectivelyImpossible &&
    (listedPublic || (commercialOrHousing && decide (5000 ≤ squareMeters)))

theorem largeProjectParkingAtThreshold :
    largeProjectParking false true true false 5000 = true := by decide
example : largeProjectParking false true true false 4999 = false := by decide
example : largeProjectParking true false true false 4999 = true := by decide
example : largeProjectParking true false true true 5000 = false := by decide

/- 原文
第十八条　利用道路、广场、绿地等场地的地下空间资源和人防工程建设公共停车场的，建设单位应当进行安全论证后，提出建设方案，并依法办理规划、土地、消防等手续。
依照前款规定建设公共停车场的，不得影响道路、广场、绿地、人防工程等原有设施的使用功能和安全。
-/

/- 第一款。利用所列地下空间建设公共停车场的行政手续 -/
def undergroundParkingProcedure (review plan planning land fireProcedure : Bool) : Bool :=
  review && plan && planning && land && fireProcedure

theorem undergroundParkingProcedureTest : undergroundParkingProcedure true true true true true = true := by decide
example : undergroundParkingProcedure true true true true true = true := by decide
example : undergroundParkingProcedure true false true true true = false := by decide

/- 原文
第十九条　在不能满足社会公众停车需求的区域，单位或者个人可以在不改变土地性质的情况下，利用待建土地、存量建设用地、边角空地等场所设置临时公共停车场。
利用政府储备土地、边角空地等地块建设临时公共停车场的，由市公安机关交通管理部门提出申请，应当征求有关部门意见后报市人民政府决定。
利用暂未开发利用的已出让或者划拨土地建设临时公共停车场的，可以由土地使用人或者管理人先向市公安机关交通管理部门申请，也可以由市公安机关交通管理部门直接向市人民政府申请，由市人民政府协调设置。
-/

/- 第一款。公众停车需求不足且保留土地性质时可利用所列场所设置临时公共停车场 -/
def temporaryParking (unmetDemand unchangedLandUse suitableSite : Bool) : Bool :=
  unmetDemand && unchangedLandUse && suitableSite

theorem temporaryParkingTest : temporaryParking true true true = true := by decide
example : temporaryParking true true true = true := by decide
example : temporaryParking true false true = false := by decide

/- 原文
第二十三条　经营性的公共停车场和专用停车场经营者应当依法办理市场主体设立登记或者经营范围变更登记、税务、价格等手续。有关审批部门应当将经营性的公共停车场和专用停车场相关信息即时通报公安机关交通管理部门。
经营性的公共停车场和专用停车场的经营者、停车位数量发生变更，或者因维修等原因暂停使用以及停止使用的，经营者应当及时将相关信息上传到停车信息管理系统。除特殊情况外，停止使用的，还应当在停止使用前三十日向社会公告。
-/

/- 第二款停用公告。经营性停车场停止使用且无特殊情况时应提前三十日公告 -/
def parkingClosureNotice (commercial closed exceptional : Bool) (daysBefore : Nat) : Bool :=
  !(commercial && closed && !exceptional) || decide (30 ≤ daysBefore)

theorem parkingClosureNoticeRequiresThirtyDays (daysBefore : Nat) :
    parkingClosureNotice true true false daysBefore = decide (30 ≤ daysBefore) := by rfl
example : parkingClosureNotice true true false 30 = true := by decide
example : parkingClosureNotice true true false 29 = false := by decide
example : parkingClosureNotice true true true 0 = true := by decide

/- 原文
第三十六条　消防车、救护车、工程救险车、军警车以及法律、法规规定应当免收机动车道路停车位使用费的车辆使用道路停车位的，免于支付道路停车位使用费。
-/

/- 道路停车费豁免。使用道路停车位的列举车辆及法定免收费车辆免缴使用费 -/
def roadParkingFeeExempt (roadSpace fire ambulance rescue militaryPolice statutory : Bool) : Bool :=
  roadSpace && (fire || ambulance || rescue || militaryPolice || statutory)

theorem roadParkingFeeExemptTest : roadParkingFeeExempt true false false true false false = true := by decide
example : roadParkingFeeExempt true false false true false false = true := by decide
example : roadParkingFeeExempt false true false false false false = false := by decide

/- 原文
第三十七条　发展改革、公安机关交通管理、市政园林等部门应当通过互联网、媒体等方式公布停车位区域、数量（面积）、收费时段、收费标准、收费主体等相关信息。
-/

/- 信息公布。公布位置、数量或面积、收费时段、标准及主体 -/
def parkingDisclosure (location capacity hours rate collector : Bool) : Bool :=
  location && capacity && hours && rate && collector

theorem parkingDisclosureTest : parkingDisclosure true true true true true = true := by decide
example : parkingDisclosure true true true true true = true := by decide
example : parkingDisclosure true true true true false = false := by decide

/- 原文
第四十六条　违反本条例第二十七条第五项规定，非残疾人驾驶或者乘坐的车辆占用无障碍停车位的，由公安机关交通管理部门责令立即改正；拒不改正的，处一百五十元罚款。
-/

/- 拒不改正罚款。违规占用无障碍位且拒不改正时处一百五十元罚款 -/
def accessibleSpaceFine (unlawful refusal : Bool) : Nat :=
  if unlawful && refusal then 150 else 0

theorem accessibleSpaceFineTest : accessibleSpaceFine true true = 150 := by decide
example : accessibleSpaceFine true true = 150 := by decide
example : accessibleSpaceFine true false = 0 := by decide

/- 原文
第四十八条　违反本条例第三十八条第六项规定，工作人员未佩戴统一标识或者工作牌证的，由公安机关交通管理部门或者城市管理综合行政执法部门按照各自权限责令限期改正，处二百元罚款。
-/

/- 标识佩戴处罚。工作人员在适用场所未佩戴统一标识或工作牌证时罚款二百元 -/
def staffBadgeFine (regulated identifiable : Bool) : Nat :=
  if regulated && !identifiable then 200 else 0

theorem staffBadgeFineTest : staffBadgeFine true false = 200 := by decide
example : staffBadgeFine true false = 200 := by decide
example : staffBadgeFine true true = 0 := by decide

/- 原文
第四十九条　违反本条例第四十条规定，设置车位锁、专用牌等妨碍道路停车位正常使用的障碍物的，由公安机关交通管理部门或者城市管理综合行政执法部门按照各自权限责令限期改正，恢复原状，处每车位每日三百元罚款；逾期不履行的，依法实施代履行。
-/

/- 按车位每日罚款。妨碍道路停车位使用的障碍物按每车位每日三百元计罚 -/
def parkingObstacleFine (spaces days : Nat) : Nat :=
  300 * spaces * days

theorem parkingObstacleFineTest : parkingObstacleFine 2 3 = 1800 := by decide
example : parkingObstacleFine 2 3 = 1800 := by decide
example : parkingObstacleFine 0 3 = 0 := by decide

/- 原文
第五十条　公安机关交通管理部门、城市管理综合行政执法部门等有关部门依法将违反本条例规定的行为纳入信用管理，实行联合惩戒。
-/

/- 信用管理及联合惩戒。有关部门依法将违反条例规定的行为纳入信用管理并实行联合惩戒 -/
def parkingCreditManagement (violation included jointDiscipline : Bool) : Bool :=
  !violation || (included && jointDiscipline)

theorem parkingCreditManagementRequiresBoth (included jointDiscipline : Bool) :
    parkingCreditManagement true included jointDiscipline = (included && jointDiscipline) := by rfl
example : parkingCreditManagement true true true = true := by decide
example : parkingCreditManagement true true false = false := by decide

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市停车场管理条例»
