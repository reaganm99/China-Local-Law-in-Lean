import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文
第十五条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案审议结果的报告和法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_9138bc4f11fe_15 := moreThanHalf
theorem rule_9138bc4f11fe_15 (total yes : Nat) :
    check_9138bc4f11fe_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9138bc4f11fe_15 6 3, check_9138bc4f11fe_15 6 4, check_9138bc4f11fe_15 5 3, check_9138bc4f11fe_15 5 6, check_9138bc4f11fe_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文
第十八条　列入常务委员会会议议程的法规案，一般应当经常务委员会两次会议审议后再交付表决。
常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明和有关专门委员会或者工作委员会对法规案审查意见的报告，由分组会议进行初步审议。
常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案修改情况的说明，由分组会议对法规草案修改稿进行审议。法制委员会根据分组会议的审议意见对法规草案修改稿进行修改，提出审议结果的报告和法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
常务委员会分组会议审议法规案时，提案人应当派人听取审议意见，回答询问；有关机关、组织应根据分组会议的要求，派人介绍情况。
过半数 · 「过半数」
-/
def check_9138bc4f11fe_18 := moreThanHalf
theorem rule_9138bc4f11fe_18 (total yes : Nat) :
    check_9138bc4f11fe_18 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9138bc4f11fe_18 6 3, check_9138bc4f11fe_18 6 4, check_9138bc4f11fe_18 5 3, check_9138bc4f11fe_18 5 6, check_9138bc4f11fe_18 0 0) =
    (false, true, true, false, false) := by decide

/- 《滁州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e421a52326
原文
第二十九条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，报省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。法规解释与法规具有同等效力。
过半数 · 「过半数」
-/
def check_9138bc4f11fe_29 := moreThanHalf
theorem rule_9138bc4f11fe_29 (total yes : Nat) :
    check_9138bc4f11fe_29 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9138bc4f11fe_29 6 3, check_9138bc4f11fe_29 6 4, check_9138bc4f11fe_29 5 3, check_9138bc4f11fe_29 5 6, check_9138bc4f11fe_29 0 0) =
    (false, true, true, false, false) := by decide

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文
第四条　市、县（市、区）人民政府应当将养老服务纳入本级国民经济和社会发展规划，制定养老服务发展规划，完善养老服务政策体系，促进养老产业融合发展。
建立健全与本行政区域老年人口增长情况、经济社会发展水平相适应的经费保障机制；将本级用于社会福利事业的彩票公益金中不低于百分之六十五的资金用于支持养老服务。
乡镇人民政府、街道办事处负责组织实施本区域内养老服务相关工作。
村民委员会、居民委员会协助做好养老服务工作。
开发区（园区）管委会按照职责做好本开发园区范围内的养老服务及其监督管理工作。
比例下限 · 「不低于百分之六十五」
-/
def check_0b0baaf00115_4 := fractionMin 65 100
theorem rule_0b0baaf00115_4 (total part : Nat) :
    check_0b0baaf00115_4 total part = true ↔ 0 < total ∧ part ≤ total ∧ 65 * total - 100 * part = 0 :=
  fraction_min_gap 65 100 total part
example : (check_0b0baaf00115_4 100 64, check_0b0baaf00115_4 100 65, check_0b0baaf00115_4 100 66, check_0b0baaf00115_4 0 0, check_0b0baaf00115_4 100 101) =
    (false, true, true, false, false) := by decide

/- 《滁州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82d166a20a62
原文
第十条　历史文化名城保护实行保护名录制度。
市、县（市、区）人民政府应当开展历史文化资源普查工作。根据普查情况，住房和城乡建设主管部门会同有关部门组织专家论证，依据有关认定标准，提出保护名录初选名单，向社会公示。公示时间不得少于三十日。公示结束后，报本级人民政府批准后公布。经国务院、省、市、县（市、区）人民政府批准或者确定公布的保护对象，直接列入保护名录。
保护名录应当载明保护对象的名称、位置、历史沿革、历史价值、保护级别和保护范围等内容。保护名录应当自本条例实施起一年内编制完成。
任何单位和个人都可以提出将具有保护价值的历史文化遗产列入保护名录的建议。
数量下限 · 「不得少于三十日」
-/
def check_1ee4ce11d046_10 := floorMet 30
theorem rule_1ee4ce11d046_10 (actual : Nat) : check_1ee4ce11d046_10 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1ee4ce11d046_10 29, check_1ee4ce11d046_10 30, check_1ee4ce11d046_10 31) = (false, true, true) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第十一条　城市绿化的规划指标，按照下列规定执行：
（一）绿化覆盖率不低于百分之四十；
（二）绿地率不低于百分之三十五；
（三）人均公园绿地面积不低于十五平方米。
比例下限 · 「不低于百分之四十」
-/
def check_49cd2bc0ffd3_11 := fractionMin 40 100
theorem rule_49cd2bc0ffd3_11 (total part : Nat) :
    check_49cd2bc0ffd3_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_49cd2bc0ffd3_11 100 39, check_49cd2bc0ffd3_11 100 40, check_49cd2bc0ffd3_11 100 41, check_49cd2bc0ffd3_11 0 0, check_49cd2bc0ffd3_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第十二条　各类建设项目应当按照规划安排绿化用地。建设项目绿地率应达到下列标准：
（一）新建居住区不低于百分之三十五；
（二）城市园林景观道路不低于百分之四十；道路红线宽度超过五十米的，不低于百分之三十；道路红线宽度在四十米以上五十米以下的，不低于百分之二十五；道路红线宽度不满四十米的，不低于百分之二十；
（三）机关团体、学校、医院、科研院所等单位不低于百分之三十五；
（四）商业中心、金融中心、仓储、交通枢纽、市政公用设施等不低于百分之二十；
（五）产生有害气体及污染的工厂不低于百分之三十，并根据国家标准设立不少于五十米的防护林带；
旧城区的改建，前款规定的绿地率可以降低，但降幅不得超过五个百分点。
数量下限 · 「不少于五十米」
-/
def check_49cd2bc0ffd3_12 := floorMet 50
theorem rule_49cd2bc0ffd3_12 (actual : Nat) : check_49cd2bc0ffd3_12 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_49cd2bc0ffd3_12 49, check_49cd2bc0ffd3_12 50, check_49cd2bc0ffd3_12 51) = (false, true, true) := by decide

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文
第十六条　城市道路应当栽植行道树。主干道行道树胸径不小于十二厘米，其他道路行道树胸径不小于八厘米；人行道的乔木覆盖率不得低于百分之七十。
道路绿化应当符合行车视线、行车净空、道路照明和行人安全通行的要求。
比例下限 · 「不得低于百分之七十」
-/
def check_49cd2bc0ffd3_16 := fractionMin 70 100
theorem rule_49cd2bc0ffd3_16 (total part : Nat) :
    check_49cd2bc0ffd3_16 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_49cd2bc0ffd3_16 100 69, check_49cd2bc0ffd3_16 100 70, check_49cd2bc0ffd3_16 100 71, check_49cd2bc0ffd3_16 0 0, check_49cd2bc0ffd3_16 100 101) =
    (false, true, true, false, false) := by decide

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文
第八条　餐厨垃圾产生者和收运、处置单位应当执行联单制度，建立台账，真实、完整记录餐厨垃圾的种类、数量、去向、用途等内容。餐厨垃圾处置单位及时将相关信息录入餐厨垃圾管理信息平台。
联单和台账资料的保存期限不少于二年。
数量下限 · 「不少于二年」
-/
def check_c34574dd3030_8 := floorMet 2
theorem rule_c34574dd3030_8 (actual : Nat) : check_c34574dd3030_8 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c34574dd3030_8 1, check_c34574dd3030_8 2, check_c34574dd3030_8 3) = (false, true, true) := by decide

end LocalLaw.Supplement
