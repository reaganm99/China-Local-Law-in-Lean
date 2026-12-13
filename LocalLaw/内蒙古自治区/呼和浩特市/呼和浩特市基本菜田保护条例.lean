import Std

/- 《呼和浩特市基本菜田保护条例》
呼和浩特市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282dd8b6712c
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市基本菜田保护条例»

/- 原文
第十九条　基本菜田被征用、占用前，应当按照“先补后占、占一补一”的原则，由市和旗县区人民政府负责在同等级的后备菜田中补足。
-/

/- 基本菜田征用、占用前的补足。同等级后备菜田须在占用之前补足，补充面积至少等于所占面积。 -/
def replacementComplies
    (occupiedArea replacementArea : Nat) (prior sameGrade : Bool) : Prop :=
  prior = true ∧ sameGrade = true ∧ occupiedArea ≤ replacementArea

theorem replacementAreaEnough {occupied replacement : Nat} {prior grade : Bool}
    (h : replacementComplies occupied replacement prior grade) : occupied ≤ replacement :=
  h.2.2

example : replacementComplies 12 12 true true := by
  unfold replacementComplies
  decide

example : ¬ replacementComplies 12 15 false true := by
  unfold replacementComplies
  decide

example : ¬ replacementComplies 12 11 true true := by
  unfold replacementComplies
  decide

/- 原文
第二十一条　基本菜田生产环境受法律保护，任何单位和个人应当遵守下列规定:
（一）禁止侵占或者损坏基本菜田的基础设施；
（二）禁止在基本菜田中使用国家明令禁用的农药等化学投入品；
（三）禁止占用基本菜田建窑、建坟、发展林果业和挖塘养鱼或者擅自建房、挖砂、采石、采矿、取土；
（四）禁止向基本菜田和灌溉渠系内倾倒或者排放有害物质；
（五）禁止破坏基本菜田的其他活动。
-/

/- 第二十一条第一项与第四项。禁止侵占或损坏基本菜田基础设施，也禁止向基本菜田或灌溉渠系倾倒或排放有害物质。 -/
def selectedEnvironmentalProhibition
    (encroaches infrastructureDamage harmfulDisposal targetsField targetsCanal : Bool) : Prop :=
  encroaches = true ∨ infrastructureDamage = true ∨
    (harmfulDisposal = true ∧ (targetsField = true ∨ targetsCanal = true))

theorem canalDischargeProhibited {encroaches damage field : Bool} :
    selectedEnvironmentalProhibition encroaches damage true field true :=
  Or.inr (Or.inr ⟨rfl, Or.inr rfl⟩)

example : selectedEnvironmentalProhibition false true false false false := by
  unfold selectedEnvironmentalProhibition
  decide

example : ¬ selectedEnvironmentalProhibition false false false true true := by
  unfold selectedEnvironmentalProhibition
  decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市基本菜田保护条例»
