import Std

/- 《秦皇岛市山海关古城保护条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2022-08-03，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市山海关古城保护条例»

/- 原文
第十七条　文物建筑、历史建筑以外，具有一定保护价值和建成历史，能够反映历史文化内涵和地方特色，对整体风貌形成具有价值和意义的建（构）筑物，应当确定为传统风貌建筑。
传统风貌建筑的维护修缮遵循不改变传统风貌特色原则，按照传统建筑的样式、结构、材料进行修复，不得改变传统风貌建筑外观特色和院落格局。
-/

/- 传统风貌建筑认定。文物建筑、历史建筑以外，同时具备保护价值、建成历史、历史文化及地方特色反映能力和整体风貌价值的建构筑物应认定 -/
def shouldDesignate (culturalRelic historical protectionValue builtHistory
    reflectsCultureAndLocalCharacter contributesToOverallCharacter : Bool) : Bool :=
  !culturalRelic && !historical && protectionValue && builtHistory &&
    reflectsCultureAndLocalCharacter && contributesToOverallCharacter

theorem excludedBuildingBlocksDesignation
    (culturalRelic historical protectionValue builtHistory reflects contributes : Bool)
    (excluded : culturalRelic = true ∨ historical = true) :
    shouldDesignate culturalRelic historical protectionValue builtHistory reflects contributes = false := by
  rcases excluded with h | h
  · simp [shouldDesignate, h]
  · simp [shouldDesignate, h]

example : shouldDesignate false false true true true true = true := by decide
example : shouldDesignate false false true true true false = false := by decide

/- 原文
第二十五条　区人民政府应当制定文物、历史建筑以及非物质文化遗产等的传承利用办法，坚持活化利用、以用促保，有序开放展示文物，依托具备条件的文物建筑和历史建筑作为博物馆、陈列馆或者参观游览场所；充分挖掘山海关古城的历史故事、文化价值、精神内涵，突出长城文化、军事文化、民俗文化和移民文化，研究和传承非物质文化遗产，扶持有关专业人才以及民间艺人传徒、授艺，加大宣传推广力度。
-/

/- 区政府依托既有建筑展示文物。以具备条件的文物建筑或历史建筑作为博物馆、陈列馆或者参观游览场所 -/
inductive DisplayVenue where
  | museum | exhibitionHall | visitorSite | other

def meetsVenueConditions (culturalRelic historical suitable : Bool)
    (venue : DisplayVenue) : Bool :=
  suitable && (culturalRelic || historical) && (match venue with
    | .museum | .exhibitionHall | .visitorSite => true
    | .other => false)

theorem unsuitableBuildingFailsVenueConditions (culturalRelic historical : Bool)
    (venue : DisplayVenue) :
    meetsVenueConditions culturalRelic historical false venue = false := by
  rfl

example : meetsVenueConditions false true true .exhibitionHall = true := by decide
example : meetsVenueConditions true false true .other = false := by decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市山海关古城保护条例»


/- 《秦皇岛市山海关古城保护条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2022-08-03，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市山海关古城保护条例».Extra36

/- 原文
第三十六条　本条例所称"区"指山海关区；所称"镇人民政府、街道办事处"指山海关区相关镇人民政府、街道办事处；所称"保护规划"指《山海关历史文化名城保护规划》。
-/

/- 机关范围及术语。所称镇政府或街道办事处限山海关区相应机关，区为山海关区，保护规划为指定历史文化名城保护规划。 -/
def coveredLocalAuthority36 (shanhaiguan relevantOffice townGovernment streetOffice : Bool) : Bool := shanhaiguan && relevantOffice && (townGovernment || streetOffice)
theorem coveredLocalAuthority36Positive : coveredLocalAuthority36 true true false true = true := rfl
example : coveredLocalAuthority36 true true false true = true := rfl
example : coveredLocalAuthority36 false true true false = false := rfl

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市山海关古城保护条例».Extra36
