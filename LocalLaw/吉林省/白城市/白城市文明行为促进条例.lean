import Std

/- 《白城市文明行为促进条例》
白城市人民代表大会常务委员会 · 索引公布日 2020-03-26，施行日 2020-03-26
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
-/

namespace LocalLaw.«吉林省».«白城市».«白城市文明行为促进条例»

/- 原文
第三十条　市、县（市、区）人民政府应当根据法律法规规定划定禁止吸烟场所，经营者或者管理者应当在区域内设置明显禁止吸烟标志。
-/

/- 禁烟场所标志设置。政府按法律法规划定禁烟场所，经营者或管理者在区域内设置明显禁烟标志。 -/
def NoSmokingSignRequired (designatedArea operator manager : Prop) : Prop :=
  designatedArea ∧ (operator ∨ manager)
theorem signRequiredOfManager (designatedArea operator manager : Prop)
    (area : designatedArea) (managed : manager) :
    NoSmokingSignRequired designatedArea operator manager :=
  ⟨area, Or.inr managed⟩
example : NoSmokingSignRequired True True False := ⟨trivial, Or.inl trivial⟩
example : ¬ NoSmokingSignRequired False True True := fun h => h.1

end LocalLaw.«吉林省».«白城市».«白城市文明行为促进条例»
