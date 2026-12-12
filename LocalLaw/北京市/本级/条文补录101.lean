import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文
第二十一条　北京历史文化名城保护实行保护名录制度。
区人民政府应当根据普查情况，组织专家论证，依据有关认定标准，提出保护名录初选名单，向社会公示。公示时间不得少于三十日。
公示期结束后，区人民政府应当将保护名录初选名单、专家论证意见和公示结果报送北京历史文化名城保护委员会复审。
任何单位和个人可以向所在地的区人民政府申报、推荐保护对象。
对符合认定标准而没有被列入保护名录初选名单的，北京历史文化名城保护委员会可以向其所在地的区人民政府提出列入建议；仍不列入的，可以直接向市人民政府提出纳入保护名录的建议。
数量下限 · 「不得少于三十日」
-/
def check_dfbd274d6aa0_21 := floorMet 30
theorem rule_dfbd274d6aa0_21 (actual : Nat) : check_dfbd274d6aa0_21 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_dfbd274d6aa0_21 29, check_dfbd274d6aa0_21 30, check_dfbd274d6aa0_21 31) = (false, true, true) := by decide

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文
第二十八条　保护规划按照下列规定组织编制：
（一）北京历史文化名城、老城和三山五园地区的保护规划由市规划和自然资源主管部门组织编制；
（二）历史文化街区、名镇、名村的保护规划由所在地的区人民政府组织编制；
（三）传统村落保护发展规划由所在地的乡镇人民政府组织编制。
组织编制机关应当在报送审批前依法将保护规划草案向社会公示，充分征求专家和公众意见。公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_dfbd274d6aa0_28 := floorMet 30
theorem rule_dfbd274d6aa0_28 (actual : Nat) : check_dfbd274d6aa0_28 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_dfbd274d6aa0_28 29, check_dfbd274d6aa0_28 30, check_dfbd274d6aa0_28 31) = (false, true, true) := by decide

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文
第二十五条　以师承方式学习中医或者经多年实践，医术确有专长的人员，由至少两名中医医师推荐，经市中医药主管部门组织实践技能和效果考核合格后，取得中医（专长）医师资格；按照考核内容进行执业注册后，即可开展执业活动。
以师承方式学习中医，申请参加前款规定的实践技能和效果考核的人员，应当连续跟师学习中医满五年。跟师学习的管理办法由市中医药主管部门制定。
中医（专长）医师应当按照注册的执业范围执业。市、区中医药主管部门应当加强对中医（专长）医师执业行为的监督检查。
数量下限 · 「至少两名」
-/
def check_45fd5cbb52ca_25 := floorMet 2
theorem rule_45fd5cbb52ca_25 (actual : Nat) : check_45fd5cbb52ca_25 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_45fd5cbb52ca_25 1, check_45fd5cbb52ca_25 2, check_45fd5cbb52ca_25 3) = (false, true, true) := by decide

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文
第五十七条　医疗机构违反本条例第二十八条规定，对中药饮片进行再加工不遵守中药饮片再加工规范的，由中医药主管部门给予警告，责令限期改正；拒不改正的，处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_45fd5cbb52ca_57 := ceilingMet 500000
theorem rule_45fd5cbb52ca_57 (actual : Nat) : check_45fd5cbb52ca_57 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_45fd5cbb52ca_57 499999, check_45fd5cbb52ca_57 500000, check_45fd5cbb52ca_57 500001) = (true, true, false) := by decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文
第十六条　乡、民族乡、镇人民代表大会举行会议，应当合理安排会期和会议日程，提高议事质量和效率。
没有选举事项时，会期应当不少于一天；有选举事项时，会期应当适当延长。临时召集的会议，会期可以少于一天。
数量下限 · 「不少于一天」
-/
def check_e99c62bae113_16 := floorMet 1
theorem rule_e99c62bae113_16 (actual : Nat) : check_e99c62bae113_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e99c62bae113_16 0, check_e99c62bae113_16 1, check_e99c62bae113_16 2) = (false, true, true) := by decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文
第二十四条　乡、民族乡、镇人民代表大会代表在会议期间对各方面工作提出的建议、批评和意见，由主席团交有关机关和组织研究办理并负责答复。有关机关和组织应当在三个月内予以答复，涉及面广、处理难度大的不超过六个月。对迫切需要办理又有条件办理的，有关机关和组织应当在会议期间办理或者提出办理方案答复代表。
数量上限 · 「不超过六个月」
-/
def check_e99c62bae113_24 := ceilingMet 6
theorem rule_e99c62bae113_24 (actual : Nat) : check_e99c62bae113_24 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e99c62bae113_24 5, check_e99c62bae113_24 6, check_e99c62bae113_24 7) = (true, true, false) := by decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文
第三十七条　乡、民族乡、镇人民代表大会闭会期间，主席团每三个月至少举行一次会议。
主席团会议有三分之二以上的主席团成员出席，始得举行。
主席团的决定，由主席团全体成员的过半数通过。
代表可以被推选或者受邀请列席主席团会议，发表意见。经主席团邀请的有关人员可以列席主席团会议。
过半数 · 「过半数」
-/
def check_e99c62bae113_37 := moreThanHalf
theorem rule_e99c62bae113_37 (total yes : Nat) :
    check_e99c62bae113_37 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e99c62bae113_37 6 3, check_e99c62bae113_37 6 4, check_e99c62bae113_37 5 3, check_e99c62bae113_37 5 6, check_e99c62bae113_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文
第五十一条　乡、民族乡、镇人民代表大会代表受选民的监督。选民有权依法罢免自己选出的代表。罢免代表须经原选区过半数的选民通过。
乡、民族乡、镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
过半数 · 「过半数」
-/
def check_e99c62bae113_51 := moreThanHalf
theorem rule_e99c62bae113_51 (total yes : Nat) :
    check_e99c62bae113_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e99c62bae113_51 6 3, check_e99c62bae113_51 6 4, check_e99c62bae113_51 5 3, check_e99c62bae113_51 5 6, check_e99c62bae113_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文
第十九条　按规定生育子女的夫妻，女方除享受国家规定的产假外，享受延长生育假六十日，男方享受陪产假十五日。男女双方休假期间，机关、企业事业单位、社会团体和其他组织不得将其辞退、与其解除劳动或者聘用合同，工资不得降低；法律另有规定的，从其规定。
女方经所在机关、企业事业单位、社会团体和其他组织同意，可以再增加假期一至三个月。
按规定生育子女的夫妻，在子女满三周岁前，每人每年享受五个工作日的育儿假；每年按照子女满周岁计算。
夫妻双方经所在机关、企业事业单位、社会团体和其他组织同意，可以调整延长生育假、育儿假的假期分配。女方自愿减少延长生育假的，男方享受的陪产假可以增加相应天数；夫妻双方享受的育儿假合计不超过十个工作日。
数量上限 · 「不超过十个工作日」
-/
def check_5640cfd8d364_19 := ceilingMet 10
theorem rule_5640cfd8d364_19 (actual : Nat) : check_5640cfd8d364_19 actual = true ↔ actual - 10 = 0 :=
  ceiling_excess 10 actual
example : (check_5640cfd8d364_19 9, check_5640cfd8d364_19 10, check_5640cfd8d364_19 11) = (true, true, false) := by decide

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文
第二十二条　已经获得《独生子女父母光荣证》的夫妻，凭证享受以下奖励和优待：
（一）每月发给十元独生子女父母奖励费，奖励费自领取《独生子女父母光荣证》之月起发至其独生子女满十八周岁止；
（二）独生子女的托幼管理费和十八周岁之前的医药费，由夫妻双方所在单位依照有关规定报销；
（三）独生子女父母，女方年满五十五周岁，男方年满六十周岁的，每人享受不少于一千元的一次性奖励；
（四）农村安排宅基地，对独生子女父母应当给予优先和照顾；
（五）乡镇人民政府和农村集体经济组织应当扶持独生子女家庭发展生产。
在国家提倡一对夫妻生育一个子女期间，第一胎生育双胞或者多胞的夫妻，不领取《独生子女父母光荣证》，凭女方户籍所在地乡镇人民政府或者街道办事处出具的证明，享受前款第（三）项规定以外的奖励和优待，但只享受一份独生子女奖励待遇。
年满周岁 · 「年满五十五周岁」
-/
def check_5640cfd8d364_22 := floorMet 55
theorem rule_5640cfd8d364_22 (actual : Nat) : check_5640cfd8d364_22 actual = true ↔ 55 - actual = 0 :=
  floor_gap 55 actual
example : (check_5640cfd8d364_22 54, check_5640cfd8d364_22 55, check_5640cfd8d364_22 56) = (false, true, true) := by decide

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文
第二十三条　独生子女发生意外伤残致使基本丧失劳动能力或者死亡，其父母不再生育或者收养子女的，女方年满五十五周岁，男方年满六十周岁的，所在区人民政府应当给予每人不少于一万元的一次性经济帮助。
年满周岁 · 「年满五十五周岁」
-/
def check_5640cfd8d364_23 := floorMet 55
theorem rule_5640cfd8d364_23 (actual : Nat) : check_5640cfd8d364_23 actual = true ↔ 55 - actual = 0 :=
  floor_gap 55 actual
example : (check_5640cfd8d364_23 54, check_5640cfd8d364_23 55, check_5640cfd8d364_23 56) = (false, true, true) := by decide

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文
第二十三条　有关机关、组织或者其承办单位应当自代表建议、批评和意见交办之日起三个月内答复代表；涉及面广、处理难度大的，经交办机关同意，至迟不得超过六个月答复代表。
数量上限 · 「不得超过六个月」
-/
def check_c744bcdb48a6_23 := ceilingMet 6
theorem rule_c744bcdb48a6_23 (actual : Nat) : check_c744bcdb48a6_23 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c744bcdb48a6_23 5, check_c744bcdb48a6_23 6, check_c744bcdb48a6_23 7) = (true, true, false) := by decide

/- 《北京市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7
原文
第十七条　市人大常委会对本市国家机关工作人员的任免，由市人大常委会以全体组成人员的过半数通过。
出席会议的市人大常委会组成人员应当参加表决。表决时，可以表示赞成，可以表示反对，也可以表示弃权。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_95b0e28bf0f0_17 := moreThanHalf
theorem rule_95b0e28bf0f0_17 (total yes : Nat) :
    check_95b0e28bf0f0_17 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_95b0e28bf0f0_17 6 3, check_95b0e28bf0f0_17 6 4, check_95b0e28bf0f0_17 5 3, check_95b0e28bf0f0_17 5 6, check_95b0e28bf0f0_17 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文
第十六条　主席团履行下列职责：
（一）主持市人民代表大会会议；
（二）向会议提出议案；
（三）决定议案是否列入会议议程；
（四）组织审议列入会议议程的议案和有关报告；
（五）决定是否将议案和决议草案、决定草案提交会议表决；
（六）主持会议选举，提出选举办法草案；
（七）确定由会议选举的全国人民代表大会代表、市级国家机关领导人员和组成人员的正式候选人名单；
（八）决定议案、罢免案、质询案的审议程序和处理意见；
（九）组织宪法宣誓仪式；
（十）发布公告；
（十一）其他需要由主席团决定的事项。
主席团会议有三分之二以上的主席团成员出席，始得举行。主席团的决定，由主席团全体成员的过半数通过，表决的方式由会议主持人决定。
过半数 · 「过半数」
-/
def check_0c0e9e376f6f_16 := moreThanHalf
theorem rule_0c0e9e376f6f_16 (total yes : Nat) :
    check_0c0e9e376f6f_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c0e9e376f6f_16 6 3, check_0c0e9e376f6f_16 6 4, check_0c0e9e376f6f_16 5 3, check_0c0e9e376f6f_16 5 6, check_0c0e9e376f6f_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文
第六十四条　预备会议的表决由全体代表的过半数通过，表决的方式由会议主持人决定。
过半数 · 「过半数」
-/
def check_0c0e9e376f6f_64 := moreThanHalf
theorem rule_0c0e9e376f6f_64 (total yes : Nat) :
    check_0c0e9e376f6f_64 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_0c0e9e376f6f_64 6 3, check_0c0e9e376f6f_64 6 4, check_0c0e9e376f6f_64 5 3, check_0c0e9e376f6f_64 5 6, check_0c0e9e376f6f_64 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文
第四十六条　违反本条例第十八条第二款规定，人民防空工程竣工验收后，不向人民防空主管部门备案的，由人民防空主管部门给予警告，责令限期改正，并可处1万元以下罚款。
罚款上限 · 「1万元以下罚款」
-/
def check_233cc09763ac_46 := ceilingMet 1000000
theorem rule_233cc09763ac_46 (actual : Nat) : check_233cc09763ac_46 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_233cc09763ac_46 999999, check_233cc09763ac_46 1000000, check_233cc09763ac_46 1000001) = (true, true, false) := by decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文
第四十三条　本市建立工程建设领域“风险＋信用”监管体系，根据风险等级、信用等级，分级分类、动态调整监管规则，实行差别化管理。
对社会投资低风险工程建设项目，规划许可和施工许可、联合验收和不动产登记可以合并办理，从立项到不动产登记全流程审批总时长累计不超过十五日；对其他社会投资工程建设项目，推行并联办理、限时办结。
市规划和自然资源部门按照国家有关规定，探索制定建设工程规划许可证豁免清单并完善相应监管机制。
数量上限 · 「不超过十五日」
-/
def check_00d0640f5c72_43 := ceilingMet 15
theorem rule_00d0640f5c72_43 (actual : Nat) : check_00d0640f5c72_43 actual = true ↔ actual - 15 = 0 :=
  ceiling_excess 15 actual
example : (check_00d0640f5c72_43 14, check_00d0640f5c72_43 15, check_00d0640f5c72_43 16) = (true, true, false) := by decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文
第四十九条　有关部门应当在土地有偿使用合同（划拨决定书）、建设工程规划许可证、房屋销售（买卖）合同、抵押合同、完税凭证、不动产登记簿册、法律文书等资料中记载不动产单元代码，并与不动产交易、税款征收、确权登记、市政公用设施服务、司法裁决等业务实现一码关联，为开展共享查询追溯提供便利。
本市健全登记风险保障机制，推行不动产登记责任保险制度。
不动产登记部门应当按照国家有关规定，加强与住房和城乡建设、税务等部门的协作，为经营主体转让不动产提供登记、交易和缴税一窗受理、并行办理服务，时间不超过一个工作日。
不动产登记部门应当按照国家和本市有关规定，为经营主体查询下列信息，提供网上和现场服务：
（一）不动产面积、用途等自然状况信息；
（二）抵押、查封等限制信息；
（三）规划用途为非住宅且权利人为法人和非法人组织的房屋权属信息，但涉及国家秘密的除外；
（四）地籍图、宗地图等图件信息。
经权利人授权的被委托人，可以查询权利人名下的不动产信息并获得查询结果告知单。
人民法院应当依法及时公开涉及土地纠纷案件的审理情况及有关数据。
数量上限 · 「不超过一个工作日」
-/
def check_00d0640f5c72_49 := ceilingMet 1
theorem rule_00d0640f5c72_49 (actual : Nat) : check_00d0640f5c72_49 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_00d0640f5c72_49 0, check_00d0640f5c72_49 1, check_00d0640f5c72_49 2) = (true, true, false) := by decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文
第七十三条　市有关政府部门应当根据经营主体违法行为造成后果的严重程度，将本部门依法应当公示的行政处罚行为区分为一般违法行为和严重违法行为，制定相应目录及其公示期限，并向社会公布。
对于一般违法行为，行政处罚信息的最短公示期为三个月，最长为一年；对于严重违法行为，行政处罚信息的最短公示期为一年，最长为三年。公示期届满的行政处罚信息不再公示，未履行行政处罚决定的除外；经营主体发现行政处罚信息不应当公示的，有权要求相关公示主体更正。
在规定期限内履行行政处罚决定、主动消除或者减轻违法行为危害后果的，经经营主体申请，有关政府部门可以视情况相应缩短公示期。
数量上限 · 「最长为一年」
-/
def check_00d0640f5c72_73 := ceilingMet 1
theorem rule_00d0640f5c72_73 (actual : Nat) : check_00d0640f5c72_73 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_00d0640f5c72_73 0, check_00d0640f5c72_73 1, check_00d0640f5c72_73 2) = (true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第十四条　住房租赁的出租人和承租人应当依法签订书面租赁合同。本市倡导租赁当事人签订长期租赁合同，建立稳定的租赁关系。
住房租赁合同一般包括以下内容：
（一）出租人、承租人以及其他实际居住人员的身份信息和联系方式；
（二）住房的坐落、面积、附属设施，家具和家电等室内设施状况；
（三）租金和押金数额、支付期限和方式，押金数额一般不超过一个月租金；
（四）租赁用途和房屋使用要求；
（五）租赁期限；
（六）住房及其附属设施维修责任承担；
（七）物业服务、水、电、热、燃气等相关费用的承担方式；
（八）解除合同的合理告知期限；
（九）争议解决办法和违约责任；
（十）当事人约定的其他内容。
市住房和城乡建设部门会同市场监督管理部门制定和完善住房租赁合同示范文本，供租赁当事人参考使用。
数量上限 · 「不超过一个月」
-/
def check_22d355d9b812_14 := ceilingMet 1
theorem rule_22d355d9b812_14 (actual : Nat) : check_22d355d9b812_14 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_22d355d9b812_14 0, check_22d355d9b812_14 1, check_22d355d9b812_14 2) = (true, true, false) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第四十四条　房地产经纪机构可以接受出租人委托发布房源信息、推荐房源。
房地产经纪机构发布房源信息、推荐房源应当遵守下列规定：
（一）留存委托合同、委托人身份信息等资料，留存时间自服务结束之日起不少于三年；
（二）核对房源的不动产权属证书或者其他合法的不动产权属证明，确保房源以及信息真实、准确；
（三）注明房地产经纪机构信息和从业人员信息；
（四）价格应当与出租人委托价格一致；
（五）即时撤销已成交或者撤销委托的房源信息。
数量下限 · 「不少于三年」
-/
def check_22d355d9b812_44 := floorMet 3
theorem rule_22d355d9b812_44 (actual : Nat) : check_22d355d9b812_44 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_22d355d9b812_44 2, check_22d355d9b812_44 3, check_22d355d9b812_44 4) = (false, true, true) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文
第四十九条　在互联网信息平台上发布房源信息、推荐房源的，平台应当要求信息发布者提交其身份、地址、联系方式、行政许可等信息，进行核验、登记，建立登记档案，并留存不少于三年。
数量下限 · 「不少于三年」
-/
def check_22d355d9b812_49 := floorMet 3
theorem rule_22d355d9b812_49 (actual : Nat) : check_22d355d9b812_49 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_22d355d9b812_49 2, check_22d355d9b812_49 3, check_22d355d9b812_49 4) = (false, true, true) := by decide

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文
第二十八条　本市采取下列措施，鼓励中小企业产品和服务纳入政府采购：
（一）在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行平等待遇；
（二）向中小企业预留的采购份额应当占本部门年度政府采购项目预算总额的百分之四十以上，其中预留给小型微型企业的比例不低于百分之七十，但中小企业无法提供的商品和服务除外；
（三）大中型企业与小型微型企业组成联合体共同参加政府采购的，给予联合体一定比例的价格扣除；
（四）评审中按照有关规定，对小型微型企业产品根据不同行业情况给予一定比例的价格扣除；
（五）支持首台首套新产品新技术。
比例下限 · 「不低于百分之七十」
-/
def check_6c2c6488da41_28 := fractionMin 70 100
theorem rule_6c2c6488da41_28 (total part : Nat) :
    check_6c2c6488da41_28 total part = true ↔ 0 < total ∧ part ≤ total ∧ 70 * total - 100 * part = 0 :=
  fraction_min_gap 70 100 total part
example : (check_6c2c6488da41_28 100 69, check_6c2c6488da41_28 100 70, check_6c2c6488da41_28 100 71, check_6c2c6488da41_28 0 0, check_6c2c6488da41_28 100 101) =
    (false, true, true, false, false) := by decide

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文
第十二条　科技成果完成单位持有的职务科技成果转化后，应当由单位对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬。
单位可以依法规定或者与科技人员约定奖励和报酬的方式、数额和时限。单位未规定、也未与科技人员约定的，按照《中华人民共和国促进科技成果转化法》的规定执行。
政府设立的研发机构、高等院校可以按照下列标准对完成、转化该项科技成果做出重要贡献的人员给予奖励和报酬：
（一）将职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之七十的比例；
（二）利用职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之七十的比例；
（三）将职务科技成果自行实施转化或者与他人合作实施转化的，在实施转化成功投产后，从开始盈利的年度起连续五年内，每年从实施转化该项科技成果的营业利润中提取不低于百分之五的比例。五年奖励期限满后依据其他法律法规应当继续给予奖励或者报酬的，从其规定。
前款所称净收入，是指转让、许可收入扣除本次交易发生的相关税金、维护该科技成果的费用及交易过程中的评估、鉴定、谈判等直接成本后的余额。
政府设立的研发机构、高等院校及国有企业依照本条例规定对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年本单位工资总额和绩效工资总量限制、不纳入本单位工资总额基数。
比例下限 · 「不低于百分之五」
-/
def check_832c2986d018_12 := fractionMin 5 100
theorem rule_832c2986d018_12 (total part : Nat) :
    check_832c2986d018_12 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_832c2986d018_12 100 4, check_832c2986d018_12 100 5, check_832c2986d018_12 100 6, check_832c2986d018_12 0 0, check_832c2986d018_12 100 101) =
    (false, true, true, false, false) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文
第三十一条　经许可在公路上增设平面交叉道口的，被许可人应当委托该公路的养护作业单位修建。
增设平面交叉道口，应当符合国家规定的技术标准，并修建自公路路面边缘起不少于30米的沥青或者混凝土路面；影响公路排水畅通的，应当修建相应的排水设施。
被许可人关闭平面交叉道口的，应当向市公路管理机构备案。
数量下限 · 「不少于30米」
-/
def check_45c91a7b44e6_31 := floorMet 30
theorem rule_45c91a7b44e6_31 (actual : Nat) : check_45c91a7b44e6_31 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_45c91a7b44e6_31 29, check_45c91a7b44e6_31 30, check_45c91a7b44e6_31 31) = (false, true, true) := by decide

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文
第二十九条　有下列行为之一的，由公安机关予以警告，并可对单位处2000元以下罚款，对个人处500元以下罚款；情节严重的，没收其犬，吊销养犬登记证：
（一）违反本规定第八条，在禁遛区遛犬的；
（二）违反本规定第十七条第一项、第二项，携犬进入公共场所、乘坐公共交通工具或者小型出租汽车的；
（三）违反本规定第十七条第三项，乘坐电梯的；
（四）违反本规定第十七条第四项、第五项，携犬出户的；
（五）违反本规定第二十一条第三项，将养殖的犬带出饲养场地的。
罚款上限 · 「2000元以下罚款」
-/
def check_c6ae6edc5ea8_29 := ceilingMet 200000
theorem rule_c6ae6edc5ea8_29 (actual : Nat) : check_c6ae6edc5ea8_29 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_c6ae6edc5ea8_29 199999, check_c6ae6edc5ea8_29 200000, check_c6ae6edc5ea8_29 200001) = (true, true, false) := by decide

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文
第七十五条　养老机构、养老服务中心、养老服务站或者其他组织和个人套取、骗取养老服务补贴、津贴等资金的，由民政部门责令退回、依法公示违法行为，并可以处套取、骗取资金数额二倍以上十倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「二倍以上十倍以下罚款」
-/
def check_a5d1e412c3da_75 := scaledBand 2 10
theorem rule_a5d1e412c3da_75 (base paid : Nat) :
    check_a5d1e412c3da_75 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 8 * base :=
  scaled_offset 2 10 base paid (by decide)
example : (check_a5d1e412c3da_75 101 201, check_a5d1e412c3da_75 101 202, check_a5d1e412c3da_75 101 1010, check_a5d1e412c3da_75 101 1011, check_a5d1e412c3da_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文
第三十一条　合作股东大会实行一人一票制。
合作股东大会作出决议必须经全体合作股东半数以上通过。
比例下限 · 「半数以上」
-/
def check_60370634f57d_31 := fractionMin 1 2
theorem rule_60370634f57d_31 (total part : Nat) :
    check_60370634f57d_31 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_60370634f57d_31 2 0, check_60370634f57d_31 2 1, check_60370634f57d_31 2 2, check_60370634f57d_31 0 0, check_60370634f57d_31 2 3) =
    (false, true, true, false, false) := by decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文
第三十二条　企业成立理事会，组成人员一般不少于五人。理事会成员由各类合作股东代表理事组成，各类代表理事名额参照各自股份比例确定，代表理事人选分别由各类合作股东推荐。
理事任期由企业章程规定，任期届满可以连选连任。
数量下限 · 「不少于五人」
-/
def check_60370634f57d_32 := floorMet 5
theorem rule_60370634f57d_32 (actual : Nat) : check_60370634f57d_32 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_60370634f57d_32 4, check_60370634f57d_32 5, check_60370634f57d_32 6) = (false, true, true) := by decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文
第三十三条　理事会对合作股东大会负责，行使下列职权：
（一）审定企业的发展规划、年度生产经营计划；
（二）确定企业的经营方针和管理机构的设置；
（三）批准企业的规章制度；
（四）听取并审查经理的工作报告；
（五）审查企业年度财务预算、决算方案和利润分配方案；
（六）对企业增加或者减少注册资本，分立、合并或者清算等重大事项提出方案；
（七）聘任或者解聘企业经理，根据经理提名，聘任或者解聘副经理和财务主管；
（八）决定对企业经理、副经理和财务主管的奖惩；
（九）本条例和企业章程规定的其他职权。
理事会的决议须经全体理事半数以上同意方可通过。
比例下限 · 「半数以上」
-/
def check_60370634f57d_33 := fractionMin 1 2
theorem rule_60370634f57d_33 (total part : Nat) :
    check_60370634f57d_33 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_60370634f57d_33 2 0, check_60370634f57d_33 2 1, check_60370634f57d_33 2 2, check_60370634f57d_33 0 0, check_60370634f57d_33 2 3) =
    (false, true, true, false, false) := by decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文
第三十六条　企业设立监事会，组成人员不得少于三人。其中，半数以上成员应当由职工股东出任。
企业的理事、经理及财务主管等高级管理人员不得兼任监事。
数量下限 · 「不得少于三人」
-/
def check_60370634f57d_36 := floorMet 3
theorem rule_60370634f57d_36 (actual : Nat) : check_60370634f57d_36 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_60370634f57d_36 2, check_60370634f57d_36 3, check_60370634f57d_36 4) = (false, true, true) := by decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文
第三十七条　监事会行使下列职权：
（一）列席理事会会议；
（二）监督理事、经理的工作；
（三）检查企业经营和财务状况；
（四）必要时，建议召开临时合作股东大会；
（五）企业章程规定的其他职权。
监事会的决议必须经全体监事半数以上同意方可通过。
比例下限 · 「半数以上」
-/
def check_60370634f57d_37 := fractionMin 1 2
theorem rule_60370634f57d_37 (total part : Nat) :
    check_60370634f57d_37 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_60370634f57d_37 2 0, check_60370634f57d_37 2 1, check_60370634f57d_37 2 2, check_60370634f57d_37 0 0, check_60370634f57d_37 2 3) =
    (false, true, true, false, false) := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第二十条　出租汽车营业站和停车站，应当按照本市城市规划、道路交通和出租汽车管理等有关规定设置。
设置、关闭或者拆除出租汽车营业站和停车站，或者改变其用途的，该站的所有者应当按照规定程序提前30天向社会公示。
提前量 · 「提前30天」
-/
def check_c78ade3f8e20_20 := leadDifference 30
theorem rule_c78ade3f8e20_20 (actual : Nat) : check_c78ade3f8e20_20 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_c78ade3f8e20_20 29, check_c78ade3f8e20_20 30, check_c78ade3f8e20_20 31) = (-1, 0, 1) := by decide

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文
第三十三条　出租汽车经营者治安保卫责任制不落实，多次发生治安案件，由公安机关依照有关规定处以罚款；情节严重的，责令其停业整顿3天至7天。
出租汽车驾驶员或者调度员擅自拆除安全防护装置的，出本市或者夜间去远郊区、县营运不按规定登记的，由公安机关处以200元以下罚款；情节严重的，由交通行政主管部门吊销其营运资格证件或者调度员证。
罚款上限 · 「200元以下罚款」
-/
def check_c78ade3f8e20_33 := ceilingMet 20000
theorem rule_c78ade3f8e20_33 (actual : Nat) : check_c78ade3f8e20_33 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_c78ade3f8e20_33 19999, check_c78ade3f8e20_33 20000, check_c78ade3f8e20_33 20001) = (true, true, false) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会反馈。
数量下限 · 「不少于三十日」
-/
def check_8d2ac0144783_37 := floorMet 30
theorem rule_8d2ac0144783_37 (actual : Nat) : check_8d2ac0144783_37 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_8d2ac0144783_37 29, check_8d2ac0144783_37 30, check_8d2ac0144783_37 31) = (false, true, true) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文
第五十一条　常务委员会会议表决法规草案表决稿或者修正案，由常务委员会全体组成人员的过半数通过。有修正案的，先表决修正案。
法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_8d2ac0144783_51 := moreThanHalf
theorem rule_8d2ac0144783_51 (total yes : Nat) :
    check_8d2ac0144783_51 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8d2ac0144783_51 6 3, check_8d2ac0144783_51 6 4, check_8d2ac0144783_51 5 3, check_8d2ac0144783_51 5 6, check_8d2ac0144783_51 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文
第五十八条　法规解释草案表决稿由常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_8d2ac0144783_58 := moreThanHalf
theorem rule_8d2ac0144783_58 (total yes : Nat) :
    check_8d2ac0144783_58 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_8d2ac0144783_58 6 3, check_8d2ac0144783_58 6 4, check_8d2ac0144783_58 5 3, check_8d2ac0144783_58 5 6, check_8d2ac0144783_58 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文
第四条　年满十八周岁的公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。
依照法律被剥夺政治权利的人没有选举权和被选举权。
年满周岁 · 「年满十八周岁」
-/
def check_ca5e1d356da0_4 := floorMet 18
theorem rule_ca5e1d356da0_4 (actual : Nat) : check_ca5e1d356da0_4 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_ca5e1d356da0_4 17, check_ca5e1d356da0_4 18, check_ca5e1d356da0_4 19) = (false, true, true) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文
第十九条　区、乡、民族乡、镇人民代表大会代表的名额，依照《选举法》确定：
（一）区的代表名额基数为一百四十名，每五千人可以增加一名代表；人口超过一百五十五万的，代表总名额不得超过四百五十名；
（二）乡、民族乡、镇的代表名额基数为四十五名，每一千五百人可以增加一名代表；但是，代表总名额不得超过一百六十名；人口不足二千的乡、民族乡、镇的代表总名额可以少于四十五名。
按照前款规定的代表名额基数与按人口数增加的代表数相加，即为区、乡、民族乡、镇人民代表大会的代表总名额。
聚居的少数民族多或者人口居住分散的乡、民族乡，经市人民代表大会常务委员会决定，代表名额可以另加百分之五。
数量上限 · 「不得超过四百五十名」
-/
def check_ca5e1d356da0_19 := ceilingMet 450
theorem rule_ca5e1d356da0_19 (actual : Nat) : check_ca5e1d356da0_19 actual = true ↔ actual - 450 = 0 :=
  ceiling_excess 450 actual
example : (check_ca5e1d356da0_19 449, check_ca5e1d356da0_19 450, check_ca5e1d356da0_19 451) = (true, true, false) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文
第五十一条　选民应当到投票站或者参加选举大会投票。在选举期间外出的选民，经选举委员会同意，可以书面委托本选区其他选民代为投票。每一选民接受的委托不得超过三人，并应当持委托人的委托书和选民证领取选票，按照委托人的意愿代为投票。
数量上限 · 「不得超过三人」
-/
def check_ca5e1d356da0_51 := ceilingMet 3
theorem rule_ca5e1d356da0_51 (actual : Nat) : check_ca5e1d356da0_51 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_ca5e1d356da0_51 2, check_ca5e1d356da0_51 3, check_ca5e1d356da0_51 4) = (true, true, false) := by decide

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文
第十九条　经营者应当自交易完成之日起保存交易记录至少三年。
电子商务平台经营者应当记录、保存平台内经营者预付卡的交易资料，并确保交易资料完整、准确。交易资料自交易完成之日起至少保存三年。
经营者对收集的消费者个人信息必须严格保密，不得泄露、出售或者非法向他人提供。
数量下限 · 「至少三年」
-/
def check_490acade2619_19 := floorMet 3
theorem rule_490acade2619_19 (actual : Nat) : check_490acade2619_19 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_490acade2619_19 2, check_490acade2619_19 3, check_490acade2619_19 4) = (false, true, true) := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文
第十三条　产生危险废物的企业事业单位和其他生产经营者应当遵守下列规定：
（一）按照国家和本市有关规定，向区生态环境主管部门申请领取排污许可证，并执行排污许可管理制度的规定；
（二）制定危险废物年度管理计划，报所在地的区生态环境主管部门备案；
（三）建立危险废物产生、收集、贮存、运输、利用、处置的污染环境防治管理制度，明确单位负责人、相关主管人员和其他直接责任人的责任；
（四）建立危险废物管理台账，如实记载危险废物的名称、种类、产生时间、数量及流向等情况；
（五）妥善保存危险废物管理台账，保存时间不少于5年；以填埋方式处置危险废物的，永久保存危险废物管理台账。
产生危险废物的企业事业单位和其他生产经营者破产或者注销的，单位负责人应当将危险废物管理台账移交所在地的区生态环境主管部门保存。
数量下限 · 「不少于5年」
-/
def check_e7a45bffd17e_13 := floorMet 5
theorem rule_e7a45bffd17e_13 (actual : Nat) : check_e7a45bffd17e_13 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e7a45bffd17e_13 4, check_e7a45bffd17e_13 5, check_e7a45bffd17e_13 6) = (false, true, true) := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文
第三十九条　违反本条例第二十条第一款规定，运输危险废物的车辆上安装的卫星定位装置未正常运行的，由交通主管部门按照国家有关危险货物运输管理的规定处罚；在运输途中抛撒、泄漏、丢弃、倾倒危险废物的，由区生态环境主管部门责令改正，处所需处置费用三倍以上五倍以下罚款，所需处置费用不足二十万元的，按二十万元计算，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_e7a45bffd17e_39 := scaledBand 3 5
theorem rule_e7a45bffd17e_39 (base paid : Nat) :
    check_e7a45bffd17e_39 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_e7a45bffd17e_39 101 302, check_e7a45bffd17e_39 101 303, check_e7a45bffd17e_39 101 505, check_e7a45bffd17e_39 101 506, check_e7a45bffd17e_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文
第四十三条　违反本条例第二十九条第二款规定，将危险废物提供或者委托给无危险废物经营许可证的单位或者其他生产经营者从事经营活动的，由区生态环境主管部门责令改正，处所需处置费用三倍以上五倍以下罚款，所需处置费用不足二十万元的，按二十万元计算，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_e7a45bffd17e_43 := scaledBand 3 5
theorem rule_e7a45bffd17e_43 (base paid : Nat) :
    check_e7a45bffd17e_43 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_e7a45bffd17e_43 101 302, check_e7a45bffd17e_43 101 303, check_e7a45bffd17e_43 101 505, check_e7a45bffd17e_43 101 506, check_e7a45bffd17e_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文
第十九条　办案机关对司法鉴定人有特定要求的，司法鉴定机构应当按照办案机关的要求指定司法鉴定人；办案机关对司法鉴定人没有特定要求的，司法鉴定机构可以根据需要指定至少二名司法鉴定人。被指定的司法鉴定人应当签署承诺书，对依法从事司法鉴定作出承诺。
数量下限 · 「至少二名」
-/
def check_366595abd7c7_19 := floorMet 2
theorem rule_366595abd7c7_19 (actual : Nat) : check_366595abd7c7_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_366595abd7c7_19 1, check_366595abd7c7_19 2, check_366595abd7c7_19 3) = (false, true, true) := by decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文
第九十条　撤职案应当写明撤职的对象和理由，并提供有关材料。
撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_40a96db71e92_90 := moreThanHalf
theorem rule_40a96db71e92_90 (total yes : Nat) :
    check_40a96db71e92_90 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_40a96db71e92_90 6 3, check_40a96db71e92_90 6 4, check_40a96db71e92_90 5 3, check_40a96db71e92_90 5 6, check_40a96db71e92_90 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文
第十六条　农业投入品的生产者、销售者和使用者应当依法履行回收责任。
农民专业合作社、农业企业、林地养护等单位，应当建立农药、肥料和农用薄膜使用量以及农药包装废弃物、废旧农用薄膜产生量台账，并保存不少于两年；及时回收农药、肥料等农业投入品的包装废弃物和农用薄膜，并交给回收站点。
数量下限 · 「不少于两年」
-/
def check_d51425112e1d_16 := floorMet 2
theorem rule_d51425112e1d_16 (actual : Nat) : check_d51425112e1d_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d51425112e1d_16 1, check_d51425112e1d_16 2, check_d51425112e1d_16 3) = (false, true, true) := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文
第四十一条　修复活动一般应当在原址进行，确需转运污染土壤的，修复实施单位应当遵守下列规定：
（一）建立污染土壤转运台账，按日记录清挖数量、堆存数量、堆存位置及转运数量等信息；
（二）制定转运计划，将运输时间、方式、线路和污染土壤数量、去向、最终处置措施等，提前五个工作日报所在地和接收地的区生态环境部门；
（三）污染土壤移出单位、运输单位和接收单位应当填写污染土壤转运联单。
污染土壤转移出本市的，应当遵守国家有关规定。
提前量 · 「提前五个工作日」
-/
def check_d51425112e1d_41 := leadDifference 5
theorem rule_d51425112e1d_41 (actual : Nat) : check_d51425112e1d_41 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_d51425112e1d_41 4, check_d51425112e1d_41 5, check_d51425112e1d_41 6) = (-1, 0, 1) := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文
第四十六条　违反本条例第十六条第二款规定，未建立农药、肥料和农用薄膜使用量以及农药包装废弃物、废旧农用薄膜产生量台账，或者未按照规定保存台账的，由农业农村、园林绿化部门责令限期改正；逾期不改正的，处二千元以下罚款。
罚款上限 · 「二千元以下罚款」
-/
def check_d51425112e1d_46 := ceilingMet 200000
theorem rule_d51425112e1d_46 (actual : Nat) : check_d51425112e1d_46 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_d51425112e1d_46 199999, check_d51425112e1d_46 200000, check_d51425112e1d_46 200001) = (true, true, false) := by decide

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文
第二十七条　地方金融监督管理部门开展现场检查时，可以采取下列措施：
（一）进入地方金融组织及相关单位经营活动场所进行检查；
（二）询问地方金融组织负责人及相关工作人员，要求其对检查事项作出说明；
（三）检查地方金融组织电子计算机业务数据系统等；
（四）调取、查阅、复制与检查事项有关的文件资料、电子数据等，对可能被转移、隐匿或者损毁的文件资料和电子计算机业务数据系统、电子设备等予以封存。
地方金融监督管理部门开展现场检查时，检查人员不得少于2人，并应当出示有效合法证件。
有关单位和个人应当配合检查，如实说明有关情况并提供文件资料，不得隐瞒、拒绝或者阻碍。
数量下限 · 「不得少于2人」
-/
def check_29dd9e4fd8af_27 := floorMet 2
theorem rule_29dd9e4fd8af_27 (actual : Nat) : check_29dd9e4fd8af_27 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_29dd9e4fd8af_27 1, check_29dd9e4fd8af_27 2, check_29dd9e4fd8af_27 3) = (false, true, true) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第十七条　编制城乡规划应当遵守法律、法规、规章以及国家和本市的技术标准和规范，坚持政府组织、专家领衔、部门合作、公众参与、科学决策。
城乡规划中涉及资源与生态环境保护、区域统筹与城乡统筹、城市发展目标与空间布局、历史文化遗产保护、交通等重大专题的，应当组织相关领域的专家进行研究。
规划的组织编制机关应当采取论证会、听证会、座谈会、公示等形式，依法征求有关部门、专家和公众的意见，并在报送审批的材料中附意见采纳情况及理由。
城乡规划在报送审批前，组织编制机关应当依法将城乡规划草案予以公示，公示的时间不得少于三十日。
相关部门和单位应当积极配合城乡规划的编制工作，按照规定提交相关材料，说明现状情况和发展需求。
数量下限 · 「不得少于三十日」
-/
def check_6265f046b122_17 := floorMet 30
theorem rule_6265f046b122_17 (actual : Nat) : check_6265f046b122_17 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6265f046b122_17 29, check_6265f046b122_17 30, check_6265f046b122_17 31) = (false, true, true) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第二十七条　本市建立贯穿城市规划、建设和管理全过程的城市设计管理体系。城市设计编制层级包括市、区总体城市设计，街区城市设计，地块城市设计及专项城市设计。重点地区应当编制地块城市设计，对建筑形态、公共空间、生态景观、文化传承及其他要素提出控制要求；其他地区按照城市设计通则管控。
组织编制城市设计应当通过论证会、听证会、座谈会等多种形式，广泛征求专家和公众意见。审批前应当依法通过固定场所或者公共媒体进行公示，公示时间不得少于三十日。各层级城市设计经批准后纳入相应层级的城乡规划。
城市设计具体管理办法由市规划自然资源主管部门制定。
数量下限 · 「不得少于三十日」
-/
def check_6265f046b122_27 := floorMet 30
theorem rule_6265f046b122_27 (actual : Nat) : check_6265f046b122_27 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_6265f046b122_27 29, check_6265f046b122_27 30, check_6265f046b122_27 31) = (false, true, true) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第三十九条　建设单位应当在取得建设工程规划许可证后二年内取得建筑工程施工许可证；期满需要延续的，应当在期限届满三十日前向规划自然资源主管部门提出申请，经批准可以延续，每次期限不得超过二年。未获得延续批准或者在规定的期限内未取得建筑工程施工许可证的，建设工程规划许可证失效。
数量上限 · 「不得超过二年」
-/
def check_6265f046b122_39 := ceilingMet 2
theorem rule_6265f046b122_39 (actual : Nat) : check_6265f046b122_39 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6265f046b122_39 1, check_6265f046b122_39 2, check_6265f046b122_39 3) = (true, true, false) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第四十二条　城镇建设项目因施工或者建设城乡基础设施、公共服务设施和公共安全设施需要临时占用土地或者建设临时工程的，建设单位应当向规划自然资源主管部门申请临时建设用地批准文件或临时建设工程规划许可证。
临时建设用地批准文件和临时建设工程规划许可证的有效期不超过二年，期满需要延续的，应当在期限届满前向规划自然资源主管部门提出申请，经批准可以延续，每次期限不得超过一年。
因城乡建设需要或者临时使用期届满未延续的，建设单位应当无条件拆除临时建设工程及设施。为建设主体工程申请的临时建设工程，应当在主体工程申请规划核验之前拆除。
数量上限 · 「不超过二年」
-/
def check_6265f046b122_42 := ceilingMet 2
theorem rule_6265f046b122_42 (actual : Nat) : check_6265f046b122_42 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6265f046b122_42 1, check_6265f046b122_42 2, check_6265f046b122_42 3) = (true, true, false) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第七十八条　执法机关责令违法建设当事人限期拆除或者回填，违法建设当事人逾期不拆除或者回填的，执法机关应当依法催告当事人履行义务。经催告，当事人逾期仍不履行的，执法机关依法实施强制拆除、回填等措施。违法建设拆除或者回填的，应当进行安全鉴定。
执法机关对无法确定违法建设当事人的，可以在公共媒体或者该建设工程所在地发布公告，督促违法建设当事人依法接受处理，责令其限期拆除违法建设，告知其逾期不拆除的，执法机关将依法实施强制拆除，公告期间不得少于十日。公告期间届满后六个月内无人提起行政复议或者行政诉讼的，依法强制拆除或者没收。
数量下限 · 「不得少于十日」
-/
def check_6265f046b122_78 := floorMet 10
theorem rule_6265f046b122_78 (actual : Nat) : check_6265f046b122_78 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_6265f046b122_78 9, check_6265f046b122_78 10, check_6265f046b122_78 11) = (false, true, true) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文
第八十三条　城镇居住建设项目的建设单位未按照规定建设基础设施、公共服务设施的，规划自然资源主管部门责令限期改正，处该建设工程造价百分之五以上百分之十以下的罚款；逾期不改的，处应建部分工程造价一倍以上二倍以下的罚款。
城镇居住建设项目的配套基础设施、公共服务设施按照规定应当移交未移交的，有关主管部门责令限期移交；逾期不移交的，直接收回，并处未移交部分工程造价百分之五以上百分之十以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_6265f046b122_83 := scaledBand 1 2
theorem rule_6265f046b122_83 (base paid : Nat) :
    check_6265f046b122_83 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_6265f046b122_83 101 100, check_6265f046b122_83 101 101, check_6265f046b122_83 101 202, check_6265f046b122_83 101 203, check_6265f046b122_83 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文
第四十一条　依照本条例第二十四条第三款规定确定的实施方案，报区城市更新主管部门，由区人民政府组织区城市更新主管部门会同有关行业主管部门进行联合审查；涉及国家和本市重点项目、跨行政区域项目、涉密项目等重大项目的，应当报市人民政府批准。审查通过的，由区城市更新主管部门会同有关行业主管部门出具意见，并在城市更新信息系统上对项目情况进行公示，公示时间不得少于十五个工作日。
对实施方案应当重点审核以下内容：
（一）是否符合城市更新规划和导则相关要求；
（二）是否符合本条例第四条相关要求；
（三）现状评估、房屋建筑性能评估等工作情况；
（四）更新需求征询以及物业权利人对实施方案的协商表决情况；
（五）建筑规模、主体结构、使用用途调整等情况是否符合相关规划；
（六）项目资金和用地保障情况；
（七）更新改造空间利用以及运营、产权办理、消防专业技术评价情况。
数量下限 · 「不得少于十五个工作日」
-/
def check_491eeed24ef3_41 := floorMet 15
theorem rule_491eeed24ef3_41 (actual : Nat) : check_491eeed24ef3_41 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_491eeed24ef3_41 14, check_491eeed24ef3_41 15, check_491eeed24ef3_41 16) = (false, true, true) := by decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文
第五十一条　在城市更新活动中，可以采用弹性年期供应方式配置国有建设用地。采取租赁方式配置的，土地使用年期最长不得超过二十年；采取先租后让方式配置的，租让年期之和不得超过该用途土地出让法定最高年限。国有建设用地使用权剩余年期不足，确需延长的，可以依法适当延长使用年限，但是剩余年期与续期之和不得超过该用途土地出让法定最高年限。
涉及缴纳或者补缴土地价款的，应当考虑土地取得成本、公共要素贡献等因素，综合确定土地价款。
采取租赁方式使用土地的，土地租金按年支付或者分期缴纳，租金标准根据前款以及地价评估规定确定。土地租金按年支付的，年租金应当按照市场租金水平定期评估后调整，时间间隔不得超过五年。
数量上限 · 「最长不得超过二十年」
-/
def check_491eeed24ef3_51 := ceilingMet 20
theorem rule_491eeed24ef3_51 (actual : Nat) : check_491eeed24ef3_51 actual = true ↔ actual - 20 = 0 :=
  ceiling_excess 20 actual
example : (check_491eeed24ef3_51 19, check_491eeed24ef3_51 20, check_491eeed24ef3_51 21) = (true, true, false) := by decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文
第三十四条　向大气排放污染物的企业事业单位和其他生产经营者，应当按照规定自行监测大气污染物排放情况，记录监测数据，并按照规定在网站或者其他对外公开场所向社会公开。监测数据的保存时间不得低于五年。
向大气排放污染物的企业事业单位和其他生产经营者，应当按照有关规定设置监测点位和采样监测平台并保持正常使用，接受环境保护行政主管部门或者其他监督管理部门的监督性监测。
数量下限 · 「不得低于五年」
-/
def check_070b03337fb1_34 := floorMet 5
theorem rule_070b03337fb1_34 (actual : Nat) : check_070b03337fb1_34 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_070b03337fb1_34 4, check_070b03337fb1_34 5, check_070b03337fb1_34 6) = (false, true, true) := by decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文
第一百一十一条　违反本条例第六十四条第二款规定，销售未纳入本市目录的机动车和非道路移动机械的，由市环境保护行政主管部门责令停止违法行为，没收违法所得，可以处货值金额一倍以下的罚款。
违反本条例第六十四条第三款规定，销售不符合国家或本市规定标准的机动车和非道路移动机械的，由市工商行政管理部门责令停止违法行为，没收违法所得，并处货值金额一倍以上三倍以下的罚款，没收销毁无法达到污染物排放标准的机动车、非道路移动机械；销售的机动车、非道路移动机械不符合注明的排放标准的，销售者应当负责修理、更换、退货；给购买者造成损失的，销售者应当赔偿损失。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_070b03337fb1_111 := scaledBand 1 3
theorem rule_070b03337fb1_111 (base paid : Nat) :
    check_070b03337fb1_111 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_070b03337fb1_111 101 100, check_070b03337fb1_111 101 101, check_070b03337fb1_111 101 303, check_070b03337fb1_111 101 304, check_070b03337fb1_111 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文
第十六条　市或者区人民代表大会代表十人以上联名，或者一个代表团以全体代表的过半数通过，乡、民族乡、镇的人民代表大会代表五人以上联名，有权依照法律规定的程序，对下列事项向本级人民代表大会提出属于本级人民代表大会职权范围内的议案：
（一）制定、修改、废止和解释地方性法规的事项；
（二）保证宪法、法律、法规在本行政区域内遵守和执行的事项；
（三）讨论、决定本行政区域内的重大事项；
（四）对本级人民政府、监察委员会、人民法院、人民检察院实施监督方面的事项；
（五）人民群众普遍关心的其他事项。
议案应当有案由、案据和方案，属于法规案的应当附法规草案文本和说明，在大会主席团决定的代表提出议案的截止时间前以书面形式提出。
代表或者代表团提出的议案，由大会主席团决定是否列入会议议程，或者先交有关的专门委员会审议、提出是否列入会议议程的意见，再决定是否列入会议议程。
列入会议议程的议案，在交付大会表决前，提出议案的代表或者代表团要求撤回的，经大会主席团同意，会议对该项议案的审议即行终止。
不列入会议议程的议案，按照大会主席团的决定，根据议案集中反映的问题的性质、内容交有关机关研究办理，或者作为代表建议、批评和意见处理。有关机关应当报告办理情况，由常务委员会审议。
过半数 · 「过半数」
-/
def check_c2c574d595ee_16 := moreThanHalf
theorem rule_c2c574d595ee_16 (total yes : Nat) :
    check_c2c574d595ee_16 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c2c574d595ee_16 6 3, check_c2c574d595ee_16 6 4, check_c2c574d595ee_16 5 3, check_c2c574d595ee_16 5 6, check_c2c574d595ee_16 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文
第三十二条　区和乡、民族乡、镇人民代表大会代表通过参加统一组织的选民接待日、座谈会、视察、调研等活动以及走访选民等方式，保持与原选区选民和人民群众的密切联系。
区和乡、民族乡、镇人民代表大会代表参加联系选民接待日活动每年应当不少于两次。
数量下限 · 「不少于两次」
-/
def check_c2c574d595ee_32 := floorMet 2
theorem rule_c2c574d595ee_32 (actual : Nat) : check_c2c574d595ee_32 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c2c574d595ee_32 1, check_c2c574d595ee_32 2, check_c2c574d595ee_32 3) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文
第四十三条　代表对各方面工作提出的建议、批评和意见，由本级人民代表大会常务委员会办事机构、工作机构或者乡、民族乡、镇的人民代表大会主席团交有关机关、组织研究办理。
有关机关、组织及其承办单位应当认真研究办理代表建议、批评和意见，与代表联系沟通，充分听取意见，自交办之日起三个月内答复；涉及面广、处理难度大的，经交办机关同意，至迟不得超过六个月答复。
常务委员会应当对本级人民代表大会代表建议、批评和意见的办理情况进行监督，听取和审议有关国家机关办理代表建议、批评和意见情况的报告，并印发下一次人民代表大会会议。
乡、民族乡、镇的人民代表大会主席团应当对本级人民代表大会代表建议、批评和意见的办理情况进行监督。乡、民族乡、镇的人民代表大会主席团或者有关机关、组织，应当向乡、民族乡、镇的人民代表大会报告代表建议、批评和意见的办理情况。
代表建议、批评和意见办理情况的报告，应当予以公开。
数量上限 · 「不得超过六个月」
-/
def check_c2c574d595ee_43 := ceilingMet 6
theorem rule_c2c574d595ee_43 (actual : Nat) : check_c2c574d595ee_43 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c2c574d595ee_43 5, check_c2c574d595ee_43 6, check_c2c574d595ee_43 7) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文
第十六条　农民专业合作社设立理事会、执行监事或者监事会的，农民专业合作社成员在一百五十人以下的，理事会成员一般不少于三人，至少设执行监事一人；成员一百五十一人至五百人的，理事会成员一般不少于五人，监事会成员一般不少于三人；成员超过五百人的，理事会成员一般不少于七人，监事会成员一般不少于五人。
数量下限 · 「不少于七人」
-/
def check_964a54902e2e_16 := floorMet 7
theorem rule_964a54902e2e_16 (actual : Nat) : check_964a54902e2e_16 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_964a54902e2e_16 6, check_964a54902e2e_16 7, check_964a54902e2e_16 8) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文
第十六条　生猪、牛、羊、鸡、鸭定点屠宰厂（场）应当建立进场查验登记和出场记录制度，如实记录动物来源、动物产品流向、动物检疫证明编号等可追溯信息。记录保存期限不得少于两年。
定点屠宰厂（场）出具的动物产品凭证，应当包含动物检疫证明编号等信息。
动物防疫部门应当与市场监督管理部门建立动物产品溯源管理工作衔接机制。
数量下限 · 「不得少于两年」
-/
def check_d211d8a36e15_16 := floorMet 2
theorem rule_d211d8a36e15_16 (actual : Nat) : check_d211d8a36e15_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d211d8a36e15_16 1, check_d211d8a36e15_16 2, check_d211d8a36e15_16 3) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文
第三十五条　城市轨道交通营运单位违反本办法第十七条第一款规定的，由公安机关责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
安全检查单位违反本办法第十七条第二款规定，未按照规定进行安全检查的，由公安机关责令改正；拒不改正的，处五万元以下罚款；造成严重后果的，处十万元以下罚款；并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_51829f9577e9_35 := ceilingMet 5000000
theorem rule_51829f9577e9_35 (actual : Nat) : check_51829f9577e9_35 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_51829f9577e9_35 4999999, check_51829f9577e9_35 5000000, check_51829f9577e9_35 5000001) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文
第三十八条　加油站违反本办法第二十条规定的，由公安机关给予警告，并责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。
罚款上限 · 「十万元以下罚款」
-/
def check_51829f9577e9_38 := ceilingMet 10000000
theorem rule_51829f9577e9_38 (actual : Nat) : check_51829f9577e9_38 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_51829f9577e9_38 9999999, check_51829f9577e9_38 10000000, check_51829f9577e9_38 10000001) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文
第十一条　居民委员会可以根据居民居住状况设立若干居民小组。居民小组在居民委员会的组织下开展活动。
居民代表由居民小组推选产生，一个社区内居民代表总数一般不少于三十人。居民小组组长由居民小组从居民代表中推选。
居民代表应当向所在居民小组负责，接受居民监督，联系所在居民小组和居民，反映他们的意见和要求；参加居民代表会议，讨论决定会议事项，向所在居民小组传达居民代表会议决定，并动员居民遵守和执行；参与社区议事协商活动。
数量下限 · 「不少于三十人」
-/
def check_d951e40849cc_11 := floorMet 30
theorem rule_d951e40849cc_11 (actual : Nat) : check_d951e40849cc_11 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d951e40849cc_11 29, check_d951e40849cc_11 30, check_d951e40849cc_11 31) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文
第十八条　根据居民居住状况和便于组织选举的原则，设立选举大会中心投票会场，并分设投票站。确有必要的，可以设置流动票箱。
选举大会应当当场公布监票人、唱票人、计票人。居民委员会成员候选人不得承担监票、唱票、计票等工作。选举实行无记名投票。选民凭选民证领取选票。因故不能到场投票的选民，可以书面委托其他选民代为投票，每一选民接受委托不得超过三人。候选人不得接受委托投票。委托情况应当提前公告。
数量上限 · 「不得超过三人」
-/
def check_d951e40849cc_18 := ceilingMet 3
theorem rule_d951e40849cc_18 (actual : Nat) : check_d951e40849cc_18 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_d951e40849cc_18 2, check_d951e40849cc_18 3, check_d951e40849cc_18 4) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文
第二十条　本社区十分之一以上有选举权的居民或者户的代表，或者三分之一以上的居民代表联名，可以提出罢免居民委员会成员的要求。罢免要求和理由应当以书面形式同时向居民委员会和居务监督委员会提出。
罢免居民委员会成员，应当由居民委员会按照产生时的选举方式组织进行投票，须有选民或者户的代表过半数或者超过三分之二的居民代表投票，并须经投票人员的过半数通过。居务监督委员会应当对居民委员会成员的罢免工作进行监督。必要时，街道办事处可以督促居民委员会召集居民会议或者居民代表会议，进行投票表决。
被提出罢免的居民委员会成员有权提出申辩意见。
比例下限 · 「十分之一以上」
-/
def check_d951e40849cc_20 := fractionMin 1 10
theorem rule_d951e40849cc_20 (total part : Nat) :
    check_d951e40849cc_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 10 * part = 0 :=
  fraction_min_gap 1 10 total part
example : (check_d951e40849cc_20 10 0, check_d951e40849cc_20 10 1, check_d951e40849cc_20 10 2, check_d951e40849cc_20 0 0, check_d951e40849cc_20 10 11) =
    (false, true, true, false, false) := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文
第二十三条　居民会议由本社区十八周岁以上的居民组成。召开居民会议，应当有全体十八周岁以上的本社区居民或者户的代表的过半数参加，居民会议所作决定应当经到会人员的过半数通过。
居民代表会议由居民委员会成员和居民代表组成，居民代表应当占居民代表会议组成人员的五分之四以上。居民代表会议每半年至少召开一次，有三分之二以上的组成人员参加方可召开，所作决定应当经到会组成人员的过半数通过。
居民会议有权撤销或者变更居民代表会议和居民委员会不适当的决定。居民代表会议有权撤销或者变更居民委员会不适当的决定。需由居民会议或者居民代表会议决定的重要事项，应当先经社区党组织研究讨论。
比例下限 · 「三分之二以上」
-/
def check_d951e40849cc_23 := fractionMin 2 3
theorem rule_d951e40849cc_23 (total part : Nat) :
    check_d951e40849cc_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_d951e40849cc_23 3 1, check_d951e40849cc_23 3 2, check_d951e40849cc_23 3 3, check_d951e40849cc_23 0 0, check_d951e40849cc_23 3 4) =
    (false, true, true, false, false) := by decide

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文
第二十条　企业、事业单位、社会组织处分职工，工会认为不适当的，有权提出意见，单位应当及时研究，并以书面形式答复工会。
用人单位单方面解除职工劳动合同时，应当提前五个工作日将理由通知本单位工会；尚未建立工会组织的，应当通知上一级工会。工会认为用人单位违反法律、法规和有关合同的，应当及时提出改正意见或者建议；工会要求重新处理时，用人单位应当研究工会的意见，并将处理结果书面通知工会。
职工认为用人单位侵犯其劳动权益而申请劳动争议仲裁或者向人民法院提起诉讼的，工会应当给予支持和帮助。
企业符合法定情形确需裁减人员时，应当提前三十日通过职工代表大会或者职工大会的形式，向职工说明情况，听取工会或者职工的意见。
提前量 · 「提前五个工作日」
-/
def check_b6dee3f2f244_20 := leadDifference 5
theorem rule_b6dee3f2f244_20 (actual : Nat) : check_b6dee3f2f244_20 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_b6dee3f2f244_20 4, check_b6dee3f2f244_20 5, check_b6dee3f2f244_20 6) = (-1, 0, 1) := by decide

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文
第四十四条　用人单位依法保障工会委员会的专职工作人员的工资、奖励、补贴、社会保险和其他福利待遇等；对依法履行职责的专职工作人员，不得进行打击报复，无正当理由不得调动工作岗位。
基层工会的非专职委员占用工作时间参加工会组织的会议、活动或者从事工会工作，每月不超过三个工作日，其工资照发，其他待遇不受影响；基层工会的劳动法律监督员、劳动保护监督检查员、劳动争议调解员依法行使职权时，不受三个工作日的限制。
数量上限 · 「不超过三个工作日」
-/
def check_b6dee3f2f244_44 := ceilingMet 3
theorem rule_b6dee3f2f244_44 (actual : Nat) : check_b6dee3f2f244_44 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_b6dee3f2f244_44 2, check_b6dee3f2f244_44 3, check_b6dee3f2f244_44 4) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文
第十七条　根据村民居住状况和便于组织选举的原则，设立选举大会中心投票会场，并分设投票站。确有必要的，可以设置流动票箱。
选举大会应当当场公布监票人、唱票人、计票人。村民委员会成员候选人不得承担监票、唱票、计票等工作。选举实行无记名投票。选民凭选民证领取选票。因故不能到场投票的选民，可以书面委托其他选民代为投票，每一选民接受委托不得超过三人。候选人不得接受委托投票。委托情况应当提前公告。
数量上限 · 「不得超过三人」
-/
def check_7a1c3c943ebe_17 := ceilingMet 3
theorem rule_7a1c3c943ebe_17 (actual : Nat) : check_7a1c3c943ebe_17 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_7a1c3c943ebe_17 2, check_7a1c3c943ebe_17 3, check_7a1c3c943ebe_17 4) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文
第二十四条　村民代表由村民按每五户至十五户推选一人，或者由各村民小组推选若干人。村民代表总数一般不少于三十人。
村民代表应当具备下列条件：
（一）年满十八周岁，具有选举权和被选举权的本村村民；
（二）遵纪守法、品行良好，办事公道，有较高的群众威信；
（三）具有正常履行职责的身体条件；
（四）具有一定议事能力。
村民代表应当向其推选户或者村民小组负责，接受村民监督，联系其推选户或者村民小组，反映他们的意见和要求；参加村民代表会议，讨论决定会议事项，向其推选户或者村民小组传达村民代表会议决定，并动员村民遵守和执行。
村民代表认为需要由村民委员会研究决定的事项，可以向村民委员会提出。村民委员会不采纳的，应当说明理由。
村民代表不依法履行职责的，由原推选户或者村民小组撤换。
年满周岁 · 「年满十八周岁」
-/
def check_7a1c3c943ebe_24 := floorMet 18
theorem rule_7a1c3c943ebe_24 (actual : Nat) : check_7a1c3c943ebe_24 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_7a1c3c943ebe_24 17, check_7a1c3c943ebe_24 18, check_7a1c3c943ebe_24 19) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文
第二十五条　母婴保健医学技术鉴定委员会的鉴定结论必须由组成人员的半数以上同意，对鉴定委员会成员提出的与鉴定结论不同的意见，应当如实记录在案。
鉴定结论应当有参加鉴定的委员签名，并加盖鉴定委员会公章。
鉴定材料和鉴定结论原件必须立卷存档，严禁涂改、伪造、隐匿、销毁。
比例下限 · 「半数以上」
-/
def check_2d953da17fac_25 := fractionMin 1 2
theorem rule_2d953da17fac_25 (total part : Nat) :
    check_2d953da17fac_25 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_2d953da17fac_25 2 0, check_2d953da17fac_25 2 1, check_2d953da17fac_25 2 2, check_2d953da17fac_25 0 0, check_2d953da17fac_25 2 3) =
    (false, true, true, false, false) := by decide

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文
第三十六条　违反本办法第十条规定，侵占、损毁或者未经批准擅自移动气象设施的，由气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处5万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「5万元以下罚款」
-/
def check_de0bb4aa3ade_36 := ceilingMet 5000000
theorem rule_de0bb4aa3ade_36 (actual : Nat) : check_de0bb4aa3ade_36 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_de0bb4aa3ade_36 4999999, check_de0bb4aa3ade_36 5000000, check_de0bb4aa3ade_36 5000001) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文
第三十七条　违反本办法第十三条规定，在气象探测环境保护范围内从事危害气象探测环境活动的，由气象主管机构责令停止违法行为，限期恢复原状或者采取其他补救措施，可以并处5万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「5万元以下罚款」
-/
def check_de0bb4aa3ade_37 := ceilingMet 5000000
theorem rule_de0bb4aa3ade_37 (actual : Nat) : check_de0bb4aa3ade_37 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_de0bb4aa3ade_37 4999999, check_de0bb4aa3ade_37 5000000, check_de0bb4aa3ade_37 5000001) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文
第三十八条　违反本办法第十四条第一款规定，非法向社会发布公众气象预报或者灾害性天气警报的，由气象主管机构责令改正，给予警告，可以并处5万元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_de0bb4aa3ade_38 := ceilingMet 5000000
theorem rule_de0bb4aa3ade_38 (actual : Nat) : check_de0bb4aa3ade_38 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_de0bb4aa3ade_38 4999999, check_de0bb4aa3ade_38 5000000, check_de0bb4aa3ade_38 5000001) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文
第三十九条　违反本办法第十九条规定，广播、电视、报纸、电信、网站等媒体以及其他信息载体向社会传播本市气象预报或者灾害性天气警报，未使用气象主管机构所属的气象台站直接提供的适时气象信息的，由气象主管机构责令改正，给予警告，可以并处5万元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_de0bb4aa3ade_39 := ceilingMet 5000000
theorem rule_de0bb4aa3ade_39 (actual : Nat) : check_de0bb4aa3ade_39 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_de0bb4aa3ade_39 4999999, check_de0bb4aa3ade_39 5000000, check_de0bb4aa3ade_39 5000001) = (true, true, false) := by decide

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文
第六条　经营者提供的商品存在质量问题的，应当按照消费者的要求负责修理、更换或者退货，并不得收取任何费用。法律、法规对修理、更换、退货另有规定的除外。
商品存在质量问题，消费者有权在下列期限内提出修理、更换、退货的要求，经营者应当按照前款规定办理：
（一）法律、法规有规定期限的，按照规定执行；
（二）法律、法规没有规定期限的，经营者可以与消费者约定，其中经营者采用格式合同、店堂告示等方式与消费者约定的，期限不得少于3个月；
（三）法律、法规没有规定期限，经营者与消费者也没有约定期限的，为6个月。
商品非因质量问题的修理、更换、退货，由经营者与消费者约定。
数量下限 · 「不得少于3个月」
-/
def check_6a7f1ac0321c_6 := floorMet 3
theorem rule_6a7f1ac0321c_6 (actual : Nat) : check_6a7f1ac0321c_6 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_6a7f1ac0321c_6 2, check_6a7f1ac0321c_6 3, check_6a7f1ac0321c_6 4) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文
第九条　矿山企业工会依法维护职工的合法权益，组织职工对矿山安全工作进行监督：
（一）发现矿山企业违反有关矿山安全的法律、法规，有权要求企业行政方面或者有关部门认真处理；
（二）矿山企业召开讨论有关安全生产的会议，应当有工会代表参加，并有权提出意见和建议；
（三）发现违章指挥，强令职工冒险作业或者生产过程中发现明显重大事故隐患和职业危害，有权要求行政方面及时解决；
（四）发现危及职工生命安全的紧急情况时，有权要求企业现场指挥人员立即组织职工撤离危险现场。
职工代表大会对企业的安全工作进行监督。矿长应当定期向职工代表大会或者职工大会报告安全工作，每年不少于一次。
乡、镇矿山企业应当建立职工安全监督组织，依照前两款规定，组织职工对矿山安全工作进行监督。
数量下限 · 「不少于一次」
-/
def check_290ebfbcc630_9 := floorMet 1
theorem rule_290ebfbcc630_9 (actual : Nat) : check_290ebfbcc630_9 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_290ebfbcc630_9 0, check_290ebfbcc630_9 1, check_290ebfbcc630_9 2) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第三十一条　经批准占用道路施工作业的，施工单位应当提前向社会公示，并遵守下列规定：
（一）在批准的路段和时间内进行；
（二）在作业区周围设置围挡，夜间在围挡设施上设置并开启照明设备，设置交通标志、交通设施及施划交通标线的作业除外；
（三）在距来车方向不少于50米的地点设置施工标志或者注意危险警告标志，夜间在距来车方向不少于100米的地点设置反光的施工标志或者注意危险警告标志；
（四）施工作业人员按照规定穿戴反光服饰，横穿车行道时，直行通过，注意避让来往车辆；
（五）施工作业完毕，应当修复损毁路面，并清除现场遗留物。
数量下限 · 「不少于50米」
-/
def check_b63be49b9f98_31 := floorMet 50
theorem rule_b63be49b9f98_31 (actual : Nat) : check_b63be49b9f98_31 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_b63be49b9f98_31 49, check_b63be49b9f98_31 50, check_b63be49b9f98_31 51) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第三十二条　在道路上进行维修、养护等作业的机动车及作业人员，应当遵守下列规定：
（一）作业时间避开交通流量高峰期；
（二）车辆开启黄色标志灯和危险报警闪光灯，按顺行方向行进；
（三）在车行道停车作业时，在作业现场划出作业区，并设置围挡；白天在作业区来车方向不少于50米、夜间在不少于100米的地点设置反光的施工标志或者注意危险警告标志；
（四）作业人员按照规定穿戴反光服饰，横穿车行道时，直行通过，注意避让来往车辆。
数量下限 · 「不少于50米」
-/
def check_b63be49b9f98_32 := floorMet 50
theorem rule_b63be49b9f98_32 (actual : Nat) : check_b63be49b9f98_32 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_b63be49b9f98_32 49, check_b63be49b9f98_32 50, check_b63be49b9f98_32 51) = (false, true, true) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第八十五条　未满16周岁在道路上驾驭畜力车、驾驶电动自行车和残疾人机动轮椅车的，予以警告或者处10元罚款。
未满周岁 · 「未满16周岁」
-/
def check_b63be49b9f98_85 := younger 16
theorem rule_b63be49b9f98_85 (actual : Nat) : check_b63be49b9f98_85 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_b63be49b9f98_85 15, check_b63be49b9f98_85 16, check_b63be49b9f98_85 17) = (true, false, false) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文
第一百零五条　擅自生产、销售未经国家机动车产品主管部门许可生产的摩托车（含轻便摩托车）、动力装置驱动的三轮车、四轮车的，由工商行政管理部门没收非法生产、销售的摩托车（含轻便摩托车）、动力装置驱动的三轮车、四轮车，可以并处非法产品价值三倍以上五倍以下罚款；有营业执照的，由工商行政管理部门吊销营业执照，没有营业执照的，予以查封。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_b63be49b9f98_105 := scaledBand 3 5
theorem rule_b63be49b9f98_105 (base paid : Nat) :
    check_b63be49b9f98_105 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_b63be49b9f98_105 101 302, check_b63be49b9f98_105 101 303, check_b63be49b9f98_105 101 505, check_b63be49b9f98_105 101 506, check_b63be49b9f98_105 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文
第四十六条　违反本办法第二十一条第三款规定，在堤路结合的大坝、堤防、闸桥行驶超重车辆，在非堤路结合的大坝、堤防、闸桥行驶机动车辆的，由水行政主管部门处以200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_48a8b1488034_46 := ceilingMet 20000
theorem rule_48a8b1488034_46 (actual : Nat) : check_48a8b1488034_46 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_48a8b1488034_46 19999, check_48a8b1488034_46 20000, check_48a8b1488034_46 20001) = (true, true, false) := by decide

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文
第十五条　小规模食品生产经营者采购食品、食品原料、食品添加剂、食品相关产品，应当查验供货者的许可证和产品合格证明，保存记载有货物名称、数量、进货日期，以及供货者名称、地址、联系方式等内容的相关凭证，凭证信息不齐的，如实记录补齐。凭证或者记录保存期限不得少于2年。
数量下限 · 「不得少于2年」
-/
def check_02061cc0a627_15 := floorMet 2
theorem rule_02061cc0a627_15 (actual : Nat) : check_02061cc0a627_15 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_02061cc0a627_15 1, check_02061cc0a627_15 2, check_02061cc0a627_15 3) = (false, true, true) := by decide

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文
第十七条　小作坊从事生产加工活动，应当遵守下列规定：
（一）食品原料应当具有合格证明，对无法提供合格证明的食品原料应当按照食品安全标准进行检验，合格后方可使用；
（二）依照食品安全标准定期进行食品检验，检验期限间隔不得超过6个月，首批生产加工的食品经检验合格后方可出厂销售，检验记录保存期限不得少于2年；
（三）生产加工食品，应当如实记录使用的食品原料和食品添加剂的名称、数量，以及成品数量和生产日期等内容，记录和凭证保存期限不得少于2年；
（四）销售食品，应当如实记录所销售食品的名称、规格、数量、生产日期或者生产批号、销售日期，以及单位购货者名称、地址、联系方式等内容，并保存相关凭证，记录和凭证保存期限不得少于2年；
（五）出厂销售的食品为预包装食品；
（六）预包装食品包装上有符合法律、法规和食品安全标准要求的标签；
（七）不得生产加工食品品种目录以外的食品；
（八）不得委托或者接受委托生产加工食品，不得仅对食品进行分装。
数量上限 · 「不得超过6个月」
-/
def check_02061cc0a627_17 := ceilingMet 6
theorem rule_02061cc0a627_17 (actual : Nat) : check_02061cc0a627_17 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_02061cc0a627_17 5, check_02061cc0a627_17 6, check_02061cc0a627_17 7) = (true, true, false) := by decide

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文
第十八条　小餐饮店从事餐饮服务活动，应当遵守下列规定：
（一）用于加工制作的工具、设备、容器，应当定位存放，并贴有区分标识或者能够明显区分；
（二）加工、制作食品，应当生熟分开，食品工具用具专用；
（三）专间内不得存放未清洗的原料；
（四）餐具、饮具和盛放直接入口食品的容器，使用前应当洗净、消毒，用后应当洗净，保持清洁；
（五）无专用餐具、饮具清洗消毒设备的，应当使用符合规定的一次性餐具、饮具或者集中式消毒餐具、饮具；
（六）经营场所内不得圈养、宰杀禽畜类动物；
（七）使用食品添加剂的，应当如实记录使用食品添加剂的名称、数量、时间、人员等内容，记录保存期限不得少于2年，并在经营场所显著位置公示使用食品添加剂的名称。
数量下限 · 「不得少于2年」
-/
def check_02061cc0a627_18 := floorMet 2
theorem rule_02061cc0a627_18 (actual : Nat) : check_02061cc0a627_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_02061cc0a627_18 1, check_02061cc0a627_18 2, check_02061cc0a627_18 3) = (false, true, true) := by decide

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文
第二十条　食品摊贩从事食品经营活动，应当遵守下列规定：
（一）使用食品添加剂的，应当如实记录使用食品添加剂的名称、数量、时间、人员等内容，记录保存期限不得少于1年，并在显著位置公示使用食品添加剂的名称；
（二）不得经营冷荤凉菜、生食水产品、裱花蛋糕、散装熟食、散装酒，保健食品、婴幼儿配方食品和特殊医学用途配方食品等特殊食品，以及区人民政府确定不得经营的类别；
（三）不得超出区人民政府规定的临时经营区域、经营时段从事食品经营活动。
数量下限 · 「不得少于1年」
-/
def check_02061cc0a627_20 := floorMet 1
theorem rule_02061cc0a627_20 (actual : Nat) : check_02061cc0a627_20 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_02061cc0a627_20 0, check_02061cc0a627_20 1, check_02061cc0a627_20 2) = (false, true, true) := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文
第十二条　编制户外广告设施设置规划，应当采取论证会、座谈会等形式，广泛听取人大代表、政协委员、各有关部门、行业协会、专家和不同利益群体的意见，并向社会公开征求意见。
征求意见时间不少于三十日。
数量下限 · 「不少于三十日」
-/
def check_a7be32fafc73_12 := floorMet 30
theorem rule_a7be32fafc73_12 (actual : Nat) : check_a7be32fafc73_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_a7be32fafc73_12 29, check_a7be32fafc73_12 30, check_a7be32fafc73_12 31) = (false, true, true) := by decide

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文
第十三条　全市户外广告设施设置专项规划期限为十年，街区户外广告设施设置规划期限为五年。
规划期限届满前一年，规划编制机关应当组织对规划实施情况进行评估。经评估需要修订的，编制机关应当按照规定程序组织修订并重新办理批准手续；经评估不需要修订的，编制机关应当报原批准机关批准，延长规划期限，但是延长期限不超过五年。
数量上限 · 「不超过五年」
-/
def check_a7be32fafc73_13 := ceilingMet 5
theorem rule_a7be32fafc73_13 (actual : Nat) : check_a7be32fafc73_13 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_a7be32fafc73_13 4, check_a7be32fafc73_13 5, check_a7be32fafc73_13 6) = (true, true, false) := by decide

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文
第三十三条　违反本条例第九条规定，提供虚假技术或者技术信息的，由市或者区科学技术部门或者市场监督管理部门没收违法所得，可以并处违法所得一倍以上五倍以下的罚款；给当事人造成损失的，依法承担民事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_c045ca4c6261_33 := scaledBand 1 5
theorem rule_c045ca4c6261_33 (base paid : Nat) :
    check_c045ca4c6261_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_c045ca4c6261_33 101 100, check_c045ca4c6261_33 101 101, check_c045ca4c6261_33 101 505, check_c045ca4c6261_33 101 506, check_c045ca4c6261_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文
第三十四条　违反本条例第十二条规定，技术交易会的举办者通过虚假宣传非法牟利的，由市科学技术部门没收违法所得，可以并处违法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_c045ca4c6261_34 := scaledBand 1 3
theorem rule_c045ca4c6261_34 (base paid : Nat) :
    check_c045ca4c6261_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c045ca4c6261_34 101 100, check_c045ca4c6261_34 101 101, check_c045ca4c6261_34 101 303, check_c045ca4c6261_34 101 304, check_c045ca4c6261_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文
第四十三条　政府投资新建、改建、扩建、运行维护的信息化项目，应当符合智慧城市发展规划，通过同级经济和信息化部门的技术评审，并实行项目规划、建设、验收、投入使用、运行维护、升级、绩效评价等流程管理。不符合流程管理要求的，不予立项或者安排资金，具体办法由市经济和信息化部门会同有关部门制定，报市人民政府批准后实施。
为公共机构提供信息化项目开发建设服务的单位，应当依法依约移交软件源代码、数据和相关控制措施，保证项目质量并履行不少于两年保修期义务，不得擅自留存、使用、泄露或者向他人提供公共数据。
数量下限 · 「不少于两年」
-/
def check_38d40b066a52_43 := floorMet 2
theorem rule_38d40b066a52_43 (actual : Nat) : check_38d40b066a52_43 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_38d40b066a52_43 1, check_38d40b066a52_43 2, check_38d40b066a52_43 3) = (false, true, true) := by decide

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文
第三十三条　鼓励景区实行门票、讲解员预约制度，为旅游者合理安排行程提供便利。
景区为了旅游安全的需要，可以在节假日期间或者在部分游览区域实行分时段预约参观制度。景区实行分时段预约参观的，应当提前30日向社会公布。
景区对未在旅游公共信息和咨询平台进行备案的团队旅游，不得给予门票折扣，并记录旅行社、导游相关信息，向旅游行政部门报告。
提前量 · 「提前30日」
-/
def check_4c578a87a59e_33 := leadDifference 30
theorem rule_4c578a87a59e_33 (actual : Nat) : check_4c578a87a59e_33 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_4c578a87a59e_33 29, check_4c578a87a59e_33 30, check_4c578a87a59e_33 31) = (-1, 0, 1) := by decide

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文
第三十八条　违反本条例第十五条规定，管理责任人未在限定的时间内完成整改的，由街道办事处、乡镇人民政府或者相关部门依据职权责令限期改正；逾期不改正的，处应当建设或者改造的无障碍设施工程造价一倍以上二倍以下罚款。
倍数罚款 · 「一倍以上二倍以下罚款」
-/
def check_79c697495497_38 := scaledBand 1 2
theorem rule_79c697495497_38 (base paid : Nat) :
    check_79c697495497_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_79c697495497_38 101 100, check_79c697495497_38 101 101, check_79c697495497_38 101 202, check_79c697495497_38 101 203, check_79c697495497_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文
第三十二条　任何组织或者个人不得招用未满十六周岁未成年人，国家另有规定的除外。
营业性娱乐场所、酒吧、互联网上网服务营业场所等不适宜未成年人活动的场所，不得招用已满十六周岁的未成年人。
招用已满十六周岁未成年人的单位和个人应当执行国家在工种、劳动时间、劳动强度和保护措施等方面的规定，不得安排其从事过重、有毒、有害等危害未成年人身心健康的劳动或者危险作业。
未满周岁 · 「未满十六周岁」
-/
def check_1885527c062b_32 := younger 16
theorem rule_1885527c062b_32 (actual : Nat) : check_1885527c062b_32 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_1885527c062b_32 15, check_1885527c062b_32 16, check_1885527c062b_32 17) = (true, false, false) := by decide

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文
第三十七条　网络游戏、网络直播、网络音视频、网络社交等网络服务提供者应当完善网络社区规则和用户公约，引导规范未成年人的网络行为；不得违反规定向未成年人提供现金充值、在线支付等打赏服务，以及其他不适宜未成年人的服务。
网络游戏服务提供者应当对游戏产品进行分类，作出适龄提示，并采取技术措施，防止未成年人接触不适宜的游戏；要求未成年人以真实身份信息注册并登录网络游戏，并不得在每日二十二时至次日八时向未成年人提供网络游戏服务。
任何组织或者个人不得向未成年人提供网络游戏账号租售交易服务。以租售账号等方式规避未成年人网络游戏管理规定的，网络游戏服务提供者应当采取限制使用、终止服务或者封闭账号等措施予以处理。
网络直播服务提供者不得为未满十六周岁的未成年人提供网络直播发布者账号注册服务；为年满十六周岁的未成年人提供网络直播发布者账号注册服务时，应当对其身份信息进行认证，并征得其父母或者其他监护人同意。
未满周岁 · 「未满十六周岁」
-/
def check_1885527c062b_37 := younger 16
theorem rule_1885527c062b_37 (actual : Nat) : check_1885527c062b_37 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_1885527c062b_37 15, check_1885527c062b_37 16, check_1885527c062b_37 17) = (true, false, false) := by decide

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文
第五十九条　人民法院发挥审判职能，依法保障未成年人人身权、财产权等合法权益。
人民法院审理继承案件，应当依法保护未成年人的继承权和受遗赠权；审理离婚案件，涉及未成年子女抚养问题的，应当尊重已满八周岁未成年子女的真实意愿，根据双方具体情况，按照最有利于未成年子女的原则依法处理。
人民法院开庭审理涉及未成年人案件，未成年被害人、证人一般不出庭作证；必须出庭的，应当采取保护其隐私的技术手段和心理干预等保护措施。
年满周岁 · 「已满八周岁」
-/
def check_1885527c062b_59 := floorMet 8
theorem rule_1885527c062b_59 (actual : Nat) : check_1885527c062b_59 actual = true ↔ 8 - actual = 0 :=
  floor_gap 8 actual
example : (check_1885527c062b_59 7, check_1885527c062b_59 8, check_1885527c062b_59 9) = (false, true, true) := by decide

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文
第六十四条　违反本条例第二十九条第四款规定的，由卫生健康、教育、市场监督管理等部门按照职责分工责令改正，给予警告，可以并处五百元以下罚款；场所管理者未及时制止的，由卫生健康、教育、市场监督管理等部门按照职责分工给予警告，并处一万元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_1885527c062b_64 := ceilingMet 50000
theorem rule_1885527c062b_64 (actual : Nat) : check_1885527c062b_64 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_1885527c062b_64 49999, check_1885527c062b_64 50000, check_1885527c062b_64 50001) = (true, true, false) := by decide

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文
第三十四条　违反本条例第十条第一款规定，在本市销售的机动车和非道路移动机械的发动机、污染控制装置、车载排放诊断系统、远程排放管理车载终端等设备和装置不符合相关环保标准的，由市生态环境部门责令生产企业改正，没收违法所得，并处机动车和非道路移动机械货值金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_bb673a918136_34 := scaledBand 1 3
theorem rule_bb673a918136_34 (base paid : Nat) :
    check_bb673a918136_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_bb673a918136_34 101 100, check_bb673a918136_34 101 101, check_bb673a918136_34 101 303, check_bb673a918136_34 101 304, check_bb673a918136_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文
第三十七条　违反本条例第十四条第一款规定，运输企业和非道路移动机械使用单位使用不符合标准的燃料的，由市场监督管理部门责令改正，没收不符合标准的燃料，并处燃料货值金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_bb673a918136_37 := scaledBand 1 3
theorem rule_bb673a918136_37 (base paid : Nat) :
    check_bb673a918136_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_bb673a918136_37 101 100, check_bb673a918136_37 101 101, check_bb673a918136_37 101 303, check_bb673a918136_37 101 304, check_bb673a918136_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文
第四十三条　违反本条例第二十二条第三款规定，机动车排放检验设备供应厂商提供的检验设备及其配套程序不符合标准的，由市场监督管理部门责令改正，暂停该设备所在检测线的运行，停止该设备在本市的销售，处货值金额一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_bb673a918136_43 := scaledBand 1 3
theorem rule_bb673a918136_43 (base paid : Nat) :
    check_bb673a918136_43 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_bb673a918136_43 101 100, check_bb673a918136_43 101 101, check_bb673a918136_43 101 303, check_bb673a918136_43 101 304, check_bb673a918136_43 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文
第二十五条　违反本条例第六条、第十八条的规定，擅自兴建殡仪馆、火葬场、骨灰堂、殡仪服务站和公墓的，由民政部门会同规划国土部门予以取缔，责令恢复原状，没收违法所得，可以并处违法所得1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_fcc798a40ffb_25 := scaledBand 1 3
theorem rule_fcc798a40ffb_25 (base paid : Nat) :
    check_fcc798a40ffb_25 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_fcc798a40ffb_25 101 100, check_fcc798a40ffb_25 101 101, check_fcc798a40ffb_25 101 303, check_fcc798a40ffb_25 101 304, check_fcc798a40ffb_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文
第三十一条　违反本条例第二十条第一款的规定，墓穴占地面积超过规定标准的，由民政部门责令限期改正，没收违法所得，可以并处违法所得1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_fcc798a40ffb_31 := scaledBand 1 3
theorem rule_fcc798a40ffb_31 (base paid : Nat) :
    check_fcc798a40ffb_31 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_fcc798a40ffb_31 101 100, check_fcc798a40ffb_31 101 101, check_fcc798a40ffb_31 101 303, check_fcc798a40ffb_31 101 304, check_fcc798a40ffb_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文
第三十三条　违反本条例第二十二条的规定，出租寿穴或者炒买炒卖墓穴和骨灰格位的，由民政部门会同工商行政管理部门责令停止违法活动，限期改正；逾期拒不改正的，由工商行政管理部门没收违法所得，可以并处违法所得1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_fcc798a40ffb_33 := scaledBand 1 3
theorem rule_fcc798a40ffb_33 (base paid : Nat) :
    check_fcc798a40ffb_33 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_fcc798a40ffb_33 101 100, check_fcc798a40ffb_33 101 101, check_fcc798a40ffb_33 101 303, check_fcc798a40ffb_33 101 304, check_fcc798a40ffb_33 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d
原文
第三十四条　违反本条例第二十三条第一款的规定，制造、销售封建迷信殡葬用品的，由民政部门会同工商行政管理部门予以没收，可以并处制造、销售金额1倍以上3倍以下的罚款。
倍数罚款 · 「1倍以上3倍以下的罚款」
-/
def check_fcc798a40ffb_34 := scaledBand 1 3
theorem rule_fcc798a40ffb_34 (base paid : Nat) :
    check_fcc798a40ffb_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_fcc798a40ffb_34 101 100, check_fcc798a40ffb_34 101 101, check_fcc798a40ffb_34 101 303, check_fcc798a40ffb_34 101 304, check_fcc798a40ffb_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文
第四十七条　违反本条例第二十六条第二款规定，单位或者个人违反规定向社会发布气象灾害预警信息的，由气象主管机构责令改正，给予警告，可以并处5万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚。
罚款上限 · 「5万元以下罚款」
-/
def check_3672cad15814_47 := ceilingMet 5000000
theorem rule_3672cad15814_47 (actual : Nat) : check_3672cad15814_47 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_3672cad15814_47 4999999, check_3672cad15814_47 5000000, check_3672cad15814_47 5000001) = (true, true, false) := by decide

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文
第三十七条　律师、基层法律服务工作者违反本条例第三十一条规定，由司法行政部门给予警告、责令改正；情节严重的，给予1个月以上3个月以下停止执业处罚。
有第三十一条第二项违法行为的，由司法行政部门责令退还违法所得的财物，并可处所收财物价值1倍以上3倍以下罚款。
倍数罚款 · 「1倍以上3倍以下罚款」
-/
def check_6e07009da71d_37 := scaledBand 1 3
theorem rule_6e07009da71d_37 (base paid : Nat) :
    check_6e07009da71d_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_6e07009da71d_37 101 100, check_6e07009da71d_37 101 101, check_6e07009da71d_37 101 303, check_6e07009da71d_37 101 304, check_6e07009da71d_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文
第四十七条　违反本条例规定，有下列行为之一的，给予警告，责令改正，可以并处10万元以下的罚款；对负有直接责任的主管人员和其他直接责任人员，依法给予行政处分：
（一）违反第八条规定，未经批准，擅自建立相对独立的平面坐标系统的；
（二）违反第十条规定，建立地理信息系统，不采用国家和本市标准的基础地理信息数据的。
罚款上限 · 「10万元以下的罚款」
-/
def check_c48ba73bd3a9_47 := ceilingMet 10000000
theorem rule_c48ba73bd3a9_47 (actual : Nat) : check_c48ba73bd3a9_47 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_c48ba73bd3a9_47 9999999, check_c48ba73bd3a9_47 10000000, check_c48ba73bd3a9_47 10000001) = (true, true, false) := by decide

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文
第四十九条　有本条例第三十五条禁止的行为之一的，给予警告，责令改正，可以并处5万元以下的罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。
罚款上限 · 「5万元以下的罚款」
-/
def check_c48ba73bd3a9_49 := ceilingMet 5000000
theorem rule_c48ba73bd3a9_49 (actual : Nat) : check_c48ba73bd3a9_49 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_c48ba73bd3a9_49 4999999, check_c48ba73bd3a9_49 5000000, check_c48ba73bd3a9_49 5000001) = (true, true, false) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文
第十六条　单位应当履行下列消防安全职责：
（一）建立健全全员消防安全责任制，制定本单位的消防安全制度、消防安全操作规程，制定灭火和应急疏散预案并组织演练；
（二）按照国家标准、行业标准配置消防设施、器材，设置消防安全标志，并定期组织检验、维修，确保完好有效；
（三）按照检测规范对建筑消防设施每年至少进行一次全面检测，确保完好有效，不具备检测条件的应当委托符合从业条件的检测机构进行检测，检测记录应当完整准确，存档备查；
（四）保障疏散通道、安全出口、消防车通道畅通，保证防火防烟分区、防火间距符合消防技术标准；
（五）组织防火检查，对发现的火灾隐患采取消防安全防范措施，及时消除火灾隐患；
（六）组织进行有针对性的消防演练，对消防设备操作控制人员、专职和兼职防火人员等重点岗位的人员进行专项培训；
（七）按照消防技术标准和管理规定，对电器设备、燃气用具及其线路、管路进行检测、维护和管理；
（八）按照国家标准设置消防控制室，执行二十四小时值班制度，每班值班人员不得少于二人，值班人员应当遵守操作规程，不得擅离职守。按照国家标准实现远程操作控制的，可以单人值班；
（九）其他依法应当履行的消防安全职责。
单位的主要负责人是本单位消防安全第一责任人，对本单位消防安全工作全面负责；其他分管负责人对职责范围内的消防安全工作负责。
数量下限 · 「不得少于二人」
-/
def check_e9ae54ac125c_16 := floorMet 2
theorem rule_e9ae54ac125c_16 (actual : Nat) : check_e9ae54ac125c_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e9ae54ac125c_16 1, check_e9ae54ac125c_16 2, check_e9ae54ac125c_16 3) = (false, true, true) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文
第二十八条　高层建筑的管理使用人应当遵守下列消防安全规定：
（一）成立消防安全组织统一管理消防工作，或者配备防火负责人和从事消防设施管理、维护的专职技术人员；
（二）按照国家和本市的消防技术标准和管理规定，整改、消除火灾隐患；
（三）清除高层建筑周边、消防扑救场地上空妨碍登高消防车作业的建筑、设施、设备；
（四）在出入口、电梯口、防火门等醒目位置设置提示火灾危险性、安全逃生路线、安全出口、消防设施器材使用方法的明显标志和警示标语；
（五）设置安全疏散路线指导图；
（六）不得生产、经营、储存易燃易爆危险品；
（七）加强消防水泵、消火栓、喷淋灭火系统的日常管理，每季度至少进行一次带水运行测试；
（八）按照标准配备自救呼吸器、逃生缓降器、逃生绳等逃生疏散设施器材；
（九）需要暂时停用消防设施、器材的，采取有效替代措施；停用消防设施、器材超过二十四小时的，报告所在地消防监管部门。
建筑高度超过一百米的高层公共建筑的管理使用人，应当确定专职消防安全管理人员，且至少一名消防安全管理人员应当具有注册消防工程师资格。
本市倡导高层建筑的管理使用人配备救援哨、疏散用手电筒、软梯、救生袋等自救工具。
数量下限 · 「至少一名」
-/
def check_e9ae54ac125c_28 := floorMet 1
theorem rule_e9ae54ac125c_28 (actual : Nat) : check_e9ae54ac125c_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e9ae54ac125c_28 0, check_e9ae54ac125c_28 1, check_e9ae54ac125c_28 2) = (false, true, true) := by decide

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文
第八十八条　消防监管部门实施消防监督检查时，检查人员不得少于两人，并应当出示执法证件。
消防监督检查人员应当填写检查记录，如实记录检查情况。
数量下限 · 「不得少于两人」
-/
def check_e9ae54ac125c_88 := floorMet 2
theorem rule_e9ae54ac125c_88 (actual : Nat) : check_e9ae54ac125c_88 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e9ae54ac125c_88 1, check_e9ae54ac125c_88 2, check_e9ae54ac125c_88 3) = (false, true, true) := by decide

/- 《北京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4
原文
第二十二条　燃气供应企业应当建立和完善各项安全保障制度，并遵守下列规定：
（一）执行国家和本市对燃气设施运行、维护和抢修的有关规定；
（二）与气源供应企业签订长期和年度供应合同，明确供气保障方案；
（三）对承担管理责任的燃气设施进行维护、检修和检验，并根据生产运行状况，对燃气设施进行安全评估；
（四）具备维持正常运营和保障安全生产条件所需的资金投入；
（五）建立员工岗位培训制度；
（六）因例行检修、更换设施等情况，需要临时调整供气量或者暂停供气时，应当提前四十八小时将作业时间和影响区域予以公告；
（七）按照国家和本市的有关规定向城市管理部门报告生产运营、安全生产和用户服务等情况；
（八）因突发事件影响供气，应当按照燃气应急预案采取紧急措施并及时通知用户。
提前量 · 「提前四十八小时」
-/
def check_5f15951357a5_22 := leadDifference 48
theorem rule_5f15951357a5_22 (actual : Nat) : check_5f15951357a5_22 actual = 0 ↔ actual = 48 :=
  lead_exact 48 actual
example : (check_5f15951357a5_22 47, check_5f15951357a5_22 48, check_5f15951357a5_22 49) = (-1, 0, 1) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第十九条　建设单位承担前期物业服务责任。建设单位销售房屋前，应当选聘前期物业服务人，签订前期物业服务合同。
前期物业服务合同应当就前期物业服务是否收费、服务内容以及收费标准进行约定，约定的内容作为房屋买卖合同的附件或者直接纳入房屋买卖合同。
前期物业服务合同期限最长不超过二年，具体期限在前期物业服务合同中约定。期限届满前三个月，由业主共同决定是否继续使用前期物业服务人。期限届满，业主与新物业服务人签订的物业服务合同生效之前，前期物业服务人继续提供服务；期限未满或者未约定前期物业服务期限，业主与新物业服务人签订的物业服务合同生效的，前期物业服务合同终止。
数量上限 · 「不超过二年」
-/
def check_f6387d871123_19 := ceilingMet 2
theorem rule_f6387d871123_19 (actual : Nat) : check_f6387d871123_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f6387d871123_19 1, check_f6387d871123_19 2, check_f6387d871123_19 3) = (true, true, false) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第四十一条　业主委员会委员实行任期制，每届任期不超过五年，可以连选连任。
业主委员会委员具有同等表决权。
任期内业主委员会委员出现空缺的，由候补委员递补剩余任期。具体递补办法由业主大会议事规则约定。
数量上限 · 「不超过五年」
-/
def check_f6387d871123_41 := ceilingMet 5
theorem rule_f6387d871123_41 (actual : Nat) : check_f6387d871123_41 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_f6387d871123_41 4, check_f6387d871123_41 5, check_f6387d871123_41 6) = (true, true, false) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第五十八条　物业管理委员会的任期一般不超过三年。期满仍未推动成立业主大会、选举产生业主委员会的，由街道办事处、乡镇人民政府重新组建物业管理委员会。
数量上限 · 「不超过三年」
-/
def check_f6387d871123_58 := ceilingMet 3
theorem rule_f6387d871123_58 (actual : Nat) : check_f6387d871123_58 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_f6387d871123_58 2, check_f6387d871123_58 3, check_f6387d871123_58 4) = (true, true, false) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第七十五条　物业服务合同期限届满前六个月，业主委员会或者物业管理委员会应当组织业主共同决定续聘或者另聘物业服务人，并将决定书面告知原物业服务人。原物业服务人接受续聘的，双方应当在物业服务合同届满前重新签订物业服务合同。物业服务人不接受续聘的，应当提前九十日书面告知业主委员会或者物业管理委员会。
物业服务合同期限届满、业主没有共同作出续聘或者另聘物业服务人决定，物业服务人按照原合同继续提供服务的，原合同权利义务延续。在合同权利义务延续期间，任何一方提出终止合同的，应当提前六十日书面告知对方。
提前量 · 「提前九十日」
-/
def check_f6387d871123_75 := leadDifference 90
theorem rule_f6387d871123_75 (actual : Nat) : check_f6387d871123_75 actual = 0 ↔ actual = 90 :=
  lead_exact 90 actual
example : (check_f6387d871123_75 89, check_f6387d871123_75 90, check_f6387d871123_75 91) = (-1, 0, 1) := by decide

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文
第七十七条　本市建立应急物业服务机制。物业管理区域突发失管状态时，街道办事处、乡镇人民政府应当组织有关单位确定应急物业服务人，提供供水、垃圾清运、电梯运行等维持业主基本生活服务事项的应急服务。
提供应急物业服务的，街道办事处、乡镇人民政府应当将服务内容、服务期限、服务费用等相关内容在物业管理区域内显著位置公示。应急物业服务期限不超过六个月，费用由全体业主承担。
应急物业服务期间，街道办事处、乡镇人民政府应当组织业主共同决定选聘新物业服务人，协调新物业服务人和应急物业服务人做好交接。
数量上限 · 「不超过六个月」
-/
def check_f6387d871123_77 := ceilingMet 6
theorem rule_f6387d871123_77 (actual : Nat) : check_f6387d871123_77 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_f6387d871123_77 5, check_f6387d871123_77 6, check_f6387d871123_77 7) = (true, true, false) := by decide

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文
第四十七条　有下列行为之一的，由市、区卫生健康部门予以取缔，没收违法所得，可以并处十万元以下的罚款；构成犯罪的，依法追究刑事责任：
（一）非法采集血液的；
（二）血站、医疗机构出售无偿献血的血液的；
（三）非法组织他人出卖血液的。
罚款上限 · 「十万元以下的罚款」
-/
def check_04091771d681_47 := ceilingMet 10000000
theorem rule_04091771d681_47 (actual : Nat) : check_04091771d681_47 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_04091771d681_47 9999999, check_04091771d681_47 10000000, check_04091771d681_47 10000001) = (true, true, false) := by decide

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文
第十四条　编制涉及生活垃圾处理设施建设的城乡规划，组织编制机关应当依法征求专家和公众的意见。规划草案报送审批前，应当依法予以公告，公告的时间不得少于三十日；报送审批的材料应当附意见采纳情况及理由。
数量下限 · 「不得少于三十日」
-/
def check_1cbc7a1b3f49_14 := floorMet 30
theorem rule_1cbc7a1b3f49_14 (actual : Nat) : check_1cbc7a1b3f49_14 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1cbc7a1b3f49_14 29, check_1cbc7a1b3f49_14 30, check_1cbc7a1b3f49_14 31) = (false, true, true) := by decide

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文
第十二条　机关、团体、企业事业单位主管负责人违反本条例第七条规定，发现本单位的赌博活动不制止、不报告的，视情节轻重可以由所在单位或者上级主管部门给予行政处分，也可以由区级以上公安机关给予警告并可以处200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_2b21dabd7d8d_12 := ceilingMet 20000
theorem rule_2b21dabd7d8d_12 (actual : Nat) : check_2b21dabd7d8d_12 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_2b21dabd7d8d_12 19999, check_2b21dabd7d8d_12 20000, check_2b21dabd7d8d_12 20001) = (true, true, false) := by decide

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文
第十三条　经营旅馆业、客运交通业、公共文化娱乐场所的单位和个人，违反本条例第八条规定的，由区级以上公安机关责令改正；情节严重的责令停业整顿，可以对主管负责人和直接责任人给予警告并可以处200元以下罚款。
罚款上限 · 「200元以下罚款」
-/
def check_2b21dabd7d8d_13 := ceilingMet 20000
theorem rule_2b21dabd7d8d_13 (actual : Nat) : check_2b21dabd7d8d_13 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_2b21dabd7d8d_13 19999, check_2b21dabd7d8d_13 20000, check_2b21dabd7d8d_13 20001) = (true, true, false) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文
第十九条　国家机关、企业事业单位和其他组织以及个体工商户等统计调查对象应当建立健全原始记录和统计台账，原始记录和统计台账的保存期限不少于2年。
统计台账的要素、内容和形式，按照统计调查制度的规定执行。
数量下限 · 「不少于2年」
-/
def check_a87a2afb3323_19 := floorMet 2
theorem rule_a87a2afb3323_19 (actual : Nat) : check_a87a2afb3323_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_a87a2afb3323_19 1, check_a87a2afb3323_19 2, check_a87a2afb3323_19 3) = (false, true, true) := by decide

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文
第三十三条　违反本条例第二十二条规定，未注明统计资料来源或者未如实使用的，由市或者区、县人民政府统计机构责令改正；逾期未改正或者造成严重后果的，可以处5万元以下罚款。
罚款上限 · 「5万元以下罚款」
-/
def check_a87a2afb3323_33 := ceilingMet 5000000
theorem rule_a87a2afb3323_33 (actual : Nat) : check_a87a2afb3323_33 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a87a2afb3323_33 4999999, check_a87a2afb3323_33 5000000, check_a87a2afb3323_33 5000001) = (true, true, false) := by decide

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文
第六十条　未经批准不得临时占用绿地。因特殊情况确需临时占用绿地的，应当经园林绿化部门批准。其中临时占用中心城公共绿地的，由市园林绿化部门批准；临时占用其他绿地的，由区园林绿化部门批准。临时占用期限最长不得超过2年。临时占用绿地期满后，占用人应当按照规定恢复原状。
数量上限 · 「最长不得超过2年」
-/
def check_0073d439641f_60 := ceilingMet 2
theorem rule_0073d439641f_60 (actual : Nat) : check_0073d439641f_60 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_0073d439641f_60 1, check_0073d439641f_60 2, check_0073d439641f_60 3) = (true, true, false) := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文
第六十条　违反本条例第二十八条第二款规定，居民生活用水变更为非居民用水未及时向供水单位报告的，由水务部门责令限期改正，按照相应的水价限期补缴水费；逾期不改正的，处应补缴水费一倍以上三倍以下罚款。
违反本条例第二十八条第三款规定，农村生活用水免费供水或者实行包费制的，由水务部门责令限期改正，给予警告；逾期不改正的，可以按照每户二百元以上五百元以下的标准处以罚款。农村生活用水未安装、使用水计量设施的，由乡镇人民政府责令限期改正。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_a06122e15e49_60 := scaledBand 1 3
theorem rule_a06122e15e49_60 (base paid : Nat) :
    check_a06122e15e49_60 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_a06122e15e49_60 101 100, check_a06122e15e49_60 101 101, check_a06122e15e49_60 101 303, check_a06122e15e49_60 101 304, check_a06122e15e49_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文
第六十二条　违反本条例第三十条第六项规定，非居民用水户未保障节水设施正常运行，造成浪费用水的，由水务部门责令限期改正；逾期不改正的，处五万元以下罚款。
罚款上限 · 「五万元以下罚款」
-/
def check_a06122e15e49_62 := ceilingMet 5000000
theorem rule_a06122e15e49_62 (actual : Nat) : check_a06122e15e49_62 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a06122e15e49_62 4999999, check_a06122e15e49_62 5000000, check_a06122e15e49_62 5000001) = (true, true, false) := by decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文
第十一条　新建轨道交通项目完工后，建设管理单位应当组织设备、设施调试和安全测试，达到试运行基本条件的，进行不载客试运行。试运行期不得少于3个月，其中按照本线运营初期发车间隔的运行时间不得少于30天。
建设管理单位应当在轨道交通项目完工后向轨道交通产权单位、运营单位提供完整的档案资料。
数量下限 · 「不得少于3个月」
-/
def check_74c873796ae2_11 := floorMet 3
theorem rule_74c873796ae2_11 (actual : Nat) : check_74c873796ae2_11 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_74c873796ae2_11 2, check_74c873796ae2_11 3, check_74c873796ae2_11 4) = (false, true, true) := by decide

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文
第十三条　轨道交通试运营期间，运营单位应当按照设计标准和技术规范，对设备设施运行情况和运营状况进行安全监控，按年度向市交通行政主管部门报送运行报告。
试运营期间，经市交通行政主管部门批准，运营单位可以在运营时间、运营间隔、运营设备设施启用等方面做出调整。
试运营的时间不得少于1年且不得超过3年。
数量下限 · 「不得少于1年」
-/
def check_74c873796ae2_13 := floorMet 1
theorem rule_74c873796ae2_13 (actual : Nat) : check_74c873796ae2_13 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_74c873796ae2_13 0, check_74c873796ae2_13 1, check_74c873796ae2_13 2) = (false, true, true) := by decide

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文
第十九条　班线客运经营者取得经营许可证后，应当向公众连续提供运输服务，并不得少于九十日。
班线客运经营者暂停或者终止班线经营的，应当经道路运输管理机构批准，并于暂停或者终止班线经营之日前七日在班线线路各站发布公告。
数量下限 · 「不得少于九十日」
-/
def check_80728dd05c7f_19 := floorMet 90
theorem rule_80728dd05c7f_19 (actual : Nat) : check_80728dd05c7f_19 actual = true ↔ 90 - actual = 0 :=
  floor_gap 90 actual
example : (check_80728dd05c7f_19 89, check_80728dd05c7f_19 90, check_80728dd05c7f_19 91) = (false, true, true) := by decide

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文
第三十八条　违反本条例第二十三条第二款、第三款规定，未取得人工繁育许可证或者未按照许可证载明的地点和物种从事人工繁育野生动物活动的，没收野生动物及其制品，并处野生动物及其制品价值一倍以上十倍以下罚款。
倍数罚款 · 「一倍以上十倍以下罚款」
-/
def check_57c160480a31_38 := scaledBand 1 10
theorem rule_57c160480a31_38 (base paid : Nat) :
    check_57c160480a31_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_57c160480a31_38 101 100, check_57c160480a31_38 101 101, check_57c160480a31_38 101 1010, check_57c160480a31_38 101 1011, check_57c160480a31_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文
第四十二条　违反本条例第二十九条规定，以非食用性目的运输、携带、寄递列入名录的野生动物及其制品，未持有、未附有合法来源证明的，没收野生动物及其制品、违法所得，并处罚款。属于国家重点野生动物的，责令关闭违法经营场所，并处野生动物及其制品价值二倍以上二十倍以下罚款，情节严重的，吊销人工繁育许可证、撤销批准文件、收回专用标识；属于其他重点保护野生动物的，并处野生动物及其制品价值一倍以上十倍以下罚款。
倍数罚款 · 「二倍以上二十倍以下罚款」
-/
def check_57c160480a31_42 := scaledBand 2 20
theorem rule_57c160480a31_42 (base paid : Nat) :
    check_57c160480a31_42 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 18 * base :=
  scaled_offset 2 20 base paid (by decide)
example : (check_57c160480a31_42 101 201, check_57c160480a31_42 101 202, check_57c160480a31_42 101 2020, check_57c160480a31_42 101 2021, check_57c160480a31_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文
第五十九条　院前医疗急救机构违反本条例第三十条，不按照规定配备急救人员的，由市或者区卫生健康部门责令改正，并可处五千元以下罚款；造成严重后果的，并对直接负责的主管人员和其他直接责任人员依法给予处分。
罚款上限 · 「五千元以下罚款」
-/
def check_07bdbb0617bb_59 := ceilingMet 500000
theorem rule_07bdbb0617bb_59 (actual : Nat) : check_07bdbb0617bb_59 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_07bdbb0617bb_59 499999, check_07bdbb0617bb_59 500000, check_07bdbb0617bb_59 500001) = (true, true, false) := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第八条　职工一方的协商代表由本单位工会征求职工意见后选派。未建立工会的，由本单位职工民主推荐，并经半数以上职工同意。
职工一方的首席代表由本单位工会主席担任或者由其书面委托的其他协商代表担任；工会主席空缺的，首席代表由工会主要负责人担任。未建立工会的，职工一方的首席代表由协商代表民主推举产生。
比例下限 · 「半数以上」
-/
def check_6c4a53bd9021_8 := fractionMin 1 2
theorem rule_6c4a53bd9021_8 (total part : Nat) :
    check_6c4a53bd9021_8 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_6c4a53bd9021_8 2 0, check_6c4a53bd9021_8 2 1, check_6c4a53bd9021_8 2 2, check_6c4a53bd9021_8 0 0, check_6c4a53bd9021_8 2 3) =
    (false, true, true, false, false) := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第三十七条　集体协商未达成一致意见或者出现事先未预料的情形时，可以中止协商，双方应当协商确定下次协商的时间、地点、内容。中止协商期限不得超过六十日。
数量上限 · 「不得超过六十日」
-/
def check_6c4a53bd9021_37 := ceilingMet 60
theorem rule_6c4a53bd9021_37 (actual : Nat) : check_6c4a53bd9021_37 actual = true ↔ actual - 60 = 0 :=
  ceiling_excess 60 actual
example : (check_6c4a53bd9021_37 59, check_6c4a53bd9021_37 60, check_6c4a53bd9021_37 61) = (true, true, false) := by decide

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文
第三十八条　经集体协商双方协商一致的，形成集体合同草案。集体合同草案应当提交职工代表大会、职工大会或者职工代表会议讨论。
职工代表大会、职工大会或者职工代表会议讨论集体合同草案，应当有三分之二以上职工代表或者职工出席，并经全体职工代表半数以上或者全体职工半数以上同意，集体合同草案方获通过。
比例下限 · 「三分之二以上」
-/
def check_6c4a53bd9021_38 := fractionMin 2 3
theorem rule_6c4a53bd9021_38 (total part : Nat) :
    check_6c4a53bd9021_38 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_6c4a53bd9021_38 3 1, check_6c4a53bd9021_38 3 2, check_6c4a53bd9021_38 3 3, check_6c4a53bd9021_38 0 0, check_6c4a53bd9021_38 3 4) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
