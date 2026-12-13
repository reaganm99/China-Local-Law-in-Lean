import Std

/- 《茂名市新业态经营场所消防安全管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2025-08-08，施行日 2025-11-09
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市新业态经营场所消防安全管理条例»

/- 原文
第三条　市、区（县级市）人民政府负责统筹协调新业态经营场所消防安全管理工作，及时研究解决本行政区域内新业态经营场所的重大问题。
经济功能区管理委员会按照职责做好本经济功能区内新业态经营场所的消防安全管理工作。
镇人民政府、街道办事处应当履行法律法规以及国家、省和本市有关规定明确的消防安全工作职责，组织处理辖区内新业态经营场所消防安全管理事务，加强消防安全网格化管理和消防安全检查，协助灭火救援、火灾事故调查和善后处理相关工作，指导村（居）民委员会开展群众性消防安全工作。
-/

/- 第一款。市、区（县级市）人民政府须统筹协调，并及时研究解决本辖区重大问题。 -/
def governmentFireGovernance (coordinates majorLocalIssue addressedPromptly : Bool) : Bool :=
  coordinates && (!majorLocalIssue || addressedPromptly)

theorem coordination_does_not_replace_resolution (prompt : Bool) :
    governmentFireGovernance true true prompt = prompt := by
  simp [governmentFireGovernance]

example : governmentFireGovernance true false false = true := by decide
example : governmentFireGovernance true true false = false := by decide

/- 原文
第四条　应急管理部门对新业态经营场所消防安全工作实施监督管理。
消防救援机构对新业态经营场所消防安全工作具体实施监督管理，负责新业态经营场所消防救援、组织指导火灾预防、消防监督执法和火灾事故调查处理有关工作。
公安机关协助维护新业态经营场所消防救援现场秩序和保护火灾事故现场，依法查处职权范围内的消防违法行为。
住房和城乡建设主管部门依法实施新业态经营场所的消防设计审查、消防验收、备案和抽查。
发展和改革、教育、科技、民政、人力资源和社会保障、自然资源、生态环境、文化广电旅游体育、卫生健康、市场监督管理、城市管理和综合执法等有关部门在各自职责范围内，依法做好新业态经营场所的消防安全工作。
-/

/- 第四款。住房城乡建设主管部门依法实施消防设计审查、消防验收、备案和抽查。 -/
def housingDepartmentActions (designReview acceptance filing spotChecks : Bool) : Bool :=
  designReview && acceptance && filing && spotChecks

theorem spot_checks_remain_required (checks : Bool) :
    housingDepartmentActions true true true checks = checks := by
  simp [housingDepartmentActions]

example : housingDepartmentActions true true true true = true := by decide
example : housingDepartmentActions true true false true = false := by decide

/- 原文
第十条　新业态经营场所的经营者应当履行下列消防安全责任：
（一）落实消防安全责任制；
（二）按照国家标准、行业标准配置消防设施和器材、设置消防安全标志，并定期组织检测、维修和保养，确保完好有效；
（三）对按规定配置的建筑消防设施每年至少进行一次全面检测，确保完好有效，检测记录存档备查；
（四）组织防火检查，落实火灾隐患整改；
（五）针对经营场所特点制定灭火和应急疏散预案，组织消防演练；
（六）在经营场所的显著位置公示消防安全注意事项、火灾逃生和应急疏散路线，并保障安全出口、疏散通道、消防车通道畅通；
（七）按照消防技术标准设置防火防烟分区、防火间距；
（八）法律、法规规定的其他消防安全责任。
-/

/- 第（三）项。按规定配置的建筑消防设施至少每年全面检测一次，确保完好有效，检测记录应存档备查。 -/
def annualInspection (fullTests : Nat) (operational archived : Bool) : Bool :=
  decide (1 ≤ fullTests) && operational && archived

theorem empty_inspection_year_fails (operational archived : Bool) :
    annualInspection 0 operational archived = false := by
  simp [annualInspection]

example : annualInspection 1 true true = true := by decide
example : annualInspection 2 true false = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市新业态经营场所消防安全管理条例»


/- 《茂名市新业态经营场所消防安全管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2025-08-08，施行日 2025-11-09
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市新业态经营场所消防安全管理条例».Extra16

/- 原文
第十六条　露营基地的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：
（一）保障消防供水，消防设施、器材设置在显著位置，其数量与露营基地的类型、规模相适应；
（二）加强对燃放烟花、篝火、烧烤、野炊等活动使用明火的管理，在使用明火的区域配备灭火器等消防设施；
（三）明确告知露营者用火、用电、用油、用气安全要求；
（四）国家、省和本市规定的其他消防安全责任。
-/

/- 第三项的告知义务。露营基地经营者须向露营者明确告知用火、用电、用油及用气安全要求 -/
def camperSafetyNotice (fire electricity oil gas : Bool) : Bool :=
  fire && electricity && oil && gas

theorem gasNoticeRequired (gas : Bool) :
    camperSafetyNotice true true true gas = gas := rfl

example : camperSafetyNotice true true true true = true := by decide
example : camperSafetyNotice true true true false = false := by decide

/- 原文
第二十四条　除法律、法规、规章明确禁止的情形外，对新业态经营场所的经营者实行包容审慎监管， 在合理期限内优先采取教育提醒、劝导示范、行政指导等柔性执法方式。
-/

/- 柔性执法的例外和期限。除法律法规规章明确禁止的情形外，对新业态经营场所经营者在合理期限内优先采取柔性执法 -/
def flexibleEnforcementPriority (coveredOperator explicitLegalBan withinReasonableTime : Bool) : Bool :=
  coveredOperator && !explicitLegalBan && withinReasonableTime

theorem explicitLegalBanExceptsPriority (covered withinTime : Bool) :
    flexibleEnforcementPriority covered true withinTime = false := by
  cases covered <;> rfl

example : flexibleEnforcementPriority true false true = true := by decide
example : flexibleEnforcementPriority true true true = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市新业态经营场所消防安全管理条例».Extra16
