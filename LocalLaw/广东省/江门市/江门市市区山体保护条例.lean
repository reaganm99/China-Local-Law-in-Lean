import Std

/- 《江门市市区山体保护条例》
江门市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-04-02
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
-/

namespace LocalLaw.«广东省».«江门市».«江门市市区山体保护条例»

/- 原文
第五条　自然资源主管部门负责市区山体保护的规划管理，并对山体保护规划范围内采石、挖砂、取土及林地上的林木采伐、改变林地用途和破坏植被等行为进行监督管理。
城市管理综合执法部门负责对市区城镇开发边界内在山体保护规划范围非林地上破坏植被的行为进行监督管理，并根据城市综合执法职责，对违反山体保护的行为进行查处。
发展改革、公安、民政、财政、生态环境、住房城乡建设、交通运输、水利、农业农村、文化广电旅游体育、宗教、人防等主管部门，在各自职责范围内对山体保护实施监督管理。
-/

/- 前两款的破坏植被监督分工。保护规划内林地由自然资源主管部门监管；城镇开发边界内规划范围的非林地由城管综合执法部门监管 -/
inductive VegetationSupervisor where
  | naturalResources | urbanEnforcement | unspecified
  deriving DecidableEq

def responsibleForVegetationDamage
    (inPlan forest urbanBoundary : Bool) : VegetationSupervisor :=
  if inPlan && forest then .naturalResources
  else if inPlan && urbanBoundary then .urbanEnforcement
  else .unspecified

theorem non_forest_supervision_requires_urban_boundary :
    responsibleForVegetationDamage true false false = .unspecified := by decide

example : responsibleForVegetationDamage true true false = .naturalResources := by decide
example : responsibleForVegetationDamage true false true = .urbanEnforcement := by decide

/- 原文
第十六条　重点保护山体禁止建设区内不得开发建设。
重点保护山体限制建设区内不得建设与山体规划功能配套设施无关的项目，但以下情形除外：
（一）国家重大项目建设；
（二）军事国防、防灾减灾救灾、疫情防控等活动及其相关的必要设施修筑；
（三）必须且无法避让、符合县级以上国土空间规划的线性基础设施、通讯和防洪、供水设施建设；已有的合法水利、交通运输等设施运行维护改造。
涉及生态保护红线范围内的项目，按照生态保护红线有关规定管理。
-/

/- 第一二款非敏感例外。禁止区不得开发，限制区可建设配套项目、重大项目和满足条件的线性基础设施等 -/
def allowedUnderSelectedMountainRules
    (prohibited restricted compatible major linear necessary unavoidable conforms : Bool) : Bool :=
  !prohibited && (!restricted || compatible || major ||
    (linear && necessary && unavoidable && conforms))

theorem prohibited_zone_blocks_projects
    (restricted compatible major linear necessary unavoidable conforms : Bool) :
    allowedUnderSelectedMountainRules true restricted compatible major linear necessary
      unavoidable conforms = false := by rfl

example : allowedUnderSelectedMountainRules false true false false true true true true = true := by decide
example : allowedUnderSelectedMountainRules false true false false true true false true = false := by decide

/- 原文
第十七条　市区山体保护实行责任单位制度。山体权属单位或者管理单位是山体保护的责任单位。既有权属单位又有管理单位的，管理单位是责任单位。权属单位、管理单位之间另有约定的，从其约定。同一山体有多个权属单位的，各自负责权属范围内的山体保护工作。
-/

/- 责任主体优先顺序。有约定从约定；无约定时管理单位优先，其次权属单位 -/
def responsibleUnit (agreement manager owner : Option Nat) : Option Nat :=
  agreement.orElse (fun _ => manager.orElse (fun _ => owner))

theorem manager_prevails_without_agreement (manager owner : Nat) :
    responsibleUnit none (some manager) (some owner) = some manager := by rfl

example : (responsibleUnit (some 1) (some 2) (some 3) == some 1) = true := by decide
example : (responsibleUnit none (some 2) (some 3) == some 3) = false := by decide

/- 原文
第二十四条　违反本条例第十五条规定，在市区山体保护规划范围内有下列情形之一的，由有关部门按照以下情形处理；构成犯罪的，依法追究刑事责任：
（一）擅自采石、挖砂、取土的，由自然资源主管部门依照《中华人民共和国矿产资源法》等有关法律法规予以处理。致使森林、林木、林地受到毁坏的，由自然资源主管部门依照《中华人民共和国森林法》等有关法律法规予以处理。
（二）未取得建设工程规划许可证或者违反建设工程规划许可证规定进行建设的，由市人民政府指定的部门责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之五以上百分之十以下的罚款。
（三）随意倾倒、抛撒、堆放、填埋垃圾的，由市人民政府指定的部门按照职责依照相关法律法规予以处理。
（四）擅自采伐林木，在非指定区域内建造坟墓以及实施其他损害山体行为的，由自然资源、民政等主管部门依照相关法律法规予以处理。
（五）损毁、擅自移动界桩或者其他保护标识的，由有关主管部门责令恢复原状；构成违反治安管理行为的，依法给予治安管理处罚。
-/

/- 第二项所列罚款区间。罚款占建设工程造价百分之五至百分之十，含端点 -/
def withinConstructionFineRate (cost fine : Nat) : Bool :=
  decide (5 * cost ≤ 100 * fine ∧ 100 * fine ≤ 10 * cost)

theorem construction_fine_at_lower_boundary :
    withinConstructionFineRate 100 5 = true := by decide

example : withinConstructionFineRate 100 10 = true := by decide
example : withinConstructionFineRate 100 11 = false := by decide

end LocalLaw.«广东省».«江门市».«江门市市区山体保护条例»
