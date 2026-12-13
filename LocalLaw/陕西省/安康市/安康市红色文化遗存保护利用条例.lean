import Std

/- 《安康市红色文化遗存保护利用条例》
安康市人民代表大会常务委员会 · 索引公布日 2025-08-04，施行日 2025-09-30
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
-/

namespace LocalLaw.«陕西省».«安康市».«安康市红色文化遗存保护利用条例»

/- 原文
第二十条　在红色文化遗存的保护范围内，禁止下列行为：
（一）进行其他建设工程或者爆破、钻探、挖掘等作业，但是依法经过批准的除外；
（二）在本体和保护设施、标志、界碑上刻划、涂污、涂画、张贴；
（三）排放污水、堆放垃圾及其他废弃物、挖砂取土取石；
（四）生产、存储易燃易爆、放射性、腐蚀性等危险物品；
（五）设置和红色文化遗存环境风貌明显不符的户外广告设施和标志标识；
（六）侵占红色文化遗存的土地和设施；
（七）实施其他有损红色文化遗存安全、环境风貌和纪念氛围的行为。
-/

/- 保护范围内禁止行为第（二）（三）（五）（六）项。保护范围内禁止涂刻张贴、排污弃废和取砂土石、设置明显不符的户外广告设施和标识及侵占土地设施 -/
def prohibitedInHeritageArea (inArea defacing dischargeOrExtraction mismatchedSign encroachment : Bool) : Bool :=
  inArea && (defacing || dischargeOrExtraction || mismatchedSign || encroachment)

theorem protectionAreaBan (inArea defacing dischargeOrExtraction mismatchedSign encroachment : Bool) :
    prohibitedInHeritageArea inArea defacing dischargeOrExtraction mismatchedSign encroachment = true ↔
      inArea = true ∧ (defacing = true ∨ dischargeOrExtraction = true ∨
        mismatchedSign = true ∨ encroachment = true) := by
  simp [prohibitedInHeritageArea, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : prohibitedInHeritageArea true false false true false = true := by decide
example : prohibitedInHeritageArea false true true true true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市红色文化遗存保护利用条例»
