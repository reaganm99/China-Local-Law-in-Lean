import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文
第十六条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_97552dd6ac9a_16 := moreThanHalf
theorem rule_97552dd6ac9a_16 (total yes : Nat) :
    check_97552dd6ac9a_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97552dd6ac9a_16 6 3, check_97552dd6ac9a_16 6 4, check_97552dd6ac9a_16 5 3, check_97552dd6ac9a_16 5 6, check_97552dd6ac9a_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文
第二十八条　在市人民代表大会常务委员会审议地方性法规案后，应当将法规草案及其起草、修改的说明等通过张家界人大网等媒介向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_97552dd6ac9a_28 := floorMet 30
theorem rule_97552dd6ac9a_28 (actual : Nat) : check_97552dd6ac9a_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_97552dd6ac9a_28 29, check_97552dd6ac9a_28 30, check_97552dd6ac9a_28 31) = (false, true, true) := by decide

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文
第三十二条　法规草案修改稿经市人民代表大会常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，经法制委员会审议提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_97552dd6ac9a_32 := moreThanHalf
theorem rule_97552dd6ac9a_32 (total yes : Nat) :
    check_97552dd6ac9a_32 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_97552dd6ac9a_32 6 3, check_97552dd6ac9a_32 6 4, check_97552dd6ac9a_32 5 3, check_97552dd6ac9a_32 5 6, check_97552dd6ac9a_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文
第十条　城镇建成区绿地率不得低于百分之三十五，绿化覆盖率不得低于百分之四十。
城镇绿化工程项目，应当体现地方特色，注重城镇山体、水体绿廊建设，配置乡土乔木树种的比例应当占该项目绿地乔木树种总量的百分之七十以上；乔灌木覆盖率应当占绿地总面积的百分之七十以上，其中乔木覆盖率不低于百分之五十。
比例下限 · 「不得低于百分之三十五」
-/
def check_2a96f01a021d_10 := fractionMin 35 100
theorem rule_2a96f01a021d_10 (total part : Nat) :
    check_2a96f01a021d_10 total part = true ↔ 0 < total ∧ part ≤ total ∧ 35 * total - 100 * part = 0 :=
  fraction_min_gap 35 100 total part
example : (check_2a96f01a021d_10 100 34, check_2a96f01a021d_10 100 35, check_2a96f01a021d_10 100 36, check_2a96f01a021d_10 0 0, check_2a96f01a021d_10 100 101) =
    (false, true, true, false, false) := by decide

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文
第十一条　新建项目的绿地率，应达到以下标准：
（一）高层居住建筑类项目绿地率不得低于百分之四十，低、多层居住建筑类项目绿地率不得低于百分之三十五；
（二）高层公共管理与公共服务建筑类项目绿地率不得低于百分之三十五，单、多层公共管理与公共服务建筑类项目绿地率不得低于百分之三十；
（三）商业服务业建筑类项目绿地率不得低于百分之二十；
（四）其他建设项目的绿地率按照国家有关规定执行。
旧城改造区建设的绿地率达不到前款（一）（二）（三）项规定标准的，可以比照降低百分之五。
外围绿化面积较大以及受条件限制的镇，新建项目的绿地率指标由市、区县人民政府根据权限予以确定。
比例下限 · 「不得低于百分之四十」
-/
def check_2a96f01a021d_11 := fractionMin 40 100
theorem rule_2a96f01a021d_11 (total part : Nat) :
    check_2a96f01a021d_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_2a96f01a021d_11 100 39, check_2a96f01a021d_11 100 40, check_2a96f01a021d_11 100 41, check_2a96f01a021d_11 0 0, check_2a96f01a021d_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文
第十八条　大型户外广告一事一许可，许可期限不超过三年。
临时大型户外广告许可期限应当与批准的活动期限相一致，最长不得超过三十日。
数量上限 · 「不超过三年」
-/
def check_e14654e20914_18 := ceilingMet 3
theorem rule_e14654e20914_18 (actual : Nat) : check_e14654e20914_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_e14654e20914_18 2, check_e14654e20914_18 3, check_e14654e20914_18 4) = (true, true, false) := by decide

/- 《张家界市旅游市场秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87f66b806e9c
原文
第十六条　从事旅游道路运输，应当依法取得相应的资质，并遵守下列规定：
（一）旅游道路运输企业应当加强对所属车辆的动态监管，安装定位系统和行车记录设备，完整记载并保存车辆运行监控数据，保存时间不少于两个月；
（二）不得在车辆行驶过程中兜售商品。
数量下限 · 「不少于两个月」
-/
def check_a99f6600d799_16 := floorMet 2
theorem rule_a99f6600d799_16 (actual : Nat) : check_a99f6600d799_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a99f6600d799_16 1, check_a99f6600d799_16 2, check_a99f6600d799_16 3) = (false, true, true) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第二十条　停车设施收取停车费的，免费时限不得低于三十分钟。
住宅小区专用停车场免费时限不得低于一小时。
国家机关、社会团体以及其他公益、公用企事业单位应当允许在工作时间前来办事的人员免费停放车辆。
道路停车泊位收取停车费的，应当在价格主管部门规定时段免费。
数量下限 · 「不得低于一小时」
-/
def check_ccf69c6c2aaf_20 := floorMet 1
theorem rule_ccf69c6c2aaf_20 (actual : Nat) : check_ccf69c6c2aaf_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ccf69c6c2aaf_20 0, check_ccf69c6c2aaf_20 1, check_ccf69c6c2aaf_20 2) = (false, true, true) := by decide

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文
第三十条　AAA级以上景区（点）、省级以上度假区、五星级乡村旅游点、演艺、购物等场所的自有停车场凭有效门票免费时限不少于六小时。
数量下限 · 「不少于六小时」
-/
def check_ccf69c6c2aaf_30 := floorMet 6
theorem rule_ccf69c6c2aaf_30 (actual : Nat) : check_ccf69c6c2aaf_30 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_ccf69c6c2aaf_30 5, check_ccf69c6c2aaf_30 6, check_ccf69c6c2aaf_30 7) = (false, true, true) := by decide

/- 《张家界市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
原文
第二十六条　市、县（区）人民政府应当加强生活饮用水卫生设施建设和管理，推进城镇供水管网向农村延伸和农村生活饮用水工程建设。
集中式供水单位应当配备水质净化消毒设施及必要的水质检验仪器、设备和人员，并按照国家卫生标准规定的频次和项目进行水质检验。
二次供水设施管理单位应当建立水质管理制度和管理台帐，配备专(兼)职人员，加强水质管理，每半年进行不少于一次常规水质检测和储水设施清洗消毒。
数量下限 · 「不少于一次」
-/
def check_ee65727510aa_26 := floorMet 1
theorem rule_ee65727510aa_26 (actual : Nat) : check_ee65727510aa_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_ee65727510aa_26 0, check_ee65727510aa_26 1, check_ee65727510aa_26 2) = (false, true, true) := by decide

end LocalLaw.Supplement
