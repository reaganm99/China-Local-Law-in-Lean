import Std

/- 《台州市城市市容和环境卫生管理条例》
台州市人民代表大会常务委员会 · 索引公布日 2016-08-09
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810880750ea
-/

namespace LocalLaw.«浙江省».«台州市».«台州市城市市容和环境卫生管理条例»

/- 原文
第十九条　主要街道两侧和重点区域内尚未开发的村留用地，县级以上人民政府为了公共利益需要，可以建设临时绿地或者停车场。建设前有关部门应当与村民委员会或者村集体经济组织进行协商。
-/

/- 临时建设及建设前程序。县级以上政府基于公共利益，可在合资格的尚未开发村留用地建设临时绿地或停车场；建设前有关部门须与村委会或村集体经济组织协商 -/
def temporaryConstruction (countyOrAbove publicInterest eligibleLand eligibleProject
    villageCommitteeConsulted collectiveConsulted : Bool) : Bool :=
  countyOrAbove && publicInterest && eligibleLand && eligibleProject &&
    (villageCommitteeConsulted || collectiveConsulted)

theorem temporaryConstructionConditions (government interest land project committee collective : Bool) :
    temporaryConstruction government interest land project committee collective = true ↔
      government = true ∧ interest = true ∧ land = true ∧ project = true ∧
        (committee = true ∨ collective = true) := by
  simp [temporaryConstruction, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : temporaryConstruction true true true true false true = true := by decide
example : temporaryConstruction true true true true false false = false := by decide

/- 原文
第三十六条　禁止下列影响公共环境卫生的行为：
（一）随地吐痰、便溺；
（二）乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、塑料袋等废弃物；
（三）不即时清除饲养的宠物排放的粪便；
（四）乱倒垃圾、污水、粪便，乱扔动物尸体；
（五）将经营场所内的垃圾等废弃物清扫至公共场所；
（六）法律、法规规定的其他影响环境卫生的行为。
违反前款第一项至第三项规定的，可以处五十元罚款；违反第四项、第五项规定的，处二百元罚款。
-/

/- 第二款列明的五项罚款。第一至第三项可处五十元罚款，第四至第五项处二百元罚款；第六项不适用本款列明的两档罚款 -/
inductive Conduct36 where
  | spittingOrRelieving | littering | petWaste | dumping | sweeping | other
  deriving DecidableEq

def statedFine (conduct : Conduct36) : Option (Nat × Bool) :=
  match conduct with
  | .spittingOrRelieving | .littering | .petWaste => some (50, true)
  | .dumping | .sweeping => some (200, false)
  | .other => none

theorem fineSchedule (conduct : Conduct36) :
    (statedFine conduct = some (50, true) ↔
      conduct = .spittingOrRelieving ∨ conduct = .littering ∨ conduct = .petWaste) ∧
    (statedFine conduct = some (200, false) ↔ conduct = .dumping ∨ conduct = .sweeping) ∧
    (statedFine conduct = none ↔ conduct = .other) := by
  cases conduct <;> decide

example : statedFine .littering = some (50, true) := by decide
example : statedFine .sweeping ≠ some (50, true) := by decide

end LocalLaw.«浙江省».«台州市».«台州市城市市容和环境卫生管理条例»
