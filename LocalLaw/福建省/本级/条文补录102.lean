import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第四十二条　入场食用农产品销售者应当履行下列职责：
（一）具有与销售的食用农产品品种、数量相适应的设施或者设备，保持场所环境整洁，并与有毒、有害场所以及其他污染源保持规定的距离；
（二）建立食用农产品进货查验和销售凭证记录制度，如实记录食用农产品名称、数量、进货日期以及供货者名称、地址、联系方式等内容，并保存相关凭证，记录和凭证保存期限不得少于六个月；
（三）销售包装的食用农产品，应当在包装上标注食用农产品名称、产地、生产者、生产日期等信息，对保质期与贮存条件有要求的，应当予以标注；
（四）销售未包装的食用农产品，应当在摊位（柜台）显著位置标注食用农产品名称、产地、生产者或者销售者等信息。
数量下限 · 「不得少于六个月」
-/
def check_13c31f72871c_42 := floorMet 6
theorem rule_13c31f72871c_42 (actual : Nat) : check_13c31f72871c_42 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_13c31f72871c_42 5, check_13c31f72871c_42 6, check_13c31f72871c_42 7) = (false, true, true) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第五十一条　网络食品交易第三方平台提供者和通过自建网站交易的入网食品经营者应当记录、保存食品交易信息，保存期限不得少于产品保质期满后六个月，没有明确保质期的，不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_13c31f72871c_51 := floorMet 2
theorem rule_13c31f72871c_51 (actual : Nat) : check_13c31f72871c_51 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_13c31f72871c_51 1, check_13c31f72871c_51 2, check_13c31f72871c_51 3) = (false, true, true) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第五十八条　食品生产加工小作坊采购食品、食品添加剂、食品相关产品，应当建立进货查验和食品销售记录，索取并留存进货凭证。记录和凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_13c31f72871c_58 := floorMet 1
theorem rule_13c31f72871c_58 (actual : Nat) : check_13c31f72871c_58 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_13c31f72871c_58 0, check_13c31f72871c_58 1, check_13c31f72871c_58 2) = (false, true, true) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第六十四条　食品摊贩采购食品、食品添加剂、食品相关产品，应当索取并留存进货凭证，凭证保存期限不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_13c31f72871c_64 := floorMet 30
theorem rule_13c31f72871c_64 (actual : Nat) : check_13c31f72871c_64 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_13c31f72871c_64 29, check_13c31f72871c_64 30, check_13c31f72871c_64 31) = (false, true, true) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文
第六十九条　小餐饮采购食品、食品添加剂、食品相关产品，应当对进货进行查验，索取并留存进货凭证。凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_13c31f72871c_69 := floorMet 1
theorem rule_13c31f72871c_69 (actual : Nat) : check_13c31f72871c_69 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_13c31f72871c_69 0, check_13c31f72871c_69 1, check_13c31f72871c_69 2) = (false, true, true) := by decide

end LocalLaw.Supplement
