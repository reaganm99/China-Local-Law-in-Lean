import Std

/- 《宁夏回族自治区社会信用条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区社会信用条例»

/- 原文
第三十九条　县级以上人民政府及其有关部门可以将无失信记录，且有下列守信记录之一的信用主体列为守信激励对象：
（一）有关部门实施信用分级分类监管确定的信用状况良好的；
（二）受到国家机关和有关组织表彰、奖励的；
（三）参与抢险救灾、见义勇为、社会公益、志愿服务、慈善捐助等，表现突出的；
（四）国家和自治区规定的其他可以列为守信激励对象的情形。
-/

/- 守信激励对象的信用记录条件。信用主体须无失信记录，并具有四类守信记录中的至少一类。 -/
def qualifiesForIncentive (dishonest goodCredit awarded outstanding other : Bool) : Bool :=
  !dishonest && (goodCredit || awarded || outstanding || other)

theorem dishonestRecordBarsIncentive (goodCredit awarded outstanding other : Bool) :
    qualifiesForIncentive true goodCredit awarded outstanding other = false := rfl

example : qualifiesForIncentive false false true false false = true := rfl
example : qualifiesForIncentive false false false false false = false := rfl

/- 原文
第五十五条　信用主体依法享有信用信息修复的权利。除法律、法规和国务院政策文件明确规定不可修复的情形外，信用主体主动履行义务、纠正失信行为、消除不利影响的，可以按照规定提出信用修复申请。
-/

/- 信用修复申请的实体前提。排除明确规定不得修复的情形后，还须具备主动履行义务、纠正失信行为和消除不利影响三个条件。 -/
def qualifiesToApplyForRepair (excluded performed corrected removedImpact : Bool) : Bool :=
  !excluded && performed && corrected && removedImpact

theorem expressExclusionBarsRepairApplication (performed corrected removedImpact : Bool) :
    qualifiesToApplyForRepair true performed corrected removedImpact = false := rfl

example : qualifiesToApplyForRepair false true true true = true := rfl
example : qualifiesToApplyForRepair false true true false = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区社会信用条例»
