import Std

/- 《泸州市违法建设治理条例》
泸州市人民代表大会常务委员会 · 施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市违法建设治理条例»

/- 原文
第一条　为了有效治理违法建设，维护城乡规划建设秩序，消除安全隐患，提高城乡人居环境质量，根据《中华人民共和国城乡规划法》《四川省城乡规划条例》和《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》等法律、法规，结合泸州市实际，制定本条例。
-/

/- 立法目的。列明治理违法建设、维护规划建设秩序、消除安全隐患和改善人居环境四项立法目的 -/
inductive ConstructionPurpose where
  | addressUnauthorizedWorks | preservePlanningOrder | removeSafetyHazards
  | improveLivingEnvironment | increaseRevenue
def statedConstructionPurpose : ConstructionPurpose → Bool
  | .increaseRevenue => false
  | _ => true
theorem revenue_not_stated_purpose : statedConstructionPurpose .increaseRevenue = false := rfl
example : statedConstructionPurpose .improveLivingEnvironment = true := rfl
example : statedConstructionPurpose .increaseRevenue ≠ true := by decide

/- 原文
第三条　本条例所称违法建设，是指违反城乡规划有关法律、法规规定的下列情形：
（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
（三）未经批准进行临时建设或者未按照批准内容进行临时建设的；
（四）临时建（构）筑物超过批准期限不拆除的；
（五）其他违反城乡规划管理规定的。
违法建（构）筑物违反城乡规划的事实持续存在的，属于违法建设的继续状态。
-/

/- 违法建设的定义。分别核验工程和乡村建设的相应许可证与内容、临时建设审批、逾期未拆和其他规划违法；违反规划的事实继续存在时认定为继续状态 -/
inductive PlanningCase where
  | permanentProject (hasPermit complies : Bool)
  | villageProject (hasPermit complies : Bool)
  | temporaryProject (hasApproval complies : Bool)
  | temporaryStructure (pastDeadline removed : Bool)
  | other (violatesPlanningRules : Bool)
def isUnauthorizedConstruction : PlanningCase → Bool
  | .permanentProject permit complies | .villageProject permit complies
  | .temporaryProject permit complies => !permit || !complies
  | .temporaryStructure overdue removed => overdue && !removed
  | .other violation => violation
def continuingUnauthorizedConstruction (work : PlanningCase) (violationPersists : Bool) : Bool :=
  isUnauthorizedConstruction work && violationPersists
theorem overdue_temporary_structure_is_unauthorized :
    isUnauthorizedConstruction (.temporaryStructure true false) = true := rfl
example : continuingUnauthorizedConstruction (.villageProject false true) true = true := rfl
example : isUnauthorizedConstruction (.temporaryStructure true true) = false := rfl

/- 原文
第十二条　市、县（区）人民政府有关部门应当按照下列分工，履行违法建设治理工作职责：
（一）住房和城乡建设行政主管部门对未依法领取建设工程规划许可证的建设工程，不得核发施工许可证；对附有违法建设的建设工程，不得通过综合竣工验收备案；对出租房屋严格登记备案审查，发现违法的建（构）筑物出租的，及时移交查处机关；对物业服务企业履行违法建设治理协助义务实行信用记分管理；
（二）城乡规划行政主管部门应当将安全防范设施建设设计要求纳入规划条件，对城乡规划实施情况进行监督检查，严格建设工程验线和规划核实，对附有违法建设的建设工程，不得通过规划核实；
（三）不动产登记机构对经查处机关依法认定附有违法建设的不动产，应当限制办理变更、转移、抵押登记手续；
（四）工商行政管理部门负责查处房地产开发企业、房地产权利人、房地产中介服务机构等在广告中出现可以擅自改变房屋结构、使用面积等虚假的宣传；
（五）公安机关负责查处在违法建设治理中妨碍执行公务、扰乱社会治安秩序等违法行为，依法追究法律责任；
（六）查处机关应当将违法建设查处认定结果书面通报相关部门，工商行政管理、食品药品监管、税务、文化、安全生产监督、公安、消防、人民防空等部门对以违法建设作为生产、经营场所的单位和个人，不得为其办理相关证照、登记或者备案手续。
-/

/- 第一项施工许可及第三项登记。无工程规划许可证不得核发施工许可证；经查处机关依法认定附有违法建设的不动产限制三类登记 -/
inductive RegistrationAction where
  | amendment | transfer | mortgage | initial
def constructionPermitBarred (hasPlanningPermit : Bool) : Bool := !hasPlanningPermit
def registrationRestricted (officialFinding : Bool) : RegistrationAction → Bool
  | .amendment | .transfer | .mortgage => officialFinding
  | .initial => false
theorem recognized_violation_restricts_mortgage : registrationRestricted true .mortgage = true := rfl
example : constructionPermitBarred false = true := rfl
example : registrationRestricted true .initial = false := rfl

/- 原文
第十七条　查处机关调查、处理违法建设时，可以采取下列措施：
（一）书面责令当事人停止建设或者限期改正；
（二）当事人拒不停止建设的，依法扣押施工工具、查封施工现场；仍不停止建设的，立即拆除继续建设部分的违法建（构）筑物；
（三）将违法建设书面告知供水、供电、供气企业，并抄告违法行为人；
（四）不动产附有违法建（构）筑物的，函告不动产登记机构，依法对不动产限制办理变更、转移、抵押登记手续，违法建（构）筑物依法查处并整改完毕的，函告不动产登记机构解除限制；
（五）在违法建（构）筑物所在地公示违法建设基本信息。
-/

/- 第四项登记函告。附有违法建构筑物时函告限制变更、转移和抵押登记，依法查处并整改完毕后函告解除 -/
inductive RegistryNotice where
  | none | restrict | lift
  deriving DecidableEq
def registryNotice (hasUnauthorizedStructure handledLawfully rectified : Bool) : RegistryNotice :=
  if !hasUnauthorizedStructure then .none
  else if handledLawfully && rectified then .lift
  else .restrict
theorem pending_rectification_keeps_restriction :
    registryNotice true true false = .restrict := rfl
example : registryNotice true true true = .lift := rfl
example : registryNotice true false true ≠ .lift := by decide

/- 原文
第十九条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的行为，除属于本条例第十八条规定的情形以外，均属无法采取改正措施消除影响规划实施的情形。
-/

/- 无法改正的判定。工程无规划许可证或未遵守其规定，且不属于第十八条例外时，归入无法采取改正措施消除影响的情形 -/
def incurableUnderArticle19 (hasPermit complies article18Applies : Bool) : Bool :=
  (!hasPermit || !complies) && !article18Applies
theorem article18_exception_excludes_incurability (hasPermit complies : Bool) :
    incurableUnderArticle19 hasPermit complies true = false := by
  cases hasPermit <;> cases complies <;> rfl
example : incurableUnderArticle19 true false false = true := rfl
example : incurableUnderArticle19 true true false = false := rfl

end LocalLaw.«四川省».«泸州市».«泸州市违法建设治理条例»


/- 《泸州市违法建设治理条例》
泸州市人民代表大会常务委员会 · 施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市违法建设治理条例».Extra20

/- 原文
第二十条　拆除未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的建（构）筑物，可能影响相邻建筑安全、损害无过错利害关系人合法权益或者对公共利益造成重大损害的等，属于不能拆除的情形。
-/

/- 违法建设不能拆除的认定。无规划许可证或不按许可证建设，且拆除可能产生列举损害的属于不能拆除 -/
def demolitionBarred (unpermittedOrNonconforming adjacentRisk innocentPartyHarm publicInterestMajorHarm : Bool) : Bool :=
  unpermittedOrNonconforming && (adjacentRisk || innocentPartyHarm || publicInterestMajorHarm)

theorem demolitionInnocentPartyException :
    demolitionBarred true false true false = true := by decide

example : demolitionBarred true false false true = true := by decide
example : demolitionBarred true false false false = false := by decide

/- 原文
第三十三条　属于本条例第二十条规定的情形，应当依法没收实物或违法收入，可以并处建设工程造价百分之十以下的罚款。
-/

/- 不能拆除时没收及可选罚款。第二十条情形依法没收实物或违法收入，可并处不超过工程造价百分之十的罚款 -/
def discretionaryConstructionFineWithinLimit (article20Applies : Bool) (cost fine : Nat) : Bool :=
  article20Applies && decide (0 < fine ∧ 10 * fine ≤ cost)

theorem constructionFineAtTenPercent :
    discretionaryConstructionFineWithinLimit true 1000 100 = true ∧
    discretionaryConstructionFineWithinLimit true 1000 101 = false := by decide

example : discretionaryConstructionFineWithinLimit true 1000 50 = true := by decide
example : discretionaryConstructionFineWithinLimit false 1000 50 = false := by decide

/- 原文
第四十一条　本条例自2017年5月1日起施行。
-/

/- 施行日。条例自2017年5月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def luzhouConstructionEffective (yyyymmdd : Nat) : Bool :=
  decide (20170501 ≤ yyyymmdd)

theorem luzhouConstructionEffectiveBoundary :
    luzhouConstructionEffective 20170501 = true ∧ luzhouConstructionEffective 20170430 = false := by decide

example : luzhouConstructionEffective 20170502 = true := by decide
example : luzhouConstructionEffective 20170429 = false := by decide

end LocalLaw.«四川省».«泸州市».«泸州市违法建设治理条例».Extra20
