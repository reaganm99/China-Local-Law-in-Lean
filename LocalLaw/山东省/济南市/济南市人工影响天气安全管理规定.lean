import Std

/- 《济南市人工影响天气安全管理规定》
济南市人民代表大会常务委员会 · 索引公布日 2023-12-01，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf8b3d973009
-/

namespace LocalLaw.«山东省».«济南市».«济南市人工影响天气安全管理规定»

/- 原文
第一条　为了规范和加强人工影响天气安全管理，提高安全作业能力，防御和减轻气象灾害，保护和改善生态环境，根据《中华人民共和国气象法》《山东省人工影响天气管理条例》等法律、法规，结合本市实际，制定本规定。
-/

/- 气象灾害减损与生态环境立法目的。原文并列防御减轻气象灾害与保护改善生态环境。 -/
def weatherEnvironmentalPurposes (reducesWeatherDisasters : Bool) (protectsEnvironment : Bool) : Prop :=
  reducesWeatherDisasters = true ∧ protectsEnvironment = true

theorem weatherEnvironmentalPurposesCharacterization (reducesWeatherDisasters : Bool) (protectsEnvironment : Bool) :
    weatherEnvironmentalPurposes reducesWeatherDisasters protectsEnvironment ↔ reducesWeatherDisasters = true ∧ protectsEnvironment = true := by
  rfl

example : weatherEnvironmentalPurposes true true := by
  unfold weatherEnvironmentalPurposes
  decide

example : ¬ weatherEnvironmentalPurposes true false := by
  unfold weatherEnvironmentalPurposes
  decide

end LocalLaw.«山东省».«济南市».«济南市人工影响天气安全管理规定»
