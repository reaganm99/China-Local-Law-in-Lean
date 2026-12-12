import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《新乡市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77
原文
第九条　中小学校、幼儿园专项规划在报送审批前，市、县（市）人民政府教育行政主管部门应当采取座谈会、论证会、听证会或者其他方式征求相关单位、专家学者和公众的意见，并将规划编制的依据、规划文本的主要内容和图纸等予以公告，公告时间不得少于三十日。
市、县（市）人民政府教育行政主管部门应当充分考虑相关单位、专家学者和公众的意见，并在报送审批的材料中附具意见采纳情况和理由。
数量下限 · 「不得少于三十日」
-/
def check_bc5d833a08e2_9 := floorMet 30
theorem rule_bc5d833a08e2_9 (actual : Nat) : check_bc5d833a08e2_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_bc5d833a08e2_9 29, check_bc5d833a08e2_9 30, check_bc5d833a08e2_9 31) = (false, true, true) := by decide

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文
第三十二条　违反本条例第十八条第二款规定，不履行矿山生态修复义务或者未按照经批准的矿山生态修复方案进行矿山生态修复的，由自然资源和规划部门责令改正，可以处矿山生态修复所需费用二倍以下罚款；拒不改正的，处矿山生态修复所需费用二倍以上五倍以下罚款，由自然资源和规划部门确定有关单位代为修复，所需费用由矿产资源开发企业承担。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_01f1c77c94f8_32 := scaledBand 2 5
theorem rule_01f1c77c94f8_32 (base paid : Nat) :
    check_01f1c77c94f8_32 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_01f1c77c94f8_32 101 201, check_01f1c77c94f8_32 101 202, check_01f1c77c94f8_32 101 505, check_01f1c77c94f8_32 101 506, check_01f1c77c94f8_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第九条　城市绿地系统规划由市、县（市）城市绿化行政主管部门会同自然资源和规划等部门，依据国土空间总体规划编制，经同级人民政府批准后实施，并报同级人民代表大会常务委员会备案。
城市绿地系统规划报送审批前，组织编制机关应当采取论证会、听证会或者其他方式征求相关单位、专家学者和公众的意见，并依法将规划草案予以公告，公告的时间不得少于三十日。
城市绿地系统规划在实施中确需改变的，应当按照原编制、批准程序重新审批和备案。
数量下限 · 「不得少于三十日」
-/
def check_bb090d543ca6_9 := floorMet 30
theorem rule_bb090d543ca6_9 (actual : Nat) : check_bb090d543ca6_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_bb090d543ca6_9 29, check_bb090d543ca6_9 30, check_bb090d543ca6_9 31) = (false, true, true) := by decide

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文
第十三条　城市规划与建设应当留足绿化用地。下列建设工程项目的绿地率按照以下规定执行：
（一）居住区绿地率不低于百分之三十；
（二）单位庭院绿地率不低于百分之三十，其中教育科研、医疗卫生、休疗养院所、机关团体、公共文化设施等单位绿地率不低于百分之三十五；交通枢纽、商业中心等绿地率不低于百分之二十；
（三）园林景观路绿地率不低于百分之四十，红线宽度大于四十五米的道路绿地率不低于百分之二十五，红线宽度大于三十米小于等于四十五米的道路绿地率不低于百分之二十，红线宽度大于十五米小于等于三十米的道路绿地率不低于百分之十五；
（四）城市河流、湖泊等水体周围的绿地率和铁路、公路的绿化带宽度应当符合城市绿地系统规划和有关技术标准。
前款第一项、第二项和第三项所列建设工程项目属于旧城区改造项目的，其绿地率按照国家相关规定执行。
比例下限 · 「不低于百分之三十五」
-/
def check_bb090d543ca6_13 := fractionMin 35 100
theorem rule_bb090d543ca6_13 (total part : Nat) :
    check_bb090d543ca6_13 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_bb090d543ca6_13 100 34, check_bb090d543ca6_13 100 35, check_bb090d543ca6_13 100 36, check_bb090d543ca6_13 0 0, check_bb090d543ca6_13 100 101) =
    (false, true, true, false, false) := by decide

/- 《新乡市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e
原文
第十八条　因国土空间规划调整或者公共利益需要拆除设置有效期未满的大型户外广告的，原审批机关应当提前三十日书面通知设置人，依法撤回户外广告设置许可；给户外广告设置人造成经济损失的，依法给予补偿。
提前量 · 「提前三十日」
-/
def check_fc66f68e80e6_18 := leadDifference 30
theorem rule_fc66f68e80e6_18 (actual : Nat) : check_fc66f68e80e6_18 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_fc66f68e80e6_18 29, check_fc66f68e80e6_18 30, check_fc66f68e80e6_18 31) = (-1, 0, 1) := by decide

end LocalLaw.Supplement
