import Std

/- 《马鞍山市采石风景名胜区条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2019-04-18，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市采石风景名胜区条例»

/- 原文
第十三条　风景名胜区内的建设活动，应当符合规划要求，体现地方特色。建设项目的布局、高度、体量、造型、风格和色调等，应当与周围景观和环境相协调。
建设项目施工过程中，建设单位、施工单位应当采取有效措施，保护好周围景物、水体、林草植被、野生动植物资源和地形地貌；施工结束后，应当及时清理场地，恢复环境原貌。 
-/

/- 风景名胜区内建设活动的规划和景观协调要求。模型涵盖第一款。建设活动应符合规划、体现地方特色，建设项目的布局等应与周围景观和环境协调。 -/
def Art13DesignCompliant (inScenicArea meetsPlan localCharacter harmonious : Bool) : Bool :=
  !inScenicArea || (meetsPlan && localCharacter && harmonious)

theorem planningCompliancePreservesDesignDuties (localCharacter harmonious : Bool) :
    Art13DesignCompliant true true localCharacter harmonious = (localCharacter && harmonious) := by
  simp [Art13DesignCompliant]

example : Art13DesignCompliant true true true true = true := by decide
example : Art13DesignCompliant true true true false = false := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市采石风景名胜区条例»
