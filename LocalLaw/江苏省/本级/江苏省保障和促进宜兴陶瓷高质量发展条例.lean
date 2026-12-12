import Std

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-01-20，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
-/

namespace LocalLaw.«江苏省».«本级».«江苏省保障和促进宜兴陶瓷高质量发展条例»

/- 原文
第八条　宜兴陶瓷生产经营主体应当依照法律、法规和相关标准从事生产、加工、销售等生产经营活动，落实安全生产责任。
宜兴陶瓷生产经营主体应当遵守社会公德、商业道德，诚实守信、公平竞争，保障消费者合法权益；不得对陶瓷制品的性能、功能、质量、类别、来源、销售状况、用户评价、交易信息、经营数据等相关信息作虚假或者引人误解的商业宣传，欺骗、误导公众。
-/

/- 第二款商业宣传禁令。判断宜兴陶瓷生产经营主体对陶瓷制品相关信息实施的商业宣传是否触及本款禁令。 -/
def prohibitedCeramicPromotion
    (operator relatedInfo commercialPromotion falseInfo misleading : Bool) : Bool :=
  operator && relatedInfo && commercialPromotion && (falseInfo || misleading)

theorem misleadingPromotionIsProhibited (falseInfo : Bool) :
    prohibitedCeramicPromotion true true true falseInfo true = true := by
  cases falseInfo <;> decide

example : prohibitedCeramicPromotion true true true true false = true := by decide
example : prohibitedCeramicPromotion true true true false false = false := by decide

/- 原文
第十二条　无锡市、宜兴市人民政府应当对宜兴陶瓷文化资源相对集中、特色鲜明、保持完整的历史文化街区、传统村落、特色产业集聚区、生产展陈场景等特定区域，实行区域性整体保护，制定保护措施，在政策优惠、资金投入、基础设施建设等方面给予支持和保障。
-/

/- 区域性整体保护。判断无锡市、宜兴市人民政府对特定区域实行整体保护的条文条件。 -/
def requiresRegionalProtection
    (responsibleCity specificArea concentrated distinctive intact : Bool) : Bool :=
  responsibleCity && specificArea && concentrated && distinctive && intact

theorem integrityIsRequiredForRegionalProtection (intact : Bool) :
    requiresRegionalProtection true true true true intact = intact := by
  cases intact <;> decide

example : requiresRegionalProtection true true true true true = true := by decide
example : requiresRegionalProtection true true true false true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省保障和促进宜兴陶瓷高质量发展条例»
