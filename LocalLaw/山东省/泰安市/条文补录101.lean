import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文
第三十九条　供热企业应当编制年度供热设施检修计划，报供热行政主管部门，并在非采暖供热期实施，保证供热设施在使用期内安全稳定运行。
供热企业年度供热设施检修计划应当提前十五日通知用户，检查维护、改造时，相关单位和个人应当予以配合。因供热设施维护、改造给有关单位和个人造成损失的，供热企业应当给予赔偿。
供热管网达到设计使用年限或者未达到设计使用年限但是存在安全隐患的，供热企业应当进行改造。
提前量 · 「提前十五日」
-/
def check_baf467034e26_39 := leadDifference 15
theorem rule_baf467034e26_39 (actual : Nat) : check_baf467034e26_39 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_baf467034e26_39 14, check_baf467034e26_39 15, check_baf467034e26_39 16) = (-1, 0, 1) := by decide

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文
第三十条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_deea71102baa_30 := moreThanHalf
theorem rule_deea71102baa_30 (total yes : Nat) :
    check_deea71102baa_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_deea71102baa_30 6 3, check_deea71102baa_30 6 4, check_deea71102baa_30 5 3, check_deea71102baa_30 5 6, check_deea71102baa_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文
第四十六条　地方性法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决。
经常务委员会会议一次审议即交付表决的地方性法规案，由法制委员会根据常务委员会组成人员、有关的专门委员会的审议意见和各方面的意见对地方性法规案进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决。
表决前，应当将地方性法规草案表决稿印发出席会议的常务委员会组成人员。
表决以常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_deea71102baa_46 := moreThanHalf
theorem rule_deea71102baa_46 (total yes : Nat) :
    check_deea71102baa_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_deea71102baa_46 6 3, check_deea71102baa_46 6 4, check_deea71102baa_46 5 3, check_deea71102baa_46 5 6, check_deea71102baa_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文
第十二条　城市绿地建设应当选择抗逆性强、节水耐旱、抗污染、耐水湿的庇荫乔木等植物，适当配置花灌木，优先选用乡土和适生植物，合理栽植外来植物，体现生态环保要求和地方特色。
乔木和灌木的覆盖率不得低于绿地总面积的百分之七十，其中乔木覆盖率不得低于百分之五十。
比例下限 · 「不得低于百分之五十」
-/
def check_b2c5ca888163_12 := fractionMin 50 100
theorem rule_b2c5ca888163_12 (total part : Nat) :
    check_b2c5ca888163_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_b2c5ca888163_12 100 49, check_b2c5ca888163_12 100 50, check_b2c5ca888163_12 100 51, check_b2c5ca888163_12 0 0, check_b2c5ca888163_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文
第十九条　各类新建、改建、扩建工程项目，绿地用地面积占建设项目用地总面积的比例应达到下列标准：
（一）新建居住区项目不低于百分之三十五，旧城区改建、城中村改造及建筑高度不大于20米的项目可适当降低，但应不低于国家相关标准；
（二）新建学校、医院、机关团体、部队、疗养院、公共文化设施等不低于百分之三十五；
（三）仓储、商业中心等不低于百分之二十；
（四）新建园林景观路不低于百分之四十；道路红线宽度大于五十米的，不低于百分之三十；红线宽度在四十米至五十米的，不低于百分之二十五；红线宽度小于四十米的，不低于百分之二十；
（五）城市内河流、湖面等水体周边和铁路旁的防护林，以及商业、金融服务、交通枢纽等其他建设项目的绿化按照国家有关标准执行。
比例下限 · 「不低于百分之四十」
-/
def check_b2c5ca888163_19 := fractionMin 40 100
theorem rule_b2c5ca888163_19 (total part : Nat) :
    check_b2c5ca888163_19 total part = true ↔ 0 < total ∧ part ≤ total ∧ 40 * total - 100 * part = 0 :=
  fraction_min_gap 40 100 total part
example : (check_b2c5ca888163_19 100 39, check_b2c5ca888163_19 100 40, check_b2c5ca888163_19 100 41, check_b2c5ca888163_19 0 0, check_b2c5ca888163_19 100 101) =
    (false, true, true, false, false) := by decide

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文
第三十条　违反本条例第十六条规定，损毁依法设立的大汶口文化遗址保护标志、界桩等保护设施的，由文物行政部门给予警告，责令恢复原状，可以并处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_99aad82d84eb_30 := ceilingMet 50000
theorem rule_99aad82d84eb_30 (actual : Nat) : check_99aad82d84eb_30 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_99aad82d84eb_30 49999, check_99aad82d84eb_30 50000, check_99aad82d84eb_30 50001) = (true, true, false) := by decide

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
原文
第三十三条　违反本条例第十四条第二款规定，涂污、损毁或者擅自移动、拆除大运河文化遗产保护标志和界桩的，由文化和旅游主管部门责令限期改正，给予警告，可以并处五百元以下的罚款。
罚款上限 · 「五百元以下的罚款」
-/
def check_ac8b46ac042b_33 := ceilingMet 50000
theorem rule_ac8b46ac042b_33 (actual : Nat) : check_ac8b46ac042b_33 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_ac8b46ac042b_33 49999, check_ac8b46ac042b_33 50000, check_ac8b46ac042b_33 50001) = (true, true, false) := by decide

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
原文
第九条　编制专项规划、实施方案和技术规范应当召开座谈会、论证会、听证会等，广泛征求行业组织、专家及社会公众的意见和建议。
实施方案和技术规范草案应当向社会公示，公示期不得少于二十日。
数量下限 · 「不得少于二十日」
-/
def check_95b86cd61084_9 := floorMet 20
theorem rule_95b86cd61084_9 (actual : Nat) : check_95b86cd61084_9 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_95b86cd61084_9 19, check_95b86cd61084_9 20, check_95b86cd61084_9 21) = (false, true, true) := by decide

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文
第三十五条　违反本条例规定，有下列行为之一的，由县级以上气象主管机构或者其他有关行政管理部门责令改正，给予警告，可以处5万元以下的罚款；构成违反治安管理行为的，由公安机关依法给予处罚：
（一）擅自向社会发布暴雨预警信号的；
（二）传播虚假暴雨灾害预警信息和灾情的；
（三）驻泰广播、电视、报纸等媒体及其新媒体平台，以及联通、移动、电信通信运营单位未按照要求向公众传播暴雨灾害预警信号的。
罚款上限 · 「5万元以下的罚款」
-/
def check_64e73dee8304_35 := ceilingMet 5000000
theorem rule_64e73dee8304_35 (actual : Nat) : check_64e73dee8304_35 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_64e73dee8304_35 4999999, check_64e73dee8304_35 5000000, check_64e73dee8304_35 5000001) = (true, true, false) := by decide

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文
第三十三条　生活垃圾经营性收集、运输单位应当建立管理台账，并遵守以下规范：
（一）按照规定时间、地点接收符合分类要求的生活垃圾，分类收集、运输至符合规定的生活垃圾转运站或者处理场所；
（二）配备符合要求的作业人员和收集设施、运输车辆等，并保持设施、车辆整洁完好，不得将已分类投放的生活垃圾混合收集、混合运输；
（三）应当分类、密闭运输生活垃圾，防止异味扩散、滴漏、扬尘等二次污染，不得沿途丢弃、遗撒生活垃圾；
（四）运输车辆应当专车专用，在车身标明所运输生活垃圾的类别标志，安装定位、监控系统，并按规定的运输时间和路线与其他社会车辆错峰运行，避免噪声扰民；
（五）需经转运或者暂存的生活垃圾应当密闭存放、及时处理，且存放时间不得超过十二小时；
（六）及时清理作业场地、复位收集设施，保持生活垃圾收集设施和周边环境干净、整洁；
（七）采取措施规范处理收集、运输、转运、暂存过程中产生的渗滤液；
（八）其他法律法规规定和行业规范、操作规程等。
数量上限 · 「不得超过十二小时」
-/
def check_0b36fc171dda_33 := ceilingMet 12
theorem rule_0b36fc171dda_33 (actual : Nat) : check_0b36fc171dda_33 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_0b36fc171dda_33 11, check_0b36fc171dda_33 12, check_0b36fc171dda_33 13) = (true, true, false) := by decide

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
原文
第三十九条　违反本条例第二十二条规定，未取得取水申请批准文件擅自建设取水工程或者设施的，由泰山景区管委会责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除或者封闭其取水工程或者设施；逾期不拆除或者不封闭其取水工程或者设施的，依法组织拆除或者封闭，所需费用由违法行为人承担，可以处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_5d28ef99fd9b_39 := ceilingMet 5000000
theorem rule_5d28ef99fd9b_39 (actual : Nat) : check_5d28ef99fd9b_39 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_5d28ef99fd9b_39 4999999, check_5d28ef99fd9b_39 5000000, check_5d28ef99fd9b_39 5000001) = (true, true, false) := by decide

end LocalLaw.Supplement
