import Std

/- 《河北省大运河文化遗产保护利用条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
-/

namespace LocalLaw.«河北省».«本级».«河北省大运河文化遗产保护利用条例»

/- 原文
第十九条　北运河、南运河、卫运河、卫河河道两岸各两千米范围划定为管控区。
保护范围和建设控制地带以外的管控区的开发利用，应当依照国家《大运河文化保护传承利用规划纲要》的规定进行，遵守文化遗产保护、国土空间管控、生态环境保护等要求，并与大运河文化遗产及其历史风貌相适应。
-/

/- 两岸管控区及第二款适用范围。四条列明河道任一岸距岸不超过两千米划入管控区；第二款以区内开发利用且在保护范围和建设控制地带之外为条件 -/
inductive CanalRiver
  | northCanal | southCanal | weiCanal | weiRiver | other
  deriving DecidableEq

def listedCanalRiver : CanalRiver → Prop
  | .other => False
  | _ => True

def canalControlZone (river : CanalRiver) (distanceMetres : Nat) : Prop :=
  listedCanalRiver river ∧ distanceMetres ≤ 2000

def article19Applies (river : CanalRiver) (distanceMetres : Nat)
    (developingOrUsing withinProtection withinConstructionControl : Prop) : Prop :=
  canalControlZone river distanceMetres ∧ developingOrUsing ∧
    ¬ withinProtection ∧ ¬ withinConstructionControl

theorem distance_le_of_article19Applies {river : CanalRiver} {distanceMetres : Nat}
    {developingOrUsing withinProtection withinConstructionControl : Prop}
    (h : article19Applies river distanceMetres developingOrUsing withinProtection
      withinConstructionControl) : distanceMetres ≤ 2000 :=
  h.1.2

example : article19Applies .weiCanal 2000 True False False := by
  unfold article19Applies canalControlZone listedCanalRiver
  decide

example : ¬ article19Applies .weiCanal 2001 True False False := by
  unfold article19Applies canalControlZone listedCanalRiver
  decide

example : ¬ article19Applies .weiCanal 2000 True False True := by
  unfold article19Applies canalControlZone listedCanalRiver
  decide

/- 原文
第四十八条　大运河沿线旅游景区、景点的经营单位或者个人应当集中收集处理污水和垃圾，禁止随意排放污水、弃置和堆放垃圾；加强对游客文明行为的宣传教育，禁止随意丢弃垃圾。
-/

/- 沿线景区景点经营者的污水和垃圾处理。分别检查污水和垃圾的集中收集处理、有无随意排放污水或弃置堆放垃圾，以及是否开展游客文明行为宣传教育 -/
def article48OperatorCompliance (centralWastewater centralGarbage
    dischargesArbitrarily dumpsGarbageArbitrarily educatesVisitors : Bool) : Bool :=
  centralWastewater && centralGarbage && !dischargesArbitrarily &&
    !dumpsGarbageArbitrarily && educatesVisitors

theorem education_of_article48OperatorCompliance
    {water garbage discharge dump education : Bool}
    (h : article48OperatorCompliance water garbage discharge dump education = true) :
    education = true := by
  cases education <;> simp_all [article48OperatorCompliance]

example : article48OperatorCompliance true true false false true = true := by decide
example : article48OperatorCompliance true true false false false = false := by decide
example : article48OperatorCompliance true true true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省大运河文化遗产保护利用条例»
