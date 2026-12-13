import Std

/- 《荆州市文明行为促进条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市文明行为促进条例»

/- 原文
第八条　公民应当维护公共环境卫生、爱护公共设施：
（一）不随地吐痰，不随地大小便，不乱扔果皮纸屑等废弃物，不乱发小广告；
（二）不在树木、地面、建筑物、构筑物等公共设施和文物古迹上刻画、涂写、张贴；
（三）开展广场舞等户外活动应当合理使用场地、器材和音响设施，不噪声扰民；
（四）不攀折花木，不占用、不毁坏公共绿地；
（五）不高空抛物。
-/

/- 第三项户外活动规范。户外活动应合理使用场地、器材、音响设施，且不得噪声扰民。 -/
def outdoorActivityCompliant (venue equipment audio disturbingNoise : Bool) : Bool :=
  venue && equipment && audio && !disturbingNoise

theorem disturbingNoiseFails :
    outdoorActivityCompliant true true true true = false := rfl

example : outdoorActivityCompliant true true true false = true := by decide
example : outdoorActivityCompliant true false true false = false := by decide

/- 原文
第三十九条　违反本条例规定，应当受到罚款行政处罚的，行为人可以向相关执法部门申请参加社会服务，经执法部门同意并完成相应社会服务的，可以依法从轻、减轻或者免除处罚。
-/

/- 社会服务后的裁量条件。对依法应受罚款的行为，经申请、执法部门同意并完成相应社会服务时，可以依法从轻、减轻或者免除处罚。 -/
def socialServiceReliefAvailable (fineApplicable applied approved completed : Bool) : Bool :=
  fineApplicable && applied && approved && completed

theorem approvalNeededForRelief (completed : Bool) :
    socialServiceReliefAvailable true true false completed = false := rfl

example : socialServiceReliefAvailable true true true true = true := by decide
example : socialServiceReliefAvailable true true true false = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市文明行为促进条例»
