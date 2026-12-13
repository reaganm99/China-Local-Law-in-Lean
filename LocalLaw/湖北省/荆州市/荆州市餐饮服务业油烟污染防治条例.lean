import Std

/- 《荆州市餐饮服务业油烟污染防治条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市餐饮服务业油烟污染防治条例»

/- 原文
第八条　出售、出租、出借本条例第七条规定建筑物的，应当明确告知不得用于开设产生油烟的餐饮服务项目。
物业服务人对违反本条例第七条规定的行为应当劝阻、制止，劝阻、制止无效的，及时向乡镇人民政府、街道办事处或者城市管理部门等报告并协助处理。
-/

/- 出租等环节的告知。出售、出租、出借第七条规定建筑物时，应当明确告知不得开设产生油烟的餐饮服务项目。 -/
def cookingFumeNotice (coveredBuilding : Bool) (coveredTransfer : Bool) (explicitNotice : Bool) : Bool :=
  !(coveredBuilding && coveredTransfer) || explicitNotice

theorem cookingFumeNotice_with_required_conditions : cookingFumeNotice true true true = true := by decide

example : cookingFumeNotice true true true = true := by decide
example : cookingFumeNotice true true false = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市餐饮服务业油烟污染防治条例»
