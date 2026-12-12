import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第十六条　参加工资集体协商的每方代表人数为三至九名,规模以上企业参加工资集体协商的每方代表人数不得少于五名，企业方的协商代表不得多于职工方的协商代表，并各自确定一名首席代表。
数量下限 · 「不得少于五名」
-/
def check_e54f0ca5cc62_16 := floorMet 5
theorem rule_e54f0ca5cc62_16 (actual : Nat) : check_e54f0ca5cc62_16 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e54f0ca5cc62_16 4, check_e54f0ca5cc62_16 5, check_e54f0ca5cc62_16 6) = (false, true, true) := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第二十七条　工资集体协商双方就协商事项达成一致意见的,应当由企业方制作工资专项集体合同草案。
未达成一致意见的,经职工方首席代表同意，可以中止协商,并商定中止期限以及下次协商的时间、地点、内容等事项。中止协商的期限累计不得超过三十日。
数量上限 · 「不得超过三十日」
-/
def check_e54f0ca5cc62_27 := ceilingMet 30
theorem rule_e54f0ca5cc62_27 (actual : Nat) : check_e54f0ca5cc62_27 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_e54f0ca5cc62_27 29, check_e54f0ca5cc62_27 30, check_e54f0ca5cc62_27 31) = (true, true, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第十二条　交通运输主管部门在组织编制公共汽车客运专项规划草案过程中，应当将草案向社会公示，并采取论证会、听证会或者其他方式征求社会各方面的意见。草案公示时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_817154cf3755_12 := floorMet 30
theorem rule_817154cf3755_12 (actual : Nat) : check_817154cf3755_12 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_817154cf3755_12 29, check_817154cf3755_12 30, check_817154cf3755_12 31) = (false, true, true) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第三十条　公共汽车客运线路站点应当根据场站规划、沿线单位和居住区分布情况，按照方便乘客、站距合理的原则设置。
常规公共汽车客运线路的站距一般为三百米至一千米；快速公共汽车客运线路的站距一般为八百米至一千五百米；城市郊区、镇村公共汽车站点间距根据当地情况设置。
同一站点的上、下行站点距离一般不得超过一百米，且站名应当相同。
公共汽车客运线路站点应当以传统地名或者所在道路、文物古迹、公共设施、标志性建（构）筑物的标准名称命名，方便公众识别。
数量上限 · 「不得超过一百米」
-/
def check_817154cf3755_30 := ceilingMet 100
theorem rule_817154cf3755_30 (actual : Nat) : check_817154cf3755_30 actual = true ↔ actual - 100 = 0 :=
  ceiling_excess 100 actual
example : (check_817154cf3755_30 99, check_817154cf3755_30 100, check_817154cf3755_30 101) = (true, true, false) := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第三十三条　公共汽车客运线路营运权期限为八年。营运期限届满前九个月，公共汽车客运经营者可以向道路运输管理机构申请延期。经对公共汽车客运经营者服务质量评价考核合格的，道路运输管理机构可以予以批准。延长期限不超过四年。
公共汽车客运线路营运权期限届满未延期的，由道路运输管理机构依法收回该线路营运权。
数量上限 · 「不超过四年」
-/
def check_817154cf3755_33 := ceilingMet 4
theorem rule_817154cf3755_33 (actual : Nat) : check_817154cf3755_33 actual = true ↔ actual - 4 = 0 :=
  ceiling_excess 4 actual
example : (check_817154cf3755_33 3, check_817154cf3755_33 4, check_817154cf3755_33 5) = (true, true, false) := by decide

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文
第十条　警务辅助人员应当具备下列条件：
（一）具有中华人民共和国国籍；
（二）拥护中华人民共和国宪法，拥护中国共产党领导，遵守法律、法规，具有良好的政治素质和道德品行；
（三）年满十八周岁；
（四）具有大学专科以上学历；
（五）具有履行职责所需要的身体条件、心理素质和工作能力;
（六）法律、法规规定的其他条件。
应聘警务辅助人员，除具备前款规定的条件外，还应当具备岗位所要求的年龄、专业资质、专门技能等条件。
具有岗位所需的特殊技能或者专业特长的人员以及退役军人、见义勇为先进分子应聘警务辅助人员的，可以适当放宽学历、年龄等条件，但是相关条件应当在招聘公告中予以明确。
年满周岁 · 「年满十八周岁」
-/
def check_b9024af08017_10 := floorMet 18
theorem rule_b9024af08017_10 (actual : Nat) : check_b9024af08017_10 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_b9024af08017_10 17, check_b9024af08017_10 18, check_b9024af08017_10 19) = (false, true, true) := by decide

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文
第八条　农村集体经济组织对外投资，应当符合农村集体经济组织发展规划，制定投资计划和方案，并进行风险评估和控制，必要时可以委托有资质的评估机构对投资风险进行全面评估。评估报告应当予以公示，公示时间不少于十五日。
农村集体经济组织对外投资或者进行集体资产转让、发包、租赁等，应当签订书面合同，合理确定合同期限、价格，明确双方的权利和义务。合同的签订和变更应当报乡镇人民政府、街道办事处备案。
对外投资或者集体资产转让、发包、租赁等合同示范文本由市农业农村主管部门制定。
数量下限 · 「不少于十五日」
-/
def check_e52333f8db5c_8 := floorMet 15
theorem rule_e52333f8db5c_8 (actual : Nat) : check_e52333f8db5c_8 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_e52333f8db5c_8 14, check_e52333f8db5c_8 15, check_e52333f8db5c_8 16) = (false, true, true) := by decide

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文
第十六条　区、县（市）农业农村主管部门和乡镇人民政府、街道办事处应当在每届农村集体经济组织成员大会的执行机构任期内组织不少于二次的财务审计，有条件的可以每年审计一次。
农村集体经济组织主要负责人任期届满或者任期内离任时，应当进行审计。审计时应当将农村集体经济组织独资、控股的企业或者其他经济组织纳入审计范围，并且可以就审计事项的有关问题依法向农村集体经济组织参股的企业或者其他经济组织进行调查，取得有关证明材料。
前两款涉及的审计经费应当列入同级财政预算，不得向农村集体经济组织收取审计费用。
数量下限 · 「不少于二次」
-/
def check_e52333f8db5c_16 := floorMet 2
theorem rule_e52333f8db5c_16 (actual : Nat) : check_e52333f8db5c_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_e52333f8db5c_16 1, check_e52333f8db5c_16 2, check_e52333f8db5c_16 3) = (false, true, true) := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第二十条　市、县（市）规划和自然资源主管部门应当自历史风貌区保护名录公布之日起一年内，会同同级名城保护主管部门组织编制历史风貌区保护规划，报本级人民政府批准后公布。
历史风貌区保护规划报送批准前，组织编制机关应当依法公示草案，征求有关部门、专家和公众的意见，公示时间不少于三十日。
县（市）人民政府批准本行政区域内的历史风貌区保护规划前，应当征求市名城保护、规划和自然资源、建设等部门意见。
数量下限 · 「不少于三十日」
-/
def check_f480ea87c881_20 := floorMet 30
theorem rule_f480ea87c881_20 (actual : Nat) : check_f480ea87c881_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_f480ea87c881_20 29, check_f480ea87c881_20 30, check_f480ea87c881_20 31) = (false, true, true) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第十三条　房屋征收范围确定后，任何单位和个人不得在房屋征收范围内实施新建、扩建、改建房屋和改变房屋用途等不当增加补偿费用的行为；违反规定实施的，不予补偿。
房屋征收部门应当将前款所列事项书面通知有关部门暂停办理相关手续；暂停办理相关手续的书面通知应当载明暂停期限。暂停期限最长不得超过一年。
市和区、县（市）人民政府应当在暂停期限内作出房屋征收决定；暂停期限内未作出的，期限届满后暂停事项自动解除。
数量上限 · 「最长不得超过一年」
-/
def check_054605e2efb7_13 := ceilingMet 1
theorem rule_054605e2efb7_13 (actual : Nat) : check_054605e2efb7_13 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_054605e2efb7_13 0, check_054605e2efb7_13 1, check_054605e2efb7_13 2) = (true, true, false) := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第十八条　市和区、县（市）人民政府收到房屋征收部门提交的征收补偿方案后，应当组织有关部门和被征收房屋所在地的街道办事处、乡镇人民政府，对房屋征收补偿方案进行论证。
市和区、县（市）人民政府应当将经论证的征收补偿方案公布并征求公众意见。征求意见期限不少于三十日。
被征收人认为征收补偿方案不符合法律、行政法规、省的地方性法规和本条例规定的，应当在征求意见期限内提交书面意见，并附本人身份证明和房屋权属证明等文件；委托他人办理的，还应当提供委托代理证明。
市和区、县（市）人民政府应当将征收补偿方案的征求意见情况和根据被征收人、公众意见修改的情况及时予以公布。
数量下限 · 「不少于三十日」
-/
def check_054605e2efb7_18 := floorMet 30
theorem rule_054605e2efb7_18 (actual : Nat) : check_054605e2efb7_18 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_054605e2efb7_18 29, check_054605e2efb7_18 30, check_054605e2efb7_18 31) = (false, true, true) := by decide

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文
第四十一条　破坏耕地种植条件，逾期不恢复、不开垦或者开垦耕地不足或不合格的，由土地行政主管部门处以所需开垦耕地的开垦费一倍以上二倍以下的罚款。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_05bb26118c4f_41 := scaledBand 1 2
theorem rule_05bb26118c4f_41 (base paid : Nat) :
    check_05bb26118c4f_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_05bb26118c4f_41 101 100, check_05bb26118c4f_41 101 101, check_05bb26118c4f_41 101 202, check_05bb26118c4f_41 101 203, check_05bb26118c4f_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第四十条　土地使用权人在城市、镇规划区内进行临时建设的，应当取得市、县（市）人民政府城乡规划主管部门核发的临时建设工程规划许可证，但建设项目用地范围内因施工需要进行的临时建设和按照《浙江省城乡规划条例》已取得临时建设用地规划许可证的临时建设除外。临时建设影响近期建设规划或者控制性详细规划实施以及交通、市容、安全等的，不得批准。
临时建筑不得超过两层，因项目特殊需要的除外。
临时建设工程规划许可证的有效期不得超过两年。有效期满确需延期的，可以在有效期届满前三十日内申请办理延期手续，每次延续期限不得超过一年。临时建筑应当在临时建设工程规划许可证的有效期届满前自行拆除。
临时建筑不得改变临时建设工程规划许可证确定的用途，不得转让。
数量上限 · 「不得超过两年」
-/
def check_6e1d1f706004_40 := ceilingMet 2
theorem rule_6e1d1f706004_40 (actual : Nat) : check_6e1d1f706004_40 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6e1d1f706004_40 1, check_6e1d1f706004_40 2, check_6e1d1f706004_40 3) = (true, true, false) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第四十一条　建设单位或者个人取得选址意见书后一年内未取得建设项目批准、核准文件，取得建设用地规划许可证后一年内未取得用地批准文件，取得建设工程规划许可证、乡村建设规划许可证后一年内未取得施工许可证的，可以在期限届满前三十日内向原核发机关申请办理延续手续；申请延续的次数不得超过两次，每次延续的期限不得超过一年；逾期未申请延续或者延续申请未获批准的，相应的选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证失效。
数量上限 · 「不得超过两次」
-/
def check_6e1d1f706004_41 := ceilingMet 2
theorem rule_6e1d1f706004_41 (actual : Nat) : check_6e1d1f706004_41 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_6e1d1f706004_41 1, check_6e1d1f706004_41 2, check_6e1d1f706004_41 3) = (true, true, false) := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第四十二条　房屋所有权人应当按照规划许可用途使用房屋。确需临时改变房屋用途的，应当在征求相关利害关系人的意见后，向市、县（市）人民政府城乡规划主管部门申请办理规划用途临时改变手续，并按照规定缴纳土地收益金。其中，将住宅改为经营性用房的，应当征得相关利害关系人同意。
临时改变房屋用途的期限不得超过五年。期限届满需延续的，可以申请延续，每次延续期限不得超过两年。
临时改变房屋用途不得作为改变房屋产权和土地使用权登记内容的依据。临时改变用途的房屋被拆迁的，其补偿标准应按照原房屋用途的补偿标准执行，但剩余年限内的土地收益金应当予以返还。
数量上限 · 「不得超过五年」
-/
def check_6e1d1f706004_42 := ceilingMet 5
theorem rule_6e1d1f706004_42 (actual : Nat) : check_6e1d1f706004_42 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_6e1d1f706004_42 4, check_6e1d1f706004_42 5, check_6e1d1f706004_42 6) = (true, true, false) := by decide

/- 《杭州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c43ff1b89
原文
第三十条　现有的仍在使用的储水池和屋顶水箱应由产权人或物业服务企业每半年进行不少于一次的清洗、消毒。每次清洗、消毒完毕后，清洗单位应通知卫生部门抽取水样，进行水质检验；检验不合格的，应重新清洗、消毒直至检验合格。
数量下限 · 「不少于一次」
-/
def check_0d59ff57251f_30 := floorMet 1
theorem rule_0d59ff57251f_30 (actual : Nat) : check_0d59ff57251f_30 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_0d59ff57251f_30 0, check_0d59ff57251f_30 1, check_0d59ff57251f_30 2) = (false, true, true) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第二十条　确因建设工程项目需要临时占用城市绿地的，建设单位应当事先取得市城市绿化行政主管部门的许可，并按规定缴纳城市绿化补偿费。
城市绿地的临时占用期限不得超过二年。临时占用单位应当在占用期满后规定期限内恢复原状，逾期未恢复原状的，按照擅自占用城市绿地处理。
数量上限 · 「不得超过二年」
-/
def check_1b4dd39acc1e_20 := ceilingMet 2
theorem rule_1b4dd39acc1e_20 (actual : Nat) : check_1b4dd39acc1e_20 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_1b4dd39acc1e_20 1, check_1b4dd39acc1e_20 2, check_1b4dd39acc1e_20 3) = (true, true, false) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第三十四条　单位或个人违反本条例第十九条第一款规定，擅自占用城市绿地的，责令限期改正，并处以所占绿地面积应缴城市绿化补偿费一倍以上三倍以下的罚款；造成损失的，应当依法负赔偿责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_1b4dd39acc1e_34 := scaledBand 1 3
theorem rule_1b4dd39acc1e_34 (base paid : Nat) :
    check_1b4dd39acc1e_34 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_1b4dd39acc1e_34 101 100, check_1b4dd39acc1e_34 101 101, check_1b4dd39acc1e_34 101 303, check_1b4dd39acc1e_34 101 304, check_1b4dd39acc1e_34 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第三十六条　单位或个人违反本条例第二十三条第二款规定，擅自修剪树木的，责令停止违法行为，并处以树木价值一倍以上五倍以下的罚款；造成损失的，应当依法负赔偿责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_1b4dd39acc1e_36 := scaledBand 1 5
theorem rule_1b4dd39acc1e_36 (base paid : Nat) :
    check_1b4dd39acc1e_36 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1b4dd39acc1e_36 101 100, check_1b4dd39acc1e_36 101 101, check_1b4dd39acc1e_36 101 505, check_1b4dd39acc1e_36 101 506, check_1b4dd39acc1e_36 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第三十七条　单位或个人违反本条例第二十四条第一款规定，擅自迁移树木的，责令停止违法行为，并处以树木价值一倍以上五倍以下的罚款。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_1b4dd39acc1e_37 := scaledBand 1 5
theorem rule_1b4dd39acc1e_37 (base paid : Nat) :
    check_1b4dd39acc1e_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1b4dd39acc1e_37 101 100, check_1b4dd39acc1e_37 101 101, check_1b4dd39acc1e_37 101 505, check_1b4dd39acc1e_37 101 506, check_1b4dd39acc1e_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第三十八条　单位或个人违反本条例第二十五条第一款规定，擅自砍伐树木的，责令停止违法行为，并处以树木价值一倍以上五倍以下的罚款；造成损失的，应当依法负赔偿责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_1b4dd39acc1e_38 := scaledBand 1 5
theorem rule_1b4dd39acc1e_38 (base paid : Nat) :
    check_1b4dd39acc1e_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1b4dd39acc1e_38 101 100, check_1b4dd39acc1e_38 101 101, check_1b4dd39acc1e_38 101 505, check_1b4dd39acc1e_38 101 506, check_1b4dd39acc1e_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853a36a1339
原文
第三十九条　单位或个人违反本条例第二十七条第一款规定，砍伐或者擅自修剪、迁移、以其他方式损害古树名木或致古树名木死亡的，责令停止违法行为，并处以树木价值一倍以上五倍以下的罚款；造成损失的，应当依法负赔偿责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_1b4dd39acc1e_39 := scaledBand 1 5
theorem rule_1b4dd39acc1e_39 (base paid : Nat) :
    check_1b4dd39acc1e_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_1b4dd39acc1e_39 101 100, check_1b4dd39acc1e_39 101 101, check_1b4dd39acc1e_39 101 505, check_1b4dd39acc1e_39 101 506, check_1b4dd39acc1e_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文
第十一条　居民委员会主任、副主任和委员，由本居住地区全体有选举权的居民或者由每户派代表选举产生。根据居民意见，也可以由每个居民小组选举代表二至三人选举产生。居民委员会每届任期三年，其成员可以连选连任。
年满十八周岁的本居住地区居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_ce621314ae84_11 := floorMet 18
theorem rule_ce621314ae84_11 (actual : Nat) : check_ce621314ae84_11 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_ce621314ae84_11 17, check_ce621314ae84_11 18, check_ce621314ae84_11 19) = (false, true, true) := by decide

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文
第十三条　居民委员会成员的候选人，由本居住地区有选举权的居民、户代表十人以上或者居民小组代表五人以上联合提名，也可以由当地人民政府的派出机关推荐。
居民委员会成员实行差额选举。
居民选举委员会应当将依法提出的全部候选人名单，交居民小组酝酿，根据多数居民小组的意见确定正式候选人，并在选举日前三天公布。
选举监票人、计票人由居民选举委员会确定，并由参加居民会议过半数的人通过才能有效。列入居民委员会成员正式候选人的，不得担任监票人和计票人。
过半数 · 「过半数」
-/
def check_ce621314ae84_13 := moreThanHalf
theorem rule_ce621314ae84_13 (total yes : Nat) :
    check_ce621314ae84_13 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ce621314ae84_13 6 3, check_ce621314ae84_13 6 4, check_ce621314ae84_13 5 3, check_ce621314ae84_13 5 6, check_ce621314ae84_13 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文
第二十二条　居民委员会决定问题时，采取少数服从多数的原则，由全体成员过半数通过方能有效。
居民委员会进行工作，应当坚持实事求是的原则，充分发扬民主，认真听取居民意见。
过半数 · 「过半数」
-/
def check_ce621314ae84_22 := moreThanHalf
theorem rule_ce621314ae84_22 (total yes : Nat) :
    check_ce621314ae84_22 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_ce621314ae84_22 6 3, check_ce621314ae84_22 6 4, check_ce621314ae84_22 5 3, check_ce621314ae84_22 5 6, check_ce621314ae84_22 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第二十三条　在经营期限内，经营者不得擅自暂停、终止经营；需要暂停或者终止经营的，应当提前三十日向道路运输管理机构报告。
提前量 · 「提前三十日」
-/
def check_4aceeae286f2_23 := leadDifference 30
theorem rule_4aceeae286f2_23 (actual : Nat) : check_4aceeae286f2_23 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_4aceeae286f2_23 29, check_4aceeae286f2_23 30, check_4aceeae286f2_23 31) = (-1, 0, 1) := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第三十六条　网约出租车经营者应当遵守下列规定：
（一）用于经营的车辆依法取得网约出租车运输证，并保持车况良好；
（二）从事服务的驾驶员依法取得客运出租汽车驾驶员从业资格证，并按照规定办理注册；
（三）实际提供服务的车辆、驾驶员与线上预约的车辆、驾驶员一致；
（四）提前十五日公布运价规则，并报告市价格主管部门和市交通运输主管部门；
（五）按照公布的运价规则结算运费，据实提供符合税务部门规定的发票；
（六）落实运营、网络等安全防范措施，加强数据安全保护和管理，支持配合有关部门开展相关工作；
（七）不得为排挤竞争对手或者独占市场，以低于成本的价格扰乱市场正常秩序。
提前量 · 「提前十五日」
-/
def check_4aceeae286f2_36 := leadDifference 15
theorem rule_4aceeae286f2_36 (actual : Nat) : check_4aceeae286f2_36 actual = 0 ↔ actual = 15 :=
  lead_exact 15 actual
example : (check_4aceeae286f2_36 14, check_4aceeae286f2_36 15, check_4aceeae286f2_36 16) = (-1, 0, 1) := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文
第十六条　具有本市户籍并居住在本市的居家老年人按照下列规定享受由政府提供的服务：
（一）八十至八十九周岁老年人享受每月不少于三小时的免费居家养老服务；九十周岁以上老年人享受每月不少于六小时的免费居家养老服务；
（二）计划生育特殊家庭、最低生活保障家庭、最低生活保障边缘家庭、支出型贫困基本生活救助家庭中的重度失能失智、中度失能失智的老年人享受一定时间的免费居家养老服务，其中重度失能失智老年人每月不少于五十二小时，中度失能失智老年人每月不少于三十八小时；
（三）八十周岁以上老年人享有高龄津贴；
（四）已参加基本医疗保险的老年人享有定期免费体检；
（五）最低生活保障家庭、最低生活保障边缘家庭中的老年人以及高龄、特殊困难老年人由政府购买意外伤害保险；
（六）依申请开展居家养老服务和护理需求评估；
（七）国家、省和市规定的其他服务。
前款规定的居家养老服务由政府通过购买服务等形式提供。符合条件的老年人，可以将政府提供的居家养老服务补贴抵缴入住养老机构费用。具体办法由市人民政府制定。
市和区、县（市）人民政府应当根据人口老龄化、经济社会发展水平和养老服务供给状况，逐步增加由政府提供的居家养老服务内容，扩大服务保障对象，加大对重度失能失智老年人的保障力度，提高服务标准。
数量下限 · 「不少于三小时」
-/
def check_c8036594617d_16 := floorMet 3
theorem rule_c8036594617d_16 (actual : Nat) : check_c8036594617d_16 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_c8036594617d_16 2, check_c8036594617d_16 3, check_c8036594617d_16 4) = (false, true, true) := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文
第十七条　特许经营期限根据项目的经营规模、经营方式、投资回报周期等因素确定，但最长不得超过三十年。
数量上限 · 「最长不得超过三十年」
-/
def check_e7856c8760e3_17 := ceilingMet 30
theorem rule_e7856c8760e3_17 (actual : Nat) : check_e7856c8760e3_17 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_e7856c8760e3_17 29, check_e7856c8760e3_17 30, check_e7856c8760e3_17 31) = (true, true, false) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第二十一条　经批准临时占用、挖掘城市道路的单位和个人，应当遵守下列规定：
（一）按照批准的时间、范围和要求占用、挖掘，不准擅自变更；
（二）在占用、挖掘现场醒目处悬挂许可证，设置交通安全护栏和标志；
（三）需要对部分车辆限制行驶或者临时交通管制的，应当事先报请公安机关交通管理部门批准，并提前五日向社会公告，除紧急情况外；
（四）挖掘道路时应当精心组织、文明施工，在主要道路上进行横穿道路施工的，应当在夜间进行，白天应当恢复交通；
（五）挖掘道路不得压占检查井、消防栓、雨水口和边沟，挖掘或者修复路面，应当按照规定的技术要求进行施工；
（六）挖掘道路遇到测量标志、地下管线、文物保护标志等设施时，应当立即采取保护措施，不得移位、损坏；
（七）挖掘道路有关工程完成后，应当及时按照有关技术要求回填夯实；
（八）占用、挖掘结束后应当及时清理占用现场，拆除临时设施，恢复道路原状并及时报告批准单位验收；
（九）因特殊情况需中止占用道路时，占用单位和个人应当予以配合；
（十）铺设地下管线应当优先采用非开挖施工等先进技术。
提前量 · 「提前五日」
-/
def check_8afb9d0ad596_21 := leadDifference 5
theorem rule_8afb9d0ad596_21 (actual : Nat) : check_8afb9d0ad596_21 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_8afb9d0ad596_21 4, check_8afb9d0ad596_21 5, check_8afb9d0ad596_21 6) = (-1, 0, 1) := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第四十六条　违反本条例规定，有下列行为之一的，由市政设施主管部门责令限期改正，可以处二万元以下罚款；造成损失的，应当依法承担赔偿责任：
（一）擅自占用、挖掘城市道路设施、桥涵设施、城市照明设施的；
（二）占用、挖掘城市道路设施、桥涵设施、城市照明设施不按照规定设置交通安全护栏和标志的；
（三）挖掘工程完成后不按照规定回填夯实，或者占用、挖掘结束后不及时清理现场、拆除临时设施的。
行为人擅自占用、挖掘城市道路设施的，应当按照规定补交城市道路占用费或者城市道路挖掘修复费。
罚款上限 · 「二万元以下罚款」
-/
def check_8afb9d0ad596_46 := ceilingMet 2000000
theorem rule_8afb9d0ad596_46 (actual : Nat) : check_8afb9d0ad596_46 actual = true ↔ actual - 2000000 = 0 :=
  ceiling_excess 2000000 actual
example : (check_8afb9d0ad596_46 1999999, check_8afb9d0ad596_46 2000000, check_8afb9d0ad596_46 2000001) = (true, true, false) := by decide

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文
第十三条　具有下列情形之一的消防设计文件，公安机关消防机构可以根据建设单位的申请组织召开专家咨询会：
（一）建设工程消防设计审核所依据的国家工程建设消防技术标准不明确的；
（二）历史文化街区改造工程、综合保护工程等建设工程难以达到国家工程建设消防技术标准的；
（三）其他需要进行专家咨询的。
参加咨询的专家应当具有相关专业高级技术职称，总数应当不少于七人。经三分之二以上专家同意的消防技术改进方案可以作为公安机关消防机构消防设计审核的参考依据。
公安机关消防机构根据专家消防技术改进方案提出的消防技术审核意见，建设单位应当在消防设计中予以吸收。
数量下限 · 「不少于七人」
-/
def check_6c3ca6275f7b_13 := floorMet 7
theorem rule_6c3ca6275f7b_13 (actual : Nat) : check_6c3ca6275f7b_13 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_6c3ca6275f7b_13 6, check_6c3ca6275f7b_13 7, check_6c3ca6275f7b_13 8) = (false, true, true) := by decide

/- 《杭州市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
原文
第七条　城乡规划主管部门核定用地范围后，市国土资源管理部门应当将征地范围公告并通知有关部门在征地范围内暂停办理下列事宜：
（一）通知公安部门暂停办理户口的迁入、分户；
（二）通知有关部门暂停办理房屋的买卖、交换、翻（扩）建、析产、赠与、分户、租赁、抵押等；
（三）通知工商行政管理部门暂停核发营业执照、临时营业执照。
暂停办理有关事宜的期限为三十个月。因特殊情况需要延长暂停办理有关事宜期限的，应当在期满前一个月报经市国土资源管理部门批准，可以适当延长，但延长时间最长不超过十二个月。
暂停期满或者实行暂停措施后一年内征地房屋补偿实施方案未获得批准的，市国土资源管理部门应当通知有关部门恢复办理第一款规定的事宜。
暂停期间内，因出生、婚嫁需迁入户口，或者复转退军人、离退休人员、大中专院校学生以及刑满释放人员回原籍确需办理户口迁入的，公安部门应当按照户籍管理规定办理户口迁入手续，并及时抄告市国土资源管理部门。
被补偿人在征地房屋补偿实施方案公告之日起至正式安置前出生的人口应当作为安置人口。
数量上限 · 「不超过十二个月」
-/
def check_ba0a3112b7a6_7 := ceilingMet 12
theorem rule_ba0a3112b7a6_7 (actual : Nat) : check_ba0a3112b7a6_7 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_ba0a3112b7a6_7 11, check_ba0a3112b7a6_7 12, check_ba0a3112b7a6_7 13) = (true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第十七条　大型户外广告设施（不包括电子显示屏）设置许可有效期最长不超过二年，电子显示屏设置许可有效期最长不超过六年。有效期届满需继续设置的，设置人应当于有效期届满三十日前向市容环卫主管部门提出申请，办理延续手续。
数量上限 · 「不超过二年」
-/
def check_614877fca674_17 := ceilingMet 2
theorem rule_614877fca674_17 (actual : Nat) : check_614877fca674_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_614877fca674_17 1, check_614877fca674_17 2, check_614877fca674_17 3) = (true, true, false) := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第二十七条　户外广告设施和招牌、指示牌设置人应当定期对户外广告设施和招牌、指示牌进行安全检测和检查。大型户外广告设施应当每年进行不少于一次安全检测，单体面积超过三十平方米的大型户外广告设施设置人应当在完成安全检测一周内向作出准予许可决定的市容环卫主管部门提交安全检测报告。其他户外广告设施和招牌、指示牌，由设置人自行进行安全检查，并对检查结果负责。
对安全检测不合格的户外广告设施和招牌、指示牌，设置人应当立即整修或者拆除，并将结果报告市容环卫主管部门。遇暴雨（雪）、台风、大风等灾害性天气，设置人应当采取可靠的安全防范措施；市容环卫主管部门应当及时督促设置人做好安全防范工作。
数量下限 · 「不少于一次」
-/
def check_614877fca674_27 := floorMet 1
theorem rule_614877fca674_27 (actual : Nat) : check_614877fca674_27 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_614877fca674_27 0, check_614877fca674_27 1, check_614877fca674_27 2) = (false, true, true) := by decide

/- 《杭州市文物保护管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbaec1bf5
原文
第二十六条　违反本规定第十八条、第十九条规定的，由文物行政管理部门责令停止违法行为，没收非法财物，并可处以二千元以下罚款；造成文物损坏的，责令其赔偿损失。
罚款上限 · 「二千元以下罚款」
-/
def check_a32a112b6f94_26 := ceilingMet 200000
theorem rule_a32a112b6f94_26 (actual : Nat) : check_a32a112b6f94_26 actual = true ↔ actual - 200000 = 0 :=
  ceiling_excess 200000 actual
example : (check_a32a112b6f94_26 199999, check_a32a112b6f94_26 200000, check_a32a112b6f94_26 200001) = (true, true, false) := by decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文
第四十三条　旅行社应当与旅游者订立书面旅游合同，明确旅游线路、游览景点、食宿标准、交通工具及标准、旅游价格、违约责任和免责事项等。
订立书面旅游合同，可以参照使用国家或者省、市推荐的旅游合同示范文本。旅游者要求采用示范文本的，旅行社应当采用。
旅行社应当妥善保存招徕、组织、接待旅游者的各类合同及相关文件、资料，保存期不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_03816d55ea45_43 := floorMet 3
theorem rule_03816d55ea45_43 (actual : Nat) : check_03816d55ea45_43 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_03816d55ea45_43 2, check_03816d55ea45_43 3, check_03816d55ea45_43 4) = (false, true, true) := by decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文
第六十二条　违反本条例第四十九条第二款规定，以纠缠、欺骗或者胁迫等方式，要求为旅游者提供向导、导购等服务的，由所在区、县（市）人民政府指定有关部门责令改正，可以处五千元以下的罚款。
违反第四十九条第二款规定的行为发生在西湖风景名胜区范围内的，由杭州西湖风景名胜区管理委员会按前款规定进行处罚。
罚款上限 · 「五千元以下的罚款」
-/
def check_03816d55ea45_62 := ceilingMet 500000
theorem rule_03816d55ea45_62 (actual : Nat) : check_03816d55ea45_62 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_03816d55ea45_62 499999, check_03816d55ea45_62 500000, check_03816d55ea45_62 500001) = (true, true, false) := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文
第十五条　智能网联汽车测试主体、应用主体取得安全性自我声明确认的，可以依法向市公安机关交通管理部门申领机动车临时行驶车号牌。智能网联汽车临时行驶车号牌的有效期最长不超过六个月且不超过安全性自我声明载明的道路测试时间或者创新应用时间。
数量上限 · 「不超过六个月」
-/
def check_c16ee67cd9bd_15 := ceilingMet 6
theorem rule_c16ee67cd9bd_15 (actual : Nat) : check_c16ee67cd9bd_15 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_c16ee67cd9bd_15 5, check_c16ee67cd9bd_15 6, check_c16ee67cd9bd_15 7) = (true, true, false) := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文
第二十一条　在道路测试过程中，除经专业培训的测试人员和用于模拟货物的配重外，智能网联车辆不得搭载其他与测试无关的人员或者货物。
在创新应用过程中，智能网联车辆可以按照规定搭载探索商业模式所需的人员或者货物，但是应用主体应当提前告知搭载人员及搭载货物的所有人、管理人相关风险，并采取必要的安全措施；向不特定对象收取费用的，应用主体应当提前七日向社会公布有关计费规则，并向市经济和信息化主管部门报告，由市经济和信息化主管部门通报有关部门。
智能网联车辆搭载的人员和货物不得超出车辆的额定乘员和核定载质量，不得装载危险货物。
提前量 · 「提前七日」
-/
def check_c16ee67cd9bd_21 := leadDifference 7
theorem rule_c16ee67cd9bd_21 (actual : Nat) : check_c16ee67cd9bd_21 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_c16ee67cd9bd_21 6, check_c16ee67cd9bd_21 7, check_c16ee67cd9bd_21 8) = (-1, 0, 1) := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文
第二十四条　道路测试、创新应用期间智能网联车辆发生交通事故的，测试主体、应用主体应当立即暂停车辆运行，开启危险警示装置，立即报警并进行现场处置。
智能网联车辆车载设备应当记录和存储事故或者故障前至少九十秒的车辆位置、运行状态、驾驶模式、车内外监控视频等数据，并保持数据的连续性和完整性。智能网联车辆测试主体、应用主体应当在事故发生二十四小时内将前述数据提供给公安机关交通管理部门，并保存数据不少于一年。
智能网联车辆测试主体、应用主体应当在事故发生地的区、县（市）公安机关交通管理部门指导下对事故过程进行技术分析，形成分析报告，并报送市经济和信息化主管部门和市公安机关交通管理部门。
数量下限 · 「不少于一年」
-/
def check_c16ee67cd9bd_24 := floorMet 1
theorem rule_c16ee67cd9bd_24 (actual : Nat) : check_c16ee67cd9bd_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_c16ee67cd9bd_24 0, check_c16ee67cd9bd_24 1, check_c16ee67cd9bd_24 2) = (false, true, true) := by decide

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文
第九条　机关办公用房可以通过调剂、置换、借用、租用和建设等方式进行配置，优先通过调剂方式解决。
无法调剂或者置换的，可以借用或者租用办公用房。借用办公用房的，由使用单位提出申请，报机关事务主管部门审批。借用期限最长不得超过两年，到期确需继续借用的，应当重新办理审批手续。租用办公用房的，由使用单位提出申请，经机关事务、发展和改革、财政等部门审核后报财政部门安排预算，或者由机关事务主管部门统筹需求，按照上述程序审核安排预算后统一租用并分配使用。任何机关不得以变相补偿方式租用、借用企业等单位提供的办公用房。
办公用房的新建、扩建、改建和购置等建设行为应当从严控制，严格履行审批手续。
数量上限 · 「最长不得超过两年」
-/
def check_12d462e179fe_9 := ceilingMet 2
theorem rule_12d462e179fe_9 (actual : Nat) : check_12d462e179fe_9 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_12d462e179fe_9 1, check_12d462e179fe_9 2, check_12d462e179fe_9 3) = (true, true, false) := by decide

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文
第三十条　计划实施的大幅度减流或者大流量泄水作业可能影响水上交通活动安全的，水工程管理单位应当根据放水预警方案，及时向社会公告，并提前二十四小时通知市交通运输主管部门、水上活动管理部门（机构）和国家直属海事管理机构；因应急调度实施大幅度减流或者大流量泄水作业的，水工程管理单位应当提前通知有关部门、机构。
水工程管理单位应当协助有关部门、机构采取必要措施，降低减流、泄水作业对水上交通活动的影响。
提前量 · 「提前二十四小时」
-/
def check_c5fc6d525c75_30 := leadDifference 24
theorem rule_c5fc6d525c75_30 (actual : Nat) : check_c5fc6d525c75_30 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_c5fc6d525c75_30 23, check_c5fc6d525c75_30 24, check_c5fc6d525c75_30 25) = (-1, 0, 1) := by decide

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文
第四十一条　违反本条例第二十一条第一款规定，船舶未按照规定及时移交船舶垃圾、生活污水、含油污水等污染物和废弃物的，由市交通运输主管部门、国家直属海事管理机构责令船舶经营者或者所有者改正，可以处一千元以下的罚款。
罚款上限 · 「一千元以下的罚款」
-/
def check_c5fc6d525c75_41 := ceilingMet 100000
theorem rule_c5fc6d525c75_41 (actual : Nat) : check_c5fc6d525c75_41 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_c5fc6d525c75_41 99999, check_c5fc6d525c75_41 100000, check_c5fc6d525c75_41 100001) = (true, true, false) := by decide

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文
第二十二条　未满十六周岁的未成年人和行动不便的老年人、残疾人等，可以由其监护人、近亲属代为办理居住登记、变更登记、居住证申领、居住证信息更正和居住证签注等事项；代为办理的，应当提供委托人、代办人的有效身份证件或者身份证明。
未满周岁 · 「未满十六周岁」
-/
def check_d2bfdacd0b66_22 := younger 16
theorem rule_d2bfdacd0b66_22 (actual : Nat) : check_d2bfdacd0b66_22 actual = true ↔ 0 < 16 - actual :=
  younger_gap 16 actual
example : (check_d2bfdacd0b66_22 15, check_d2bfdacd0b66_22 16, check_d2bfdacd0b66_22 17) = (true, false, false) := by decide

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文
第六条　市、县（市）燃气主管部门应当会同发展和改革主管部门，根据国民经济和社会发展规划、能源规划以及上一级燃气发展规划，组织编制本行政区域的燃气发展规划，报本级人民政府批准后组织实施，并报上一级人民政府燃气主管部门备案。
市、县（市）燃气主管部门应当会同规划和自然资源主管部门，根据国土空间总体规划、燃气发展规划等组织编制本行政区域的燃气专项规划，报本级人民政府批准后组织实施。
市、县（市）燃气主管部门应当根据国民经济和社会发展的实际，及时对本行政区域燃气发展规划的执行情况开展评估，按照法定程序调整燃气发展规划。评估周期一般不得超过五年。
数量上限 · 「不得超过五年」
-/
def check_3538b5e4481e_6 := ceilingMet 5
theorem rule_3538b5e4481e_6 (actual : Nat) : check_3538b5e4481e_6 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_3538b5e4481e_6 4, check_3538b5e4481e_6 5, check_3538b5e4481e_6 6) = (true, true, false) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第二十条　业主投票一般应当采用电子方式，但是业主要求提供纸质方式的，业主委员会应当提供。
市房产主管部门应当建立业主电子投票系统，并免费提供给业主投票使用。
投票期限不少于五日且不超过六十日。
数量下限 · 「不少于五日」
-/
def check_2b7f3803d975_20 := floorMet 5
theorem rule_2b7f3803d975_20 (actual : Nat) : check_2b7f3803d975_20 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_2b7f3803d975_20 4, check_2b7f3803d975_20 5, check_2b7f3803d975_20 6) = (false, true, true) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第二十六条　业主委员会成员候选人通过下列方式产生：
（一）居民委员会推荐；
（二）业主自荐或者联名推荐。
物业管理委员会应当在街道办事处、乡镇人民政府的指导下，按照法律、法规的规定和业主大会议事规则的约定审查业主委员会成员候选人的资格条件。业主委员会成员候选人确定后，物业管理委员会应当在选举日的十五日前将候选人的情况向全体业主公示，公示时间不得少于七日。
数量下限 · 「不得少于七日」
-/
def check_2b7f3803d975_26 := floorMet 7
theorem rule_2b7f3803d975_26 (actual : Nat) : check_2b7f3803d975_26 actual = true ↔ 7 - actual = 0 :=
  floor_gap 7 actual
example : (check_2b7f3803d975_26 6, check_2b7f3803d975_26 7, check_2b7f3803d975_26 8) = (false, true, true) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第四十一条　物业管理委员会的任期一般不超过二年；期满未推动成立业主大会或者选举产生业主委员会的，由街道办事处、乡镇人民政府重新组建物业管理委员会。
物业管理委员会在业主委员会选举产生并按照规定办理移交手续后解散。
数量上限 · 「不超过二年」
-/
def check_2b7f3803d975_41 := ceilingMet 2
theorem rule_2b7f3803d975_41 (actual : Nat) : check_2b7f3803d975_41 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_2b7f3803d975_41 1, check_2b7f3803d975_41 2, check_2b7f3803d975_41 3) = (true, true, false) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第五十五条　物业交付给业主前，物业费由建设单位承担。物业交付给业主后，物业费由业主按照物业服务合同的约定承担；当事人另有约定的，从其约定。各级人民政府、主管部门、居民委员会委托物业服务人实施物业服务合同约定以外的公共服务事项的，应当支付相关费用。
业主应当按照约定按时足额交纳物业费。物业服务人已经按照约定和有关规定提供服务的，业主不得以未接受或者无需接受相关物业服务为由拒绝支付物业费。业主违反约定逾期不支付物业费的，物业服务人可以催告其在合理期限内支付，业主委员会有权依照法律、法规规定以及按照管理规约的约定协助物业服务人催交；合理期限届满仍不支付的，物业服务人可以提起诉讼或者申请仲裁。物业服务人不得采取停止供电、供水、供气、供热等方式催交物业费。
物业服务合同约定预收物业费的，预收期限最长不得超过十二个月，且不得超过合同期限。
数量上限 · 「最长不得超过十二个月」
-/
def check_2b7f3803d975_55 := ceilingMet 12
theorem rule_2b7f3803d975_55 (actual : Nat) : check_2b7f3803d975_55 actual = true ↔ actual - 12 = 0 :=
  ceiling_excess 12 actual
example : (check_2b7f3803d975_55 11, check_2b7f3803d975_55 12, check_2b7f3803d975_55 13) = (true, true, false) := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第八十五条　业主委员会成员违反本条例规定，拒不移交其保管的资料、财物的，由区、县（市）房产主管部门责令限期改正；逾期不改正的，处五百元以下罚款。
罚款上限 · 「五百元以下罚款」
-/
def check_2b7f3803d975_85 := ceilingMet 50000
theorem rule_2b7f3803d975_85 (actual : Nat) : check_2b7f3803d975_85 actual = true ↔ actual - 50000 = 0 :=
  ceiling_excess 50000 actual
example : (check_2b7f3803d975_85 49999, check_2b7f3803d975_85 50000, check_2b7f3803d975_85 50001) = (true, true, false) := by decide

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文
第十一条　在举行中等学校招生考试、高等学校招生统一考试等特殊活动期间，市和区、县（市）人民政府组织或者指定教育主管部门组织公安、生态环境、城乡建设、交通运输等部门，对可能产生噪声影响的建筑施工作业、室内装修、生产经营、机动车船行驶等活动，作出时间和区域方面的限制性规定，并提前七日向社会公告。
提前量 · 「提前七日」
-/
def check_3c3f403e91cb_11 := leadDifference 7
theorem rule_3c3f403e91cb_11 (actual : Nat) : check_3c3f403e91cb_11 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_3c3f403e91cb_11 6, check_3c3f403e91cb_11 7, check_3c3f403e91cb_11 8) = (-1, 0, 1) := by decide

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文
第四十一条　乡镇、街道设立的人民调解委员会应当选聘不少于两名专职人民调解员。乡镇人民政府、街道办事处应当采取措施保障完成工作考核的专职人民调解员的薪资收入不低于本行政区域内社区工作者的收入水平。
鼓励村民委员会、居民委员会的人民调解委员会，企业事业单位设立的人民调解委员会选聘一名以上专职人民调解员。
数量下限 · 「不少于两名」
-/
def check_903ecd00d8eb_41 := floorMet 2
theorem rule_903ecd00d8eb_41 (actual : Nat) : check_903ecd00d8eb_41 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_903ecd00d8eb_41 1, check_903ecd00d8eb_41 2, check_903ecd00d8eb_41 3) = (false, true, true) := by decide

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文
第十五条　市和区、县（市）人民政府应当逐步增加财政用于科学技术经费的投入，其增长幅度应当高于本级财政经常性收入的增长幅度一个百分点以上。
市和区、县（市）人民政府财政用于科学技术经费占本级财政经常性支出的比例应当分别不低于百分之六和百分之四。
科学技术经费实行专款专用。财政、审计部门应当对科学技术经费的使用进行监督。
比例下限 · 「不低于百分之六」
-/
def check_36a13ff6c870_15 := fractionMin 6 100
theorem rule_36a13ff6c870_15 (total part : Nat) :
    check_36a13ff6c870_15 total part = true ↔ 0 < total ∧ part ≤ total ∧ 6 * total - 100 * part = 0 :=
  fraction_min_gap 6 100 total part
example : (check_36a13ff6c870_15 100 5, check_36a13ff6c870_15 100 6, check_36a13ff6c870_15 100 7, check_36a13ff6c870_15 0 0, check_36a13ff6c870_15 100 101) =
    (false, true, true, false, false) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文
第二十四条　地方性法规草案表决稿由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_5a09125f22fb_24 := moreThanHalf
theorem rule_5a09125f22fb_24 (total yes : Nat) :
    check_5a09125f22fb_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5a09125f22fb_24 6 3, check_5a09125f22fb_24 6 4, check_5a09125f22fb_24 5 3, check_5a09125f22fb_24 5 6, check_5a09125f22fb_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文
第四十二条　地方性法规草案修改稿或者地方性法规草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出地方性法规草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。表决前，由法制委员会对地方性法规草案修改情况进行说明。
地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会和有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_5a09125f22fb_42 := moreThanHalf
theorem rule_5a09125f22fb_42 (total yes : Nat) :
    check_5a09125f22fb_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5a09125f22fb_42 6 3, check_5a09125f22fb_42 6 4, check_5a09125f22fb_42 5 3, check_5a09125f22fb_42 5 6, check_5a09125f22fb_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文
第六十条　市人民代表大会及其常务委员会制定的地方性法规，由常务委员会解释。
市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各区、县（市）人民代表大会常务委员会，可以向常务委员会提出地方性法规解释要求。
常务委员会法制工作委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
地方性法规解释草案经常务委员会会议审议，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出地方性法规解释草案表决稿，由主任会议提请常务委员会全体会议表决，由常务委员会组成人员过半数通过，并依照本条例第五章的有关规定报请省人民代表大会常务委员会审查批准后，由市人民代表大会常务委员会予以公布，并及时在杭州市人民代表大会常务委员会公报和杭州人大网以及《杭州日报》上刊载。
市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
过半数 · 「过半数」
-/
def check_5a09125f22fb_60 := moreThanHalf
theorem rule_5a09125f22fb_60 (total yes : Nat) :
    check_5a09125f22fb_60 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_5a09125f22fb_60 6 3, check_5a09125f22fb_60 6 4, check_5a09125f22fb_60 5 3, check_5a09125f22fb_60 5 6, check_5a09125f22fb_60 0 0) =
    (false, true, true, false, false) := by decide

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文
第十七条　湘湖度假区内的开发建设活动可以不占用湿地的，不得占用湿地。确需占用的，应当少占用湿地，并依法办理审批手续。经批准占用湿地并转为其他用途的，用地单位要按照"先补后占、占补平衡"的原则，负责恢复或者重建与所占湿地面积和质量相当的湿地。
临时占用湘湖度假区内的湿地的，应当依法办理相关手续，期限不得超过二年；临时占用期限届满，占用单位应当对所占湿地限期进行生态修复。
有关部门在编制交通、通讯、能源等专项规划时，确需占用湘湖度假区内的湿地的，应当征求度假区管委会的意见。
度假区管委会应当按照湿地保护规划组织退化湿地修复工作，恢复湿地功能或者扩大湿地面积。
数量上限 · 「不得超过二年」
-/
def check_88206e577cde_17 := ceilingMet 2
theorem rule_88206e577cde_17 (actual : Nat) : check_88206e577cde_17 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_88206e577cde_17 1, check_88206e577cde_17 2, check_88206e577cde_17 3) = (true, true, false) := by decide

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文
第五条　人大街道工委根据街道常住人口规模及村、社区、辖区单位的分布情况等因素确定街道居民议事会成员的数量，人数一般不少于四十人，不超过一百人。
街道居民议事会成员应当具有广泛的代表性，一般由街道辖区内的人大代表、政协委员和其他居民等社会各界代表组成。其中，非中共党员、妇女、专业技术人员等应当有适当的比例。
数量下限 · 「不少于四十人」
-/
def check_5cd558f4c739_5 := floorMet 40
theorem rule_5cd558f4c739_5 (actual : Nat) : check_5cd558f4c739_5 actual = true ↔ 40 - actual = 0 :=
  floor_gap 40 actual
example : (check_5cd558f4c739_5 39, check_5cd558f4c739_5 40, check_5cd558f4c739_5 41) = (false, true, true) := by decide

/- 《杭州市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ee32a41d08
原文
第七条　人大街道工委负责组织开展街道居民议事会成员推荐工作，包括拟定街道居民议事会成员名额和结构安排方案、推荐工作计划等。
街道居民议事会成员人选以民主推荐方式产生。村、社区和辖区单位可以依照规定推荐成员人选，并报送人大街道工委。
人大街道工委应当会同相关部门对街道居民议事会成员人选进行审核，成员人选正式名单报请街道党工委研究确定，经不少于五个工作日的公示后向社会公布。
街道居民议事会成员由人大街道工委颁发证书。
数量下限 · 「不少于五个工作日」
-/
def check_5cd558f4c739_7 := floorMet 5
theorem rule_5cd558f4c739_7 (actual : Nat) : check_5cd558f4c739_7 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_5cd558f4c739_7 4, check_5cd558f4c739_7 5, check_5cd558f4c739_7 6) = (false, true, true) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文
第十四条　在西湖内行驶的游览船舶，外观必须与景观协调，船体长度不得超过25米，吃水深度不得超过0.7米。除治安、抢险、工程等工作用船外，任何机动船舶必须采用电力或太阳能等无污染的能源为动力源。船舶应当配备必要的收集垃圾、粪便等废弃物的容器。
数量上限 · 「不得超过25米」
-/
def check_e397102dc86f_14 := ceilingMet 25
theorem rule_e397102dc86f_14 (actual : Nat) : check_e397102dc86f_14 actual = true ↔ actual - 25 = 0 :=
  ceiling_excess 25 actual
example : (check_e397102dc86f_14 24, check_e397102dc86f_14 25, check_e397102dc86f_14 26) = (true, true, false) := by decide

/- 《杭州市西湖水域保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a625a19c1
原文
第三十四条　违反本条例第十九条规定，未取得经营许可证从事经营的，责令其停止经营活动，没收违法所得，并处以二百元以下的罚款。
罚款上限 · 「二百元以下的罚款」
-/
def check_e397102dc86f_34 := ceilingMet 20000
theorem rule_e397102dc86f_34 (actual : Nat) : check_e397102dc86f_34 actual = true ↔ actual - 20000 = 0 :=
  ceiling_excess 20000 actual
example : (check_e397102dc86f_34 19999, check_e397102dc86f_34 20000, check_e397102dc86f_34 20001) = (true, true, false) := by decide

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文
第二十三条　西湖龙井茶生产者应当按照食品安全标准和相关规定使用农药、肥料等农业投入品，严格执行农业投入品使用安全间隔期的规定，并建立农业投入品使用档案。档案的保存期限不得少于两年。
鼓励西湖龙井茶生产者建设生态茶园，推广使用茶园病虫害绿色防控技术，加大绿色有机转化力度。
西湖龙井茶产区所在地的农业农村主管部门应当制定计划，适时开展茶树提纯复壮工作，保持良种种性。
数量下限 · 「不得少于两年」
-/
def check_102a912afffd_23 := floorMet 2
theorem rule_102a912afffd_23 (actual : Nat) : check_102a912afffd_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_102a912afffd_23 1, check_102a912afffd_23 2, check_102a912afffd_23 3) = (false, true, true) := by decide

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文
第三十二条　西湖龙井茶生产经营者每年度可以在规定时间内通过西湖龙井茶数字化管理系统申领西湖龙井专用标识。农业农村等有关部门应当为申领使用者提供便利，并做好相关信息公开工作。
申领使用西湖龙井专用标识的生产经营者应当建立和完善西湖龙井茶交易和西湖龙井专用标识使用台账。台账的保存期限不得少于两年，法律、法规另有规定的，从其规定。西湖龙井专用标识的实际申领、使用数据，应当与西湖龙井茶数字化管理系统中西湖龙井专用标识的数据情况一致。
西湖龙井茶生产企业之间、企业和农户之间的西湖龙井茶交易，应当直接划转西湖龙井茶数字化管理系统中的西湖龙井专用标识数据，不得转让领取的专用标识。已经领取但在申领年度内未使用的西湖龙井专用标识应当在规定时间内退还。
数量下限 · 「不得少于两年」
-/
def check_102a912afffd_32 := floorMet 2
theorem rule_102a912afffd_32 (actual : Nat) : check_102a912afffd_32 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_102a912afffd_32 1, check_102a912afffd_32 2, check_102a912afffd_32 3) = (false, true, true) := by decide

/- 《杭州市西湖龙井茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de13ac6612c47
原文
第三十八条　违反本条例规定，有下列情形之一的，由农业农村、市场监督管理部门责令停止违法行为，没收伪造、擅自制造的西湖龙井专用标识及工具，违法所得五万元以上的，可以处违法所得五倍以下的罚款，没有违法所得或者违法所得不足五万元的，可以处二十万元以下的罚款：
（一）伪造、擅自制造西湖龙井专用标识的；
（二）销售伪造、擅自制造的西湖龙井专用标识的；
（三）为伪造、擅自制造西湖龙井专用标识提供便利条件或者其他帮助的。
罚款上限 · 「二十万元以下的罚款」
-/
def check_102a912afffd_38 := ceilingMet 20000000
theorem rule_102a912afffd_38 (actual : Nat) : check_102a912afffd_38 actual = true ↔ actual - 20000000 = 0 :=
  ceiling_excess 20000000 actual
example : (check_102a912afffd_38 19999999, check_102a912afffd_38 20000000, check_102a912afffd_38 20000001) = (true, true, false) := by decide

/- 《杭州市西湖龙井茶基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128530fd512b3
原文
第二十四条　违反本条例第十五条第一款规定的，由农业行政主管部门责令其停止使用，没收其所使用的农药或其他化学物品，监督销毁受污染的茶叶制成品，根据所造成的危害后果，给予警告，可以并处三万元以下的罚款。
罚款上限 · 「三万元以下的罚款」
-/
def check_175d35d3724c_24 := ceilingMet 3000000
theorem rule_175d35d3724c_24 (actual : Nat) : check_175d35d3724c_24 actual = true ↔ actual - 3000000 = 0 :=
  ceiling_excess 3000000 actual
example : (check_175d35d3724c_24 2999999, check_175d35d3724c_24 3000000, check_175d35d3724c_24 3000001) = (true, true, false) := by decide

/- 《杭州老字号传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905da4968d52bf
原文
第十一条　区、县（市）商务主管部门对市场主体提交的申报材料进行初步审核后，认为符合杭州老字号认定条件的，应当在本级人民政府门户网站进行公示。公示时间不得少于五个工作日。公示结束后，区、县（市）商务主管部门应当及时将申报材料、初步审核意见和公示情况提交市商务主管部门。
数量下限 · 「不得少于五个工作日」
-/
def check_c161619ed6b6_11 := floorMet 5
theorem rule_c161619ed6b6_11 (actual : Nat) : check_c161619ed6b6_11 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c161619ed6b6_11 4, check_c161619ed6b6_11 5, check_c161619ed6b6_11 6) = (false, true, true) := by decide

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文
第五十三条　违反本条例第二十六条第一款规定，未遵守湿地公园的管理规定，采集除国家重点保护野生植物、省重点保护野生植物以外的植物、植物繁殖材料和其他林副产品的，由管理机构责令停止违法行为，没收采集物，并处实际损失价值二倍以上五倍以下罚款；造成经济损失的，还应当依法承担赔偿责任。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_4a4ad3f009f2_53 := scaledBand 2 5
theorem rule_4a4ad3f009f2_53 (base paid : Nat) :
    check_4a4ad3f009f2_53 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_4a4ad3f009f2_53 101 201, check_4a4ad3f009f2_53 101 202, check_4a4ad3f009f2_53 101 505, check_4a4ad3f009f2_53 101 506, check_4a4ad3f009f2_53 0 0) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement
