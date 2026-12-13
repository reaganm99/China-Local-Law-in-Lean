import Std

/- 《内蒙古自治区湿地保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-09-19，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区湿地保护条例»

/- 原文
第二条　自治区行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。河流、湖泊等的湿地保护、利用及相关管理活动还应当适用《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国黄河保护法》、《中华人民共和国渔业法》等有关法律、法规的规定。
-/

/- 湿地定义及两类除外情形。自然或人工地带、水域须具备显著生态功能及常年或季节性积水，水田和用于养殖的人工水域或滩涂除外。 -/
inductive WetlandOrigin where
  | natural
  | artificial

def wetlandDefinition (origin : WetlandOrigin) (waterAreaOrFlat significant
    perennial seasonal paddy aquaculture : Bool) : Bool :=
  let aquacultureException := match origin with
    | .natural => false
    | .artificial => waterAreaOrFlat && aquaculture
  significant && (perennial || seasonal) && !paddy && !aquacultureException

theorem artificialAquacultureExcluded (significant perennial seasonal paddy : Bool) :
    wetlandDefinition .artificial true significant perennial seasonal paddy true = false := by
  cases significant <;> cases perennial <;> cases seasonal <;> cases paddy <;> decide

example : wetlandDefinition .natural true true false true false true = true := by decide
example : wetlandDefinition .natural false true true false true false = false := by decide

/- 原文
第二十四条　自治区人民政府及有关部门根据湿地保护规划和湿地保护需要，依法将湿地纳入国家公园、自然保护区或者自然公园，建立健全湿地保护管理体系，加强湿地资源保护。
对未纳入国家公园、自然保护区或者自然公园，生态区位重要、生态功能明显的湿地，盟行政公署、设区的市人民政府、旗县级人民政府可以根据湿地资源状况，因地制宜建立湿地保护小区并向社会公布。
-/

/- 湿地保护小区设立的地块条件。检验湿地是否具有重要生态区位和明显生态功能，且未纳入三个列举的保护地类别。 -/
def districtSite (nationalPark reserve naturePark importantLocation apparentFunction : Bool) : Bool :=
  !(nationalPark || reserve || naturePark) && importantLocation && apparentFunction

theorem existingProtectedAreaPrecludesDistrict (a b c d e : Bool)
    (protectedArea : (a || b || c) = true) : districtSite a b c d e = false := by
  unfold districtSite
  rw [protectedArea]
  rfl

example : districtSite false false false true true = true := by decide
example : districtSite false false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区湿地保护条例»
