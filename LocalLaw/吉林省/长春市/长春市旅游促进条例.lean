import Std

/- 《长春市旅游促进条例》
长春市人民代表大会常务委员会 · 索引公布日 2023-04-17，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
-/

namespace LocalLaw.«吉林省».«长春市».«长春市旅游促进条例»

/- 原文
第四条　本市应当充分发挥生态、气候、人文、历史、工业、艺术、民俗等旅游资源优势，突出中心区位和国家历史文化名城特色，结合国际汽车城、现代农业城、"双碳"示范城、科技创新城、新型消费城和文化创意城建设，发展全域旅游，促进文旅融合、产业融合、产城融合，培育壮大产业规模，打响长春特色旅游品牌，提升城市吸引力。
-/

/- 全域旅游的资源优势、城市建设结合事项及发展方向。本市应发挥列明的旅游资源优势，突出中心区位和国家历史文化名城特色，结合原文列明的六项城市建设发展全域旅游，并促进三类融合，壮大产业规模、打造长春旅游品牌、提升城市吸引力。 -/
def article4TourismResources : List String :=
  ["生态", "气候", "人文", "历史", "工业", "艺术", "民俗"]

def article4TourismCharacteristics : List String :=
  ["中心区位", "国家历史文化名城"]

def article4CityProjects : List String :=
  ["国际汽车城", "现代农业城", "双碳示范城", "科技创新城", "新型消费城", "文化创意城"]

def article4TourismDirections : List String :=
  ["发展全域旅游", "文旅融合", "产业融合", "产城融合",
   "培育壮大产业规模", "打响长春特色旅游品牌", "提升城市吸引力"]

theorem article4_threeIntegrationDirections :
    (["文旅融合", "产业融合", "产城融合"] : List String).all
      (fun item => article4TourismDirections.contains item) = true := by decide

example : article4TourismResources.contains "民俗" = true := by decide
example : article4CityProjects.contains "双碳示范城" = true := by decide
example : article4TourismDirections.contains "轨道交通融合" = false := by decide

end LocalLaw.«吉林省».«长春市».«长春市旅游促进条例»
