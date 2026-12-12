import Std

/-!
《唐山市城市供水用水管理条例》 · 2020年6月7日通过，2020年9月24日河北省人大常委会批准，2020年9月28日公布
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1

第12条　新建、改建、扩建城市供水设施在投入使用或连接公共供水管网通水前，应清洗消毒并由有资质的机构检测合格。

模型适用于新建、改建、扩建的城市供水设施。输入表示在投入使用或连接城市公共供水管网通水前已完成的事项。
-/

namespace LocalLaw.«河北省».«唐山市».«城市供水用水»

/- 原文 · 第十二条（全文）
第十二条　新建、改建、扩建的城市供水设施，在投入使用或者与城市公共供水管网系统连接通水前，应当进行清洗消毒，并经具有相应资质的水质检测机构检测合格后，方可投入使用。
-/
def meetsPrerequisites (cleanedAndDisinfected qualifiedTestPassed : Bool) : Prop :=
  cleanedAndDisinfected = true ∧ qualifiedTestPassed = true

theorem missing_qualified_pass_precludes_readiness (cleanedAndDisinfected : Bool) :
    ¬ meetsPrerequisites cleanedAndDisinfected false := by
  intro meets
  cases meets.2

example : meetsPrerequisites true true := by unfold meetsPrerequisites; decide
example : ¬ meetsPrerequisites false true := by unfold meetsPrerequisites; decide
example : ¬ meetsPrerequisites true false := by unfold meetsPrerequisites; decide

end LocalLaw.«河北省».«唐山市».«城市供水用水»
