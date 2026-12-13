import Std

/- 《攀枝花市城市绿化条例》
攀枝花市人民代表大会常务委员会 · 索引公布日 2017-12-05，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市城市绿化条例»

/- 原文
第十八条　城市建成区内，除绿化用地外的其他空置土地，因特殊情况暂不开发使用的，鼓励土地使用权人进行临时绿化。
-/

/- 临时绿化的鼓励条件。城市建成区内除绿化用地外的空置土地因特殊情况暂不开发使用时，鼓励土地使用权人开展临时绿化。 -/
def TemporaryGreeningEncouraged (rightHolder : Bool) (builtUp : Bool) (vacant : Bool) (greeningLand : Bool) (specialTemporaryNonUse : Bool) : Bool :=
  rightHolder && builtUp && vacant && !greeningLand && specialTemporaryNonUse

theorem temporaryGreeningEncouragedBoundary : TemporaryGreeningEncouraged true true true true true = false := by decide

example : TemporaryGreeningEncouraged true true true true true = false := by decide
example : TemporaryGreeningEncouraged true true true false true = true := by decide

/- 原文
第二十八条　违反本条例第十六条第二款、第三款规定，由城市绿化主管部门责令限期补报或者改正；逾期未完成的，按照下列规定处罚：
（一）建设单位未按规定报送绿化工程竣工验收资料的，处五千元以上二万元以下罚款；
（二）建设单位未在建设项目的显著位置公示绿地平面图的，处五千元以上二万元以下罚款。
-/

/- 第一项竣工验收资料罚款。建设单位未按规定报送竣工验收资料，经责令限期补报后逾期未完成的，处五千元以上二万元以下罚款。 -/
def acceptanceFineInRange (reportMissing ordered overdueIncomplete : Bool)
    (yuan : Nat) : Bool :=
  reportMissing && ordered && overdueIncomplete && decide (5000 ≤ yuan ∧ yuan ≤ 20000)

theorem acceptanceFineEndpoints :
    acceptanceFineInRange true true true 5000 = true ∧
    acceptanceFineInRange true true true 20000 = true := by decide

example : acceptanceFineInRange true true true 10000 = true := by decide
example : acceptanceFineInRange true true true 20001 = false := by decide
example : acceptanceFineInRange true true false 10000 = false := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市城市绿化条例»
