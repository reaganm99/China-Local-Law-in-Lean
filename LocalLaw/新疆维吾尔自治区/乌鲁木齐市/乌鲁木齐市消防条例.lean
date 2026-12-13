import Std

/- 《乌鲁木齐市消防条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2024-12-14，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市消防条例»

/- 原文
第三条　消防工作坚持人民至上、生命至上，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，建立健全社会化的消防工作网络。
-/

/- 消防工作的组织原则。政府统一领导，部门依法监管，单位全面负责，公民积极参与。 -/
inductive Participant where
  | government | department | organization | citizen
inductive Role where
  | leadership | lawfulOversight | fullResponsibility | participation
  deriving DecidableEq

def role : Participant → Role
  | .government => .leadership
  | .department => .lawfulOversight
  | .organization => .fullResponsibility
  | .citizen => .participation

theorem publicBodiesHaveDistinctRoles : role .government ≠ role .department := by decide

example : role .organization = .fullResponsibility := by decide
example : role .citizen ≠ .lawfulOversight := by decide

/- 原文
第九条　市政公共消防设施实行专用制度，除灭火救援、消防训练外，任何单位和个人不得擅自使用。
市政公共消防设施管理部门应当对市政公共消防设施进行统一编号并建立档案，负责公共消防设施维护管理的单位应当定期对市政公共消防设施进行检查，发现公共消防设施无法正常供水的，应当书面告知供水单位协同进行维护。
-/

/- 市政公共消防设施档案管理。管理部门统一编号并建立档案，维护管理单位定期检查。 -/
def recordDutiesMet (uniformlyNumbered archiveEstablished : Bool) : Bool :=
  uniformlyNumbered && archiveEstablished

theorem numberingAloneIsInsufficient : recordDutiesMet true false = false := rfl

example : recordDutiesMet true true = true := rfl
example : recordDutiesMet false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐市消防条例»
