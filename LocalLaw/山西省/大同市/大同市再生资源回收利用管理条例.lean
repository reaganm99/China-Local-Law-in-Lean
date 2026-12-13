import Std

/- 《大同市再生资源回收利用管理条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cafc002083a
-/

namespace LocalLaw.«山西省».«大同市».«大同市再生资源回收利用管理条例»

/- 原文
第十一条　再生资源回收站（点）应当符合下列要求:
（一）与环境卫生设施统一规划布局，不影响社区容貌;
（二）占地面积与回收业务相适应，地面硬化，便于运输；
（三）有围墙、顶棚等必要的防扩散、防渗漏设施，不影响社区环境；
（四）加强火源、电源安全管理，符合消防规定。
再生资源社区回收站（点）内只能对再生资源进行简单分类，应当做到日收日清，不得超时堆放，不得从事再生资源拆解、清洗等可能产生环境污染的加工业务。
-/

/- 再生资源社区回收站点内作业。社区站点内仅可简单分类，须日收日清，禁止超时堆放及可能产生环境污染的加工。 -/
def communityOperations (onlySimpleSorting clearedDaily overtimeStorage pollutingProcessing : Bool) : Prop :=
  onlySimpleSorting = true ∧ clearedDaily = true ∧ overtimeStorage = false ∧ pollutingProcessing = false

theorem sameDayClearingRequired {onlySimpleSorting clearedDaily overtimeStorage pollutingProcessing : Bool}
    (h : communityOperations onlySimpleSorting clearedDaily overtimeStorage pollutingProcessing) :
    clearedDaily = true ∧ overtimeStorage = false := ⟨h.2.1, h.2.2.1⟩

example : communityOperations true true false false := by unfold communityOperations; decide
example : ¬ communityOperations true true false true := by unfold communityOperations; decide

/- 原文
第十四条　生产列入国家强制回收名录的产品或者包装物的企业，应当对废弃的产品或者包装物负责回收。
对前款规定的废弃产品或者包装物，生产者委托销售者或者其他组织进行回收或者委托废物利用企业进行利用的，受托方应当依照有关法律、法规的规定和合同的约定负责回收。
企业对失去原效用的原材料应当自行回收，并进行分类、整理，合理堆放，杜绝二次污染。
-/

/- 企业处理失去原有效用的原材料。企业须自行回收、分类、整理、合理堆放，并杜绝二次污染。 -/
def spentMaterialsHandling (recoveredInternally sorted organized storedProperly secondaryPollution : Bool) : Prop :=
  recoveredInternally = true ∧ sorted = true ∧ organized = true ∧
    storedProperly = true ∧ secondaryPollution = false

theorem ownRecoveryWithoutSecondaryPollution
    {recoveredInternally sorted organized storedProperly secondaryPollution : Bool}
    (h : spentMaterialsHandling recoveredInternally sorted organized storedProperly secondaryPollution) :
    recoveredInternally = true ∧ secondaryPollution = false := ⟨h.1, h.2.2.2.2⟩

example : spentMaterialsHandling true true true true false := by unfold spentMaterialsHandling; decide
example : ¬ spentMaterialsHandling true true true false false := by unfold spentMaterialsHandling; decide

end LocalLaw.«山西省».«大同市».«大同市再生资源回收利用管理条例»
