import Std

/- 《阿拉尔经济技术开发区条例》
新疆维吾尔自治区人民代表大会常务委员会 · 国家库快照版本 2c90e5b96c128b4c016d804fc6062ec4
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«阿拉尔经济技术开发区条例»

/- 原文
第十条　开发区财政纳入阿拉尔市财政预算管理，实行独立核算，条件成熟可以设立国库。
开发区财政收入，除按有关规定上缴外，应当用于开发区的基础设施建设和对引进的重大项目、企业科技进步、自主创新、人才引进等扶持鼓励。
-/

/- 开发区财政收入支出。按规定上缴的收入除外，其余用于开发区基础设施建设和规定的扶持鼓励事项。 -/
def revenueUseCompliant (remitted infrastructure designatedSupport : Bool) : Bool :=
  remitted || infrastructure || designatedSupport

theorem unremittedRevenueRequiresDesignatedUse :
    revenueUseCompliant false false false = false := rfl

example : revenueUseCompliant false true false = true := rfl
example : revenueUseCompliant false false false = false := rfl

/- 原文
第十九条　开发区内的企业变更、歇业或者终止经营，应当履行工商、税务等相关手续，并向管委会备案。
-/

/- 开发区企业经营状态变动。企业变更、歇业或者终止经营，须履行工商、税务等相关手续并向管委会备案。 -/
def operationChangeCompliant
    (changed suspended terminated procedures filed : Bool) : Bool :=
  !(changed || suspended || terminated) || (procedures && filed)

theorem businessChangeRequiresFiling (changed suspended terminated : Bool)
    (trigger : (changed || suspended || terminated) = true) :
    operationChangeCompliant changed suspended terminated true false = false := by
  simp [operationChangeCompliant, trigger]

example : operationChangeCompliant false true false true true = true := rfl
example : operationChangeCompliant false false true true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«阿拉尔经济技术开发区条例»
