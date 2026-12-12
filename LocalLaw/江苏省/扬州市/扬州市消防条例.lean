import Std

/- 《扬州市消防条例》
扬州市人民代表大会常务委员会 · 索引公布日 2026-01-28，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市消防条例»

/- 原文
第二十八条　扬州古城内道路沿线应当按照消防技术规范要求设置市政消火栓，其建设和维护管理由供水单位负责，所需资金由属地人民政府承担。
市政消火栓附近应当设置装有消火栓扳手、水枪、水带和手抬机动泵等消防器材的应急消防器材箱。
-/

/- 扬州古城内道路沿线市政消火栓的建设维护及经费责任。供水单位负责建设和维护管理，属地人民政府承担所需资金 -/
inductive HydrantActor where
  | waterSupplier | territorialGovernment | other
  deriving BEq

def article28Allocation (construction maintenance funding : HydrantActor) : Bool :=
  construction == .waterSupplier && maintenance == .waterSupplier &&
    funding == .territorialGovernment

theorem hydrantAllocationRequiresBothActors
    (construction maintenance funding : HydrantActor)
    (valid : article28Allocation construction maintenance funding = true) :
    construction = .waterSupplier ∧ maintenance = .waterSupplier ∧ funding = .territorialGovernment := by
  cases construction <;> cases maintenance <;> cases funding <;>
    first | exact ⟨rfl, rfl, rfl⟩ | cases valid

example : article28Allocation .waterSupplier .waterSupplier .territorialGovernment = true := by decide
example : article28Allocation .waterSupplier .territorialGovernment .waterSupplier = false := by decide

/- 原文
第三十二条　明清历史城区内应当按照规定设置应急避难场所，疏散通道应当设置应急导向标识系统，在街区主要出入口附近或者行人需要选择行进方向的主要路口附近设置街区导向图和避难场所导向图。
-/

/- 明清历史城区内街区导向图和避难场所导向图设置地点。该款要求在街区主要出入口附近或需要选择行进方向的主要路口附近设置两种导向图 -/
def article32MapPosting (nearMainEntrance nearDecisionJunction streetMap refugeMap : Bool) : Bool :=
  (nearMainEntrance || nearDecisionJunction) && streetMap && refugeMap

theorem mapPostingRequiresBothMaps
    (entrance junction streetMap refugeMap : Bool)
    (posting : article32MapPosting entrance junction streetMap refugeMap = true) :
    streetMap = true ∧ refugeMap = true := by
  simp [article32MapPosting] at posting
  exact ⟨posting.1.2, posting.2⟩

example : article32MapPosting false true true true = true := by decide
example : article32MapPosting true false true false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市消防条例»
