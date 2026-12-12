import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文
第二十四条　商品茶生产企业应当建立商品茶质量安全进货查验记录制度和出场检验记录制度，如实记载下列事项：
（一）茶鲜叶、（干）毛茶的名称、规格、数量、生产日期或者生产批号、保质期、进货日期及供货者名称、地址、联系方式等内容，并保存相关凭证；
（二）商品茶的名称、规格、数量、生产日期或者生产批号、保质期、检验合格证号、销售日期以及购货者名称、地址、联系方式等内容，并保存相关凭证。
记录和凭证保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于二年。
数量下限 · 「不得少于二年」
-/
def check_11821b26a3c3_24 := floorMet 2
theorem rule_11821b26a3c3_24 (actual : Nat) : check_11821b26a3c3_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_11821b26a3c3_24 1, check_11821b26a3c3_24 2, check_11821b26a3c3_24 3) = (false, true, true) := by decide

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文
第十二条　编制凤凰山区域生态环境保护规划时应当科学论证，并听取有关方面的意见。
凤凰山区域生态环境保护规划报送审批前，组织编制机关应当依法将规划草案予以公告，并采取论证会、听证会或者其他方式征求社会公众的意见，并在报送审批的材料中附具意见采纳情况及理由。公告的时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_fcdadaa00a97_12 := floorMet 30
theorem rule_fcdadaa00a97_12 (actual : Nat) : check_fcdadaa00a97_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_fcdadaa00a97_12 29, check_fcdadaa00a97_12 30, check_fcdadaa00a97_12 31) = (false, true, true) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文
第三十六条　地方性法规草案修改稿经各代表团审议，由市人民代表大会法制委员会根据各代表团审议意见进行修改，提出地方性法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_03071e0ac407_36 := moreThanHalf
theorem rule_03071e0ac407_36 (total yes : Nat) :
    check_03071e0ac407_36 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_03071e0ac407_36 6 3, check_03071e0ac407_36 6 4, check_03071e0ac407_36 5 3, check_03071e0ac407_36 5 6, check_03071e0ac407_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文
第五十八条　常务委员会工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
数量下限 · 「不少于三十日」
-/
def check_03071e0ac407_58 := floorMet 30
theorem rule_03071e0ac407_58 (actual : Nat) : check_03071e0ac407_58 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_03071e0ac407_58 29, check_03071e0ac407_58 30, check_03071e0ac407_58 31) = (false, true, true) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文
第六十一条　法规草案修改稿经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_03071e0ac407_61 := moreThanHalf
theorem rule_03071e0ac407_61 (total yes : Nat) :
    check_03071e0ac407_61 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_03071e0ac407_61 6 3, check_03071e0ac407_61 6 4, check_03071e0ac407_61 5 3, check_03071e0ac407_61 5 6, check_03071e0ac407_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文
第六十九条　法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规解释草案表决稿。
法规解释草案表决稿由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_03071e0ac407_69 := moreThanHalf
theorem rule_03071e0ac407_69 (total yes : Nat) :
    check_03071e0ac407_69 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_03071e0ac407_69 6 3, check_03071e0ac407_69 6 4, check_03071e0ac407_69 5 3, check_03071e0ac407_69 5 6, check_03071e0ac407_69 0 0) =
    (false, true, true, false, false) := by decide

/- 《潮州市潮州菜传承与产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695
原文
第八条　市、县（区）人民政府应当组织开展本地潮州菜产业资源普查，整理挖掘开发本地潮州菜菜品、潮州小吃等资源，建立本地潮州菜菜品小吃名录。
潮州菜菜品小吃名录包括名称、原辅材料、菜系品相、制作标准和必要的说明。
下列菜品、小吃列入潮州菜菜品小吃名录：
（一）已经列入国家、省、市非物质文化遗产代表性项目名录的潮州菜制作技艺对应菜品、小吃；
（二）依法取得集体商标、公共品牌、地理标志和老字号的餐饮企业制作的具有代表性的潮州菜菜品、潮州小吃；
（三）本市有关部门、相关行业组织的名菜、名点、名店、名师评选活动中获奖的潮州菜菜品、潮州小吃；
（四）潮州菜宴席经典菜谱菜单所包含的菜品、小吃；
（五）除上述规定外，其他具有潮州特色的菜品、小吃。
市、县（区）人民政府文化和旅游主管部门应当会同人力资源社会保障、商务、农业农村等主管部门组织拟定潮州菜菜品小吃名录。拟定的潮州菜菜品小吃名录应当征求有关部门、公众和利害关系人的意见，组织专家论证，并向社会公示不少于三十日。公示期满无异议或者异议不成立的，由市、县（区）人民政府文化和旅游主管部门报市、县（区）人民政府核定并向社会公布。
数量下限 · 「不少于三十日」
-/
def check_1958b54b07d0_8 := floorMet 30
theorem rule_1958b54b07d0_8 (actual : Nat) : check_1958b54b07d0_8 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1958b54b07d0_8 29, check_1958b54b07d0_8 30, check_1958b54b07d0_8 31) = (false, true, true) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第二十五条　在电力设施保护区周围进行开挖、爆破及实施其他可能危及电力设施安全的作业的，应当依法办理相关手续并经发展和改革部门批准，提前十个工作日通知电力设施产权人，采取确保电力设施安全的措施后，方可进行作业。
提前量 · 「提前十个工作日」
-/
def check_741c424fed92_25 := leadDifference 10
theorem rule_741c424fed92_25 (actual : Nat) : check_741c424fed92_25 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_741c424fed92_25 9, check_741c424fed92_25 10, check_741c424fed92_25 11) = (-1, 0, 1) := by decide

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文
第三十一条　市、县（区）发展和改革部门有权对电力企业和用户进行监督管理，并有权进入现场检查和查阅有关资料。
执法人员实施现场检查时，应当出示执法证件，执法人员不得少于两人。
数量下限 · 「不得少于两人」
-/
def check_741c424fed92_31 := floorMet 2
theorem rule_741c424fed92_31 (actual : Nat) : check_741c424fed92_31 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_741c424fed92_31 1, check_741c424fed92_31 2, check_741c424fed92_31 3) = (false, true, true) := by decide

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文
第十一条　本市行政区域内已公布为文物保护单位、已认定为珍贵文物、已确定公布为历史建筑、已批准公布为烈士纪念设施的红色文化资源应当列入保护名录。
除第一款外的红色文化资源，本市行政区域内需列入保护名录的其他红色文化资源，按下列程序进行申报认定：
（一）所在地的县（区）人民政府文化主管部门会同本级住房和城乡建设、退役军人工作主管部门和党史工作部门，经调查研究后拟定保护名录建议名单；
（二）保护名录建议名单应当征求红色文化资源所有权人、使用人、实际管理人以及其他利害关系人和社会公众的意见，并在本行政区域内公示，公示时间不少于三十日；
（三）保护名录建议名单公示期满后，无异议或者异议不成立的，由县（区）人民政府文化主管部门向本级人民政府提出申报建议，县（区）人民政府审核同意后报市人民政府，由市人民政府文化主管部门组织专家咨询委员会专家进行论证、评审；
（四）专家咨询委员会评审通过后，由市人民政府文化主管部门报市人民政府批准。
符合申报国家级、省级、市（县）级文物保护单位的红色文化资源，按文物保护有关规定执行。
经批准并公布列入保护名录的红色文化资源项目，由县（区）人民政府相关主管部门告知红色文化资源所有权人、使用人、实际管理人以及其他利害关系人。
需要对红色文化资源保护名录进行调整的，按前述程序规定执行。
数量下限 · 「不少于三十日」
-/
def check_c27a8ab3f674_11 := floorMet 30
theorem rule_c27a8ab3f674_11 (actual : Nat) : check_c27a8ab3f674_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_c27a8ab3f674_11 29, check_c27a8ab3f674_11 30, check_c27a8ab3f674_11 31) = (false, true, true) := by decide

end LocalLaw.Supplement
