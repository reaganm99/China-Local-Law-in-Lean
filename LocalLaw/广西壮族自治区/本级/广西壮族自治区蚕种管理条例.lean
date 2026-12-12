import Std

/- 《广西壮族自治区蚕种管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区蚕种管理条例»

/- 原文
第十四条　申请从事蚕种生产（经营）的，由自治区人民政府农业农村主管部门核发蚕种生产（经营）许可证；申请从事蚕种经营的，由所在地县级人民政府农业农村主管部门核发蚕种经营许可证。
受理申请的部门应当自收到申请之日起二十个工作日内决定是否核发蚕种生产、经营许可证；不予核发的，应当书面说明理由并及时告知申请人。
蚕种生产、经营许可证有效期为三年，许可证的延续、变更依照有关法律法规办理。
-/

/- 第十四条第二款。作出核发决定的期限为收到申请之日起二十个工作日。拒绝核发时还须书面说明理由并及时告知。 -/
def article14DecisionProcedure (workingDays : Nat)
    (issued writtenReasons timelyNotice : Bool) : Bool :=
  decide (workingDays ≤ 20) && (issued || (writtenReasons && timelyNotice))

theorem article14_timely_denial_needs_written_reasons :
    article14DecisionProcedure 20 false false true = false := by decide

example : article14DecisionProcedure 20 false true true = true := by decide
example : article14DecisionProcedure 21 true false false = false := by decide

/- 原文
第二十六条　县级以上人民政府农业农村主管部门应当会同市场监督管理、司法行政等有关部门建立蚕种和商品小蚕质量纠纷调解机制，协商解决质量纠纷。当事人不愿意协商调解的，可以申请仲裁机构仲裁，或者依法向人民法院起诉。
-/

/- 第二十六条第二句。当事人不愿协商调解时，可以申请仲裁或者依法起诉。 -/
inductive Article26Route where
  | arbitration
  | litigation

def article26RouteAvailable (mediationDeclined lawfulFiling : Bool) :
    Article26Route → Bool
  | .arbitration => mediationDeclined
  | .litigation => mediationDeclined && lawfulFiling

theorem article26_litigation_if_mediation_declined :
    article26RouteAvailable true true .litigation = true := by decide

example : article26RouteAvailable true false .arbitration = true := by decide
example : article26RouteAvailable true false .litigation = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区蚕种管理条例»
