import Std

/- 《抚顺市生活垃圾分类管理条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市生活垃圾分类管理条例»

/- 原文
第四条　生活垃圾分为以下四类：
（一）有害垃圾，指《国家危险废物名录》中的家庭源危险废物，包括灯管、药品、家用化学品和电池等；
（二）可回收物，指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
（三）厨余垃圾，指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
（四）其他垃圾，指除有害垃圾、可回收物、厨余垃圾之外的生活垃圾。
-/

/- 其他垃圾的分类边界。仅判断生活垃圾能否划入其他垃圾，其他垃圾排除有害垃圾、可回收物和厨余垃圾。 -/
def IsOtherDomesticWaste (domestic hazardous recyclable kitchen : Bool) : Bool :=
  domestic && !(hazardous || recyclable || kitchen)

theorem listed_category_excludes_other (domestic hazardous recyclable kitchen : Bool)
    (listed : (hazardous || recyclable || kitchen) = true) :
    IsOtherDomesticWaste domestic hazardous recyclable kitchen = false := by
  simp [IsOtherDomesticWaste, listed]

example : IsOtherDomesticWaste true false false false = true := by decide
example : IsOtherDomesticWaste true false true false = false := by decide

/- 原文
第四十条　本市实行生活垃圾分类管理督导员制度。
各县（区）人民政府，乡（镇）人民政府、街道办事处应当向社会公开招募生活垃圾分类管理督导员，参与生活垃圾分类投放过程的监督指导工作。
鼓励社会公益组织、志愿服务组织和志愿者参与生活垃圾分类的宣传、引导、督促和服务等活动。
法律责任
-/

/- 生活垃圾分类管理督导员招募。县区政府、乡镇政府和街道办负有向社会公开招募督导员以参加分类投放监督指导的义务。 -/
def SupervisorRecruitmentCompliant
    (countyDistrict township streetOffice recruited publicRecruitment forDisposalGuidance : Bool) : Bool :=
  !(countyDistrict || township || streetOffice) ||
    (recruited && publicRecruitment && forDisposalGuidance)

theorem closed_recruitment_fails (county township street recruited guidance : Bool)
    (covered : (county || township || street) = true) :
    SupervisorRecruitmentCompliant county township street recruited false guidance = false := by
  simp [SupervisorRecruitmentCompliant, covered]

example : SupervisorRecruitmentCompliant false false true true true true = true := by decide
example : SupervisorRecruitmentCompliant true false false true false true = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市生活垃圾分类管理条例»
