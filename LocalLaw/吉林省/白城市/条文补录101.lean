import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文
第十七条　除本条例第十六条规定以外，从事食用农产品的场内经营者还应当遵守下列规定：
（一）不得销售过期、变质、伪劣食用农产品。
（二）在指定区域销售相适应的食用农产品，并配备相适应的贮存场所和设备。
（三）如实记录食用农产品名称、数量、进货日期以及供货者信息等内容，并保存相关凭证不得少于六个月。
（四）销售未包装的食用农产品，应当在明显位置如实标明产品名称、产地等信息。
（五）法律、法规和规章规定的其他食品安全管理规定。
数量下限 · 「不得少于六个月」
-/
def check_52ca4ea54e95_17 := floorMet 6
theorem rule_52ca4ea54e95_17 (actual : Nat) : check_52ca4ea54e95_17 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_52ca4ea54e95_17 5, check_52ca4ea54e95_17 6, check_52ca4ea54e95_17 7) = (false, true, true) := by decide

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文
第二十六条　违反本条例规定，在城址保护范围内攀爬城墙，在城墙上驾驶交通工具，在城墙上堆放柴草、杂物或者垃圾等废弃物的，由市人民政府文物主管部门责令改正，处二百元以下罚款。造成损失的，依法承担赔偿责任。
罚款上限 · 「二百元以下罚款」
-/
def check_ad708deb756c_26 := ceilingMet 20000
theorem rule_ad708deb756c_26 (actual : Nat) : check_ad708deb756c_26 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_ad708deb756c_26 19999, check_ad708deb756c_26 20000, check_ad708deb756c_26 20001) = (true, true, false) := by decide

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文
第三十三条　违法设置户外广告设施的，无法确定其产权人和管理人的，有关执法部门应当在公共媒体发布公告，督促产权人或管理人改正。公告期不得少于三十日。公告期满未改正的，依法予以拆除。
数量下限 · 「不得少于三十日」
-/
def check_3bc1c66bd82d_33 := floorMet 30
theorem rule_3bc1c66bd82d_33 (actual : Nat) : check_3bc1c66bd82d_33 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_3bc1c66bd82d_33 29, check_3bc1c66bd82d_33 30, check_3bc1c66bd82d_33 31) = (false, true, true) := by decide

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文
第三十二条　违反本条例第二十四条规定，由城市绿化行政主管部门责令停止违法行为，未经批准擅自移植树木的，处以树木总价格二倍以上五倍以下罚款；擅自砍伐树木的，处以树木总价格五倍以上十倍以下罚款；造成损失的，应当承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_4759872cec30_32 := scaledBand 2 5
theorem rule_4759872cec30_32 (base paid : Nat) :
    check_4759872cec30_32 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_4759872cec30_32 101 201, check_4759872cec30_32 101 202, check_4759872cec30_32 101 505, check_4759872cec30_32 101 506, check_4759872cec30_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文
第二十三条　需要临时占用草原的，应当经市、县（市、区）人民政府草原主管部门审核同意，并办理临时占用手续。临时占用草原的期限不得超过两年，不得在临时占用的草原上修建永久性建筑物、构筑物，不得以临时占用草原为名长期使用草原。
临时占用草原的单位或个人，占用期满应当及时退还，并拆除临时建筑物、构筑物，一年内恢复草原植被。
数量上限 · 「不得超过两年」
-/
def check_d2b66277f2e8_23 := ceilingMet 2
theorem rule_d2b66277f2e8_23 (actual : Nat) : check_d2b66277f2e8_23 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_d2b66277f2e8_23 1, check_d2b66277f2e8_23 2, check_d2b66277f2e8_23 3) = (true, true, false) := by decide

end LocalLaw.Supplement
