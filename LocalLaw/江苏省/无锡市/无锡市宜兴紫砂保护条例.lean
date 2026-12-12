import Std

/- 《无锡市宜兴紫砂保护条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市宜兴紫砂保护条例»

/- 原文
第九条　市、宜兴市自然资源规划部门应当会同有关部门，组织开展宜兴紫砂矿产资源调查，建立资源档案。
宜兴市自然资源规划部门应当根据宜兴紫砂矿产资源调查情况，组织编制宜兴紫砂矿产资源保护开采规划，划定宜兴紫砂矿产资源保护区，按照规定报经批准后实施。
-/

/- 宜兴紫砂矿产资源保护开采规划。根据资源调查组织编制规划并划定保护区，按规定报经批准后实施 -/
def planImplementationRequirements (basedOnSurvey protectionZoneDelimited approvalObtained : Bool) : Bool :=
  basedOnSurvey && protectionZoneDelimited && approvalObtained

theorem planCannotProceedWithoutApproval (survey zone : Bool) :
    planImplementationRequirements survey zone false = false := by
  simp [planImplementationRequirements]

example : planImplementationRequirements true true true = true := by decide
example : planImplementationRequirements true false true = false := by decide

/- 原文
第二十五条　宜兴紫砂陶制品的产品本体、收藏证书、销售页面载明的制作者应当与实际制作者相符。禁止在未向消费者明确披露的情况下，将委托他人制作的宜兴紫砂陶制品以本人名义作为制作者进行销售。
电子商务经营者应当真实、全面提供宜兴紫砂陶制品的原料来源、制作工艺、销售情况、用户评价、曾获荣誉、资格资质等信息，不得作虚假或者引人误解的宣传，欺骗、误导消费者。
-/

/- 委托制作紫砂陶制品的销售。禁止将委托他人制作的制品以本人名义作为制作者进行销售而未向消费者明确披露 -/
def undisclosedCommissionedSale (commissioned listedSellerAsMaker clearlyDisclosed : Bool) : Bool :=
  commissioned && listedSellerAsMaker && !clearlyDisclosed

theorem clearDisclosureAvoidsConcealmentProhibition (commissioned sellerAsMaker : Bool) :
    undisclosedCommissionedSale commissioned sellerAsMaker true = false := by
  simp [undisclosedCommissionedSale]

example : undisclosedCommissionedSale true true false = true := by decide
example : undisclosedCommissionedSale true false false = false := by decide
example : undisclosedCommissionedSale true true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市宜兴紫砂保护条例»
