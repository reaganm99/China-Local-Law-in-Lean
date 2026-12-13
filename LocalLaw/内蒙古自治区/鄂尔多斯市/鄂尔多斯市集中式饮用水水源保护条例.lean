import Std

/- 《鄂尔多斯市集中式饮用水水源保护条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市集中式饮用水水源保护条例»

/- 原文
第二十七条　市人民政府生态环境、住房城乡建设、卫生健康、水行政等主管部门与水源所在地旗区人民政府以及有关部门、单位建立信息通报、定期联系、联合执法等协作机制，共同做好集中式饮用水水源保护工作。
-/

/- 集中式饮用水水源保护的部门协作。市有关主管部门与水源所在地旗区政府及有关部门、单位建立协作机制。模型核对条文明列的信息通报、定期联系、联合执法三项内容 -/
def listedCoordination (informationSharing regularContact jointEnforcement : Bool) : Bool :=
  informationSharing && regularContact && jointEnforcement

theorem coordinationIncludesContactAndJointEnforcement (sharing contact enforcement : Bool)
    (h : listedCoordination sharing contact enforcement = true) :
    contact = true ∧ enforcement = true := by
  cases sharing <;> cases contact <;> cases enforcement <;> simp_all [listedCoordination]

example : listedCoordination true true true = true := by decide
example : listedCoordination true false true = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市集中式饮用水水源保护条例»
