import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文
第三十条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_4bf95396d49a_30 := moreThanHalf
theorem rule_4bf95396d49a_30 (total yes : Nat) :
    check_4bf95396d49a_30 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4bf95396d49a_30 6 3, check_4bf95396d49a_30 6 4, check_4bf95396d49a_30 5 3, check_4bf95396d49a_30 5 6, check_4bf95396d49a_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文
第四十三条　列入常务委员会会议议程的法规案，法制委员会应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门和市人民代表大会代表等方面的意见。论证情况应当向常务委员会报告。
法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群体代表、部门、人民团体、专家、市人民代表大会代表和社会有关方面的意见。听证情况应当向常务委员会报告。
常务委员会法制工作机构应当将法规草案发送有关机关、组织和专家征求意见，并将法规草案、法规草案修改稿以及相关资料公布，征求社会各界意见，但是主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。根据需要，可以将意见整理后印发常务委员会会议。
数量下限 · 「不少于三十日」
-/
def check_4bf95396d49a_43 := floorMet 30
theorem rule_4bf95396d49a_43 (actual : Nat) : check_4bf95396d49a_43 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_4bf95396d49a_43 29, check_4bf95396d49a_43 30, check_4bf95396d49a_43 31) = (false, true, true) := by decide

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文
第四十八条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员过半数通过。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_4bf95396d49a_48 := moreThanHalf
theorem rule_4bf95396d49a_48 (total yes : Nat) :
    check_4bf95396d49a_48 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4bf95396d49a_48 6 3, check_4bf95396d49a_48 6 4, check_4bf95396d49a_48 5 3, check_4bf95396d49a_48 5 6, check_4bf95396d49a_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文
第六十二条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_4bf95396d49a_62 := moreThanHalf
theorem rule_4bf95396d49a_62 (total yes : Nat) :
    check_4bf95396d49a_62 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_4bf95396d49a_62 6 3, check_4bf95396d49a_62 6 4, check_4bf95396d49a_62 5 3, check_4bf95396d49a_62 5 6, check_4bf95396d49a_62 0 0) =
    (false, true, true, false, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第四十七条　违反本条例第十三条，管线建设单位未经测量将地下管线工程覆土的，由城市管理行政执法部门责令限期改正，可以处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_e5f1db6603dc_47 := ceilingMet 3000000
theorem rule_e5f1db6603dc_47 (actual : Nat) : check_e5f1db6603dc_47 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_e5f1db6603dc_47 2999999, check_e5f1db6603dc_47 3000000, check_e5f1db6603dc_47 3000001) = (true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第四十八条　违反本条例第十七条，管线产权、管理单位未按规定报送地下管线建设计划或者未按市市政主管部门确定的地下管线建设计划进行建设的，由城市管理行政执法部门责令恢复原状，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_e5f1db6603dc_48 := ceilingMet 2000000
theorem rule_e5f1db6603dc_48 (actual : Nat) : check_e5f1db6603dc_48 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e5f1db6603dc_48 1999999, check_e5f1db6603dc_48 2000000, check_e5f1db6603dc_48 2000001) = (true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第四十九条　违反本条例第十八条，未经批准挖掘城市道路和公路的，分别由城市管理行政执法部门和交通主管部门责令恢复原状，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_e5f1db6603dc_49 := ceilingMet 2000000
theorem rule_e5f1db6603dc_49 (actual : Nat) : check_e5f1db6603dc_49 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e5f1db6603dc_49 1999999, check_e5f1db6603dc_49 2000000, check_e5f1db6603dc_49 2000001) = (true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第五十一条　违反本条例第三十二条，管线产权、管理单位未能保证地下管线及其附属设施安全运行的，由城市管理行政执法部门责令限期修复和整改，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_e5f1db6603dc_51 := ceilingMet 2000000
theorem rule_e5f1db6603dc_51 (actual : Nat) : check_e5f1db6603dc_51 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e5f1db6603dc_51 1999999, check_e5f1db6603dc_51 2000000, check_e5f1db6603dc_51 2000001) = (true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第五十二条　违反本条例第三十三条，地下管线产权、管理单位擅自挖掘城市道路和公路，未按规定补办手续的，分别由城市管理行政执法部门和交通主管部门责令在三个工作日内补办手续，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_e5f1db6603dc_52 := ceilingMet 2000000
theorem rule_e5f1db6603dc_52 (actual : Nat) : check_e5f1db6603dc_52 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e5f1db6603dc_52 1999999, check_e5f1db6603dc_52 2000000, check_e5f1db6603dc_52 2000001) = (true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第五十三条　违反本条例第三十五条，管线产权、管理单位未经批准擅自迁移、变更或者废弃地下管线或者未按规定拆除废弃管线、封填管道及其检查井的，由城市管理行政执法部门责令限期改正，可以处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_e5f1db6603dc_53 := ceilingMet 3000000
theorem rule_e5f1db6603dc_53 (actual : Nat) : check_e5f1db6603dc_53 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_e5f1db6603dc_53 2999999, check_e5f1db6603dc_53 3000000, check_e5f1db6603dc_53 3000001) = (true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第五十四条　违反本条例第三十六条规定，危及地下管线安全的，由城市管理行政执法部门责令限期改正，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_e5f1db6603dc_54 := ceilingMet 2000000
theorem rule_e5f1db6603dc_54 (actual : Nat) : check_e5f1db6603dc_54 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e5f1db6603dc_54 1999999, check_e5f1db6603dc_54 2000000, check_e5f1db6603dc_54 2000001) = (true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第五十五条　违反本条例第四十一条、第四十二条和第四十三条，地下管线建设单位或产权、管理单位未按时向市城市建设档案管理机构移交有关档案资料及其电子文件的，由市建设主管部门责令限期移交。逾期不移交的，处二万元以下的罚款，并由市城市建设档案管理机构委托具备资质的单位进行查明测量，所需费用由地下管线建设单位承担。
罚款上限 · 「二万元以下的罚款」
-/
def check_e5f1db6603dc_55 := ceilingMet 2000000
theorem rule_e5f1db6603dc_55 (actual : Nat) : check_e5f1db6603dc_55 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e5f1db6603dc_55 1999999, check_e5f1db6603dc_55 2000000, check_e5f1db6603dc_55 2000001) = (true, true, false) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文
第五十六条　违反本条例第四十四条，管线建设单位或者产权、管理单位向市城市建设档案管理机构报送的地下管线工程档案不真实、不准确、不完整的，由市建设主管部门责令限期改正，可以处二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_e5f1db6603dc_56 := ceilingMet 2000000
theorem rule_e5f1db6603dc_56 (actual : Nat) : check_e5f1db6603dc_56 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_e5f1db6603dc_56 1999999, check_e5f1db6603dc_56 2000000, check_e5f1db6603dc_56 2000001) = (true, true, false) := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文
第十七条　大型活动举办日期、时间、地点、内容需要变更，或者需要取消大型活动的，承办者应当提前五个工作日向作出行政许可决定的公安机关提出申请。
公安机关对符合本条例规定的，应当及时办理相关手续。
提前量 · 「提前五个工作日」
-/
def check_c0a529df17ad_17 := leadDifference 5
theorem rule_c0a529df17ad_17 (actual : Nat) : check_c0a529df17ad_17 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_c0a529df17ad_17 4, check_c0a529df17ad_17 5, check_c0a529df17ad_17 6) = (-1, 0, 1) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文
第三十五条　到达进馆期限由于特殊原因暂时不能进馆的档案，档案馆可以委托档案管理单位代为保管，委托保管时间不超过十年，受委托单位应当将档案目录报送档案馆。
数量上限 · 「不超过十年」
-/
def check_fe9a5c343e04_35 := ceilingMet 10
theorem rule_fe9a5c343e04_35 (actual : Nat) : check_fe9a5c343e04_35 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_fe9a5c343e04_35 9, check_fe9a5c343e04_35 10, check_fe9a5c343e04_35 11) = (true, true, false) := by decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文
第四十七条　违反本条例第十二条规定的，由主管部门予以警告；情节严重的，处以二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_0624062ffdf0_47 := ceilingMet 2000000
theorem rule_0624062ffdf0_47 (actual : Nat) : check_0624062ffdf0_47 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_0624062ffdf0_47 1999999, check_0624062ffdf0_47 2000000, check_0624062ffdf0_47 2000001) = (true, true, false) := by decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文
第四十八条　违反本条例第十八条的规定，未按照规定将有关情况向主管部门报告的，由主管部门予以警告；情节严重的，处以二万元以下的罚款。
罚款上限 · 「二万元以下的罚款」
-/
def check_0624062ffdf0_48 := ceilingMet 2000000
theorem rule_0624062ffdf0_48 (actual : Nat) : check_0624062ffdf0_48 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_0624062ffdf0_48 1999999, check_0624062ffdf0_48 2000000, check_0624062ffdf0_48 2000001) = (true, true, false) := by decide

end LocalLaw.Supplement
