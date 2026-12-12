import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文
第二十六条　违反本条例第二十条规定的，由园林主管部门给予警告，并责令改正，还可当场处以五十元以下罚款；造成损失的，处以损失金额一至三倍的罚款；违反《中华人民共和国治安管理处罚条例》的，由公安部门给予处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五十元以下罚款」
-/
def check_86ca08137400_26 := ceilingMet 5000
theorem rule_86ca08137400_26 (actual : Nat) : check_86ca08137400_26 actual = true ↔ actual - 5000 = 0 :=
  ceiling_excess 5000 actual
example : (check_86ca08137400_26 4999, check_86ca08137400_26 5000, check_86ca08137400_26 5001) = (true, true, false) := by decide

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文
第十一条　市人民代表大会会议期间设立议案审查委员会。议案审查委员会在主席团领导下工作。
议案审查委员会由主任委员一人、副主任委员一至三人和委员若干人组成，其人选由常务委员会在代表中提名，由本次大会预备会议通过。
议案审查委员会会议须有全体组成人员过半数出席始得举行。会议由主任委员主持，主任委员因故不能出席会议的，可以委托副主任委员主持。
过半数 · 「过半数」
-/
def check_7041f0cb600a_11 := moreThanHalf
theorem rule_7041f0cb600a_11 (total yes : Nat) :
    check_7041f0cb600a_11 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7041f0cb600a_11 6 3, check_7041f0cb600a_11 6 4, check_7041f0cb600a_11 5 3, check_7041f0cb600a_11 5 6, check_7041f0cb600a_11 0 0) =
    (false, true, true, false, false) := by decide

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文
第十三条　议案审查委员会召开会议对代表议案进行审查，通过代表议案处理意见的报告，提出下列处理意见：
（一）代表议案符合基本要求，且涉及事项重大、解决方案具体可行、实施条件成熟的，建议列入本次大会会议议程；
（二）代表议案符合基本要求，且涉及事项重大，但具体内容需要进一步研究的，建议交由常务委员会或者专门委员会在大会闭会后审议；
（三）代表议案不符合基本要求的，建议不作为代表议案处理。
议案审查委员会关于代表议案处理意见的报告，应当经其全体组成人员的过半数通过。
对不作为代表议案处理的，由大会秘书处告知代表，建议其改作建议、批评和意见提出。
议案审查委员会召开会议时，可以邀请提出议案的代表、市人民代表大会有关专门委员会和常务委员会有关工作机构负责人列席会议听取意见。必要时，也可以要求有关机关、组织派负责人到会说明情况。
过半数 · 「过半数」
-/
def check_7041f0cb600a_13 := moreThanHalf
theorem rule_7041f0cb600a_13 (total yes : Nat) :
    check_7041f0cb600a_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7041f0cb600a_13 6 3, check_7041f0cb600a_13 6 4, check_7041f0cb600a_13 5 3, check_7041f0cb600a_13 5 6, check_7041f0cb600a_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文
第十五条　主席团决定列入大会会议议程的代表议案，应当交由各代表团进行审议。审议意见由大会秘书处负责收集，并提交议案审查委员会。议案审查委员会经研究，向主席团提出审议结果的报告和关于代表议案的决议、决定草案。主席团审议通过的代表议案决议、决定草案，应当提请大会全体会议表决，以全体代表的过半数通过。
列入大会会议议程的代表议案，在审议中有重大问题需要进一步研究的，主席团可以根据议案审查委员会审议结果的报告，提请大会全体会议决定，授权常务委员会审议，并报市人民代表大会下次会议备案或者提请市人民代表大会下次会议审议。
主席团决定列入大会会议议程的代表议案属于地方性法规案的，依照《苏州市制定地方性法规条例》有关规定执行。
过半数 · 「过半数」
-/
def check_7041f0cb600a_15 := moreThanHalf
theorem rule_7041f0cb600a_15 (total yes : Nat) :
    check_7041f0cb600a_15 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7041f0cb600a_15 6 3, check_7041f0cb600a_15 6 4, check_7041f0cb600a_15 5 3, check_7041f0cb600a_15 5 6, check_7041f0cb600a_15 0 0) =
    (false, true, true, false, false) := by decide

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文
第三十九条　全面推行工程建设项目分级分类管理。发展和改革、自然资源和规划、住房和城乡建设、交通运输、数据（政务服务）等部门应当根据项目性质、投资规模、风险程度等，分别制定审批流程图，明确审批事项、审批时限及申报材料清单，推行工程建设项目联合审批、多图一审、联合验收。完善工程建设项目审批管理系统，推进工程建设项目审批管理系统与投资审批、规划、消防等管理系统数据实时共享，实现信息一次填报、材料一次上传、相关评审意见和审批结果即时推送。
探索桩基工程和主体工程施工许可分阶段办理，房屋建筑工程的建设单位依法确定总承包单位，承诺自愿承担规划变更或者设计方案调整风险并依法建设的，取得桩基工程施工图设计文件审查意见后，可以申请桩基施工许可。
根据施工图审查改革规定，依照法定程序报经同意后，实行免审承诺制。对已经作出施工图免审承诺的项目，不需要施工图审查合格证明就可以办理施工许可证。
对带方案挂牌出让地块和有意向单位的产业用地，探索推动项目建设条件核实与固定资产投资项目节能审查等评估评价工作并行开展，同步落实建设条件和管控要求，推进拿地即开工工作。
对重大工程建设项目中不影响安全和公共利益的非关键要件，在审批流程中探索试行容缺后补机制，允许市场主体在竣工验收备案前补齐相关材料。对社会投资的小型低风险工程建设项目，可以合并办理建设工程规划许可和施工许可，全流程审批时间不超过十个工作日。
数量上限 · 「不超过十个工作日」
-/
def check_2395f509a9ed_39 := ceilingMet 10
theorem rule_2395f509a9ed_39 (actual : Nat) : check_2395f509a9ed_39 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_2395f509a9ed_39 9, check_2395f509a9ed_39 10, check_2395f509a9ed_39 11) = (true, true, false) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第十一条　业主代表大会由业主按照比例推选的代表组成，业主代表一般不少于三十人，业主代表可以按幢或者结合实际情况推选。
业主代表在参加业主代表大会前，应当就业主代表大会会议拟讨论的事项书面征求所代表的业主的意见；凡需全体业主共同决定的事项，业主的赞同、反对及弃权的意见经本人签字后，由业主代表提交业主代表大会会议。
数量下限 · 「不少于三十人」
-/
def check_fe2ad679a073_11 := floorMet 30
theorem rule_fe2ad679a073_11 (actual : Nat) : check_fe2ad679a073_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fe2ad679a073_11 29, check_fe2ad679a073_11 30, check_fe2ad679a073_11 31) = (false, true, true) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第二十三条　业主委员会会议每季度至少召开一次，由主任或者主任委托的副主任召集。经业主委员会主任或者三分之一以上业主委员会成员提议，可以召开临时会议，由提议人召集。会议应当有过半数成员出席方能召开，作出决定应当经业主委员会成员过半数通过方为有效。业主委员会会议应当有书面记录，经出席会议的成员签字后存档。
比例下限 · 「三分之一以上」
-/
def check_fe2ad679a073_23 := fractionMin 1 3
theorem rule_fe2ad679a073_23 (total part : Nat) :
    check_fe2ad679a073_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 3 * part = 0 :=
  fraction_min_gap 1 3 total part
example : (check_fe2ad679a073_23 3 0, check_fe2ad679a073_23 3 1, check_fe2ad679a073_23 3 2, check_fe2ad679a073_23 0 0, check_fe2ad679a073_23 3 4) =
    (false, true, true, false, false) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第四十八条　业主依照法定程序共同决定解聘物业服务人的，可以解除物业服务合同。决定解聘的，应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
依据前款规定解除合同造成物业服务人损失的，除不可归责于业主的事由外，业主应当赔偿损失。
提前量 · 「提前六十日」
-/
def check_fe2ad679a073_48 := leadDifference 60
theorem rule_fe2ad679a073_48 (actual : Nat) : check_fe2ad679a073_48 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_fe2ad679a073_48 59, check_fe2ad679a073_48 60, check_fe2ad679a073_48 61) = (-1, 0, 1) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第四十九条　物业服务合同期限届满九十日前，业主委员会应当组织召开业主大会会议，决定续聘或者另聘物业服务人，并将决定书面通知原物业服务人，但是合同对通知期限另有约定的除外；同时书面告知物业所在地的县级市（区）物业管理行政主管部门和镇人民政府（街道办事处），并在物业管理区域内显著位置公告。
物业服务人决定不再续签物业服务合同的，应当在物业服务合同期限届满九十日前书面通知业主或者业主委员会，但是合同对通知期限另有约定的除外；同时书面告知物业所在地的县级市（区）物业管理行政主管部门和镇人民政府（街道办事处），并在物业管理区域内显著位置公告。
业主依法共同决定续聘的，业主委员会应当在物业服务合同期限届满前与原物业服务人续签物业服务合同。
物业服务合同期限届满，业主没有依法作出续聘或者另聘决定，物业服务人继续提供物业服务的，原物业服务合同继续有效，但是服务期限为不定期。当事人可以随时解除不定期物业服务合同，但是应当提前六十日书面通知另一方当事人；同时书面告知物业所在地的县级市（区）物业管理行政主管部门和镇人民政府（街道办事处），并在物业管理区域内显著位置公告。
提前量 · 「提前六十日」
-/
def check_fe2ad679a073_49 := leadDifference 60
theorem rule_fe2ad679a073_49 (actual : Nat) : check_fe2ad679a073_49 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_fe2ad679a073_49 59, check_fe2ad679a073_49 60, check_fe2ad679a073_49 61) = (-1, 0, 1) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第五十一条　业主与物业服务人可以采取包干制或者酬金制等方式约定物业费。
实行包干制的，业主向物业服务人支付固定物业费，盈余或者亏损均由物业服务人享有或者承担。
实行酬金制的，物业服务人在预收的物业服务资金中按照约定比例或者约定数额提取酬金，其余部分用于物业服务合同约定的支出，结余由业主享有，不足由业主承担。
物业服务人可以根据物业服务合同预收物业费，但是预收物业费的期限最长不得超过一年。
数量上限 · 「最长不得超过一年」
-/
def check_fe2ad679a073_51 := ceilingMet 1
theorem rule_fe2ad679a073_51 (actual : Nat) : check_fe2ad679a073_51 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_fe2ad679a073_51 0, check_fe2ad679a073_51 1, check_fe2ad679a073_51 2) = (true, true, false) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第五十四条　建设单位、物业服务人等利用业主的共有部分产生的公共收益，属于业主共有，应当单独列账。
业主大会成立前，需要占用业主共有的道路或者其他场地用于停放汽车的，应当在前期物业服务合同中约定。
业主大会成立后，需要占用业主共有的道路或者其他场地用于停放汽车，以及利用业主共有部分从事广告等经营性活动的，物业服务人应当提请业主大会或者业主大会授权的业主委员会决定后，依法办理有关手续并公示。利用业主共有部分从事广告等经营性活动的，还应当经有利害关系的业主同意。
公共收益扣除必要的合理支出后应当主要用于补充住宅专项维修资金，也可以按照业主大会的决定用于物业管理方面的其他需要。公共收益主要用于补充住宅专项维修资金的，应当按年度补充，补充比例应当不低于百分之五十。
比例下限 · 「不低于百分之五十」
-/
def check_fe2ad679a073_54 := fractionMin 50 100
theorem rule_fe2ad679a073_54 (total part : Nat) :
    check_fe2ad679a073_54 total part = true ↔ 0 < total ∧ part ≤ total ∧ 50 * total - 100 * part = 0 :=
  fraction_min_gap 50 100 total part
example : (check_fe2ad679a073_54 100 49, check_fe2ad679a073_54 100 50, check_fe2ad679a073_54 100 51, check_fe2ad679a073_54 0 0, check_fe2ad679a073_54 100 101) =
    (false, true, true, false, false) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第七十条　物业管理区域内规划用于停放汽车的车位、车库，建设单位应当首先满足本区域内业主的停车需要，其归属由当事人通过出售、附赠或者出租等方式约定。物业管理区域内规划配建的访客汽车停车位、车库不得出售、附赠或者出租。未配建访客汽车停车位的，经业主大会决定可以依法合理设置访客汽车停车位。
建设单位应当在物业管理区域内显著位置公示拟出售、附赠或者出租车位、车库的产权证明文件和出售、出租价格以及平面位置图等，并实时标注出售、附赠、出租等情况。
物业管理区域内车位、车库总数量少于物业管理区域内房屋套数的，建设单位不得将车位、车库附赠予特定业主。物业管理区域内车位、车库总数量等于或者超出物业管理区域内房屋套数的，每户业主受赠车位、车库不得超过一个。
建设单位拟出售车位、车库数量少于本区域要求购买车位、车库业主的房屋套数时，应当通过抽签等公平方式确定，每户业主只能购买一个车位或者车库。
建设单位未出售或者未附赠的车位、车库，应当优先出租给本区域内业主，租金按照价格行政管理部门核定的标准执行；业主要求承租车位、车库的，建设单位不得只售不租。拟出租车位、车库数量少于本区域要求承租车位、车库业主的房屋套数时，应当通过抽签等公平方式确定给未购买或者未受赠车位、车库的业主，每户业主只能承租一个车位或者车库。
在首先满足本物业管理区域内业主的购买和承租需要后还有多余车位、车库的，可以出租给本物业管理区域外的单位、个人，每次出租的租赁期限不得超过六个月，但车位、车库不得转让给业主以外的单位、个人。
数量上限 · 「不得超过六个月」
-/
def check_fe2ad679a073_70 := ceilingMet 6
theorem rule_fe2ad679a073_70 (actual : Nat) : check_fe2ad679a073_70 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_fe2ad679a073_70 5, check_fe2ad679a073_70 6, check_fe2ad679a073_70 7) = (true, true, false) := by decide

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文
第八十五条　本条例对公告和公示的期限未作具体规定的，期限不少于七日。
数量下限 · 「不少于七日」
-/
def check_fe2ad679a073_85 := floorMet 7
theorem rule_fe2ad679a073_85 (actual : Nat) : check_fe2ad679a073_85 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_fe2ad679a073_85 6, check_fe2ad679a073_85 7, check_fe2ad679a073_85 8) = (false, true, true) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第二十条　公共汽车客运按照国家有关规定实行特许经营，交通运输主管部门应当与取得线路运营权的经营者签订线路特许经营协议。线路运营权每期期限最长不超过八年。
公共汽车线路运营权实行无偿授予，交通运输主管部门不得拍卖公共汽车线路运营权。经营者不得转让、出租或者变相转让、出租公共汽车线路运营权。
经营者取得线路运营权的，应当按照有关规定申请配发道路运输证件，并随车携带。
数量上限 · 「不超过八年」
-/
def check_b348a4d7de94_20 := ceilingMet 8
theorem rule_b348a4d7de94_20 (actual : Nat) : check_b348a4d7de94_20 actual = true ↔ actual - 8 = 0 :=
  ceiling_excess 8 actual
example : (check_b348a4d7de94_20 7, check_b348a4d7de94_20 8, check_b348a4d7de94_20 9) = (true, true, false) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第二十四条　经营者应当按照核准的线路、站点、首末班次时间、运营间隔、票价、车型、车辆载客数组织运营。
经营者根据公共汽车线网规划以及公众出行需求、乘客流量分布等情况，确需调整线路、站点、班次、时间的，应当提前向注册地交通运输主管部门提出申请。交通运输主管部门应当将调整方案向社会公开征求意见，同意调整的，经营者应当提前十日向社会公布，并在线路各站点公示。
提前量 · 「提前十日」
-/
def check_b348a4d7de94_24 := leadDifference 10
theorem rule_b348a4d7de94_24 (actual : Nat) : check_b348a4d7de94_24 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_b348a4d7de94_24 9, check_b348a4d7de94_24 10, check_b348a4d7de94_24 11) = (-1, 0, 1) := by decide

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文
第二十五条　线路运营权期限届满九十日前，经营者应当向交通运输主管部门提出取得新一期线路运营权的申请。交通运输主管部门根据经营者运营服务的状况，决定是否授予其线路运营权。同意延续的，应当与经营者重新签订线路特许经营协议；不同意延续的，应当书面告知理由。
经营者需要终止经营的，应当提前九十日向注册地交通运输主管部门提出申请；未经同意，不得停运；同意终止的，自拟终止运营之日二十日前向社会公告。
提前量 · 「提前九十日」
-/
def check_b348a4d7de94_25 := leadDifference 90
theorem rule_b348a4d7de94_25 (actual : Nat) : check_b348a4d7de94_25 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_b348a4d7de94_25 89, check_b348a4d7de94_25 90, check_b348a4d7de94_25 91) = (-1, 0, 1) := by decide

/- 《苏州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a69fd79e4
原文
第十九条　公路建筑控制区按照以下规定划定：从公路用地外缘起，一级公路不少于二十米，二级公路不少于十五米，三级公路不少于十米，四级公路不少于五米。
公路用地的范围按照以下标准确定：
（一）公路两侧有边沟、截水沟、坡脚护坡道的，其用地范围为边沟、截水沟、护坡道坡脚线外侧一级公路二米，二级及二级以下公路一米的区域；
（二）公路两侧无边沟、截水沟、坡脚护坡道的，其用地范围为坡脚线外侧一级公路二米，二级及二级以下公路一米的区域；无坡脚线的，从路肩外侧一级公路五米，二级及二级以下公路四米的区域。
公路弯道内侧以及平交道口建筑控制区应当按照国家规定满足行车视距或者改作立体交叉、设置辅道的要求。
数量下限 · 「不少于二十米」
-/
def check_730129860432_19 := floorMet 20
theorem rule_730129860432_19 (actual : Nat) : check_730129860432_19 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_730129860432_19 19, check_730129860432_19 20, check_730129860432_19 21) = (false, true, true) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文
第十二条　出租的每间居室人均使用面积不得低于四平方米。
出租的每间居室居住的人数不得超过两人。但是，有法定赡养、抚养、扶养义务关系的除外。
数量上限 · 「不得超过两人」
-/
def check_04ff206d1311_12 := ceilingMet 2
theorem rule_04ff206d1311_12 (actual : Nat) : check_04ff206d1311_12 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_04ff206d1311_12 1, check_04ff206d1311_12 2, check_04ff206d1311_12 3) = (true, true, false) := by decide

/- 《苏州市出租房屋居住安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac3a4b140a6f
原文
第十五条　出租人应当遵守下列规定：
（一）提供符合本条例规定条件的出租房屋。
（二）不得向无合法有效身份证明的个人出租房屋，或者未经监护人同意向不满十六周岁的未成年人出租房屋。
（三）督促非本市户籍的承租人及时办理流动人口居住登记；承租人是境外人员的，督促其及时办理临时住宿登记。
（四）签订治安责任保证书。
（五）向业主委员会或者物业服务企业提供承租人的联系方式，告知并督促承租人遵守住宅区管理规约。未委托物业服务企业实施物业管理的，向居民委员会或者村民委员会提供承租人的联系方式。
（六）告知承租人用电、用气、用水等安全注意事项。
（七）依法缴纳房屋出租的相关税费。
（八）对出租房屋定期进行安全检查，及时发现和排除安全隐患。
（九）发现承租人有违法犯罪活动或者有违法犯罪嫌疑的，应当及时向公安机关报告。
（十）法律、法规规定出租人应当遵守的其他规定。
出租房屋内出租居室达到十间以上，或者出租床位达到十个以上的，出租人应当建立相应的管理制度，确定管理人员，落实安全管理职责。
出租人委托他人管理出租房屋的，受托人应当遵守本条例的有关规定。
未满周岁 · 「不满十六周岁」
-/
def check_04ff206d1311_15 := younger 16
theorem rule_04ff206d1311_15 (actual : Nat) : check_04ff206d1311_15 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_04ff206d1311_15 15, check_04ff206d1311_15 16, check_04ff206d1311_15 17) = (true, false, false) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第三十三条　地方性法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_7b2fa61a8f39_33 := moreThanHalf
theorem rule_7b2fa61a8f39_33 (total yes : Nat) :
    check_7b2fa61a8f39_33 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7b2fa61a8f39_33 6 3, check_7b2fa61a8f39_33 6 4, check_7b2fa61a8f39_33 5 3, check_7b2fa61a8f39_33 5 6, check_7b2fa61a8f39_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第四十三条　地方性法规案经常务委员会会议第一次审议后，法制工作委员会应当将地方性法规草案及其说明等有关资料，在苏州人大网等媒体上公布，公开征求意见；直接关系人民群众切身利益、社会普遍关注的地方性法规案，可以将地方性法规草案在《苏州日报》上公布。地方性法规草案向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
地方性法规草案修改稿应当在苏州人大网等媒体上公布，公开征求意见。
数量下限 · 「不少于三十日」
-/
def check_7b2fa61a8f39_43 := floorMet 30
theorem rule_7b2fa61a8f39_43 (actual : Nat) : check_7b2fa61a8f39_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_7b2fa61a8f39_43 29, check_7b2fa61a8f39_43 30, check_7b2fa61a8f39_43 31) = (false, true, true) := by decide

/- 《苏州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61c176012cb5
原文
第四十八条　地方性法规草案修改稿经常务委员会会议审议后，法制委员会根据审议意见进行修改，提出地方性法规草案表决稿，经主任会议同意后提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_7b2fa61a8f39_48 := moreThanHalf
theorem rule_7b2fa61a8f39_48 (total yes : Nat) :
    check_7b2fa61a8f39_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_7b2fa61a8f39_48 6 3, check_7b2fa61a8f39_48 6 4, check_7b2fa61a8f39_48 5 3, check_7b2fa61a8f39_48 5 6, check_7b2fa61a8f39_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文
第二十五条　鼓励对高度不超过五十米的非住宅建筑平屋顶实施屋顶绿化。
鼓励对高架道路、轨道交通、过街天桥、环卫设施等市政公用设施实施垂直绿化。
实施立体绿化的，应当遵循安全、科学、美观的原则，并接受城市绿化、住房和城乡建设、城市管理、交通运输等部门的指导。
城市建设项目实施立体绿化的，可以按照国家和省有关立体绿化技术规范折算绿地面积。
数量上限 · 「不超过五十米」
-/
def check_9df9532956e3_25 := ceilingMet 50
theorem rule_9df9532956e3_25 (actual : Nat) : check_9df9532956e3_25 actual = true ↔ actual - 50 = 0 :=
  ceiling_excess 50 actual
example : (check_9df9532956e3_25 49, check_9df9532956e3_25 50, check_9df9532956e3_25 51) = (true, true, false) := by decide

/- 《苏州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584fc0e94141e
原文
第三十条　任何单位和个人不得擅自占用城市绿地，占用的城市绿地，应当限期归还。
因国土空间规划调整确需占用城市绿地的，应当征求城市绿化行政主管部门意见，并补足相同类型、面积的城市绿地和其他费用。
因建设或者其他特殊原因需要临时占用城市绿地的，应当经城市绿化行政主管部门批准，并按照有关规定办理临时占用城市绿地手续，支付相关费用。
临时占用城市绿地的期限一般不超过二年；确需延长的，应当办理延期手续。占用人应当在被占用城市绿地四周显著位置设立告示牌。占用期满，占用人应当按照规定限期恢复原状。
数量上限 · 「不超过二年」
-/
def check_9df9532956e3_30 := ceilingMet 2
theorem rule_9df9532956e3_30 (actual : Nat) : check_9df9532956e3_30 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_9df9532956e3_30 1, check_9df9532956e3_30 2, check_9df9532956e3_30 3) = (true, true, false) := by decide

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文
第十七条　经本人申请，用人单位批准，女职工在产假期满后，可以休不超过六个月的哺乳假，待遇不得低于当地最低工资标准的百分之八十；超过六个月的，待遇由双方协商确定。
鼓励用人单位采取居家远程办公、弹性工作制等方式，合理安排孕期、哺乳期女职工工作。
数量上限 · 「不超过六个月」
-/
def check_d1d6580b7926_17 := ceilingMet 6
theorem rule_d1d6580b7926_17 (actual : Nat) : check_d1d6580b7926_17 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_d1d6580b7926_17 5, check_d1d6580b7926_17 6, check_d1d6580b7926_17 7) = (true, true, false) := by decide

/- 《苏州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9410fdf0377d
原文
第十七条　巡游车运价实行政府定价或者政府指导价。发展和改革部门应当会同交通运输部门综合考虑市场供需、运营成本、交通状况、服务质量、居民收入等因素，加强客运出租汽车价格监测，合理确定巡游车运价构成与标准，建立完善巡游车运价动态调整机制。
网约车运价实行市场调节价。网约车经营者应当综合考虑市场供需、运营成本、司机收入水平等因素，合理确定网约车运价，实行明码标价。确定、调整计价规则，应当公开征求网约车驾驶员以及工会组织、行业协会等有关方面的意见，并提前七日通过公司网站、移动互联网应用程序向社会公告。市人民政府认为确有必要的，可以依法实行政府指导价。
提前量 · 「提前七日」
-/
def check_b777bb285ffe_17 := leadDifference 7
theorem rule_b777bb285ffe_17 (actual : Nat) : check_b777bb285ffe_17 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_b777bb285ffe_17 6, check_b777bb285ffe_17 7, check_b777bb285ffe_17 8) = (-1, 0, 1) := by decide

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文
第五条　居家老年人享受政府提供的下列居家养老基本公共服务：
（一）本市户籍和非本市户籍在本市退休的老年人定期免费体检；
（二）本市户籍的八十周岁以上老年人、七十周岁以上的计划生育特别扶助对象，每户每月享受不少于三小时免费生活照料服务；
（三）本市户籍属于政府养老援助对象的老年人，日常生活需要半护理的每户每月享受不少于三十六小时、日常生活需要全护理的每户每月享受不少于四十八小时免费生活照料服务；
（四）本市户籍七十周岁以上老年人由政府购买意外伤害保险；
（五）享受国家和地方规定的其他居家养老服务。
市和县级市（区）人民政府应当根据老年人口自然增长和经济社会发展水平，逐步增加居家养老基本公共服务内容，扩大服务对象范围，提高政府承担费用标准。
政府提供居家养老基本公共服务可以采用购买服务的方式。
数量下限 · 「不少于三小时」
-/
def check_1eea07e43284_5 := floorMet 3
theorem rule_1eea07e43284_5 (actual : Nat) : check_1eea07e43284_5 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_1eea07e43284_5 2, check_1eea07e43284_5 3, check_1eea07e43284_5 4) = (false, true, true) := by decide

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文
第十九条　禁止任何单位和个人擅自占用城市道路。确需临时占用城市道路的，应当经市政设施行政主管部门和公安机关交通管理部门批准，并按照规定向市政设施行政主管部门缴纳城市道路临时占用费，领取《临时占用道路许可证》。
经批准临时占用城市道路的，应当采取防护措施，悬挂《临时占用道路许可证》。占用期限不得超过三个月，需要继续占用的，应当办理延续手续，但占用总期限不得超过六个月。占用期满，应当向发证部门申请查验后注销《临时占用道路许可证》。造成城市道路损坏的，应当按照规定赔偿。
数量上限 · 「不得超过三个月」
-/
def check_8cac99031325_19 := ceilingMet 3
theorem rule_8cac99031325_19 (actual : Nat) : check_8cac99031325_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_8cac99031325_19 2, check_8cac99031325_19 3, check_8cac99031325_19 4) = (true, true, false) := by decide

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文
第二十二条　违反本条例第九条第三款规定，新建、扩建、改建住宅区未按照规划同步建设公共体育健身设施的，由规划行政部门责令建设单位限期补建，并处以建设费用二倍以上三倍以下罚款。
倍数罚款 · 「二倍以上三倍以下罚款」
-/
def check_36d476ebea05_22 := scaledBand 2 3
theorem rule_36d476ebea05_22 (base paid : Nat) :
    check_36d476ebea05_22 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 1 * base :=
  scaled_offset 2 3 base paid (by decide)
example : (check_36d476ebea05_22 101 201, check_36d476ebea05_22 101 202, check_36d476ebea05_22 101 303, check_36d476ebea05_22 101 304, check_36d476ebea05_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文
第二十三条　白蚁预防的包治期限不得低于十五年，白蚁灭治包治期限不得低于两年。
白蚁预防费和包治期内的复查复治、防治新技术新药物的推广应用以及白蚁危害突发事件处置等相关费用，由同级财政预算安排保障。
数量下限 · 「不得低于十五年」
-/
def check_5d58f81c4c83_23 := floorMet 15
theorem rule_5d58f81c4c83_23 (actual : Nat) : check_5d58f81c4c83_23 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_5d58f81c4c83_23 14, check_5d58f81c4c83_23 15, check_5d58f81c4c83_23 16) = (false, true, true) := by decide

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文
第十六条　教育督导的基本形式为综合督导、专项督导、经常性督导和随访督导。
教育督导机构应当每三至五年对本级人民政府有关部门、下级人民政府和本行政区域管辖的每所学校的教育工作，至少进行一次全面系统的综合督导。
教育督导机构可以根据需要，对被督导单位的单项或者几项教育工作进行专项督导。
教育督导机构应当指派督学对教育督导责任区内学校开展经常性督导，每月至少一次。
教育督导机构应当根据需要，对被督导单位开展随访督导。
数量下限 · 「至少一次」
-/
def check_841d0bc83b42_16 := floorMet 1
theorem rule_841d0bc83b42_16 (actual : Nat) : check_841d0bc83b42_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_841d0bc83b42_16 0, check_841d0bc83b42_16 1, check_841d0bc83b42_16 2) = (false, true, true) := by decide

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文
第二十条　建设项目确需临时占用湿地的，应当依据土地管理、水资源管理、河道管理、湖泊保护、森林等有关法律、法规办理，并按照管理权限征求林业部门意见。用地单位或者个人应当明确湿地占用范围、期限、用途、保护措施及占用期满后的恢复措施。
经批准临时占用湿地的，不得修建永久性建筑物。临时占用湿地的期限一般不得超过二年。临时占用期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。临时占用湿地的审批部门应当对用地单位或者个人占用、恢复湿地的情况进行监督。
数量上限 · 「不得超过二年」
-/
def check_e1a12cb1528a_20 := ceilingMet 2
theorem rule_e1a12cb1528a_20 (actual : Nat) : check_e1a12cb1528a_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_e1a12cb1528a_20 1, check_e1a12cb1528a_20 2, check_e1a12cb1528a_20 3) = (true, true, false) := by decide

/- 《苏州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f186651205b6
原文
第二十九条　生活垃圾收集、运输、处置单位在约定服务期内，不得擅自停业、歇业。确需停业、歇业的，应当提前六个月书面向环境卫生主管部门报告。
提前量 · 「提前六个月」
-/
def check_bf401be61809_29 := leadDifference 6
theorem rule_bf401be61809_29 (actual : Nat) : check_bf401be61809_29 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_bf401be61809_29 5, check_bf401be61809_29 6, check_bf401be61809_29 7) = (-1, 0, 1) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第十一条　电梯机房、井道、底坑等有防水要求的土建工程，防渗漏保修期限自工程竣工验收合格之日起不得少于五年。
新建商品房出卖人应当向买受人告知电梯的数量、额定速度、额定载重量等配置信息，并载入商品房买卖合同。
数量下限 · 「不得少于五年」
-/
def check_e4260a4354b5_11 := floorMet 5
theorem rule_e4260a4354b5_11 (actual : Nat) : check_e4260a4354b5_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e4260a4354b5_11 4, check_e4260a4354b5_11 5, check_e4260a4354b5_11 6) = (false, true, true) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第十六条　在本市范围内使用的电梯，电梯制造单位或者销售单位承担保修责任的期限，自电梯安装监督检验合格之日起不得少于五年；在保修期限内提供涉及电梯质量问题的修理服务，不得收取任何费用。
电梯制造单位应当保证在用电梯的配件供应，确保电梯及其主要部件和安全保护装置可追溯，并且明示电梯主要部件的维修价格和质量保证期限。
数量下限 · 「不得少于五年」
-/
def check_e4260a4354b5_16 := floorMet 5
theorem rule_e4260a4354b5_16 (actual : Nat) : check_e4260a4354b5_16 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e4260a4354b5_16 4, check_e4260a4354b5_16 5, check_e4260a4354b5_16 6) = (false, true, true) := by decide

/- 《苏州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc618642139e0
原文
第二十条　电梯使用单位应当遵守下列规定：
（一）电梯投入使用前，建立岗位责任、日常巡查、隐患治理、应急救援等安全管理制度，按照规定设置安全管理机构、配备安全管理人员，并在管理区域内公示；
（二）在电梯显著位置张贴使用须知、警示标志、应急救援电话、使用标志等标识；
（三）保持电梯机房、井道、底坑干燥，无渗漏水，满足电梯安全运行的通风、温度、湿度、光照度等环境要求；
（四）按照规定对电梯公共接触部位进行清洁和消毒；
（五）不得在电梯机房、井道内安装或者放置与电梯运行无关的设施和物品；
（六）确保电梯应急照明、紧急报警、通话、视频监控等装置有效，视频信息保存期限不少于三十日；
（七）装修电梯轿厢，不得影响电梯安全性能，不得改变轿厢、层门的结构；
（八）在电梯轿厢内安装的广告设施不得影响电梯的安全；
（九）实行电梯运行值班制度，确保电梯使用期间值班人员在岗、救援服务的联系正常、应急救援通道安全畅通，按照规定组织应急救援演练；
（十）对运载易造成电梯损坏的物品，采取规范的安全防护技术措施或者安排人员进行现场管理；
对维护保养进行现场监督，配合做好现场安全工作；
发现电梯困人或者接到紧急呼救时，立即通知维护保养单位，并做好被困人员的安抚工作，配合做好救援工作；
电梯需要停止使用的，采取规范的防护措施，并公告停止使用的情况；
法律、法规以及安全技术规范规定的其他要求。
数量下限 · 「不少于三十日」
-/
def check_e4260a4354b5_20 := floorMet 30
theorem rule_e4260a4354b5_20 (actual : Nat) : check_e4260a4354b5_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e4260a4354b5_20 29, check_e4260a4354b5_20 30, check_e4260a4354b5_20 31) = (false, true, true) := by decide

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文
第二十条　利用财政性资金设立的高等学校、科研机构获得的职务科技成果，应当将不低于百分之八十的转化收益作为对研发和成果转化做出主要贡献的集体和个人的奖励。
科技成果完成单位对完成、转化该项科技成果做出重要贡献人员给予的现金奖励，计入所在单位绩效工资总量，不受核定的绩效工资总量限制，不计入人力资源社会保障、财政部门核定单位绩效工资总量的基数，不计入社会保险缴费基数，并按照规定享受税收优惠政策。
比例下限 · 「不低于百分之八十」
-/
def check_89dce6e46fe9_20 := fractionMin 80 100
theorem rule_89dce6e46fe9_20 (total part : Nat) :
    check_89dce6e46fe9_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 80 * total - 100 * part = 0 :=
  fraction_min_gap 80 100 total part
example : (check_89dce6e46fe9_20 100 79, check_89dce6e46fe9_20 100 80, check_89dce6e46fe9_20 100 81, check_89dce6e46fe9_20 0 0, check_89dce6e46fe9_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文
第十七条　轨道交通工程完工后，轨道交通经营单位应当按照国家和省规定进行工程验收，并开展试运行，试运行不少于三个月。试运行期满后，按照国家和省规定进行试运营基本条件评审，评审合格并经市人民政府批准后，可以试运营，试运营不少于一年。
轨道交通试运营期满、项目竣工验收合格后，方可正式运营。
数量下限 · 「不少于三个月」
-/
def check_b805f67a0e0e_17 := floorMet 3
theorem rule_b805f67a0e0e_17 (actual : Nat) : check_b805f67a0e0e_17 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_b805f67a0e0e_17 2, check_b805f67a0e0e_17 3, check_b805f67a0e0e_17 4) = (false, true, true) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第三十五条　在道路上驾驶机动车，应当遵守下列规定：
（一）驾驶人不得有穿拖鞋、穿跟高四厘米以上的高跟鞋、赤脚、吸烟或者以手持方式使用电子设备，以及其他妨碍安全驾驶机动车的行为；
（二）载客汽车车厢内放置的物品，不得超过椅背高度并遮挡车窗，不得突出车身以外；
（三）行经有交通信号灯控制的路口，应当按照交通信号灯指示或者交通警察指挥通行，遇有先被放行的车辆、行人尚未通过路口的，让其优先通行；
（四）交通信号灯红灯亮时，车辆不得进入路口掉头；
（五）同方向直行车辆放行时，有左转延长待转区的，左转弯车辆应当依次进入待转区等待；
（六）不得安排未满十二周岁的未成年人乘坐副驾驶座位；
（七）驾驶家庭乘用车携带未满四周岁的未成年人的，应当正确使用符合国家标准的儿童安全座椅；
（八）不得驾驶机动车在道路上追逐竞驶；
（九）临时停车时，应当紧靠道路右侧并开启危险报警闪光灯或者右转向灯；
（十）夜间有路灯照明时，不得使用远光灯，遇有雨雾等恶劣气象条件的除外；
（十一）牵引故障机动车的，应当在最右侧机动车道行驶；
（十二）法律、法规的其他规定。
禁止工程机械、单位内部使用的机具上道路行驶。
未满周岁 · 「未满十二周岁」
-/
def check_8c99fac24514_35 := younger 12
theorem rule_8c99fac24514_35 (actual : Nat) : check_8c99fac24514_35 actual = true ↔ 0 < 12 - actual :=
  younger_gap 12 actual
example : (check_8c99fac24514_35 11, check_8c99fac24514_35 12, check_8c99fac24514_35 13) = (true, false, false) := by decide

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文
第三十八条　市政公用、环卫、绿化等单位的车辆及作业人员在道路上作业，应当遵守下列规定：
（一）车辆开启黄色标志灯和危险报警闪光灯；
（二）在车行道停车作业时，白天在来车方向不少于三十米、夜间不少于五十米的地点设置反光的安全警示标志；
（三）作业人员按照规定穿戴反光服饰，横穿车行道时直行通过；
（四）禁止逆行；
（五）禁止在交通高峰时段作业，但应急、抢修等特殊情形除外。
数量下限 · 「不少于三十米」
-/
def check_8c99fac24514_38 := floorMet 30
theorem rule_8c99fac24514_38 (actual : Nat) : check_8c99fac24514_38 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8c99fac24514_38 29, check_8c99fac24514_38 30, check_8c99fac24514_38 31) = (false, true, true) := by decide

end LocalLaw.Supplement
