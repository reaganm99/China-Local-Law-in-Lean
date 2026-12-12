import Std

/- 《温州市瓯柑保护发展条例》
温州市人民代表大会常务委员会 · 索引公布日 2025-12-02，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
-/

namespace LocalLaw.«浙江省».«温州市».«温州市瓯柑保护发展条例»

/- 原文
第十条　本市对核心保护区、重点保护区实行长期保护，保持瓯柑种植规模和种植条件稳定。瓯柑种植生产所需要的设施用地，必须控制在规定范围内。
核心保护区内，除国家重大项目、防灾减灾项目、重要水利及保护设施项目、湿地保护项目等需要外，不得改变瓯柑种植功能。
重点保护区内，除市级以上重点建设项目需要外，不得改变瓯柑种植功能。
-/

/- 保护区种植功能变更。按保护区类型核对项目例外；核心区的其他适格项目以已确认的事实输入 -/
def changeException : Bool → Bool → Bool → Bool
  | true, coreException, _ => coreException
  | false, _, municipalKeyProject => municipalKeyProject

theorem keyZoneAcceptsMunicipalProject (coreException : Bool) :
    changeException false coreException true = true := rfl

example : changeException true true false = true := rfl
example : changeException true false true = false := rfl

/- 原文
第十一条　因本条例第十条规定的项目情形改变核心保护区、重点保护区瓯柑种植功能的，自然资源和规划主管部门应当将经批准减少的瓯柑种植面积和具体位置书面告知同级农业农村主管部门。
因前款规定的情形导致核心保护区、重点保护区瓯柑种植面积减少的，市、相关县（市、区）人民政府应当按照面积不减、种植条件不降的要求及时补足。
-/

/- 批准减少种植面积后的告知与补足。仅核对因面积减少而触发的及时补足要求；种植条件以是否降低的事实输入 -/
def replacementMeetsRequirements (lost replaced : Nat)
    (conditionsMaintained timely : Bool) : Prop :=
  lost ≤ replaced ∧ conditionsMaintained = true ∧ timely = true

theorem insufficientReplacementFails (lost replaced : Nat)
    (conditionsMaintained timely : Bool) (shortfall : replaced < lost) :
    ¬ replacementMeetsRequirements lost replaced conditionsMaintained timely :=
  fun meets => Nat.not_le_of_lt shortfall meets.1

example : replacementMeetsRequirements 5 5 true true := by
  unfold replacementMeetsRequirements
  decide

example : ¬ replacementMeetsRequirements 5 6 false true := by
  unfold replacementMeetsRequirements
  decide

end LocalLaw.«浙江省».«温州市».«温州市瓯柑保护发展条例»
