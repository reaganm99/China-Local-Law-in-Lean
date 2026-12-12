import Std

/- 《南京市湿地保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2025-12-11，施行日 2026-02-02
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6
-/

namespace LocalLaw.«江苏省».«南京市».«南京市湿地保护条例»

/- 原文
第二条　本市行政区域内湿地规划、保护、利用、修复以及相关管理等活动，适用本条例。
江河、湖泊等的湿地保护、利用、修复以及相关管理活动，还应当适用有关法律法规的规定。
本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
-/

/- 湿地的定义。自然或人工的常年或季节性积水地带、水域具有显著生态功能时属于湿地，水田和用于养殖的人工水域、滩涂除外。 -/
def qualifiesAsWetland (significant perennial seasonal paddy artificial
    aquaculture waterOrTidalFlat : Bool) : Bool :=
  significant && (perennial || seasonal) && !paddy && !(artificial && aquaculture && waterOrTidalFlat)

theorem naturalAreaNotArtificialAquaculture (significant perennial seasonal paddy aquaculture waterOrTidalFlat : Bool) :
    qualifiesAsWetland significant perennial seasonal paddy false aquaculture waterOrTidalFlat =
      (significant && (perennial || seasonal) && !paddy) := by
  simp [qualifiesAsWetland]

example : qualifiesAsWetland true false true false true false true = true := by decide
example : qualifiesAsWetland true false true false true true true = false := by decide
example : qualifiesAsWetland true true false true false false false = false := by decide

/- 原文
第十九条　重要湿地的占用按照国家和省有关规定执行。
严格控制占用名录中的一般湿地，重大项目、防灾减灾项目、重要水利水务以及保护设施项目、湿地保护项目、无法避让且符合国土空间规划的线性基础设施等除外。
建设项目选址、选线应当避让湿地，确实无法避让的，应当尽量减少占用湿地，并采取必要措施减轻对湿地生态功能的不利影响。
-/

/- 一般湿地占用严格控制的线性基础设施例外。列入名录的一般湿地占用受到严格控制。线性基础设施只有在无法避让且符合国土空间规划时才适用所列该项例外，另设其他例外参数。 -/
def generalWetlandOccupationControlled (listedGeneral otherException linear unavoidable spatiallyCompliant : Bool) : Bool :=
  listedGeneral && !(otherException || (linear && unavoidable && spatiallyCompliant))

theorem avoidableLinearProjectControlled (spatiallyCompliant : Bool) :
    generalWetlandOccupationControlled true false true false spatiallyCompliant = true := by
  simp [generalWetlandOccupationControlled]

example : generalWetlandOccupationControlled true false true true false = true := by decide
example : generalWetlandOccupationControlled true false true true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市湿地保护条例»
