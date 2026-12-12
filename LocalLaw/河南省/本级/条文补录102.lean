import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文
第十四条　违反本规定第三条规定，生产、销售列入禁止、限制名录的不可降解一次性塑料制品的，由县级以上人民政府市场监督管理部门责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额一倍以上三倍以下的罚款；有违法所得的，没收违法所得；情节严重的，吊销许可证。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_ac3f254e8c13_14 := scaledBand 1 3
theorem rule_ac3f254e8c13_14 (base paid : Nat) :
    check_ac3f254e8c13_14 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_ac3f254e8c13_14 101 100, check_ac3f254e8c13_14 101 101, check_ac3f254e8c13_14 101 303, check_ac3f254e8c13_14 101 304, check_ac3f254e8c13_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文
第十九条　执法人员查处赌博案件，应当依照下列规定：
（一）执法人员不得少于两人，并向当事人出示执法身份证件；
（二）逐项清查参赌的财物，并出具票据；
（三）对当事人的同一违法行为，不得给予两次以上罚款；
（四）作出罚款决定的行政机关与收缴罚款的机构分离；
（五）《中华人民共和国行政处罚法》规定的其他程序。
数量下限 · 「不得少于两人」
-/
def check_0c0869e07a9b_19 := floorMet 2
theorem rule_0c0869e07a9b_19 (actual : Nat) : check_0c0869e07a9b_19 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0c0869e07a9b_19 1, check_0c0869e07a9b_19 2, check_0c0869e07a9b_19 3) = (false, true, true) := by decide

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文
第三十五条　对于被解除强制隔离戒毒的人员，强制隔离戒毒的决定机关可以责令其接受不超过三年的社区康复。
数量上限 · 「不超过三年」
-/
def check_cfdbd5f9f651_35 := ceilingMet 3
theorem rule_cfdbd5f9f651_35 (actual : Nat) : check_cfdbd5f9f651_35 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_cfdbd5f9f651_35 2, check_cfdbd5f9f651_35 3, check_cfdbd5f9f651_35 4) = (true, true, false) := by decide

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文
第三十四条　从事粮食收购、储存、加工、销售的经营者以及饲料、工业用粮企业，应当按照国家规定建立粮食经营台账，并按照真实、准确、完整、及时的原则，向所在地的县级粮食和储备主管部门报送粮食购进、储存、销售等基本数据和有关情况。
粮食经营台账的保存期限不得少于三年。
数量下限 · 「不得少于三年」
-/
def check_0ff8642d12ef_34 := floorMet 3
theorem rule_0ff8642d12ef_34 (actual : Nat) : check_0ff8642d12ef_34 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_0ff8642d12ef_34 2, check_0ff8642d12ef_34 3, check_0ff8642d12ef_34 4) = (false, true, true) := by decide

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文
第三十九条　统计执法人员进行检查时，检查人员不得少于二人，并应当出示执法证件；未出示执法证件的，有关单位或者个人有权拒绝检查。
数量下限 · 「不得少于二人」
-/
def check_13b32714f667_39 := floorMet 2
theorem rule_13b32714f667_39 (actual : Nat) : check_13b32714f667_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_13b32714f667_39 1, check_13b32714f667_39 2, check_13b32714f667_39 3) = (false, true, true) := by decide

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文
第三十九条　违反本条例第十条规定，未经依法审批，面向社会开展职业培训的，由县级以上人民政府人力资源社会保障部门责令停止办学、退还所收费用，并对举办者处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_04015588d653_39 := scaledBand 1 3
theorem rule_04015588d653_39 (base paid : Nat) :
    check_04015588d653_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_04015588d653_39 101 100, check_04015588d653_39 101 101, check_04015588d653_39 101 303, check_04015588d653_39 101 304, check_04015588d653_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文
第四十一条　违反本条例第二十五条规定，职业院校、企业以及职业培训机构骗取、挪用职业培训补贴资金的，由县级以上人民政府人力资源社会保障部门会同同级财政部门责令退回，处所骗取、挪用资金的一倍以上三倍以下罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_04015588d653_41 := scaledBand 1 3
theorem rule_04015588d653_41 (base paid : Nat) :
    check_04015588d653_41 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_04015588d653_41 101 100, check_04015588d653_41 101 101, check_04015588d653_41 101 303, check_04015588d653_41 101 304, check_04015588d653_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文
第三十一条　公共供水企业应当加强对供水设施的维修管理，定期对供水管网进行巡查，发现供水管网漏损或者接到漏损报告后应当及时赶赴现场处理，最迟不得超过二小时。公共供水企业管网漏损率不得超过国家规定标准。
数量上限 · 「不得超过二小时」
-/
def check_4e4c26197269_31 := ceilingMet 2
theorem rule_4e4c26197269_31 (actual : Nat) : check_4e4c26197269_31 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_4e4c26197269_31 1, check_4e4c26197269_31 2, check_4e4c26197269_31 3) = (true, true, false) := by decide

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文
第二十条　行政执法机关中符合下列条件的人员，可以申请取得行政执法资格：
（一）在编在职；
（二）年满十八周岁且具有正常履行职责的身体条件；
（三）具有符合职位要求的文化程度和工作能力；
（四）熟悉相关法律、法规、规章；
（五）法律、法规、规章规定的其他条件。
工勤人员、劳动合同工、临时工不得申请取得行政执法资格。
年满周岁 · 「年满十八周岁」
-/
def check_65b80b004d44_20 := floorMet 18
theorem rule_65b80b004d44_20 (actual : Nat) : check_65b80b004d44_20 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_65b80b004d44_20 17, check_65b80b004d44_20 18, check_65b80b004d44_20 19) = (false, true, true) := by decide

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文
第二十四条　行政执法机关在调查、检查或者核查时，行政执法人员不得少于两人，并应当主动向当事人或者相关人员出示行政执法证。未出示行政执法证的，当事人或者相关人员有权拒绝。
数量下限 · 「不得少于两人」
-/
def check_65b80b004d44_24 := floorMet 2
theorem rule_65b80b004d44_24 (actual : Nat) : check_65b80b004d44_24 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_65b80b004d44_24 1, check_65b80b004d44_24 2, check_65b80b004d44_24 3) = (false, true, true) := by decide

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文
第十条　应聘辅警应当具备下列条件：
（一）拥护中华人民共和国宪法，遵守法律、法规和社会公德；
（二）年满十八周岁的中华人民共和国公民；
（三）具有大学专科以上文化程度；
（四）具备履行职责所需要的身体条件、心理素质和工作能力；
（五）其他应当具备的条件。
退役军人或者具有特殊技能、专业特长的人员应聘辅警的，其学历可以放宽至高中（中专）。
年满周岁 · 「年满十八周岁」
-/
def check_7a31d4aad759_10 := floorMet 18
theorem rule_7a31d4aad759_10 (actual : Nat) : check_7a31d4aad759_10 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_7a31d4aad759_10 17, check_7a31d4aad759_10 18, check_7a31d4aad759_10 19) = (false, true, true) := by decide

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文
第三十九条　违反本条例规定的下列行为，损害社会公共利益和他人利益的，责令改正，没收不合格计量器具，没收违法所得，并处违法所得一倍以上五倍以下的罚款：
（一）计量偏差超出国家和本省有关规定的；
（二）改变计量器具准确度的。
给用户和消费者造成损失的，责令补足商品数量，增加赔偿商品价款一倍的损失。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_12406aee531a_39 := scaledBand 1 5
theorem rule_12406aee531a_39 (base paid : Nat) :
    check_12406aee531a_39 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_12406aee531a_39 101 100, check_12406aee531a_39 101 101, check_12406aee531a_39 101 505, check_12406aee531a_39 101 506, check_12406aee531a_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文
第三十五条　驾驶非机动车上道路行驶应当遵守下列规定：
（一）按照交通信号指示通行；
（二）不得进入高速公路、城市快速路或者其他禁止非机动车通行的道路；
（三）在与行人混行的道路上行驶，行经人行横道时应当避让行人；
（四）不得在人行横道上骑行；
（五）制动器失效的，不得骑行；
（六）不得在车行道内逆向行驶、停车滞留；
（七）有转向灯的，转弯前开启转向灯。
成年人驾驶自行车、电动自行车，在确保安全的前提下，在城市市区道路上可以载一名十二周岁以下的未成年人；在其他道路上载人不得超过一人。
人力客运三轮车按照核定的人数载人。
数量上限 · 「不得超过一人」
-/
def check_3964195a0ce9_35 := ceilingMet 1
theorem rule_3964195a0ce9_35 (actual : Nat) : check_3964195a0ce9_35 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_3964195a0ce9_35 0, check_3964195a0ce9_35 1, check_3964195a0ce9_35 2) = (true, true, false) := by decide

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文
第四十条　道路旅客运输站（场）经营者应当规范运营，不得擅自终止经营或者向社会发布关停公告。确需终止经营的，应当提前三十日告知县级人民政府交通运输主管部门和进站经营者。
交通运输主管部门发现关闭道路旅客运输站（场）可能对社会公众利益造成重大影响的，应当采取措施对进站车辆进行分流，并在终止经营前十五日向社会公告。
提前量 · 「提前三十日」
-/
def check_aaf8dcfed04b_40 := leadDifference 30
theorem rule_aaf8dcfed04b_40 (actual : Nat) : check_aaf8dcfed04b_40 actual = 0 ↔ actual = 30 :=
  lead_exact 30 actual
example : (check_aaf8dcfed04b_40 29, check_aaf8dcfed04b_40 30, check_aaf8dcfed04b_40 31) = (-1, 0, 1) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第十六条　邮政企业在城市每周的营业时间应当不少于六天，投递邮件每天至少一次；在乡、镇人民政府所在地每周的营业时间应当不少于五天，投递邮件每周至少五次；在村民委员会所在地或者村邮站投递邮件每周至少三次。
邮政企业采取按址投递、用户领取或者与用户协商等方式投递邮件。
对用户交寄的邮件，应当按照国家规定的寄递时限和服务规范予以投递。
数量下限 · 「不少于六天」
-/
def check_4bce119aadf3_16 := floorMet 6
theorem rule_4bce119aadf3_16 (actual : Nat) : check_4bce119aadf3_16 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_4bce119aadf3_16 5, check_4bce119aadf3_16 6, check_4bce119aadf3_16 7) = (false, true, true) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第二十八条　经营快递业务的企业及其分支机构不得擅自中断提供快递业务，因不可抗力或者其他特殊原因暂停快递服务的，应当及时向邮政管理部门报告并向社会公告暂停服务的原因和期限，依法妥善处理尚未投递的快件。
经营快递业务的企业停止经营快递业务的，应当提前十日向社会公告，书面告知邮政管理部门，交回快递业务经营许可证，并依法妥善处理尚未投递的快件。
提前量 · 「提前十日」
-/
def check_4bce119aadf3_28 := leadDifference 10
theorem rule_4bce119aadf3_28 (actual : Nat) : check_4bce119aadf3_28 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_4bce119aadf3_28 9, check_4bce119aadf3_28 10, check_4bce119aadf3_28 11) = (-1, 0, 1) := by decide

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文
第四十八条　邮政管理部门进行监督检查时，应当坚持严格规范公正文明执法，监督检查人员不得少于二人，并应当出示执法证件，被检查单位和个人应当予以配合，如实提供情况和有关资料。
邮政管理部门工作人员对监督检查中知悉的国家秘密、商业秘密、个人隐私负有保密义务。
数量下限 · 「不得少于二人」
-/
def check_4bce119aadf3_48 := floorMet 2
theorem rule_4bce119aadf3_48 (actual : Nat) : check_4bce119aadf3_48 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_4bce119aadf3_48 1, check_4bce119aadf3_48 2, check_4bce119aadf3_48 3) = (false, true, true) := by decide

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文
第二十一条　县级以上人民政府文化主管部门应当组织专家组成专家评审小组，对推荐、申请或者建议列入非物质文化遗产代表性项目名录的项目进行初评并形成初评意见，初评意见应当经专家评审小组过半数通过。初评意见通过后，县级以上人民政府文化主管部门应当组织专家组成专家评审委员会，对初评意见进行审议，提出审议意见。
专家评审小组和专家评审委员会应当由县级以上人民政府文化主管部门从非物质文化遗产专家库中随机选择相关领域的专家组成。
过半数 · 「过半数」
-/
def check_29e69fa4323d_21 := moreThanHalf
theorem rule_29e69fa4323d_21 (total yes : Nat) :
    check_29e69fa4323d_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_29e69fa4323d_21 6 3, check_29e69fa4323d_21 6 4, check_29e69fa4323d_21 5 3, check_29e69fa4323d_21 5 6, check_29e69fa4323d_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文
第十六条　小作坊、小经营店和小摊点采购食品原料、食品添加剂、食品相关产品，应当查验供货者的许可证、登记证、备案卡或者产品合格证明文件。
小作坊、小经营店应当留存进货票据凭证。进货相关票据保存期限不得少于产品保质期满后六个月；没有明确保质期的，保存期限不得少于一年。
数量下限 · 「不得少于一年」
-/
def check_a3d89c95c867_16 := floorMet 1
theorem rule_a3d89c95c867_16 (actual : Nat) : check_a3d89c95c867_16 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_a3d89c95c867_16 0, check_a3d89c95c867_16 1, check_a3d89c95c867_16 2) = (false, true, true) := by decide

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文
第三十七条　违反本条例规定，破坏或者擅自改变高标准粮田标志的，由县级以上人民政府农业部门责令恢复原状，可以处一千元以下罚款。
罚款上限 · 「一千元以下罚款」
-/
def check_5a858afb2679_37 := ceilingMet 100000
theorem rule_5a858afb2679_37 (actual : Nat) : check_5a858afb2679_37 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_5a858afb2679_37 99999, check_5a858afb2679_37 100000, check_5a858afb2679_37 100001) = (true, true, false) := by decide

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文
第三十八条　违反本条例规定，占用高标准粮田建窑、建房、采矿、取土、堆放固体废弃物或者从事其他活动破坏高标准粮田，毁坏种植条件的，由县级以上人民政府国土资源部门责令改正或者治理，恢复粮食作物种植条件，处占用耕地开垦费一倍以上二倍以下的罚款；构成犯罪的，依法追究刑事责任。
违反本条例规定，闲置、荒芜高标准粮田的，由乡（镇）以上人民政府责令改正。
违反本条例规定，占用高标准粮田发展林果业、从事规模化畜禽养殖和挖塘养鱼等活动的，由县级以上人民政府农业部门责令限期改正，恢复种植条件。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_5a858afb2679_38 := scaledBand 1 2
theorem rule_5a858afb2679_38 (base paid : Nat) :
    check_5a858afb2679_38 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_5a858afb2679_38 101 100, check_5a858afb2679_38 101 101, check_5a858afb2679_38 101 202, check_5a858afb2679_38 101 203, check_5a858afb2679_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文
第五十条　违反本条例第三十一条第一至四项规定，故意不交纳或者少交纳车辆通行费的，由设区的市交通运输主管部门责令改正，补交通行费，处三倍以上五倍以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_36a9e4726305_50 := scaledBand 3 5
theorem rule_36a9e4726305_50 (base paid : Nat) :
    check_36a9e4726305_50 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_36a9e4726305_50 101 302, check_36a9e4726305_50 101 303, check_36a9e4726305_50 101 505, check_36a9e4726305_50 101 506, check_36a9e4726305_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文
第九条　黄河堤防工程管理范围包括：堤（坝）身、护堤地。
护堤地范围的划定标准：
（一）黄河堤，兰考县东坝头以上，左右岸临、背河堤脚外各不少于三十米；东坝头以下和贯孟堤、太行堤、北金堤以及孟津县、孟州市、温县的黄河堤脚外临河不少于三十米，背河不少于十米；
（二）沁河堤，堤脚外临河不少于十米，背河不少于五米。
原护堤地达不到以上规定的，由省辖市、县（市、区）人民政府按规定标准逐步划出。
黄河堤防工程安全保护区的范围：
（一）黄河堤脚外临河五十米，背河一百米；
（二）沁河堤脚外临河三十米，背河五十米。
数量下限 · 「不少于五米」
-/
def check_c05832e41427_9 := floorMet 5
theorem rule_c05832e41427_9 (actual : Nat) : check_c05832e41427_9 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_c05832e41427_9 4, check_c05832e41427_9 5, check_c05832e41427_9 6) = (false, true, true) := by decide

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文
第十八条　居民住宅区按照规定设置消防控制室的，应当按照国家标准配备值班操作人员，实行二十四小时值班制度，每班不少于二人。
消防控制室值班操作人员应当依法取得相应等级的职业资格，熟练掌握火警处置程序和要求，按照有关规定检查自动消防设施、联动控制设备运行情况，确保其处于正常工作状态。
数量下限 · 「不少于二人」
-/
def check_0c1eaaead68c_18 := floorMet 2
theorem rule_0c1eaaead68c_18 (actual : Nat) : check_0c1eaaead68c_18 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0c1eaaead68c_18 1, check_0c1eaaead68c_18 2, check_0c1eaaead68c_18 3) = (false, true, true) := by decide

end LocalLaw.Supplement
