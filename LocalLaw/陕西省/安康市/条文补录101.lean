import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文
第三十一条　损毁、涂改、遮挡或者擅自拆除、移动化龙山保护区界线标志的，由化龙山保护区管理机构责令停止违法行为、采取补救措施，可以处二万元以下的罚款；造成损失的，依法承担赔偿责任。
在化龙山保护区开展调查监测、科研观测、标本采集的单位和个人，未向化龙山保护区管理机构提交相关活动成果的，由化龙山保护区管理机构责令改正，可以处五千元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_bc198767c740_31 := ceilingMet 2000000
theorem rule_bc198767c740_31 (actual : Nat) : check_bc198767c740_31 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_bc198767c740_31 1999999, check_bc198767c740_31 2000000, check_bc198767c740_31 2000001) = (true, true, false) := by decide

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文
第三十三条　化龙山保护区区域内原有居民违反本条例第二十五条第一款规定开展生产生活活动的，由化龙山保护区管理机构责令改正，根据情节轻重可以处二千元以下的罚款。
罚款上限 · 「二千元以下的罚款」
-/
def check_bc198767c740_33 := ceilingMet 200000
theorem rule_bc198767c740_33 (actual : Nat) : check_bc198767c740_33 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_bc198767c740_33 199999, check_bc198767c740_33 200000, check_bc198767c740_33 200001) = (true, true, false) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3ecba978946f_21 := moreThanHalf
theorem rule_3ecba978946f_21 (total yes : Nat) :
    check_3ecba978946f_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3ecba978946f_21 6 3, check_3ecba978946f_21 6 4, check_3ecba978946f_21 5 3, check_3ecba978946f_21 5 6, check_3ecba978946f_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第三十七条　法规草案审议稿经常务委员会会议审议，由常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_3ecba978946f_37 := moreThanHalf
theorem rule_3ecba978946f_37 (total yes : Nat) :
    check_3ecba978946f_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3ecba978946f_37 6 3, check_3ecba978946f_37 6 4, check_3ecba978946f_37 5 3, check_3ecba978946f_37 5 6, check_3ecba978946f_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第四十八条　市地方性法规解释草案表决稿由市人民代表大会常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布，并报省人民代表大会常务委员会备案。
过半数 · 「过半数」
-/
def check_3ecba978946f_48 := moreThanHalf
theorem rule_3ecba978946f_48 (total yes : Nat) :
    check_3ecba978946f_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3ecba978946f_48 6 3, check_3ecba978946f_48 6 4, check_3ecba978946f_48 5 3, check_3ecba978946f_48 5 6, check_3ecba978946f_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第五十七条　市地方性法规应当明确规定施行日期。
市地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_3ecba978946f_57 := floorMet 3
theorem rule_3ecba978946f_57 (actual : Nat) : check_3ecba978946f_57 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_3ecba978946f_57 2, check_3ecba978946f_57 3, check_3ecba978946f_57 4) = (false, true, true) := by decide

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文
第七十三条　提请市人民代表大会常务委员会裁决的，由市人民代表大会常务委员会法制工作委员会进行审查，提出意见，经法制委员会审议提出裁决决定草案，由常务委员会主任会议决定，列入常务委员会会议议程。裁决决定草案经常务委员会会议审议，由常务委员会全体组成人员过半数通过。
过半数 · 「过半数」
-/
def check_3ecba978946f_73 := moreThanHalf
theorem rule_3ecba978946f_73 (total yes : Nat) :
    check_3ecba978946f_73 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3ecba978946f_73 6 3, check_3ecba978946f_73 6 4, check_3ecba978946f_73 5 3, check_3ecba978946f_73 5 6, check_3ecba978946f_73 0 0) =
    (false, true, true, false, false) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文
第二十五条　实行排污许可管理的排水户应当按照排污许可证的要求和有关标准规范建立档案管理制度，对污水预处理设施、内部排水管网、与市政管网的连接管、专用检测井运行维护情况、发生异常的原因、采取的措施和自行监测原始记录等进行记录，记录保存期限不少于五年。
鼓励排水户推进传统载体档案数字化。电子档案与传统载体档案具有同等效力。
数量下限 · 「不少于五年」
-/
def check_9aef9bf942a0_25 := floorMet 5
theorem rule_9aef9bf942a0_25 (actual : Nat) : check_9aef9bf942a0_25 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_9aef9bf942a0_25 4, check_9aef9bf942a0_25 5, check_9aef9bf942a0_25 6) = (false, true, true) := by decide

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文
第二十六条　因城市排水设施维护或者检修可能对排水造成影响的，城市排水设施维护运营单位应当提前二十四小时通知相关排水户；可能对排水造成严重影响的，应当事先向住房和城乡建设主管部门报告，采取防止污水直排、临时截污导流等应急处理措施，并向社会公告。
提前量 · 「提前二十四小时」
-/
def check_9aef9bf942a0_26 := leadDifference 24
theorem rule_9aef9bf942a0_26 (actual : Nat) : check_9aef9bf942a0_26 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_9aef9bf942a0_26 23, check_9aef9bf942a0_26 24, check_9aef9bf942a0_26 25) = (-1, 0, 1) := by decide

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文
第二十一条　设置人应当履行下列管理义务：
（一）出现画面污损、褪色、字体残缺或者设施破损、锈蚀等影响市容环境情形的，应当及时清洗、维修、更新；
（二）配置夜间照明设施的，应当保持照明设施功能完好；设置霓虹灯、电子显示装置等设施的，应当保持画面显示完整；出现断亮、残损等问题，应当及时维护、更换，并在修复前停止使用；
（三）定期对户外广告设施和牌匾标识进行检查，及时排除安全隐患，排除期间设置警示标志，防止事故发生；遇狂风、暴雨（雪）等灾害性天气，应当采取加固、拆除等安全防范措施，消除安全隐患；
（四）大型户外广告设施设置满十二个月的，设置人应当委托具有检测能力的机构每年不少于一次的安全检测，并将安全检测报告提交县（市、区）城市管理行政主管部门。安全检测不合格的，设置人应当立即整修或者拆除。未经安全检测的，不得继续使用；
（五）户外广告设施或牌匾标识超过设计使用年限的，设置人应当立即予以更新或拆除。
数量下限 · 「不少于一次」
-/
def check_551502af1f56_21 := floorMet 1
theorem rule_551502af1f56_21 (actual : Nat) : check_551502af1f56_21 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_551502af1f56_21 0, check_551502af1f56_21 1, check_551502af1f56_21 2) = (false, true, true) := by decide

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文
第四十五条　停车场经营者违反明码标价规定的，由市场监督管理部门责令改正，没收违法所得，可以并处五千元以下的罚款。
罚款上限 · 「五千元以下的罚款」
-/
def check_70263bde4585_45 := ceilingMet 500000
theorem rule_70263bde4585_45 (actual : Nat) : check_70263bde4585_45 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_70263bde4585_45 499999, check_70263bde4585_45 500000, check_70263bde4585_45 500001) = (true, true, false) := by decide

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文
第十九条　根据堤防的重要程度、堤基土质条件等，市、县（市、区）人民政府可以在河道管理范围的相连地域，沿背河侧护堤地的边界向外划定堤防安全保护区。
汉江堤防安全保护区的划定应当不少于五十米。
在堤防安全保护区内禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。
数量下限 · 「不少于五十米」
-/
def check_37668a2b39dc_19 := floorMet 50
theorem rule_37668a2b39dc_19 (actual : Nat) : check_37668a2b39dc_19 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_37668a2b39dc_19 49, check_37668a2b39dc_19 50, check_37668a2b39dc_19 51) = (false, true, true) := by decide

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文
第六十五条　市、县（市、区）住房和城乡建设主管部门应当建立物业服务人应急备选库。物业服务区域突发失管状态时，街道办事处或者镇人民政府应当组织有关单位确定应急物业服务人，提供供水、垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，街道办事处或者镇人民政府应当将服务内容、服务期限、服务费用等相关内容在物业服务区域内显著位置公示。应急物业服务期限一般不超过一年，费用由业主承担。
应急物业服务期间，街道办事处或者镇人民政府应当组织业主共同决定选聘新物业服务人，协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过一年」
-/
def check_653562bb8a03_65 := ceilingMet 1
theorem rule_653562bb8a03_65 (actual : Nat) : check_653562bb8a03_65 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_653562bb8a03_65 0, check_653562bb8a03_65 1, check_653562bb8a03_65 2) = (true, true, false) := by decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第五条　人大街道工委根据街道常住人口规模及村、社区、辖区单位分布情况等因素确定街道居民议事会成员名额。街道居民议事会成员名额原则上不少于四十名、不超过一百名。
数量下限 · 「不少于四十名」
-/
def check_f027bfb22b4c_5 := floorMet 40
theorem rule_f027bfb22b4c_5 (actual : Nat) : check_f027bfb22b4c_5 actual = true ↔ 40 - actual = 0 :=
  floor_gap 40 actual
example : (check_f027bfb22b4c_5 39, check_f027bfb22b4c_5 40, check_f027bfb22b4c_5 41) = (false, true, true) := by decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第七条　街道居民议事会成员应当具备下列条件：
（一）拥护中国共产党领导，遵守宪法、法律法规；
（二）本辖区年满十八周岁，连续居住或者工作一年以上的公民；
（三）熟悉街道情况，关心街道经济社会发展，热心参与街道公共事务；
（四）具有参加议事活动所需要的身体条件和议事能力；
（五）法律法规规定的其他条件。
公民不得同时被推荐为两个以上街道居民议事会成员。
年满周岁 · 「年满十八周岁」
-/
def check_f027bfb22b4c_7 := floorMet 18
theorem rule_f027bfb22b4c_7 (actual : Nat) : check_f027bfb22b4c_7 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_f027bfb22b4c_7 17, check_f027bfb22b4c_7 18, check_f027bfb22b4c_7 19) = (false, true, true) := by decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第八条　街道居民议事会成员人选以民主推荐方式产生。
人大街道工委负责拟定街道居民议事会成员名额分配、成员结构和推荐工作方案等，组织开展街道居民议事会成员推荐工作。
村、社区和辖区单位依照本规定推荐街道居民议事会成员人选，报送人大街道工委。
人大街道工委应当会同相关部门对推荐人选进行审核，议事会成员名单报请街道党工委研究审定后，向社会公示，公示期不少于五日。公示期无异议或者异议不成立的，由人大街道工委向街道居民议事会成员颁发证书。
数量下限 · 「不少于五日」
-/
def check_f027bfb22b4c_8 := floorMet 5
theorem rule_f027bfb22b4c_8 (actual : Nat) : check_f027bfb22b4c_8 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_f027bfb22b4c_8 4, check_f027bfb22b4c_8 5, check_f027bfb22b4c_8 6) = (false, true, true) := by decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第十五条　街道居民议事会会议一般每年至少召开一次，三分之二以上的成员出席，始得举行。
人大街道工委应当在街道居民议事会会议召开五日前，将会议通知发送街道居民议事会成员。
街道居民议事会成员应当按时参加街道居民议事会会议，围绕会议议题充分发表意见建议。
居民议事会会议可以邀请县（市、区）人民政府有关部门、派驻街道工作机构或者街道办事处内设机构有关负责人等列席。
比例下限 · 「三分之二以上」
-/
def check_f027bfb22b4c_15 := fractionMin 2 3
theorem rule_f027bfb22b4c_15 (total part : Nat) :
    check_f027bfb22b4c_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_f027bfb22b4c_15 3 1, check_f027bfb22b4c_15 3 2, check_f027bfb22b4c_15 3 3, check_f027bfb22b4c_15 0 0, check_f027bfb22b4c_15 3 4) =
    (false, true, true, false, false) := by decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第十六条　街道居民议事形成的意见，应当由街道居民议事会全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_f027bfb22b4c_16 := moreThanHalf
theorem rule_f027bfb22b4c_16 (total yes : Nat) :
    check_f027bfb22b4c_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_f027bfb22b4c_16 6 3, check_f027bfb22b4c_16 6 4, check_f027bfb22b4c_16 5 3, check_f027bfb22b4c_16 5 6, check_f027bfb22b4c_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文
第十九条　人大街道工委负责分类处理街道居民议事会形成的意见，由街道办事处或者有关单位研究处理，并在三个月内将研究处理情况书面报送人大街道工委；情况特殊需要延长处理的，延长时限不超过三个月。
街道办事处或者有关单位对居民议事会意见的处理情况，由人大街道工委以适当方式予以通报。
涉及对有关部门派驻街道工作机构工作情况的意见，人大街道工委可以向派出其的部门通报。
数量上限 · 「不超过三个月」
-/
def check_f027bfb22b4c_19 := ceilingMet 3
theorem rule_f027bfb22b4c_19 (actual : Nat) : check_f027bfb22b4c_19 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f027bfb22b4c_19 2, check_f027bfb22b4c_19 3, check_f027bfb22b4c_19 4) = (true, true, false) := by decide

end LocalLaw.Supplement
