import Std

/- 《海口市历史文化名城保护条例》
海口市人民代表大会常务委员会 · 索引公布日 2024-08-12，施行日 2024-08-12
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
-/

namespace LocalLaw.«海南省».«海口市».«海口市历史文化名城保护条例»

/- 原文
第十六条　经省人民政府依法核定，海口骑楼建筑街区和府城传统建筑街区为历史文化街区。
海口骑楼建筑街区位于长堤路以南，龙华路以东，和平路以西，解放西路和文明中路以北，主要是得胜沙路、博爱路、中山路、新华路、长堤路等老街。府城传统建筑街区范围是以文庄路、忠介路为东西轴线，中山路为南北轴线组成的错位“十”字型街道，主要是北胜街、绣衣坊、马鞍街、达士巷、鼓楼街、忠介路、福地巷等街道。
-/

/- 明列街区与范围描述。记录省政府核定的两处街区，以及各自明列的地理描述。 -/
def listedHistoricDistrict (name : String) : Bool :=
  name == "海口骑楼建筑街区" || name == "府城传统建筑街区"

def districtGeography (name : String) : Option (List String × List String) :=
  if name == "海口骑楼建筑街区" then
    some (["长堤路以南", "龙华路以东", "和平路以西", "解放西路和文明中路以北"],
      ["得胜沙路", "博爱路", "中山路", "新华路", "长堤路"])
  else if name == "府城传统建筑街区" then
    some (["文庄路与忠介路为东西轴线", "中山路为南北轴线", "错位十字型街道"],
      ["北胜街", "绣衣坊", "马鞍街", "达士巷", "鼓楼街", "忠介路", "福地巷"])
  else none

theorem fucheng_is_listed : listedHistoricDistrict "府城传统建筑街区" = true := by decide

example : ((districtGeography "海口骑楼建筑街区").map (fun g => g.1.length)) = some 4 := by decide
example : districtGeography "其他街区" = none := by decide

/- 原文
第四十条　对非物质文化遗产的保护工作，贯彻“保护为主、抢救第一、合理利用、传承发展”的方针，坚持真实性和整体性的保护原则。
-/

/- 非物质文化遗产保护方针及原则。以布尔输入记录保护工作是否落实各项方针和原则。 -/
def observesHeritageRequirements (protection rescue rationalUse transmission authenticity integrity : Bool) : Bool :=
  protection && rescue && rationalUse && transmission && authenticity && integrity

theorem lack_of_integrity_fails (p r u t a : Bool) :
    observesHeritageRequirements p r u t a false = false := by
  simp [observesHeritageRequirements]

example : observesHeritageRequirements true true true true true true = true := rfl
example : observesHeritageRequirements true true true true false true = false := rfl

end LocalLaw.«海南省».«海口市».«海口市历史文化名城保护条例»
