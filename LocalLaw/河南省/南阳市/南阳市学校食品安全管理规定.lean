import Std

/- 《南阳市学校食品安全管理规定》
南阳市人民代表大会常务委员会 · 索引公布日 2025-08-25，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市学校食品安全管理规定»

/- 原文
第十二条　学校供餐单位使用的餐具、饮具和盛放直接入口食品的容器，使用前应当洗净、消毒，炊具、用具用后应当洗净，保持清洁。
-/

/- 学校供餐单位餐饮器具清洁。餐具、饮具和直接入口食品容器使用前洗净并消毒，炊具和用具用后洗净并保持清洁 -/
def tablewareReady (washedBefore disinfectedBefore : Bool) : Bool :=
  washedBefore && disinfectedBefore

def cookingToolsClean (washedAfter keptClean : Bool) : Bool :=
  washedAfter && keptClean

theorem tablewareRequiresBothBeforeUse :
    tablewareReady true false = false ∧ tablewareReady false true = false := by decide

example : tablewareReady true true = true := by decide
example : tablewareReady false false = false := by decide
example : cookingToolsClean true true = true := by decide
example : cookingToolsClean true false = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市学校食品安全管理规定»
