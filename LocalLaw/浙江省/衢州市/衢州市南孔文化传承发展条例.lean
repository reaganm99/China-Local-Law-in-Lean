import Std

/- 《衢州市南孔文化传承发展条例》
衢州市人民代表大会常务委员会 · 索引公布日 2024-09-10，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市南孔文化传承发展条例»

/- 原文
第十四条　下列文化资源应当直接列入南孔文化资源名录：
（一）孔氏南宗家庙、周宣灵王庙、衢州孔氏民居等不可移动文物；
（二）南宗碑刻、孔氏宗谱、南孔钟磬等可移动文物；
（三）祭孔大典（南孔祭典）等非物质文化遗产；
（四）其他与南孔文化相关的已经被依法认定为文物、非物质文化遗产、历史文化名城名镇名村、历史文化街区和历史建筑、传统村落、风景名胜区等的文化资源。
-/

/- 第十四条第四项。其他文化资源须与南孔文化相关，并已经依法认定为条文列举类别，方满足本项直接列入条件。 -/
def otherResourceDirectEntry (related legallyRecognizedInListedCategory : Bool) : Bool :=
  related && legallyRecognizedInListedCategory

theorem related_resource_without_recognition (related : Bool) :
    otherResourceDirectEntry related false = false := by
  simp [otherResourceDirectEntry]

example : otherResourceDirectEntry true true = true := by decide
example : otherResourceDirectEntry false true = false := by decide

/- 原文
第二十条　列入南孔文化资源名录的非国有南孔文化资源，根据保护传承需要，在自愿、平等协商基础上，所在地县（市、区）人民政府可以通过租赁、置换、收购等方式予以保护。
列入南孔文化资源名录的农村住宅，其所有权人申请另行建造住宅的，在符合建房条件的情况下，农村集体经济组织可以优先安排宅基地，通过协议方式将原房屋收归集体所有，实行原址保护。收归集体的原房屋不再用于居住的，其占地面积可以不计入村庄规划的村民住宅用地。
-/

/- 第二十条第二款前句。名录内农村住宅的所有权人申请另建且符合建房条件时，农村集体经济组织可以优先安排宅基地，并可通过协议收归原房屋以原址保护。 -/
def priorityAllocationAvailable (listed ruralResidence ownerApplied eligibleToBuild : Bool) : Bool :=
  listed && ruralResidence && ownerApplied && eligibleToBuild

theorem qualified_rebuild_requires_listing (listed : Bool) :
    priorityAllocationAvailable listed true true true = listed := by
  simp [priorityAllocationAvailable]

example : priorityAllocationAvailable true true true true = true := by decide
example : priorityAllocationAvailable true true true false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市南孔文化传承发展条例»
