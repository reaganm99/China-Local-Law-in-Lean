import Std

/- 《天津市档案条例》
天津市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
-/

namespace LocalLaw.«天津市».«天津市档案条例»

/- 原文
第三十三条　经开放审核到期不宜开放的档案，由国家档案馆报同级档案主管部门同意，可以延期向社会开放。
延期向社会开放档案的具体标准和范围，由国家档案馆结合职责权限和馆藏档案实际，会同档案形成单位或者移交单位依法依规确定。
-/

/- 国家档案馆延期开放的条件。国家档案馆经开放审核认定档案到期不宜开放并报经同级档案主管部门同意后，可以延期开放 -/
def article33MayDefer (unsuitableOnReview approvedByPeerAuthority : Bool) : Bool :=
  unsuitableOnReview && approvedByPeerAuthority

theorem reviewWithoutConsentInsufficient (unsuitableOnReview : Bool) :
    article33MayDefer unsuitableOnReview false = false := by
  cases unsuitableOnReview <;> rfl

example : article33MayDefer true true = true := rfl
example : article33MayDefer false true = false := rfl
example : article33MayDefer true false = false := rfl

end LocalLaw.«天津市».«天津市档案条例»
