import Std

/- 《福州市寿山石资源保护办法》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285ad4641a33
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33
-/

namespace LocalLaw.«福建省».«福州市».«福州市寿山石资源保护办法»

/- 原文
第十二条　 
除按照国家规定可以转让的情形外，寿山石探矿权、采矿权不得转让。确需转让的，应当经国家规定的行政主管部门批准。禁止将探矿权、采矿权倒卖牟利。　 
-/

/- 探矿权和采矿权转让。转让须属于国家规定允许的情形、确需转让并经指定主管部门批准，禁止倒卖牟利 -/
def transferMeetsArticle12
    (permittedByNationalRules transferNeeded approved resaleForProfit : Bool) : Bool :=
  permittedByNationalRules && transferNeeded && approved && !resaleForProfit

theorem approvalDoesNotPermitResaleForProfit (nationalException transferNeeded : Bool) :
    transferMeetsArticle12 nationalException transferNeeded true true = false := by
  cases nationalException <;> cases transferNeeded <;> rfl

example : transferMeetsArticle12 true true true false = true := rfl
example : transferMeetsArticle12 true true false false = false := rfl

/- 原文
第十五条　 
违反本办法第七条规定，超过批准范围开采寿山石的，由福州市国土资源行政主管部门责令退回批准范围内开采，赔偿损失，没收越界开采的寿山石和违法所得；拒不退回批准范围内开采的，吊销采矿许可证，可以并处三万元以上五万元以下的罚款。
-/

/- 越界开采并拒不退回的并处罚款。违反第七条且超批准范围开采并拒不退回时，可以并处三万元以上五万元以下的罚款 -/
def article15FineAvailable
    (violatesArticle7 beyondApprovedArea refusesToReturn : Bool) (yuan : Nat) : Prop :=
  violatesArticle7 = true ∧ beyondApprovedArea = true ∧ refusesToReturn = true ∧
    30000 ≤ yuan ∧ yuan ≤ 50000

theorem refusalFineHasMinimum (violatesArticle7 beyondApprovedArea refusesToReturn : Bool)
    (yuan : Nat)
    (available : article15FineAvailable violatesArticle7 beyondApprovedArea refusesToReturn yuan) :
    30000 ≤ yuan :=
  available.2.2.2.1

example : article15FineAvailable true true true 50000 := by
  unfold article15FineAvailable
  decide

example : ¬ article15FineAvailable true true false 40000 := by
  unfold article15FineAvailable
  decide

end LocalLaw.«福建省».«福州市».«福州市寿山石资源保护办法»
