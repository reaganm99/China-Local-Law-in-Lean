import Std

/- 《德州市优化营商环境条例》
德州市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
-/

namespace LocalLaw.«山东省».«德州市».«德州市优化营商环境条例»

/- 原文
第十九条　市、县（市、区）人民政府、人民法院应当建立企业破产"府院联动"机制，协调解决企业破产工作中的职工安置、资产处置、信用修复、涉税事项处理等重点难点问题。
-/

/- 企业破产府院联动。市、县级政府和人民法院应建立联动机制，协调企业破产重点难点事项 -/
def bankruptcyCoordinationRequired (coveredGovernment coveredCourt enterpriseBankruptcy keyIssue : Bool) : Bool :=
  (coveredGovernment || coveredCourt) && enterpriseBankruptcy && keyIssue

theorem coordinateBankruptcyIssues (government court bankruptcy issue : Bool)
    (actor : government = true ∨ court = true) (hb : bankruptcy = true) (hi : issue = true) :
    bankruptcyCoordinationRequired government court bankruptcy issue = true := by
  rcases actor with hg | hc <;> simp [bankruptcyCoordinationRequired, *, Bool.or_true]

example : bankruptcyCoordinationRequired false true true true = true := by decide
example : bankruptcyCoordinationRequired false true false true = false := by decide

/- 原文
第三十五条　市、县（市、区）人民政府有关部门应当按照职责依法落实监管责任，严格执行监管规则和标准，实现对市场主体监管全覆盖。
市场监管领域应当实行"双随机、一公开"监管，对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，应当依法依规开展全覆盖重点监管。
除法律、法规、规章另有规定外，同一部门对市场主体实施的多项检查，应当合并进行；多个部门对同一市场主体进行检查的，由同级司法行政部门协调，明确由一个部门组织实施联合检查。
实施行政执法检查，不得妨碍市场主体正常的生产经营活动。 
-/

/- 第三款前段。同一部门对市场主体实施的多项检查应当合并，法律、法规、规章另有规定的除外 -/
def combinedInspectionRequired (sameDepartment sameMarketEntity otherProvision : Bool)
    (inspectionCount : Nat) : Bool :=
  sameDepartment && sameMarketEntity && decide (2 ≤ inspectionCount) && !otherProvision

theorem combineSameDepartmentInspections (count : Nat) (otherProvision : Bool)
    (multiple : 2 ≤ count) (ordinaryRule : otherProvision = false) :
    combinedInspectionRequired true true otherProvision count = true := by
  simp [combinedInspectionRequired, multiple, ordinaryRule]

example : combinedInspectionRequired true true false 2 = true := by decide
example : combinedInspectionRequired true true true 2 = false := by decide
example : combinedInspectionRequired true true false 1 = false := by decide

end LocalLaw.«山东省».«德州市».«德州市优化营商环境条例»


/- 《德州市优化营商环境条例》
德州市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
-/

namespace LocalLaw.«山东省».«德州市».«德州市优化营商环境条例».Extra30

/- 原文
第三十条　市人民政府依托12345政务服务便民热线，归并优化全市各类政务服务热线，对市场主体有关营商环境的咨询和投诉举报实现"一号响应"、"一线连通"。
-/

/- 市人民政府归并优化全市政务服务热线及市场主体营商环境来电的响应。市政府应依托12345归并优化全市各类政务服务热线；市场主体有关营商环境的咨询、投诉、举报应实现一号响应、一线连通。 -/
inductive HotlineRequest where
  | inquiry | complaint | report | other

def cityHotlineDutySatisfied (reliesOn12345 consolidatedAndImproved : Bool) : Bool :=
  reliesOn12345 && consolidatedAndImproved

def hotlineRequestInScope (marketEntity businessEnvironment : Bool)
    (kind : HotlineRequest) : Bool :=
  marketEntity && businessEnvironment &&
    match kind with
    | .inquiry | .complaint | .report => true
    | .other => false

def hotlineResponseSatisfied (marketEntity businessEnvironment : Bool)
    (kind : HotlineRequest) (singleNumber connectedLine : Bool) : Bool :=
  !hotlineRequestInScope marketEntity businessEnvironment kind ||
    (singleNumber && connectedLine)

theorem businessReportNeedsConnectedLine :
    hotlineResponseSatisfied true true .report true false = false := rfl

example : hotlineResponseSatisfied true true .complaint true true = true := rfl
example : hotlineResponseSatisfied true true .inquiry false true = false := rfl
example : hotlineRequestInScope false true .report = false := rfl
example : cityHotlineDutySatisfied true true = true := rfl
example : cityHotlineDutySatisfied false true = false := rfl

end LocalLaw.«山东省».«德州市».«德州市优化营商环境条例».Extra30
