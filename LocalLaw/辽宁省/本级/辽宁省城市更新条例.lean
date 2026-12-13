import Std

/- 《辽宁省城市更新条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2021-11-26，施行日 2022-02-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省城市更新条例»

/- 原文
第十七条　市、县城市更新主管部门应当会同有关部门结合城镇老旧小区改造等工作，通过补建、购置、置换、租赁、改造等方式，利用居住社区内空地、荒地以及拆除违法建设腾空土地等配建设施，增加公共活动空间；利用公有房屋建筑、社区居民委员会办公用房和社区综合服务设施、闲置锅炉房等存量房屋资源，增设社区卫生服务设施、幼儿园、警务室、养老设施、文化设施等基本公共服务设施和便民商业服务设施，加强居住社区无障碍环境建设和改造，为居民生活提供便利。
-/

/- 居住社区公共活动空间。市、县城市更新主管部门会同有关部门利用居住社区内土地配建设施，增加公共活动空间 -/
def publicSpaceWorkMet
    (coordinated usedCommunityLand builtSupportingFacilities increasedPublicSpace : Prop) : Prop :=
  coordinated ∧ usedCommunityLand ∧ builtSupportingFacilities ∧ increasedPublicSpace

theorem facilitiesAloneInsufficient
    (coordinated usedCommunityLand builtSupportingFacilities increasedPublicSpace : Prop)
    (h : ¬ increasedPublicSpace) :
    ¬ publicSpaceWorkMet coordinated usedCommunityLand builtSupportingFacilities increasedPublicSpace :=
  fun hMet => h hMet.2.2.2

example : publicSpaceWorkMet True True True True := by
  unfold publicSpaceWorkMet
  decide

example : ¬ publicSpaceWorkMet True True True False := by
  unfold publicSpaceWorkMet
  decide

/- 原文
第二十六条　违反本条例规定，有下列情形之一的，对政府部门工作人员依法给予处分。对企业、其他组织和个人，由相关行业主管部门依照相关法律、法规处以罚款，责令其进行整改；有违法所得的，予以没收；造成损失的，依法承担赔偿责任；情节严重的，依法吊销资质证书；构成犯罪的，依法追究刑事责任：
（一）未执行城市更新专项规划，对应当采取保留或者改造更新的既有建筑进行拆除重建的；
（二）破坏城市历史文化资源，造成历史文化信息受到严重破坏的；
（三）损坏城市公园、绿廊绿道、生态隔离带等生态基础设施，严重影响城市生态保护功能的；
（四）破坏既有建筑主体结构和消防设施，严重影响建筑物整体安全，造成严重后果的；
（五）其他破坏城市安全、环境、文化的行为。
-/

/- 第二项历史文化损害的政府工作人员处分。破坏城市历史文化资源并造成历史文化信息严重破坏时，对政府部门工作人员依法给予处分 -/
def heritageDisciplineRequired
    (governmentStaff damagedHeritage seriouslyDamagedHistoricalInformation : Prop) : Prop :=
  governmentStaff ∧ damagedHeritage ∧ seriouslyDamagedHistoricalInformation

theorem seriousHarmRequired
    (governmentStaff damagedHeritage seriouslyDamagedHistoricalInformation : Prop)
    (h : ¬ seriouslyDamagedHistoricalInformation) :
    ¬ heritageDisciplineRequired governmentStaff damagedHeritage seriouslyDamagedHistoricalInformation :=
  fun hRequired => h hRequired.2.2

example : heritageDisciplineRequired True True True := by
  unfold heritageDisciplineRequired
  decide

example : ¬ heritageDisciplineRequired True True False := by
  unfold heritageDisciplineRequired
  decide

end LocalLaw.«辽宁省».«本级».«辽宁省城市更新条例»
