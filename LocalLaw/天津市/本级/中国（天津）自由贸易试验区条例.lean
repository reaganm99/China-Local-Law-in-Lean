import Std

/- 《中国（天津）自由贸易试验区条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-09-27，施行日 2022-09-27
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
-/

namespace LocalLaw.«天津市».«中国（天津）自由贸易试验区条例»

/- 原文
第二十九条　在自贸试验区内注册的快递物流企业符合规定条件的，经市邮政管理部门批准，可以从事国际快递业务经营。
自贸试验区支持经营国际快递业务的企业通过自营、合资、并购和联盟等方式拓展国际寄递物流网络，增强服务跨境电商能力。
-/

/- 第一款国际快递业务经营。对自贸试验区内注册的快递物流企业，经营许可条件包括符合规定条件并经市邮政管理部门批准 -/
def internationalExpressConditions (zoneRegistration prescribedConditions postalApproval : Bool) : Bool :=
  zoneRegistration && prescribedConditions && postalApproval

theorem internationalExpressAfterApproval (approved : Bool) :
    internationalExpressConditions true true approved = approved := by
  cases approved <;> rfl

example : internationalExpressConditions true true true = true := rfl
example : internationalExpressConditions true false true = false := rfl

end LocalLaw.«天津市».«中国（天津）自由贸易试验区条例»
