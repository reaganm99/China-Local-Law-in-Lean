import LocalLaw.Limits

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文
第十一条　被授予专利权的单位未与发明人、设计人约定，也未在其依法制定的规章制度中规定奖励方式和数额的，被授予专利权的单位对职务发明创造的发明人或者设计人按照下列规定给予奖励或者报酬：
（一）自专利权公告之日起三个月内，发给发明人或者设计人奖金，一项发明专利的奖金不少于五千元，一项实用新型专利的奖金不少于二千元，一项外观设计专利的奖金不少于一千元；
（二）职务发明创造专利权人在专利权的有效期限内，实施其发明创造专利后，每年从实施发明或者实用新型专利的营业利润中提取不少于百分之四，或者从实施外观设计专利的营业利润中提取不少于百分之零点五，作为报酬支付给发明人或者设计人，或者参照上述比例，发给发明人或者设计人一次性报酬；
（三）职务发明创造专利权人许可其他单位或者个人实施其专利的，从许可实施该项专利收取的费用中提取不少于百分之二十，作为报酬支付给发明人或者设计人。
对专利申请、推广应用做出突出贡献的其他人员，职务发明创造专利权人应当给予适当奖励。
比例下限 · 「不少于百分之四」
-/
def check_f7f5119d8a14_11 := fractionMin 4 100
theorem rule_f7f5119d8a14_11 (total part : Nat) :
    check_f7f5119d8a14_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 4 * total - 100 * part = 0 :=
  fraction_min_gap 4 100 total part
example : (check_f7f5119d8a14_11 100 3, check_f7f5119d8a14_11 100 4, check_f7f5119d8a14_11 100 5, check_f7f5119d8a14_11 0 0, check_f7f5119d8a14_11 100 101) =
    (false, true, true, false, false) := by decide

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文
第二十三条　管理专利工作的部门、负责专利执法的部门处理专利侵权纠纷和查处假冒专利行为时，执法人员不得少于两名，并出示行政执法证件，遵守保密、回避等有关规定。
数量下限 · 「不得少于两名」
-/
def check_f7f5119d8a14_23 := floorMet 2
theorem rule_f7f5119d8a14_23 (actual : Nat) : check_f7f5119d8a14_23 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_f7f5119d8a14_23 1, check_f7f5119d8a14_23 2, check_f7f5119d8a14_23 3) = (false, true, true) := by decide

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文
第二十七条　在村庄规划区内进行建设，需要临时占用非农用地的，须经村民委员会同意。临时用地期限不得超过一年，期满后应当自行拆除临时建筑物、构筑物，清理场地，归还用地。
数量上限 · 「不得超过一年」
-/
def check_8cf4d2f42fa4_27 := ceilingMet 1
theorem rule_8cf4d2f42fa4_27 (actual : Nat) : check_8cf4d2f42fa4_27 actual = true ↔ actual - 1 = 0 :=
  ceiling_excess 1 actual
example : (check_8cf4d2f42fa4_27 0, check_8cf4d2f42fa4_27 1, check_8cf4d2f42fa4_27 2) = (true, true, false) := by decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文
第五条　乡镇人民代表大会会议一般每年举行两次，每次会议会期不少于一天；有选举等重大事项时，会期适当增加。
乡镇人民代表大会主席团认为必要，或者经五分之一以上代表提议，可以临时召集乡镇人民代表大会会议。
遇有特殊情况，主席团可以决定适当提前或者推迟召开会议。
数量下限 · 「不少于一天」
-/
def check_3a51a5bc3d4f_5 := floorMet 1
theorem rule_3a51a5bc3d4f_5 (actual : Nat) : check_3a51a5bc3d4f_5 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_3a51a5bc3d4f_5 0, check_3a51a5bc3d4f_5 1, check_3a51a5bc3d4f_5 2) = (false, true, true) := by decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文
第七条　乡镇人民代表大会会议，应当有三分之二以上代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_3a51a5bc3d4f_7 := fractionMin 2 3
theorem rule_3a51a5bc3d4f_7 (total part : Nat) :
    check_3a51a5bc3d4f_7 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_3a51a5bc3d4f_7 3 1, check_3a51a5bc3d4f_7 3 2, check_3a51a5bc3d4f_7 3 3, check_3a51a5bc3d4f_7 0 0, check_3a51a5bc3d4f_7 3 4) =
    (false, true, true, false, false) := by decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文
第十二条　乡镇人民代表大会的选举和通过决议，以全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_3a51a5bc3d4f_12 := moreThanHalf
theorem rule_3a51a5bc3d4f_12 (total yes : Nat) :
    check_3a51a5bc3d4f_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3a51a5bc3d4f_12 6 3, check_3a51a5bc3d4f_12 6 4, check_3a51a5bc3d4f_12 5 3, check_3a51a5bc3d4f_12 5 6, check_3a51a5bc3d4f_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文
第二十二条　乡镇人民代表大会举行会议的时候，从本级人民代表大会代表中选举主席团。由主席团主持会议，并负责召集下一次的本级人民代表大会会议。
主席团成员一般由五至七人组成，最多不超过九人。
乡镇人民政府领导人员不得为主席团成员。
数量上限 · 「不超过九人」
-/
def check_3a51a5bc3d4f_22 := ceilingMet 9
theorem rule_3a51a5bc3d4f_22 (actual : Nat) : check_3a51a5bc3d4f_22 actual = true ↔ actual - 9 = 0 :=
  ceiling_excess 9 actual
example : (check_3a51a5bc3d4f_22 8, check_3a51a5bc3d4f_22 9, check_3a51a5bc3d4f_22 10) = (true, true, false) := by decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文
第三十八条　乡镇人民代表大会代表在闭会期间脱产执行代表职务的时间，每年不少于十天。
数量下限 · 「不少于十天」
-/
def check_3a51a5bc3d4f_38 := floorMet 10
theorem rule_3a51a5bc3d4f_38 (actual : Nat) : check_3a51a5bc3d4f_38 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_3a51a5bc3d4f_38 9, check_3a51a5bc3d4f_38 10, check_3a51a5bc3d4f_38 11) = (false, true, true) := by decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文
第四十一条　乡镇人民代表大会代表可以向本级人民代表大会书面提出辞职。接受辞职须经乡镇人民代表大会过半数的代表通过。接受辞职的，应当予以公告。
过半数 · 「过半数」
-/
def check_3a51a5bc3d4f_41 := moreThanHalf
theorem rule_3a51a5bc3d4f_41 (total yes : Nat) :
    check_3a51a5bc3d4f_41 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3a51a5bc3d4f_41 6 3, check_3a51a5bc3d4f_41 6 4, check_3a51a5bc3d4f_41 5 3, check_3a51a5bc3d4f_41 5 6, check_3a51a5bc3d4f_41 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文
第四十二条　对于乡镇人民代表大会代表，原选区选民三十人以上联名，可以向县级人民代表大会常务委员会书面提出罢免要求。
罢免要求应当写明罢免理由。被提出罢免的代表有权在选民会议上提出申辩意见，也可以书面提出申辩意见。
罢免须经原选区的过半数选民通过。
表决罢免要求，由县级人民代表大会常务委员会派有关负责人员主持，或者委托乡镇人民代表大会主席、副主席主持。
过半数 · 「过半数」
-/
def check_3a51a5bc3d4f_42 := moreThanHalf
theorem rule_3a51a5bc3d4f_42 (total yes : Nat) :
    check_3a51a5bc3d4f_42 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_3a51a5bc3d4f_42 6 3, check_3a51a5bc3d4f_42 6 4, check_3a51a5bc3d4f_42 5 3, check_3a51a5bc3d4f_42 5 6, check_3a51a5bc3d4f_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文
第十条　县级以上市场监督管理行政执法人员的主要职责是：
（一）查阅、复制有关的票据、账册、凭证、业务函电和其他资料，用照相、录音、录像等手段取得所需的证明材料；
（二）进入产品存放地检查；
（三）对有严重质量问题或有重大质量嫌疑的产品，在证据可能灭失或者以后难以取得的情况下，经本部门负责人批准，可以先行登记保存；
（四）对违法事实确凿并有法定依据，对公民处以五十元以下，对法人或者其他组织处以一千元以下罚款或者警告的行政处罚的，可以当场做出处罚决定，并填写预定格式、编有号码的行政处罚决定书，当场交付当事人；
（五）法律、法规规定的其他职责。
市场监督管理行政执法人员在行使前款规定的职责时，必须有两人以上同时参与，并向当事人出示行政执法证件。
罚款上限 · 「一千元以下罚款」
-/
def check_e3da6f85d14c_10 := ceilingMet 100000
theorem rule_e3da6f85d14c_10 (actual : Nat) : check_e3da6f85d14c_10 actual = true ↔ actual - 100000 = 0 :=
  ceiling_excess 100000 actual
example : (check_e3da6f85d14c_10 99999, check_e3da6f85d14c_10 100000, check_e3da6f85d14c_10 100001) = (true, true, false) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文
第十一条　市场监督管理部门对登记保存的产品，应当从登记保存之日起七日内做出处理决定。
因产品检验技术要求在七日内不能做出处理决定的，必须报经上一级市场监督管理主管部门批准，实施封存。封存期限不得超过三十日，并做出处理决定。
数量上限 · 「不得超过三十日」
-/
def check_e3da6f85d14c_11 := ceilingMet 30
theorem rule_e3da6f85d14c_11 (actual : Nat) : check_e3da6f85d14c_11 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_e3da6f85d14c_11 29, check_e3da6f85d14c_11 30, check_e3da6f85d14c_11 31) = (true, true, false) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文
第二十七条　已销售的产品存在质量问题，销售者不予修理、更换、退货和赔偿损失的，可处以该产品价格一倍以上二倍以下的罚款，并责令改正。
倍数罚款 · 「一倍以上二倍以下的罚款」
-/
def check_e3da6f85d14c_27 := scaledBand 1 2
theorem rule_e3da6f85d14c_27 (base paid : Nat) :
    check_e3da6f85d14c_27 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 1 * base :=
  scaled_offset 1 2 base paid (by decide)
example : (check_e3da6f85d14c_27 101 100, check_e3da6f85d14c_27 101 101, check_e3da6f85d14c_27 101 202, check_e3da6f85d14c_27 101 203, check_e3da6f85d14c_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文
第二十八条　产品质量检验机构违反本条例规定，有下列行为之一的，责令限期改正；拒不改正的，可处以所收检验费或样品价值一倍以上三倍以下的罚款；造成损失的，责令赔偿，情节严重的，取消考核认可的质量检验资格：
（一）未经考核合格或不按统一计划和授权范围，擅自进行产品质量检验并出具数据的；
（二）不按标准和国家有关规定抽取样品或返还样品的；
（三）伪造检验数据或结论的。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e3da6f85d14c_28 := scaledBand 1 3
theorem rule_e3da6f85d14c_28 (base paid : Nat) :
    check_e3da6f85d14c_28 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e3da6f85d14c_28 101 100, check_e3da6f85d14c_28 101 101, check_e3da6f85d14c_28 101 303, check_e3da6f85d14c_28 101 304, check_e3da6f85d14c_28 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文
第三十条　擅自转移、销毁、销售被登记保存的产品的，处以被登记保存产品总值一倍以上三倍以下的罚款；转移产品的，责令追回；销售产品的，没收违法所得。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_e3da6f85d14c_30 := scaledBand 1 3
theorem rule_e3da6f85d14c_30 (base paid : Nat) :
    check_e3da6f85d14c_30 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_e3da6f85d14c_30 101 100, check_e3da6f85d14c_30 101 101, check_e3da6f85d14c_30 101 303, check_e3da6f85d14c_30 101 304, check_e3da6f85d14c_30 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第二十八条　用人单位或者人力资源服务机构发布招聘信息应当包括用人单位基本情况、招聘人数、工作岗位、工作内容、工作地点、资格条件、用工类型、劳动报酬、福利待遇、社会保险、联系方式等，其内容应当真实、合法，不得发布虚假、误导性的信息。向社会公开发布招聘信息的，报名截止日期应当自招聘信息发布之日起不少于五日。
用人单位招聘人员应当依法提供平等的就业机会和公平的就业条件，不得设置含有民族、种族、性别、宗教信仰等方面内容的歧视性限制条件。
用人单位自主招用人员，符合建立劳动关系条件的，应当依法与劳动者订立劳动合同，并按照国家有关规定办理社会保险等相关手续。
数量下限 · 「不少于五日」
-/
def check_0d5e7ec4a0ea_28 := floorMet 5
theorem rule_0d5e7ec4a0ea_28 (actual : Nat) : check_0d5e7ec4a0ea_28 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_0d5e7ec4a0ea_28 4, check_0d5e7ec4a0ea_28 5, check_0d5e7ec4a0ea_28 6) = (false, true, true) := by decide

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文
第三十九条　县级以上人力资源社会保障行政部门依法对经营性人力资源服务机构实施监督检查，可以采取下列措施：
（一）进入被检查单位现场检查；
（二）询问有关人员，查阅服务台帐等服务信息档案；
（三）要求被检查单位提供与检查事项相关的文件资料，并作出解释和说明；
（四）采取记录、录音、录像、照相或者复制等方式收集有关情况和资料；
（五）法律、法规规定的其他检查措施。
县级以上人力资源社会保障行政部门实施监督检查时，监督检查人员不得少于二人，应当出示执法证件，并对被检查单位的商业秘密予以保密。
对人力资源社会保障行政部门依法进行的监督检查，被检查单位应当配合，如实提供相关资料和信息，不得隐瞒、拒绝、阻碍。
数量下限 · 「不得少于二人」
-/
def check_0d5e7ec4a0ea_39 := floorMet 2
theorem rule_0d5e7ec4a0ea_39 (actual : Nat) : check_0d5e7ec4a0ea_39 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_0d5e7ec4a0ea_39 1, check_0d5e7ec4a0ea_39 2, check_0d5e7ec4a0ea_39 3) = (false, true, true) := by decide

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文
第二十五条　常务委员会决定任免事项，应当经常务委员会全体组成人员过半数通过。
表决结果由会议主持人当场宣布。
过半数 · 「过半数」
-/
def check_c57462ae784f_25 := moreThanHalf
theorem rule_c57462ae784f_25 (total yes : Nat) :
    check_c57462ae784f_25 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_c57462ae784f_25 6 3, check_c57462ae784f_25 6 4, check_c57462ae784f_25 5 3, check_c57462ae784f_25 5 6, check_c57462ae784f_25 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文
第九条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常务委员会组成人员可以通过网络视频方式出席会议。
过半数 · 「过半数」
-/
def check_52d9ef2a5f71_9 := moreThanHalf
theorem rule_52d9ef2a5f71_9 (total yes : Nat) :
    check_52d9ef2a5f71_9 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_52d9ef2a5f71_9 6 3, check_52d9ef2a5f71_9 6 4, check_52d9ef2a5f71_9 5 3, check_52d9ef2a5f71_9 5 6, check_52d9ef2a5f71_9 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b6c278f3b97
原文
第四十九条　常务委员会会议表决的事项，由全体组成人员过半数[赞成的即获]{.mark}通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_52d9ef2a5f71_49 := moreThanHalf
theorem rule_52d9ef2a5f71_49 (total yes : Nat) :
    check_52d9ef2a5f71_49 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_52d9ef2a5f71_49 6 3, check_52d9ef2a5f71_49 6 4, check_52d9ef2a5f71_49 5 3, check_52d9ef2a5f71_49 5 6, check_52d9ef2a5f71_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文
第六条　省人民代表大会会议有三分之二以上的代表出席，始得举行。
比例下限 · 「三分之二以上」
-/
def check_39dd36ea59f5_6 := fractionMin 2 3
theorem rule_39dd36ea59f5_6 (total part : Nat) :
    check_39dd36ea59f5_6 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_39dd36ea59f5_6 3 1, check_39dd36ea59f5_6 3 2, check_39dd36ea59f5_6 3 3, check_39dd36ea59f5_6 0 0, check_39dd36ea59f5_6 3 4) =
    (false, true, true, false, false) := by decide

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文
第十二条　主席团主持省人民代表大会会议。
主席团的决定，由主席团全体成员的过半数通过。
过半数 · 「过半数」
-/
def check_39dd36ea59f5_12 := moreThanHalf
theorem rule_39dd36ea59f5_12 (total yes : Nat) :
    check_39dd36ea59f5_12 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_39dd36ea59f5_12 6 3, check_39dd36ea59f5_12 6 4, check_39dd36ea59f5_12 5 3, check_39dd36ea59f5_12 5 6, check_39dd36ea59f5_12 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文
第二十七条　代表向省人民代表大会以书面形式提出的对各方面工作的建议、批评和意见，由常务委员会代表工作机构交由有关机关、组织研究办理，并负责在交办之日起三个月内，至迟不得超过六个月，予以答复。代表对答复不满意的，可以提出意见，由常务委员会代表工作机构交由有关机关、组织或者其上级机关、组织再作研究处理，并负责答复。
数量上限 · 「不得超过六个月」
-/
def check_39dd36ea59f5_27 := ceilingMet 6
theorem rule_39dd36ea59f5_27 (actual : Nat) : check_39dd36ea59f5_27 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_39dd36ea59f5_27 5, check_39dd36ea59f5_27 6, check_39dd36ea59f5_27 7) = (true, true, false) := by decide

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文
第五十五条　大会全体会议表决议案，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
会议表决时，代表可以表示赞成，可以表示反对，也可以表示弃权。
过半数 · 「过半数」
-/
def check_39dd36ea59f5_55 := moreThanHalf
theorem rule_39dd36ea59f5_55 (total yes : Nat) :
    check_39dd36ea59f5_55 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_39dd36ea59f5_55 6 3, check_39dd36ea59f5_55 6 4, check_39dd36ea59f5_55 5 3, check_39dd36ea59f5_55 5 6, check_39dd36ea59f5_55 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文
第十二条　村民委员会、居民委员会和乡镇、街道的人民调解委员会每届任期三年。企业事业单位的人民调解委员会任期由设立的单位确定，但每届任期不得低于三年。
人民调解委员会成员需要调整、补充的，由产生单位决定或者组织补选、补聘。
数量下限 · 「不得低于三年」
-/
def check_5f75d21c9deb_12 := floorMet 3
theorem rule_5f75d21c9deb_12 (actual : Nat) : check_5f75d21c9deb_12 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_5f75d21c9deb_12 2, check_5f75d21c9deb_12 3, check_5f75d21c9deb_12 4) = (false, true, true) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第六条　经营者进行价格活动，享有下列权利：
（一）自主制定属于市场调节的价格；
（二）在政府指导价规定的幅度内制定具体价格；
（三）制定属于政府指导价、政府定价产品范围内的新产品的试销价格，但特定产品除外；
（四）投诉、举报、控告侵犯其依法自主定价权利的行为；
（五）对政府指导价和政府定价提出调整建议；
（六）向价格主管部门和其他有关部门了解有关价格政策以及相关信息。
经营者制定前款第三项规定的新产品试销价格，应当按照价格管理权限向价格主管部门备案。试销价格的期限不超过两年。特定产品的范围按照国家和省价格主管部门规定执行。
数量上限 · 「不超过两年」
-/
def check_1a4f310e09fc_6 := ceilingMet 2
theorem rule_1a4f310e09fc_6 (actual : Nat) : check_1a4f310e09fc_6 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_1a4f310e09fc_6 1, check_1a4f310e09fc_6 2, check_1a4f310e09fc_6 3) = (true, true, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第二十二条　列入成本监审目录管理的商品和服务项目，未进行成本监审的，不得制定或者调整价格。
成本监审报告形成前确需进行生产经营的，经省人民政府批准，省价格主管部门和其他有关部门可以制定试行价格。试行价格期限不得超过二年。
数量上限 · 「不得超过二年」
-/
def check_1a4f310e09fc_22 := ceilingMet 2
theorem rule_1a4f310e09fc_22 (actual : Nat) : check_1a4f310e09fc_22 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_1a4f310e09fc_22 1, check_1a4f310e09fc_22 2, check_1a4f310e09fc_22 3) = (true, true, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第四十四条　价格主管部门执法人员应当依照法定程序进行价格监督检查，遵守下列规定：
（一）执法人数不得少于两人；
（二）规范着装，佩戴执法标志，出示执法证件；
（三）与当事人有直接利害关系的，应当回避；
（四）不得泄露当事人的商业秘密；
（五）法律法规规定的其他相关事项。
数量下限 · 「不得少于两人」
-/
def check_1a4f310e09fc_44 := floorMet 2
theorem rule_1a4f310e09fc_44 (actual : Nat) : check_1a4f310e09fc_44 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_1a4f310e09fc_44 1, check_1a4f310e09fc_44 2, check_1a4f310e09fc_44 3) = (false, true, true) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第五十条　经营者违反本条例第八条明码标价规定的，由价格主管部门责令改正，没收违法所得，可以并处五千元以下罚款。
罚款上限 · 「五千元以下罚款」
-/
def check_1a4f310e09fc_50 := ceilingMet 500000
theorem rule_1a4f310e09fc_50 (actual : Nat) : check_1a4f310e09fc_50 actual = true ↔ actual - 500000 = 0 :=
  ceiling_excess 500000 actual
example : (check_1a4f310e09fc_50 499999, check_1a4f310e09fc_50 500000, check_1a4f310e09fc_50 500001) = (true, true, false) := by decide

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文
第五十七条　行业组织违反本条例第十七条第二款第三项规定，组织经营者相互串通，操纵市场价格或者推动商品价格过快、过高上涨的，可以处五十万元以下罚款，情节严重的，由登记管理机关依法撤销登记。
罚款上限 · 「五十万元以下罚款」
-/
def check_1a4f310e09fc_57 := ceilingMet 50000000
theorem rule_1a4f310e09fc_57 (actual : Nat) : check_1a4f310e09fc_57 actual = true ↔ actual - 50000000 = 0 :=
  ceiling_excess 50000000 actual
example : (check_1a4f310e09fc_57 49999999, check_1a4f310e09fc_57 50000000, check_1a4f310e09fc_57 50000001) = (true, true, false) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第九条　企业方、职工方协商代表人数应当对等，每一方至少三人，并各确定一名首席代表。协商代表具体人数由双方协商确定。
协商双方可以聘请专业人士作为本方代表，但人数不得超过本方代表人数的三分之一，首席代表应当从本企业内产生。
县级以上地方、产业工会聘请的专职集体协商指导员可以作为职工方协商代表参加工资集体协商。
数量下限 · 「至少三人」
-/
def check_99a20e2e8c05_9 := floorMet 3
theorem rule_99a20e2e8c05_9 (actual : Nat) : check_99a20e2e8c05_9 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_99a20e2e8c05_9 2, check_99a20e2e8c05_9 3, check_99a20e2e8c05_9 4) = (false, true, true) := by decide

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文
第四十一条　开展区域性行业性工资集体协商形成的工资专项集体合同草案，应当提交区域、行业职工代表大会审议通过。尚未建立区域、行业职工代表大会制度的，应当分别经各成员企业半数以上职工通过。通过的工资专项集体合同由双方首席代表签字。
比例下限 · 「半数以上」
-/
def check_99a20e2e8c05_41 := fractionMin 1 2
theorem rule_99a20e2e8c05_41 (total part : Nat) :
    check_99a20e2e8c05_41 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_99a20e2e8c05_41 2 0, check_99a20e2e8c05_41 2 1, check_99a20e2e8c05_41 2 2, check_99a20e2e8c05_41 0 0, check_99a20e2e8c05_41 2 3) =
    (false, true, true, false, false) := by decide

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文
第七条　〔代表人数〕实行职工代表大会或者职工大会形式民主管理的企业，根据职工人数确定召开职工代表大会或者职工大会。企业召开职工代表大会的，职工代表人数按照不少于全体职工人数的5%确定，最少不低于三十人；职工代表人数超过一百人的，超出的代表人数由企业与工会协商确定。
数量下限 · 「不低于三十人」
-/
def check_e69b71c6de7d_7 := floorMet 30
theorem rule_e69b71c6de7d_7 (actual : Nat) : check_e69b71c6de7d_7 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_e69b71c6de7d_7 29, check_e69b71c6de7d_7 30, check_e69b71c6de7d_7 31) = (false, true, true) := by decide

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文
第十一条　〔职代会召开〕职工代表大会或者职工大会每年至少召开一次。职工代表大会或者职工大会应当有三分之二以上的职工代表或者职工出席，方可召开。职工代表按照基层选举单位组成代表团（组）。职工代表大会可以设主席团，主席团成员由企业工会与职工代表各团（组）协商提出候选人名单，经职工代表大会预备会议表决通过。主席团成员中，工人、技术人员、销售人员、基层管理人员不少于50%。经企业工会、企业经营者或者三分之一以上职工代表提议，可以临时召开职工代表大会。
比例下限 · 「三分之二以上」
-/
def check_e69b71c6de7d_11 := fractionMin 2 3
theorem rule_e69b71c6de7d_11 (total part : Nat) :
    check_e69b71c6de7d_11 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_e69b71c6de7d_11 3 1, check_e69b71c6de7d_11 3 2, check_e69b71c6de7d_11 3 3, check_e69b71c6de7d_11 0 0, check_e69b71c6de7d_11 3 4) =
    (false, true, true, false, false) := by decide

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文
第十四条　〔表决方式〕职工代表大会或者职工大会选举和表决相关事项，采用无记名投票的方式分项表决，经全体职工代表或者全体职工的过半数通过。
过半数 · 「过半数」
-/
def check_e69b71c6de7d_14 := moreThanHalf
theorem rule_e69b71c6de7d_14 (total yes : Nat) :
    check_e69b71c6de7d_14 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e69b71c6de7d_14 6 3, check_e69b71c6de7d_14 6 4, check_e69b71c6de7d_14 5 3, check_e69b71c6de7d_14 5 6, check_e69b71c6de7d_14 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文
第十九条　〔程序规定〕选举、罢免、补选职工代表，应当召开职工会议或者选区职工会议，经全体职工或者选区职工的过半数通过。
过半数 · 「过半数」
-/
def check_e69b71c6de7d_19 := moreThanHalf
theorem rule_e69b71c6de7d_19 (total yes : Nat) :
    check_e69b71c6de7d_19 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_e69b71c6de7d_19 6 3, check_e69b71c6de7d_19 6 4, check_e69b71c6de7d_19 5 3, check_e69b71c6de7d_19 5 6, check_e69b71c6de7d_19 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文
第九条　已建立工会的企业职工一方首席代表由工会主席或者工会主席书面委托的代表担任，其他代表由工会组织全体职工民主推举产生。
未建立工会的企业，企业职工一方代表由地方工会或者产业工会指导职工民主推举产生，并须得到半数以上职工的同意。首席代表由参加协商的代表推举产生。
职工协商代表的任期与集体合同的期限相同。职工协商代表应当真实反映职工一方意愿，维护职工一方合法权益，接受职工咨询和监督。
比例下限 · 「半数以上」
-/
def check_2ad3164c83ee_9 := fractionMin 1 2
theorem rule_2ad3164c83ee_9 (total part : Nat) :
    check_2ad3164c83ee_9 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 2 * part = 0 :=
  fraction_min_gap 1 2 total part
example : (check_2ad3164c83ee_9 2 0, check_2ad3164c83ee_9 2 1, check_2ad3164c83ee_9 2 2, check_2ad3164c83ee_9 0 0, check_2ad3164c83ee_9 2 3) =
    (false, true, true, false, false) := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文
第十七条　经双方代表协商一致的集体合同草案，应当提交职工代表大会或者全体职工讨论，职工代表或者全体职工的三分之二以上同意即获通过；未获通过的草案，由双方代表重新协商修改后，再次提交职工代表大会或者全体职工讨论表决。
表决通过的集体合同，由双方首席代表签字。
比例下限 · 「三分之二以上」
-/
def check_2ad3164c83ee_17 := fractionMin 2 3
theorem rule_2ad3164c83ee_17 (total part : Nat) :
    check_2ad3164c83ee_17 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_2ad3164c83ee_17 3 1, check_2ad3164c83ee_17 3 2, check_2ad3164c83ee_17 3 3, check_2ad3164c83ee_17 0 0, check_2ad3164c83ee_17 3 4) =
    (false, true, true, false, false) := by decide

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文
第二十二条　集体合同期满前，双方应当提前六十日协商续订集体合同。
续订集体合同按本条例签订合同的程序规定办理。
提前量 · 「提前六十日」
-/
def check_2ad3164c83ee_22 := leadDifference 60
theorem rule_2ad3164c83ee_22 (actual : Nat) : check_2ad3164c83ee_22 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_2ad3164c83ee_22 59, check_2ad3164c83ee_22 60, check_2ad3164c83ee_22 61) = (-1, 0, 1) := by decide

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文
第四十一条　科技成果完成单位未规定、也未与科技人员约定奖励和报酬的方式和数额的，按照下列标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬：
(一)将该项职务科技成果转让、许可给他人实施的，从该项科技成果转让净收入或者许可净收入中提取不低于百分之八十的比例；
(二)利用该项职务科技成果作价投资的，从该项科技成果形成的股份或者出资比例中提取不低于百分之八十的比例；
(三)将该项职务科技成果自行实施或者与他人合作实施的，应当在实施转化成功投产后连续三至五年，每年从实施该项科技成果的营业利润中提取不低于百分之十的比例。
国有企业、事业单位依照本条例规定对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，但不受当年本单位工资总额限制、不纳入本单位工资总额基数。
比例下限 · 「不低于百分之十」
-/
def check_5ca6a00e416d_41 := fractionMin 10 100
theorem rule_5ca6a00e416d_41 (total part : Nat) :
    check_5ca6a00e416d_41 total part = true ↔ 0 < total ∧ part ≤ total ∧ 10 * total - 100 * part = 0 :=
  fraction_min_gap 10 100 total part
example : (check_5ca6a00e416d_41 100 9, check_5ca6a00e416d_41 100 10, check_5ca6a00e416d_41 100 11, check_5ca6a00e416d_41 0 0, check_5ca6a00e416d_41 100 101) =
    (false, true, true, false, false) := by decide

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文
第四十八条　违反本条例规定，在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉、诈骗钱财、非法牟利的，由政府有关部门依照管理职责责令改正，取消该奖励和荣誉称号，处以十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款。给他人造成经济损失的，依法承担民事赔偿责任。构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_5ca6a00e416d_48 := scaledBand 1 3
theorem rule_5ca6a00e416d_48 (base paid : Nat) :
    check_5ca6a00e416d_48 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5ca6a00e416d_48 101 100, check_5ca6a00e416d_48 101 101, check_5ca6a00e416d_48 101 303, check_5ca6a00e416d_48 101 304, check_5ca6a00e416d_48 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文
第四十九条　科技成果转化专业服务机构及其从业人员违反本条例规定，故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由政府有关部门依照管理职责责令改正，处以十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；情节严重的，由工商行政管理部门依法吊销营业执照。给他人造成经济损失的，依法承担民事赔偿责任。构成犯罪的，依法追究刑事责任。
科技成果转化专业服务机构及其从业人员违反本条例规定泄露国家秘密或者当事人的商业秘密的，依照有关法律、行政法规的规定承担相应的法律责任。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_5ca6a00e416d_49 := scaledBand 1 3
theorem rule_5ca6a00e416d_49 (base paid : Nat) :
    check_5ca6a00e416d_49 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_5ca6a00e416d_49 101 100, check_5ca6a00e416d_49 101 101, check_5ca6a00e416d_49 101 303, check_5ca6a00e416d_49 101 304, check_5ca6a00e416d_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第三十九条　违反本条例规定，未取得省级保健用品行政主管部门核发的生产批准证明文件生产保健用品的，由县级以上食品药品监督管理部门没收违法生产的产品和违法所得，并处违法生产的产品货值金额二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_96f5d98f296a_39 := scaledBand 2 5
theorem rule_96f5d98f296a_39 (base paid : Nat) :
    check_96f5d98f296a_39 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_96f5d98f296a_39 101 201, check_96f5d98f296a_39 101 202, check_96f5d98f296a_39 101 505, check_96f5d98f296a_39 101 506, check_96f5d98f296a_39 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第四十六条　违反本条例规定，保健用品经营者销售未经注册、不合格、过期、失效以及无生产厂家、无合格证明、无生产日期和有效期的保健用品的，由县级以上食品药品监督管理部门责令停止销售，没收销售物品和违法所得；情节严重的，处货值金额二倍以上五倍以下罚款。
倍数罚款 · 「二倍以上五倍以下罚款」
-/
def check_96f5d98f296a_46 := scaledBand 2 5
theorem rule_96f5d98f296a_46 (base paid : Nat) :
    check_96f5d98f296a_46 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_96f5d98f296a_46 101 201, check_96f5d98f296a_46 101 202, check_96f5d98f296a_46 101 505, check_96f5d98f296a_46 101 506, check_96f5d98f296a_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文
第五十条　违反本条例规定，保健用品生产经营企业对保健功效不确、人体有严重不良反应或者其他原因危害人体健康的保健用品，应当召回而不召回或者继续出售的，由县级以上食品药品监督管理部门责令停止生产销售，没收有害产品和违法所得，按保健用品货值金额处三倍以上五倍以下罚款，并由省食品药品监督管理部门吊销保健用品生产批准证书。
倍数罚款 · 「三倍以上五倍以下罚款」
-/
def check_96f5d98f296a_50 := scaledBand 3 5
theorem rule_96f5d98f296a_50 (base paid : Nat) :
    check_96f5d98f296a_50 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_96f5d98f296a_50 101 302, check_96f5d98f296a_50 101 303, check_96f5d98f296a_50 101 505, check_96f5d98f296a_50 101 506, check_96f5d98f296a_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文
第三十四条　公共体育设施开放时间应当符合国家有关规定，与当地公民的工作、学习时间适当错开，并在全民健身日、国家法定节假日、公休日、学校寒暑假期间延长开放时间。
不需要增加投入和提供专门服务的公共体育设施，应当全天开放。
公共体育设施因维修、保养、赛事活动等原因需要暂时停止开放的，应当提前七日向社会公示停止开放原因和时间。涉及重大安全隐患整改等紧急情况除外。
提前量 · 「提前七日」
-/
def check_754ec10b081f_34 := leadDifference 7
theorem rule_754ec10b081f_34 (actual : Nat) : check_754ec10b081f_34 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_754ec10b081f_34 6, check_754ec10b081f_34 7, check_754ec10b081f_34 8) = (-1, 0, 1) := by decide

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文
第二十四条　公共文化设施管理单位应当建立服务项目、服务内容、服务标准、开放时间等公示制度；公共文化设施因维修等原因需要暂时停止开放，应当提前七日向公众公告，因突发性原因需要暂时停止开放的除外。
公共文化设施开放时间应当与公众工作时间、学习时间适当错开；学生寒暑假期间，公共文化设施应当适当延长开放时间。
承担基本公共文化服务的公益性文化单位应当在公休日开放，在其他国家法定节假日应当安排适当的开放时间。
提前量 · 「提前七日」
-/
def check_4856bd18d1e6_24 := leadDifference 7
theorem rule_4856bd18d1e6_24 (actual : Nat) : check_4856bd18d1e6_24 actual = 0 ↔ actual = 7 :=
  lead_exact 7 actual
example : (check_4856bd18d1e6_24 6, check_4856bd18d1e6_24 7, check_4856bd18d1e6_24 8) = (-1, 0, 1) := by decide

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文
第四十九条　违反本条例规定，公共文化设施管理单位有下列行为之一的，由其主管部门或者价格主管部门责令限期改正，没收违法所得，违法所得五千元以上的，并处违法所得两倍以上五倍以下罚款；没有违法所得或者违法所得五千元以下的，可以处一万元以下的罚款；对直接负责的主管人员和其他直接责任人员，依法给予政务处分：
（一）开展与公共文化设施功能、用途不符的服务活动的；
（二）对应当免费开放的公共文化设施收费或者变相收费的；
（三）收取费用未用于公共文化设施的维护、管理和事业发展，挪作他用的。
倍数罚款 · 「两倍以上五倍以下罚款」
-/
def check_4856bd18d1e6_49 := scaledBand 2 5
theorem rule_4856bd18d1e6_49 (base paid : Nat) :
    check_4856bd18d1e6_49 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 3 * base :=
  scaled_offset 2 5 base paid (by decide)
example : (check_4856bd18d1e6_49 101 201, check_4856bd18d1e6_49 101 202, check_4856bd18d1e6_49 101 505, check_4856bd18d1e6_49 101 506, check_4856bd18d1e6_49 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文
第十三条　规划和新建村镇、开发区、学校、货物集散地、商业网点、农贸市场等，其外缘与公路建筑控制区边界外缘的距离，国道、省道不少于50米，县道、乡道不少于20米，并尽可能在公路一侧建设。
数量下限 · 「不少于50米」
-/
def check_d932bb9df816_13 := floorMet 50
theorem rule_d932bb9df816_13 (actual : Nat) : check_d932bb9df816_13 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_d932bb9df816_13 49, check_d932bb9df816_13 50, check_d932bb9df816_13 51) = (false, true, true) := by decide

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文
第三十四条　在公路上增设或者改造平面交叉道口的，应当按照管理权限报经批准。属于收费公路的，应当征求收费公路经营企业的意见。
增设或者改造平面交叉道口，应当满足视距要求，按照公路工程技术标准和批准的设计图纸修建。平面交叉道口与公路搭接不少于100米长路段的路面应当采取硬化措施，并在距离平面交叉道口30米至50米处的公路两侧设置警告标志。
数量下限 · 「不少于100米」
-/
def check_d932bb9df816_34 := floorMet 100
theorem rule_d932bb9df816_34 (actual : Nat) : check_d932bb9df816_34 actual = true ↔ 100 - actual = 0 :=
  floor_gap 100 actual
example : (check_d932bb9df816_34 99, check_d932bb9df816_34 100, check_d932bb9df816_34 101) = (false, true, true) := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文
第十一条　公路两侧边沟（截水沟、坡脚护坡道，下同）外缘起不少于一米的土地为公路用地。公路用地按公路的技术等级确定，具体标准为：
（一）高速公路、一级公路不少于三米；
（二）二级公路不少于二米；
（三）三级及三级以下公路不少于一米。
新建、改建、扩建公路项目用地，建设单位应当依法办理建设用地手续；已建成的公路未确定公路用地权属的，由县级以上人民政府组织有关部门调查核实，确认公路用地权属，依法申请办理不动产登记。
公路用地确权后，国道、省道、县道由县级以上公路管理机构负责埋设界桩；乡道由乡（镇）人民政府负责埋设界桩；新建、改建、扩建公路由建设单位负责埋设界桩。
数量下限 · 「不少于三米」
-/
def check_ac112346eb59_11 := floorMet 3
theorem rule_ac112346eb59_11 (actual : Nat) : check_ac112346eb59_11 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_ac112346eb59_11 2, check_ac112346eb59_11 3, check_ac112346eb59_11 4) = (false, true, true) := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文
第二十七条　公路建筑控制区的范围由县级以上人民政府根据保障公路运行安全和节约用地的原则，自公路两侧边沟外缘起，按照下列规定划定：
（一）国道平川地区不少于二十米，山区不少于十五米，临砭、临江河路段一般不少于十米；
（二）省道平川地区不少于十五米，山区不少于十米，临砭、临江河路段一般不少于五米；
（三）县道平川地区不少于十米，山区不少于五米，临砭、临江河路段一般不少于三米；
（四）乡道平川地区不少于五米，山区不少于三米，临砭、临江河路段一般不少于二米。
公路建筑控制区范围划定后，由县级以上人民政府予以公告。公路建筑控制区范围内土地的权属不变。
数量下限 · 「不少于二十米」
-/
def check_ac112346eb59_27 := floorMet 20
theorem rule_ac112346eb59_27 (actual : Nat) : check_ac112346eb59_27 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_ac112346eb59_27 19, check_ac112346eb59_27 20, check_ac112346eb59_27 21) = (false, true, true) := by decide

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文
第三十一条　规划和新建、扩建村镇、经济开发区、商业街等规模性建设，不得沿公路两侧对应进行。确需顺沿公路建设的，应当选择公路一侧进行，其建筑物边缘与公路边沟外缘的距离为：国道平川地区不少于八十米，山区不少于三十米；省道平川地区不少于五十米，山区不少于二十米；县道、乡道不少于二十米。
数量下限 · 「不少于八十米」
-/
def check_ac112346eb59_31 := floorMet 80
theorem rule_ac112346eb59_31 (actual : Nat) : check_ac112346eb59_31 actual = true ↔ 80 - actual = 0 :=
  floor_gap 80 actual
example : (check_ac112346eb59_31 79, check_ac112346eb59_31 80, check_ac112346eb59_31 81) = (false, true, true) := by decide

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文
第三十七条　养老机构因变更或者终止等原因暂停、终止服务的，应当提前六十日书面通知老年人或者其代理人，并书面告知原备案的民政部门。老年人需要安置的，养老机构应当根据服务合同约定与老年人或者其代理人协商确定安置事宜。民政部门应当为养老机构妥善安置老年人提供帮助。
提前量 · 「提前六十日」
-/
def check_a2b3d4085241_37 := leadDifference 60
theorem rule_a2b3d4085241_37 (actual : Nat) : check_a2b3d4085241_37 actual = 0 ↔ actual = 60 :=
  lead_exact 60 actual
example : (check_a2b3d4085241_37 59, check_a2b3d4085241_37 60, check_a2b3d4085241_37 61) = (-1, 0, 1) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第十二条　出租汽车经营权使用期限不少于六年，不超过十二年。
数量下限 · 「不少于六年」
-/
def check_10a1aa0ae19d_12 := floorMet 6
theorem rule_10a1aa0ae19d_12 (actual : Nat) : check_10a1aa0ae19d_12 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_10a1aa0ae19d_12 5, check_10a1aa0ae19d_12 6, check_10a1aa0ae19d_12 7) = (false, true, true) := by decide

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文
第五十条　违反本条例规定，非法转让出租汽车经营权的，由出租汽车行业管理机构没收非法所得，并对转让人处以非法所得一倍以上三倍以下的罚款。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_10a1aa0ae19d_50 := scaledBand 1 3
theorem rule_10a1aa0ae19d_50 (base paid : Nat) :
    check_10a1aa0ae19d_50 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_10a1aa0ae19d_50 101 100, check_10a1aa0ae19d_50 101 101, check_10a1aa0ae19d_50 101 303, check_10a1aa0ae19d_50 101 304, check_10a1aa0ae19d_50 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d0b106e1
原文
第二十一条　劳动监察可以采用日常检查、专项检查、年度检查和案件专查等方式进行。
除国家和本省另有规定外，对同一单位的日常检查每年不得超过两次，专项检查每年不得超过一次。
数量上限 · 「不得超过两次」
-/
def check_f5b1dab6d0c9_21 := ceilingMet 2
theorem rule_f5b1dab6d0c9_21 (actual : Nat) : check_f5b1dab6d0c9_21 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f5b1dab6d0c9_21 1, check_f5b1dab6d0c9_21 2, check_f5b1dab6d0c9_21 3) = (true, true, false) := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第二十二条　保护规划和保护方案报送审批前，组织编制机关应当将草案公示，广泛征求有关部门、专家和公众的意见，公示时间不少于三十日；必要时，可以举行听证。
保护规划和保护方案报送审批文件中应当附具意见采纳情况及理由；经听证的，还应当附具听证笔录。
数量下限 · 「不少于三十日」
-/
def check_d3e0ed22b841_22 := floorMet 30
theorem rule_d3e0ed22b841_22 (actual : Nat) : check_d3e0ed22b841_22 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_d3e0ed22b841_22 29, check_d3e0ed22b841_22 30, check_d3e0ed22b841_22 31) = (false, true, true) := by decide

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文
第三十四条　审批本条例第三十三条规定的建设活动，审批机关应当组织专家论证，并将审批事项予以公示，征求公众意见，告知利害关系人有要求举行听证的权利。公示时间不得少于二十日。
利害关系人要求听证的，应当在公示期间提出，审批机关应当在公示期满后及时举行听证。
数量下限 · 「不得少于二十日」
-/
def check_d3e0ed22b841_34 := floorMet 20
theorem rule_d3e0ed22b841_34 (actual : Nat) : check_d3e0ed22b841_34 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_d3e0ed22b841_34 19, check_d3e0ed22b841_34 20, check_d3e0ed22b841_34 21) = (false, true, true) := by decide

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文
第四十五条　法人或者其他组织、个人未经登记，从事本条例第四条所规定司法鉴定业务的，省司法行政部门应当责令其停止司法鉴定活动，有违法所得的，没收违法所得，并处违法所得一倍以上三倍以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_081fce7e2528_45 := scaledBand 1 3
theorem rule_081fce7e2528_45 (base paid : Nat) :
    check_081fce7e2528_45 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_081fce7e2528_45 101 100, check_081fce7e2528_45 101 101, check_081fce7e2528_45 101 303, check_081fce7e2528_45 101 304, check_081fce7e2528_45 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省各级人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e549a38597aaf
原文
第二十三条　备案审查机构收到规范性文件以及对规范性文件提出的审查要求或者审查建议后，应当在三个月内提出审查意见。情况特殊的，可以适当延长审查期限，但一般不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_94ecc577ad9b_23 := ceilingMet 6
theorem rule_94ecc577ad9b_23 (actual : Nat) : check_94ecc577ad9b_23 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_94ecc577ad9b_23 5, check_94ecc577ad9b_23 6, check_94ecc577ad9b_23 7) = (true, true, false) := by decide

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文
第三十一条　国家建设项目的项目法人或者建设单位违反本条例规定，拒绝、拖延提供与审计事项有关资料的，或者提供的资料不真实、不完整的，或者拒绝、阻挠审计的，由审计机关责令改正，可以通报批评、给予警告；拒不改正的，对项目法人或者建设单位可以处五万元以下的罚款，对直接负责的主管人员和其他直接责任人员，可以处二万元以下的罚款，审计机关认为应当给予处分的，向有关主管机关、单位提出给予处分的建议；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_17f1625481ff_31 := ceilingMet 5000000
theorem rule_17f1625481ff_31 (actual : Nat) : check_17f1625481ff_31 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_17f1625481ff_31 4999999, check_17f1625481ff_31 5000000, check_17f1625481ff_31 5000001) = (true, true, false) := by decide

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文
第三十二条　国家建设项目的项目法人或者建设单位有违反国家规定的财务收支行为的，审计机关可以通报批评，给予警告；有违法所得的，没收违法所得，并处违法所得一倍以上五倍以下的罚款；没有违法所得的，可以处五万元以下的罚款；对直接负责的主管人员和其他直接责任人员，可以处二万元以下的罚款，审计机关认为应当给予处分的，向有关主管机关、单位提出给予处分的建议；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上五倍以下的罚款」
-/
def check_17f1625481ff_32 := scaledBand 1 5
theorem rule_17f1625481ff_32 (base paid : Nat) :
    check_17f1625481ff_32 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 4 * base :=
  scaled_offset 1 5 base paid (by decide)
example : (check_17f1625481ff_32 101 100, check_17f1625481ff_32 101 101, check_17f1625481ff_32 101 505, check_17f1625481ff_32 101 506, check_17f1625481ff_32 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文
第十六条　受让方因故不能按期交付出让金的，经出让方同意可以延期交付。但延长期不得超过三个月。延长期内受让方按同期人民银行的贷款利率向出让方支付利息。
数量上限 · 「不得超过三个月」
-/
def check_550fe6edd2e0_16 := ceilingMet 3
theorem rule_550fe6edd2e0_16 (actual : Nat) : check_550fe6edd2e0_16 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_550fe6edd2e0_16 2, check_550fe6edd2e0_16 3, check_550fe6edd2e0_16 4) = (true, true, false) := by decide

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文
第二十四条　违反本条例第十六条第三款规定的，由县级以上卫生健康主管部门责令改正，给予警告，可以并处三千元以下罚款。
罚款上限 · 「三千元以下罚款」
-/
def check_b07df037f05a_24 := ceilingMet 300000
theorem rule_b07df037f05a_24 (actual : Nat) : check_b07df037f05a_24 actual = true ↔ actual - 300000 = 0 :=
  ceiling_excess 300000 actual
example : (check_b07df037f05a_24 299999, check_b07df037f05a_24 300000, check_b07df037f05a_24 300001) = (true, true, false) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第二十一条　法规草案修改稿经各代表团审议，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
过半数 · 「过半数」
-/
def check_83bf6fcfef56_21 := moreThanHalf
theorem rule_83bf6fcfef56_21 (total yes : Nat) :
    check_83bf6fcfef56_21 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_83bf6fcfef56_21 6 3, check_83bf6fcfef56_21 6 4, check_83bf6fcfef56_21 5 3, check_83bf6fcfef56_21 5 6, check_83bf6fcfef56_21 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
数量下限 · 「不少于三十日」
-/
def check_83bf6fcfef56_34 := floorMet 30
theorem rule_83bf6fcfef56_34 (actual : Nat) : check_83bf6fcfef56_34 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_83bf6fcfef56_34 29, check_83bf6fcfef56_34 30, check_83bf6fcfef56_34 31) = (false, true, true) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第三十八条　法规草案审议稿经常务委员会会议审议后，常务委员会法制工作委员会根据常务委员会组成人员的审议意见进行修改，由法制委员会审议提出法规草案表决稿，经常务委员会主任会议讨论决定提请全体会议表决，由常务委员会全体组成人员的过半数通过。
法规草案表决稿交付常务委员会会议表决前，常务委员会主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
单独表决的条款经常务委员会会议表决后，常务委员会主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，也可以决定暂不付表决，交法制委员会、有关的专门委员会进一步审议。
过半数 · 「过半数」
-/
def check_83bf6fcfef56_38 := moreThanHalf
theorem rule_83bf6fcfef56_38 (total yes : Nat) :
    check_83bf6fcfef56_38 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_83bf6fcfef56_38 6 3, check_83bf6fcfef56_38 6 4, check_83bf6fcfef56_38 5 3, check_83bf6fcfef56_38 5 6, check_83bf6fcfef56_38 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第四十六条　省地方性法规解释草案表决稿由省人民代表大会常务委员会主任会议提请常务委员会全体会议表决，经常务委员会全体组成人员的过半数通过，由常务委员会发布公告予以公布。
过半数 · 「过半数」
-/
def check_83bf6fcfef56_46 := moreThanHalf
theorem rule_83bf6fcfef56_46 (total yes : Nat) :
    check_83bf6fcfef56_46 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_83bf6fcfef56_46 6 3, check_83bf6fcfef56_46 6 4, check_83bf6fcfef56_46 5 3, check_83bf6fcfef56_46 5 6, check_83bf6fcfef56_46 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第五十六条　省地方性法规应当明确规定施行日期。
省地方性法规涉及公民、法人和其他组织重大权益调整或者需要做必要实施准备工作的，从公布到施行的日期一般不少于三个月。
数量下限 · 「不少于三个月」
-/
def check_83bf6fcfef56_56 := floorMet 3
theorem rule_83bf6fcfef56_56 (actual : Nat) : check_83bf6fcfef56_56 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_83bf6fcfef56_56 2, check_83bf6fcfef56_56 3, check_83bf6fcfef56_56 4) = (false, true, true) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第七十五条　报请批准的设区的市地方性法规，列入省人民代表大会常务委员会会议议程的，应当将报请批准的设区的市地方性法规文本和说明等相关资料、省人民代表大会法制委员会审查意见的报告，印发省人民代表大会常务委员会会议。
省人民代表大会常务委员会会议审议报请批准的设区的市地方性法规时，设区的市人民代表大会常务委员会应当派有关负责人到会，回答询问。
经省人民代表大会常务委员会分组会议审议后，认为报请批准的设区的市地方性法规同宪法、法律、行政法规和省地方性法规不抵触的，由法制委员会提出批准决定草案，由常务委员会主任会议决定将批准决定草案提交常务委员会全体会议表决，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_83bf6fcfef56_75 := moreThanHalf
theorem rule_83bf6fcfef56_75 (total yes : Nat) :
    check_83bf6fcfef56_75 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_83bf6fcfef56_75 6 3, check_83bf6fcfef56_75 6 4, check_83bf6fcfef56_75 5 3, check_83bf6fcfef56_75 5 6, check_83bf6fcfef56_75 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文
第八十六条　依照本条例第八十四条第二款、第八十五条规定，提请省人民代表大会常务委员会裁决的，由省人民代表大会常务委员会法制工作委员会进行审查，提出意见，经法制委员会审议提出裁决决定草案，由常务委员会主任会议决定，列入常务委员会会议议程。裁决决定草案经常务委员会会议审议，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_83bf6fcfef56_86 := moreThanHalf
theorem rule_83bf6fcfef56_86 (total yes : Nat) :
    check_83bf6fcfef56_86 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_83bf6fcfef56_86 6 3, check_83bf6fcfef56_86 6 4, check_83bf6fcfef56_86 5 3, check_83bf6fcfef56_86 5 6, check_83bf6fcfef56_86 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文
第三十三条　地方金融监督管理部门实施现场检查可以依法采取下列措施：
（一）询问地方金融组织负责人及相关工作人员，要求其对检查事项作出说明；
（二）调取、查阅、复制与检查事项有关的文件资料和电子数据等，对可能被转移、隐匿或者毁损的文件资料、电子设备等先行登记保存；
（三）检查有关业务信息系统及数据；
（四）法律、行政法规以及国家规定的其他措施。
地方金融监督管理部门实施现场检查时，检查人员不得少于两人，并应当出示执法证件和执法文书。被检查单位和个人应当予以配合，如实说明有关情况并提供相关材料，不得拒绝、阻碍和隐瞒。
数量下限 · 「不得少于两人」
-/
def check_7c3dff007c0a_33 := floorMet 2
theorem rule_7c3dff007c0a_33 (actual : Nat) : check_7c3dff007c0a_33 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_7c3dff007c0a_33 1, check_7c3dff007c0a_33 2, check_7c3dff007c0a_33 3) = (false, true, true) := by decide

/- 《陕西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5084e9f15d5
原文
第四十七条　违反本条例第二十三条规定，侵占、损毁、损坏或者擅自移动地质灾害监测设施设备、警示标识的，由县级以上自然资源主管部门责令停止违法行为，限期恢复原状、赔偿损失或者采取补救措施，可以处五万元以下的罚款；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_370b732889c7_47 := ceilingMet 5000000
theorem rule_370b732889c7_47 (actual : Nat) : check_370b732889c7_47 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_370b732889c7_47 4999999, check_370b732889c7_47 5000000, check_370b732889c7_47 5000001) = (true, true, false) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第二十八条　公共供水实行特许经营制度。取得特许经营权的供水单位，应当具备下列条件：
（一）有稳定的供水水源；
（二）有符合设计要求的供水设施；
（三）供水水质符合国家生活饮用水卫生标准；
（四）有原水水质和供水水质检测能力；
（五）有卫生行政主管部门核发的卫生许可证；
（六）有合格的从业人员；
（七）有保证安全、稳定供水的规章制度；
（八）符合法律、法规规定的其他条件。
乡村集中供水为村民集体兴办自用的，参照前款条件执行。
公共供水不得擅自歇业、停业。确需歇业、停业的，应当提前三个月告知供水行政主管部门。
提前量 · 「提前三个月」
-/
def check_d676c5667999_28 := leadDifference 3
theorem rule_d676c5667999_28 (actual : Nat) : check_d676c5667999_28 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d676c5667999_28 2, check_d676c5667999_28 3, check_d676c5667999_28 4) = (-1, 0, 1) := by decide

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文
第三十六条　因检修、施工等原因需要临时停水的，供水单位应当提前24小时通知用水户；发现供水设施损坏或者遭到破坏等原因造成停水的，供水单位应当在2小时内组织抢修，必要时供水行政主管部门可以启动供水应急预案。
提前量 · 「提前24小时」
-/
def check_d676c5667999_36 := leadDifference 24
theorem rule_d676c5667999_36 (actual : Nat) : check_d676c5667999_36 actual = 0 ↔ actual = 24 :=
  lead_exact 24 actual
example : (check_d676c5667999_36 23, check_d676c5667999_36 24, check_d676c5667999_36 25) = (-1, 0, 1) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第二十条　城乡规划报送审批前，组织编制机关应当将城乡规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告的时间不得少于三十日。
数量下限 · 「不得少于三十日」
-/
def check_ec7ce2025d74_20 := floorMet 30
theorem rule_ec7ce2025d74_20 (actual : Nat) : check_ec7ce2025d74_20 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_ec7ce2025d74_20 29, check_ec7ce2025d74_20 30, check_ec7ce2025d74_20 31) = (false, true, true) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第四十条　建设工程规划许可证有效期限为一年。一年内未开工的，可以申请办理一次延期手续，延期最长不得超过六个月。
取得建设工程规划许可证后一年内未开工，又未办理延期手续的，或者超过批准的延期期限仍未开工的，建设工程规划许可证失效。
数量上限 · 「最长不得超过六个月」
-/
def check_ec7ce2025d74_40 := ceilingMet 6
theorem rule_ec7ce2025d74_40 (actual : Nat) : check_ec7ce2025d74_40 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_ec7ce2025d74_40 5, check_ec7ce2025d74_40 6, check_ec7ce2025d74_40 7) = (true, true, false) := by decide

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文
第四十八条　临时建设、临时用地的期限一般不超过二年；确需延期的，建设单位或者个人应当在期满三十日前，向原批准机关申请办理延期使用手续。
数量上限 · 「不超过二年」
-/
def check_ec7ce2025d74_48 := ceilingMet 2
theorem rule_ec7ce2025d74_48 (actual : Nat) : check_ec7ce2025d74_48 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ec7ce2025d74_48 1, check_ec7ce2025d74_48 2, check_ec7ce2025d74_48 3) = (true, true, false) := by decide

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文
第四十一条　市政公用设施发生故障时，设施维修单位必须在规定时限内修复，并在施工现场设置明显标志和安全防围设施，有关单位和个人应当予以配合，不得阻碍抢修作业。
需要封闭道路中断交通的，除紧急情况外，应当提前5日向社会公告。
提前量 · 「提前5日」
-/
def check_791e915abcf8_41 := leadDifference 5
theorem rule_791e915abcf8_41 (actual : Nat) : check_791e915abcf8_41 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_791e915abcf8_41 4, check_791e915abcf8_41 5, check_791e915abcf8_41 6) = (-1, 0, 1) := by decide

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文
第三十六条　出租人转让租赁期限未满的房屋，应当提前三个月书面通知承租人。如受让方为非承租人，出租人应当告知受让方出租事宜，原租赁合同继续有效。
提前量 · 「提前三个月」
-/
def check_08a127f5685d_36 := leadDifference 3
theorem rule_08a127f5685d_36 (actual : Nat) : check_08a127f5685d_36 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_08a127f5685d_36 2, check_08a127f5685d_36 3, check_08a127f5685d_36 4) = (-1, 0, 1) := by decide

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文
第四十二条　国家机关、社会保险经办机构及工作人员违反本条例，有下列行为之一的，按管理权限由有关机关或单位责令改正，并根据情节轻重对主要负责人和直接责任人给予行政处分；有违法所得的，没收违法所得，可以并处违法所得二倍以上三倍以下罚款：
（一）挪用、截留、侵占养老保险基金的；
（二）未将养老保险基金及其利息和所得收益全部存入养老保险基金专户的；
（三）用养老保险基金进行经营活动的；
（四）擅自改变企业和职工缴费基数或者缴费比例的；
（五）延期或者不按照规定支付基本养老保险金的；
（六）滥用职权、玩忽职守、徇私舞弊，给养老保险工作造成损失的。
倍数罚款 · 「二倍以上三倍以下罚款」
-/
def check_2445d4f8a228_42 := scaledBand 2 3
theorem rule_2445d4f8a228_42 (base paid : Nat) :
    check_2445d4f8a228_42 base paid = true ↔ 0 < base ∧ 2 * base ≤ paid ∧
      paid - 2 * base ≤ 1 * base :=
  scaled_offset 2 3 base paid (by decide)
example : (check_2445d4f8a228_42 101 201, check_2445d4f8a228_42 101 202, check_2445d4f8a228_42 101 303, check_2445d4f8a228_42 101 304, check_2445d4f8a228_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文
第五十二条　违反本条例第十八条第（一）项规定，实施毁林开垦、采石、采砂、采土，毁林采种或者违反操作技术规程采脂、挖笋、掘根、剥树皮、过度修枝等毁坏天然林及林地的行为，造成林木毁坏的，由县级以上林业行政主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数三倍的树木，处毁坏林木价值三倍以上五倍以下的罚款；造成林地毁坏的，由县级以上林业行政主管部门责令停止违法行为，限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
违反本条例第十八条第（五）项规定，在幼林地砍柴、毁苗、放牧造成林木毁坏的，由县级以上林业行政主管部门责令停止违法行为，限期在原地或者异地补种毁坏株数三倍的树木。
拒不补种树木或者补种不符合国家规定的，由县级以上林业行政主管部门组织代为补种，所需费用由违法者承担。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_06f6b2a2872b_52 := scaledBand 3 5
theorem rule_06f6b2a2872b_52 (base paid : Nat) :
    check_06f6b2a2872b_52 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_06f6b2a2872b_52 101 302, check_06f6b2a2872b_52 101 303, check_06f6b2a2872b_52 101 505, check_06f6b2a2872b_52 101 506, check_06f6b2a2872b_52 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文
第六十三条　生产经营单位违反本条例第三十二条第二款规定，未设置符合紧急疏散要求、标识明显、保持畅通的安全出口的，责令限期改正，处五万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处一万元以下的罚款；逾期未改正的，责令停产停业整顿；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下的罚款」
-/
def check_a97f9804cb12_63 := ceilingMet 5000000
theorem rule_a97f9804cb12_63 (actual : Nat) : check_a97f9804cb12_63 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_a97f9804cb12_63 4999999, check_a97f9804cb12_63 5000000, check_a97f9804cb12_63 5000001) = (true, true, false) := by decide

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文
第四十二条　违反本条例规定，有下列行为之一的，由县级以上宗教事务行政管理部门责令停止违法活动；有违法所得的，没收违法所得，可以处以违法所得一倍以上三倍以下的罚款：
（一）未取得宗教教职人员资格证书或者被取消宗教教职人员资格的人员主持宗教活动的；
（二）未经备案宗教教职人员擅自跨教务活动区域主持或者参与主持宗教活动的；
（三）宗教活动场所为非法敛财、利用封建迷信骗取钱财等违法活动提供便利条件的；
（四）在宗教活动场所外布道、传教的；
（五）擅自举办跨地区大型宗教活动的；
（六）未按照核准的招生对象、范围、学制和规模招生的；
（七）未按规定举办宗教教职人员培训班的。
违反前款第（二）项、第（五）项规定的，登记机关还可以责令该宗教团体、宗教活动场所撤换直接负责的主管人员。
倍数罚款 · 「一倍以上三倍以下的罚款」
-/
def check_c35710361adb_42 := scaledBand 1 3
theorem rule_c35710361adb_42 (base paid : Nat) :
    check_c35710361adb_42 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_c35710361adb_42 101 100, check_c35710361adb_42 101 101, check_c35710361adb_42 101 303, check_c35710361adb_42 101 304, check_c35710361adb_42 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文
第六十一条　协会、商会类组织违反本办法第五十四条第二款规定的，由登记管理机关给予警告，责令改正、退还所收取的费用，可以限期停止活动，并可以责令撤换直接负责的主管人员；情节严重的，予以撤销登记；有违法经营额或者违法所得的，予以没收，可以并处违法经营额一倍以上三倍以下或者违法所得三倍以上五倍以下的罚款；构成犯罪的，依法追究刑事责任。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_4bdb5d66fb2b_61 := scaledBand 3 5
theorem rule_4bdb5d66fb2b_61 (base paid : Nat) :
    check_4bdb5d66fb2b_61 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_4bdb5d66fb2b_61 101 302, check_4bdb5d66fb2b_61 101 303, check_4bdb5d66fb2b_61 101 505, check_4bdb5d66fb2b_61 101 506, check_4bdb5d66fb2b_61 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文
第九条　凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。条件不具备的地区的儿童，可以推迟到七周岁入学。
适龄儿童、少年免试入学。学校不得组织或者变相组织入学考试，不得将外语、奥数等各种竞赛、等级考试成绩作为入学条件。
年满周岁 · 「年满六周岁」
-/
def check_d267e6151080_9 := floorMet 6
theorem rule_d267e6151080_9 (actual : Nat) : check_d267e6151080_9 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_d267e6151080_9 5, check_d267e6151080_9 6, check_d267e6151080_9 7) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文
第二十九条　在本级人民代表大会闭会期间，代表执行职务的时间，省人民代表大会代表每年不少于二十天，设区的市人民代表大会代表每年不少于十五天，县、乡两级人民代表大会代表每年不少于十天。
数量下限 · 「不少于二十天」
-/
def check_b2b4f1052571_29 := floorMet 20
theorem rule_b2b4f1052571_29 (actual : Nat) : check_b2b4f1052571_29 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_b2b4f1052571_29 19, check_b2b4f1052571_29 20, check_b2b4f1052571_29 21) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文
第七条　农村土地承包方案，应当依法经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，并向全体村民公示，公示期不得少于十五日。对于因村民居住分散或者人户分离等原因无法集中公示的，发包方应当采取其他方式告知，保障有关人员的知情权。
数量下限 · 「不得少于十五日」
-/
def check_f9e96bf302b1_7 := floorMet 15
theorem rule_f9e96bf302b1_7 (actual : Nat) : check_f9e96bf302b1_7 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_f9e96bf302b1_7 14, check_f9e96bf302b1_7 15, check_f9e96bf302b1_7 16) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文
第十五条　下列土地应当用于调整承包土地或者承包给新增人口：
（一）集体经济组织依法预留的机动地；
（二）集体经济组织通过依法开垦、复垦等方式增加的；
（三）发包方依法收回的和承包方依法、自愿交回的。
前款所列土地尚未用于调整承包土地或者发包给新增人口的，流转期不得超过五年。
数量上限 · 「不得超过五年」
-/
def check_f9e96bf302b1_15 := ceilingMet 5
theorem rule_f9e96bf302b1_15 (actual : Nat) : check_f9e96bf302b1_15 actual = true ↔ actual - 5 = 0 :=
  ceiling_excess 5 actual
example : (check_f9e96bf302b1_15 4, check_f9e96bf302b1_15 5, check_f9e96bf302b1_15 6) = (true, true, false) := by decide

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文
第三十二条　三个以上的农民专业合作社在自愿的基础上，可以出资设立农民专业合作社联合社。农民专业合作社联合社的设立或者加入，应当由本社成员表决权总数的三分之二以上通过。章程对表决权数有较高规定的，从其规定。
农民专业合作社联合社依照《中华人民共和国农民专业合作社法》进行登记，取得法人资格，领取营业执照，登记类型为农民专业合作社联合社。
农民专业合作社联合社应当有自己的名称、组织机构和住所，由联合社全体成员制定并承认的章程，以及符合章程规定的成员出资。
农民专业合作社联合社应当按照法律和章程的规定，开展生产经营活动，并享受农民专业合作社的相关优惠政策。
比例下限 · 「三分之二以上」
-/
def check_b9076149f48b_32 := fractionMin 2 3
theorem rule_b9076149f48b_32 (total part : Nat) :
    check_b9076149f48b_32 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_b9076149f48b_32 3 1, check_b9076149f48b_32 3 2, check_b9076149f48b_32 3 3, check_b9076149f48b_32 0 0, check_b9076149f48b_32 3 4) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文
第十六条　从事动物运输的单位、个人以及车辆，应当向所在地县级农业农村行政主管部门备案，建立健全运输台账，详细记录检疫证明编号、畜禽名称、畜禽数量、运输时间、启运地点、到达地点、运输路线、车辆清洗、消毒以及运输活动中死亡、染疫或者疑似染疫畜禽的处置等信息。道路运输动物的车辆应当符合国家有关规定。跨省运输畜禽的备案车辆卫星定位系统相关信息记录保存期限不得少于二个月。
动物、动物产品承运人应当验明托运人提供的检疫证明，并按照检疫证明规定的时间运抵目的地，中途不得转运、销售或者更换动物、动物产品。
邮政企业、快递企业应当依法验视寄递的动物产品。
数量下限 · 「不得少于二个月」
-/
def check_ea4629deffd2_16 := floorMet 2
theorem rule_ea4629deffd2_16 (actual : Nat) : check_ea4629deffd2_16 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_ea4629deffd2_16 1, check_ea4629deffd2_16 2, check_ea4629deffd2_16 3) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文
第二十八条　出售或者运输动物、动物产品的，货主为检疫申报主体；委托收购贩运单位或者个人代为申报检疫的，货主应当出具委托书；屠宰动物的，屠宰企业为检疫申报主体。
出售或者运输动物、动物产品前，货主应当提前三天向所在地动物卫生监督机构申报检疫；屠宰动物的，屠宰企业应当提前六小时向所在地动物卫生监督机构申报检疫；急宰动物的，可以随时申报。
用于科学研究、药用、展示等非食用性利用的野生动物，人工捕获的野生动物应当按照国家和本省有关规定申报检疫。
提前量 · 「提前三天」
-/
def check_ea4629deffd2_28 := leadDifference 3
theorem rule_ea4629deffd2_28 (actual : Nat) : check_ea4629deffd2_28 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_ea4629deffd2_28 2, check_ea4629deffd2_28 3, check_ea4629deffd2_28 4) = (-1, 0, 1) := by decide

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文
第五十七条　撤职案在提请表决前，被提出撤职的人员有权在常务委员会会议上提出申辩意见，或者书面提出申辩意见，由主任会议决定印发常务委员会会议。
撤职案的表决采用无记名投票的方式，由常务委员会全体组成人员的过半数通过。
过半数 · 「过半数」
-/
def check_221747cf4789_57 := moreThanHalf
theorem rule_221747cf4789_57 (total yes : Nat) :
    check_221747cf4789_57 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_221747cf4789_57 6 3, check_221747cf4789_57 6 4, check_221747cf4789_57 5 3, check_221747cf4789_57 5 6, check_221747cf4789_57 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第二十九条　征收土地预公告应当包括征收范围、征收目的和开展土地现状调查的调查主体、调查方式、工作时段、配合要求，以及征收土地预公告发布后抢栽抢建等行为的法律后果等内容。
征收土地预公告应当采用书面张贴、政府网站公开、信息推送或者上户送达等多种有利于被征地农村村民和社会公众知晓的方式，在拟征收土地所属的乡（镇）、村和村民小组范围内发布。张贴预公告应当在政务公开栏、村务公开栏等显著位置张贴纸质公告,预公告时间不少于十个工作日，并采取拍照、录像、公证等方式留存记录。
数量下限 · 「不少于十个工作日」
-/
def check_1882bff3fd14_29 := floorMet 10
theorem rule_1882bff3fd14_29 (actual : Nat) : check_1882bff3fd14_29 actual = true ↔ 10 - actual = 0 :=
  floor_gap 10 actual
example : (check_1882bff3fd14_29 9, check_1882bff3fd14_29 10, check_1882bff3fd14_29 11) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第三十条　设区的市、县（市、区）人民政府应当组织有关部门，乡（镇）人民政府或者街道办事处和专业技术力量开展土地利用现状调查。
拟征收农村集体土地的调查结果，调查人员和调查单位应当签字盖章，听取被调查的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见；拟征收农村村民住宅、其他地上附着物或者青苗等调查结果，调查人员和调查单位应当签字盖章，被调查的所有权人、使用权人应当签字确认。
拟征收的农村集体土地的调查结果经确认后应当公示，公示时间不少于五个工作日。
数量下限 · 「不少于五个工作日」
-/
def check_1882bff3fd14_30 := floorMet 5
theorem rule_1882bff3fd14_30 (actual : Nat) : check_1882bff3fd14_30 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_1882bff3fd14_30 4, check_1882bff3fd14_30 5, check_1882bff3fd14_30 6) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文
第三十二条　设区的市、县（市、区）人民政府应当依据社会稳定风险评估结果，结合土地现状调查情况，组织自然资源、财政、农业农村、人力资源和社会保障等有关行政主管部门依法拟定征地补偿安置方案。征地补偿安置方案应当包括征收范围、土地现状、征收目的、补偿方式和标准、安置对象、安置方式、社会保障等内容，征地补偿安置方案中的补偿范围应当包括土地、农村村民住宅、其他地上附着物和青苗等事项。
征地补偿安置方案在政府门户网站和拟征收土地所在的乡（镇）和村、村民小组范围内的公共场所进行公告，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见。征地补偿安置公告应当同时载明办理补偿登记的方式和期限、异议反馈渠道等内容，公告时间不少于三十日。
过半数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，设区的市、县（市、区）人民政府应当组织听证。
数量下限 · 「不少于三十日」
-/
def check_1882bff3fd14_32 := floorMet 30
theorem rule_1882bff3fd14_32 (actual : Nat) : check_1882bff3fd14_32 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_1882bff3fd14_32 29, check_1882bff3fd14_32 30, check_1882bff3fd14_32 31) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文
第七条　居民委员会主任、副主任和委员，由居民会议采取差额和无记名投票的方法直接选举产生，如果提名的候选人与应选人的人数相等，也可以等额选举。居民委员会每届任期五年，其成员可以连选连任。
本居住地区年满十八周岁的公民，都有选举权和被选举权，但依法被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_2d59d7ef1b29_7 := floorMet 18
theorem rule_2d59d7ef1b29_7 (actual : Nat) : check_2d59d7ef1b29_7 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_2d59d7ef1b29_7 17, check_2d59d7ef1b29_7 18, check_2d59d7ef1b29_7 19) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文
第十八条　工会主席、副主席任期未满时，不得随意调动其工作。因工作需要调动其工作或者本人提出辞去工会职务的，应当征得本级工会委员会同意，并由本级工会委员会报上一级工会批准。工会主席、副主席缺额时，应当及时补选，空缺时间最长不得超过六个月。
数量上限 · 「最长不得超过六个月」
-/
def check_1e5dcf0eaa52_18 := ceilingMet 6
theorem rule_1e5dcf0eaa52_18 (actual : Nat) : check_1e5dcf0eaa52_18 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_1e5dcf0eaa52_18 5, check_1e5dcf0eaa52_18 6, check_1e5dcf0eaa52_18 7) = (true, true, false) := by decide

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文
第三十九条　基层工会的非专职委员占用生产或者工作时间参加会议或者从事工会工作，每月不超过三个工作日，其工资及其他待遇不受影响；其占用生产或者工作时间参加上级工会组织的业务培训或者依法从事劳动法律监督、劳动争议调解、集体协商等工作，经与所在单位协商一致，可以不受三个工作日限制。
数量上限 · 「不超过三个工作日」
-/
def check_1e5dcf0eaa52_39 := ceilingMet 3
theorem rule_1e5dcf0eaa52_39 (actual : Nat) : check_1e5dcf0eaa52_39 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_1e5dcf0eaa52_39 2, check_1e5dcf0eaa52_39 3, check_1e5dcf0eaa52_39 4) = (true, true, false) := by decide

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文
第三十六条　慈善组织开展慈善活动，应当依照法律、法规和章程的规定，按照募捐方案或者捐赠协议使用捐赠财产。
慈善组织确需变更募捐方案规定的捐赠财产用途的，应当在捐赠财产使用前报其登记的民政部门备案；确需变更捐赠协议约定的捐赠财产用途的，应当征得捐赠人同意，无法联系到捐赠人的，应当通过公告形式告知，公告时间不少于六十日。
募捐方案或者捐赠协议对捐赠财产的使用时间有明确规定，或者捐赠财产用于赈灾项目的，慈善组织应当及时将捐赠财产用于相关慈善项目。
数量下限 · 「不少于六十日」
-/
def check_ede803ddb212_36 := floorMet 60
theorem rule_ede803ddb212_36 (actual : Nat) : check_ede803ddb212_36 actual = true ↔ 60 - actual = 0 :=
  floor_gap 60 actual
example : (check_ede803ddb212_36 59, check_ede803ddb212_36 60, check_ede803ddb212_36 61) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第三十条　依法必须招标的项目，招标人应当对潜在的投标人进行资格审查。进行资格预审的，资格预审文件应当载明资格预审条件、标准、方法等。进行资格后审的，招标文件应当载明审查条件、标准、方法等。
招标人对潜在投标人进行资格预审的，一般不再进行资格后审。
资格预审文件发放、出售的时限不得少于五个工作日。
数量下限 · 「不得少于五个工作日」
-/
def check_cea0dbc5abea_30 := floorMet 5
theorem rule_cea0dbc5abea_30 (actual : Nat) : check_cea0dbc5abea_30 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_cea0dbc5abea_30 4, check_cea0dbc5abea_30 5, check_cea0dbc5abea_30 6) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第三十一条　招标人应当将资格预审结果同时分别通知所有参加资格预审的潜在投标人，并向未通过资格预审的潜在投标人说明理由。未通过资格预审的潜在投标人不得参加投标。
招标人应当按照招标公告或者投标邀请书规定的时间、地点，向资格预审合格的潜在投标人或者被邀请人发放、出售招标文件。招标文件发放、出售的时限不得少于五个工作日。
数量下限 · 「不得少于五个工作日」
-/
def check_cea0dbc5abea_31 := floorMet 5
theorem rule_cea0dbc5abea_31 (actual : Nat) : check_cea0dbc5abea_31 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_cea0dbc5abea_31 4, check_cea0dbc5abea_31 5, check_cea0dbc5abea_31 6) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第三十三条　招标人对已经发出的招标文件需要澄清、修改或者补充的，应当在提交投标文件截止日期至少十五日前，以书面形式通知所有招标文件的收受人。该澄清、修改或者补充的内容为招标文件的组成部分。
数量下限 · 「至少十五日」
-/
def check_cea0dbc5abea_33 := floorMet 15
theorem rule_cea0dbc5abea_33 (actual : Nat) : check_cea0dbc5abea_33 actual = true ↔ 15 - actual = 0 :=
  floor_gap 15 actual
example : (check_cea0dbc5abea_33 14, check_cea0dbc5abea_33 15, check_cea0dbc5abea_33 16) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文
第三十六条　招标人应当确定投标人编制投标文件所需要的合理时间；其中依法必须进行招标的项目，自招标文件开始发出之日至提交投标文件截止之日，不得少于二十日。
数量下限 · 「不得少于二十日」
-/
def check_cea0dbc5abea_36 := floorMet 20
theorem rule_cea0dbc5abea_36 (actual : Nat) : check_cea0dbc5abea_36 actual = true ↔ 20 - actual = 0 :=
  floor_gap 20 actual
example : (check_cea0dbc5abea_36 19, check_cea0dbc5abea_36 20, check_cea0dbc5abea_36 21) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文
第十六条　师范学校的毕业生实行服务期制度。从事教育教学工作的服务期自毕业参加工作之日起不少于五年。服务期未满的师范学校毕业生，学校和其他教育机构以外和任何单位不得聘用。
数量下限 · 「不少于五年」
-/
def check_e0bc554e1d1d_16 := floorMet 5
theorem rule_e0bc554e1d1d_16 (actual : Nat) : check_e0bc554e1d1d_16 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_e0bc554e1d1d_16 4, check_e0bc554e1d1d_16 5, check_e0bc554e1d1d_16 6) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第十三条　年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
年满周岁 · 「年满十八周岁」
-/
def check_30bb1f1dd100_13 := floorMet 18
theorem rule_30bb1f1dd100_13 (actual : Nat) : check_30bb1f1dd100_13 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_30bb1f1dd100_13 17, check_30bb1f1dd100_13 18, check_30bb1f1dd100_13 19) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第十八条　村民会议由本村十八周岁以上的村民组成。召开村民会议，应当有本村十八周岁以上村民的过半数，或者本村三分之二以上户的代表参加,所作决定应当经到会人员的过半数通过。法律对召开村民会议及做出决定另有规定的,依照其规定执行。
召开村民会议，根据需要可以邀请驻本村的企业、事业单位和群众组织派代表列席。
比例下限 · 「三分之二以上」
-/
def check_30bb1f1dd100_18 := fractionMin 2 3
theorem rule_30bb1f1dd100_18 (total part : Nat) :
    check_30bb1f1dd100_18 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_30bb1f1dd100_18 3 1, check_30bb1f1dd100_18 3 2, check_30bb1f1dd100_18 3 3, check_30bb1f1dd100_18 0 0, check_30bb1f1dd100_18 3 4) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第十九条　村民会议由村民委员会召集，每年至少召开一次。
有本村十分之一以上的十八周岁以上村民或者三分之一以上的村民代表提议,村民委员会应当召集村民会议。
召集村民会议，应当提前十日通知村民，并告知村民会议讨论的事项。
提前量 · 「提前十日」
-/
def check_30bb1f1dd100_19 := leadDifference 10
theorem rule_30bb1f1dd100_19 (actual : Nat) : check_30bb1f1dd100_19 actual = 0 ↔ actual = 10 :=
  lead_exact 10 actual
example : (check_30bb1f1dd100_19 9, check_30bb1f1dd100_19 10, check_30bb1f1dd100_19 11) = (-1, 0, 1) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第二十四条　村民代表会议由村民委员会召集，一般每季度召开一次。有五分之一以上的村民代表提议，应当召集村民代表会议。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
召开村民代表会议，可以邀请村民小组长列席。根据需要，可以邀请驻本村的企业、事业单位和群众组织派代表列席会议。
过半数 · 「过半数」
-/
def check_30bb1f1dd100_24 := moreThanHalf
theorem rule_30bb1f1dd100_24 (total yes : Nat) :
    check_30bb1f1dd100_24 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_30bb1f1dd100_24 6 3, check_30bb1f1dd100_24 6 4, check_30bb1f1dd100_24 5 3, check_30bb1f1dd100_24 5 6, check_30bb1f1dd100_24 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第二十六条　召开村民小组会议，应当有本村民小组十八周岁以上的村民三分之二以上，或者本村民小组三分之二以上户的代表参加，所作决定应当经到会人员的过半数同意。
村民小组会议由村民小组长召集，可以邀请村民委员会成员列席。
过半数 · 「过半数」
-/
def check_30bb1f1dd100_26 := moreThanHalf
theorem rule_30bb1f1dd100_26 (total yes : Nat) :
    check_30bb1f1dd100_26 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_30bb1f1dd100_26 6 3, check_30bb1f1dd100_26 6 4, check_30bb1f1dd100_26 5 3, check_30bb1f1dd100_26 5 6, check_30bb1f1dd100_26 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第三十一条　村民委员会一般每月召开一次会议，根据需要可随时召开。村民委员会会议由主任召集，主任因故不能参加会议时可委托一位副主任召集。村民监督委员会成员、村民小组长可以列席村民委员会会议。村民委员会会议应当有会议记录。
村民委员会决定事项，应当经村民委员会组成人员过半数同意。
过半数 · 「过半数」
-/
def check_30bb1f1dd100_31 := moreThanHalf
theorem rule_30bb1f1dd100_31 (total yes : Nat) :
    check_30bb1f1dd100_31 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_30bb1f1dd100_31 6 3, check_30bb1f1dd100_31 6 4, check_30bb1f1dd100_31 5 3, check_30bb1f1dd100_31 5 6, check_30bb1f1dd100_31 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文
第三十五条　村民委员会成员、村民监督委员会成员以及由村民或者村集体承担误工补贴的聘用人员，应当接受村民会议或者村民代表会议对其履行职责情况的民主评议。民主评议每年至少进行一次。
对村民委员会成员以及由村民或者村集体承担误工补贴的聘用人员的民主评议由村民监督委员会召集主持；对村民监督委员会成员的民主评议由村党组织召集主持。
评议为不称职的，应当经村民会议到会人员过半数，或者经村民代表会议到会人员的三分之二以上通过。连续两次被评议不称职的，其职务终止。
过半数 · 「过半数」
-/
def check_30bb1f1dd100_35 := moreThanHalf
theorem rule_30bb1f1dd100_35 (total yes : Nat) :
    check_30bb1f1dd100_35 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_30bb1f1dd100_35 6 3, check_30bb1f1dd100_35 6 4, check_30bb1f1dd100_35 5 3, check_30bb1f1dd100_35 5 6, check_30bb1f1dd100_35 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文
第四十五条　水政监察人员在履行监督检查职责时，应当不少于两人，并佩戴执法标志，向被检查人出示执法证件。水政监察人员应当对监督检查的情况和处理结果予以记录。
水政监察人员不按前款规定履行监督检查职责的，被检查单位和个人可以拒绝检查和处理。
数量下限 · 「不少于两人」
-/
def check_c8ac1cd755d4_45 := floorMet 2
theorem rule_c8ac1cd755d4_45 (actual : Nat) : check_c8ac1cd755d4_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_c8ac1cd755d4_45 1, check_c8ac1cd755d4_45 2, check_c8ac1cd755d4_45 3) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文
第二十七条　违反本办法第九条规定，未取得养殖证，擅自在国有水域从事养殖生产的，由县级以上渔业行政主管部门责令限期改正，补办养殖证或者限期拆除养殖设施。
未依法取得养殖证或者超越养殖证许可范围在国有水域从事养殖生产，妨碍航运、行洪的，责令限期拆除养殖设施，可以并处一万元以下罚款。
罚款上限 · 「一万元以下罚款」
-/
def check_94e5dbdee1f6_27 := ceilingMet 1000000
theorem rule_94e5dbdee1f6_27 (actual : Nat) : check_94e5dbdee1f6_27 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_94e5dbdee1f6_27 999999, check_94e5dbdee1f6_27 1000000, check_94e5dbdee1f6_27 1000001) = (true, true, false) := by decide

/- 《陕西省实施《中华人民共和国禁毒法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860af93dc438a0
原文
第二十四条　物流、寄递、仓储、运输企业应当建立健全禁毒管理制度，按照国家有关规定落实收寄验视和实名寄递制度，相关单据、凭证资料、电子信息档案等保存时间不得少于一年。
发现客户委托运输、寄递、仓储疑似毒品或者非法委托运输、寄递、仓储易制毒化学品的，应当停止运输、寄递，不予仓储，立即向公安机关或者海关报告，并配合公安机关或者海关进行调查。
公安、交通运输等部门应当建立健全禁毒联合检查机制，对邮政、寄递、物流等经营单位执行禁毒管理制度进行检查，对托运、寄递的物品进行抽查。对未严格执行相关管理制度的邮政、寄递、物流等经营单位应当增加检查频次。
数量下限 · 「不得少于一年」
-/
def check_22c99d627fbe_24 := floorMet 1
theorem rule_22c99d627fbe_24 (actual : Nat) : check_22c99d627fbe_24 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_22c99d627fbe_24 0, check_22c99d627fbe_24 1, check_22c99d627fbe_24 2) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文
第四十八条　〔财产征用〕县级以上人民政府及其有关部门为应对突发事件，必要时可征用单位和个人的财产。征用时应当向被征用的单位或者个人出具应急处置征用手续并登记造册。被征用的单位或者个人拒不接受应急征用的，征用执行人员在情况紧迫，并且没有其他替代方式时可以强制征用。财产征用人员不得少于二人，并署名备查。
被征用的财产使用后，实施征用的人民政府应当返还被征用人。财产被征用或者征用后毁损、灭失、不能继续使用、无法返还的，应当给予合理补偿。
数量下限 · 「不得少于二人」
-/
def check_8aee92e0b832_48 := floorMet 2
theorem rule_8aee92e0b832_48 (actual : Nat) : check_8aee92e0b832_48 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_8aee92e0b832_48 1, check_8aee92e0b832_48 2, check_8aee92e0b832_48 3) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文
第十八条　监事会依照有关法律法规、规章制度对理事会、常务理事会、执行委员会开展工作情况进行监督。
监事会由监事长、副监事长、监事组成。监事会民主推选产生监事长和副监事长。
监事会人选应当专兼结合，以兼为主，至少一名副监事长应当由专职工作人员担任。
数量下限 · 「至少一名」
-/
def check_16098ed68b90_18 := floorMet 1
theorem rule_16098ed68b90_18 (actual : Nat) : check_16098ed68b90_18 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_16098ed68b90_18 0, check_16098ed68b90_18 1, check_16098ed68b90_18 2) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文
第三十四条　需要临时占用草原的，按照下列规定的权限审核：
（一）临时占用草原三十公顷以上的，由省草原行政主管部门审核；
（二）临时占用草原五公顷以上不足三十公顷的，由设区的市草原行政主管部门审核；
（三）临时占用草原不足五公顷的，由县级草原行政主管部门审核。
临时占用草原不得超过两年，不得在临时占用的草原上修建永久性的建筑物、构筑物；占用期满，用地单位必须恢复草原植被，并及时退还。
数量上限 · 「不得超过两年」
-/
def check_f7d01ea47b07_34 := ceilingMet 2
theorem rule_f7d01ea47b07_34 (actual : Nat) : check_f7d01ea47b07_34 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_f7d01ea47b07_34 1, check_f7d01ea47b07_34 2, check_f7d01ea47b07_34 3) = (true, true, false) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第五条　机关、部队、企业事业单位、社会团体以及其他组织，应当对本单位人员进行道路交通安全教育，做好车辆管理工作，落实交通安全责任，消除安全隐患，接受公安机关交通管理部门依法进行的监督检查。
教育行政部门、学校应当将道路交通安全教育纳入法制教育的内容。中小学开展道路交通安全主题教育活动，每学期不少于两次。
新闻媒体应当宣传交通安全知识，免费发布公安机关交通管理部门提供的道路交通管理信息和措施。
数量下限 · 「不少于两次」
-/
def check_d4eb0b0ee6bd_5 := floorMet 2
theorem rule_d4eb0b0ee6bd_5 (actual : Nat) : check_d4eb0b0ee6bd_5 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d4eb0b0ee6bd_5 1, check_d4eb0b0ee6bd_5 2, check_d4eb0b0ee6bd_5 3) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第十三条　机动车维修企业修理外观损坏的机动车时，如实登记机动车的号牌号码、发动机号、车架号，记录车损部位和更换部件名称，登记资料保存不得少于二年，在公安机关交通管理部门调查时，应当如实提供。
机动车维修企业发现承修机动车有交通肇事逃逸嫌疑的，应当即时报告公安机关交通管理部门。
数量下限 · 「不得少于二年」
-/
def check_d4eb0b0ee6bd_13 := floorMet 2
theorem rule_d4eb0b0ee6bd_13 (actual : Nat) : check_d4eb0b0ee6bd_13 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d4eb0b0ee6bd_13 1, check_d4eb0b0ee6bd_13 2, check_d4eb0b0ee6bd_13 3) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第三十四条　县级以上人民政府应当确定城市道路停车泊位的行政主管部门。
在城市道路范围内，在不影响行人、车辆通行的情况下，停车泊位的行政主管部门可以在城市道路上施划停车泊位，但是应当事先征得县级以上公安机关交通管理部门的同意。已经施划的停车泊位严重影响交通的，停车泊位行政主管部门应当进行调整或者停止使用。
启用、调整或者停止使用停车泊位的，应当提前五日向社会公告。停车泊位行政主管部门对已施划的停车泊位的数量、是否收费、收费标准、停车时段，应当立牌公布。
提前量 · 「提前五日」
-/
def check_d4eb0b0ee6bd_34 := leadDifference 5
theorem rule_d4eb0b0ee6bd_34 (actual : Nat) : check_d4eb0b0ee6bd_34 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_d4eb0b0ee6bd_34 4, check_d4eb0b0ee6bd_34 5, check_d4eb0b0ee6bd_34 6) = (-1, 0, 1) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第三十五条　经批准占用道路施工作业的，应当提前三日向社会公告。施工单位应当遵守下列规定：
（一）在批准的区域和时间内进行；
（二）在作业区周围设置围挡，夜间开启警示灯光；
（三）在来车方向和施工区域设置交通标志、交通标线等交通设施，夜间设置反光施工标志和危险警示灯；必要时，在施工区域周边设置提示、绕行标志；
（四）作业人员按照规定穿戴反光服饰，注意避让来往车辆；
（五）施工作业完毕，及时修复损毁路面，清除现场遗留物。
提前量 · 「提前三日」
-/
def check_d4eb0b0ee6bd_35 := leadDifference 3
theorem rule_d4eb0b0ee6bd_35 (actual : Nat) : check_d4eb0b0ee6bd_35 actual = 0 ↔ actual = 3 :=
  lead_exact 3 actual
example : (check_d4eb0b0ee6bd_35 2, check_d4eb0b0ee6bd_35 3, check_d4eb0b0ee6bd_35 4) = (-1, 0, 1) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第四十二条　县级以上公安机关交通管理部门根据道路和交通流量的具体情况，可以对车辆采取限制通行、禁止通行等措施，除紧急情况外，应当提前五日向社会公告；确需通行的，应当到县级以上公安机关交通管理部门办理通行证件。
提前量 · 「提前五日」
-/
def check_d4eb0b0ee6bd_42 := leadDifference 5
theorem rule_d4eb0b0ee6bd_42 (actual : Nat) : check_d4eb0b0ee6bd_42 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_d4eb0b0ee6bd_42 4, check_d4eb0b0ee6bd_42 5, check_d4eb0b0ee6bd_42 6) = (-1, 0, 1) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第七十六条　公安机关交通管理部门及其交通警察应当依照规定程序执法执勤。适用一般程序处理道路交通安全违法行为或者调查交通事故时，交通警察不得少于两人。
数量下限 · 「不得少于两人」
-/
def check_d4eb0b0ee6bd_76 := floorMet 2
theorem rule_d4eb0b0ee6bd_76 (actual : Nat) : check_d4eb0b0ee6bd_76 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_d4eb0b0ee6bd_76 1, check_d4eb0b0ee6bd_76 2, check_d4eb0b0ee6bd_76 3) = (false, true, true) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文
第一百条　违反本办法规定，擅自生产、销售未经国家机动车产品主管部门许可生产的机动车型的，由县级以上产品质量监督部门或者工商管理部门依照国务院或者省人民政府规定的职权范围，责令停止违法行为，没收非法生产、销售的机动车成品及配件，可以并处非法产品价值三倍以上五倍以下的罚款；有营业执照的，由县级以上工商部门吊销营业执照，没有营业执照的，予以查封。
生产、销售拼装的机动车或者生产、销售擅自改装的机动车的，依照前款规定处罚。
倍数罚款 · 「三倍以上五倍以下的罚款」
-/
def check_d4eb0b0ee6bd_100 := scaledBand 3 5
theorem rule_d4eb0b0ee6bd_100 (base paid : Nat) :
    check_d4eb0b0ee6bd_100 base paid = true ↔ 0 < base ∧ 3 * base ≤ paid ∧
      paid - 3 * base ≤ 2 * base :=
  scaled_offset 3 5 base paid (by decide)
example : (check_d4eb0b0ee6bd_100 101 302, check_d4eb0b0ee6bd_100 101 303, check_d4eb0b0ee6bd_100 101 505, check_d4eb0b0ee6bd_100 101 506, check_d4eb0b0ee6bd_100 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文
第二十八条　对未成年社区矫正对象，社区矫正机构应当根据其年龄、心理特点、身心发育需要、成长经历、犯罪原因和家庭监护教育条件等情况，采取有针对性的矫正措施。对未成年人社区矫正应当与成年人社区矫正分开进行。
年满十六周岁的社区矫正对象有就业意愿的，社区矫正机构可以协调有关部门和单位为其提供职业技能培训，给予就业指导和帮助。
年满周岁 · 「年满十六周岁」
-/
def check_77f92a76a749_28 := floorMet 16
theorem rule_77f92a76a749_28 (actual : Nat) : check_77f92a76a749_28 actual = true ↔ 16 - actual = 0 :=
  floor_gap 16 actual
example : (check_77f92a76a749_28 15, check_77f92a76a749_28 16, check_77f92a76a749_28 17) = (false, true, true) := by decide

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文
第二十七条　新建城乡建筑应当在建筑本体的适当位置设置标志说明，明确标示建筑名称、竣工时间、结构设计使用年限、设计单位、施工单位等内容。
现有城乡建筑临近结构设计使用年限的，设计单位或者建筑档案保管机构应当提前六个月告知建筑所有权人或者管理人。
提前量 · 「提前六个月」
-/
def check_08393770acca_27 := leadDifference 6
theorem rule_08393770acca_27 (actual : Nat) : check_08393770acca_27 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_08393770acca_27 5, check_08393770acca_27 6, check_08393770acca_27 7) = (-1, 0, 1) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第五十六条　建设单位按照建设工程承包合同约定，从应付工程款中按约定比例预留建设工程质量保证金，总预留比例不得高于工程价款结算总额的百分之三。
缺陷责任到期后，建设单位应当按照有关规定，向施工单位返还工程质量保证金。
缺陷责任期一般为一年，最长不超过二年，由建设单位和施工单位在合同中约定。
施工单位已经缴纳履约保证金的，建设单位不得同时预留工程质量保证金。采用工程质量保证担保、工程质量保险等其他保证方式的，建设单位不得再预留保证金。
数量上限 · 「不超过二年」
-/
def check_942a65b11222_56 := ceilingMet 2
theorem rule_942a65b11222_56 (actual : Nat) : check_942a65b11222_56 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_942a65b11222_56 1, check_942a65b11222_56 2, check_942a65b11222_56 3) = (true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第七十四条　违反本条例第三十条规定，施工单位项目负责人同时承担两个及两个以上的建设工程项目，或者委托他人代行职责的，由建设工程质量安全监督机构给予警告，责令改正，没有违法所得的，处以一万元以下的罚款；有违法所得的，处以违法所得三倍以下且不超过三万元的罚款。
罚款上限 · 「一万元以下的罚款」
-/
def check_942a65b11222_74 := ceilingMet 1000000
theorem rule_942a65b11222_74 (actual : Nat) : check_942a65b11222_74 actual = true ↔ actual - 1000000 = 0 :=
  ceiling_excess 1000000 actual
example : (check_942a65b11222_74 999999, check_942a65b11222_74 1000000, check_942a65b11222_74 1000001) = (true, true, false) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文
第八十四条　违反本条例第四十五条第二款规定，总监理工程师同时承担三个以上建设工程项目的监理，由建设工程质量安全监督机构给予警告，责令限期改正；逾期未改正的，对单位处监理费一倍以上三倍以下罚款，对个人处一万元以上三万元以下罚款；构成犯罪的，依法追究刑事责任；造成损失的，依法承担赔偿责任。
总监理工程师、监理工程师委托他人代行监理职责的，由建设工程质量安全监督机构给予警告，对个人处一万元以上三万元以下罚款。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_942a65b11222_84 := scaledBand 1 3
theorem rule_942a65b11222_84 (base paid : Nat) :
    check_942a65b11222_84 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_942a65b11222_84 101 100, check_942a65b11222_84 101 101, check_942a65b11222_84 101 303, check_942a65b11222_84 101 304, check_942a65b11222_84 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文
第二十六条　县（市、区）人民政府征兵办公室应当及时公示拟批准服现役的应征公民名单，公示期不少于五个工作日。对被举报和反映有问题的拟批准服现役的应征公民，经核查不符合条件或者存在违反廉洁征兵有关规定情形的，取消其入伍资格，出现的缺额从拟批准服现役的应征公民中依次递补。
公示期满，县（市、区）人民政府征兵办公室应当为批准服现役的应征公民办理入伍手续，开具应征公民入伍批准书，发给入伍通知书，并通知其户籍所在地的户口登记机关。
数量下限 · 「不少于五个工作日」
-/
def check_bdb3d05b3392_26 := floorMet 5
theorem rule_bdb3d05b3392_26 (actual : Nat) : check_bdb3d05b3392_26 actual = true ↔ 5 - actual = 0 :=
  floor_gap 5 actual
example : (check_bdb3d05b3392_26 4, check_bdb3d05b3392_26 5, check_bdb3d05b3392_26 6) = (false, true, true) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文
第三十四条　辩护律师持律师执业证书、律师事务所证明、委托书或者法律援助公函要求会见在押的犯罪嫌疑人、被告人的，看守所应当依法及时安排会见，至迟不得超过四十八小时。除法律另有规定外，不得拒绝安排律师会见，不得限制会见的时间、次数，不得附加其他条件或者变相要求辩护律师提交法律规定以外的其他文件、材料。
看守所应当按照国家和本省有关规定加强远程视频会见系统建设，建立律师会见预约平台，采取网上预约、电话预约等方式为辩护律师会见提供便利。
数量上限 · 「不得超过四十八小时」
-/
def check_90dd1051502b_34 := ceilingMet 48
theorem rule_90dd1051502b_34 (actual : Nat) : check_90dd1051502b_34 actual = true ↔ actual - 48 = 0 :=
  ceiling_excess 48 actual
example : (check_90dd1051502b_34 47, check_90dd1051502b_34 48, check_90dd1051502b_34 49) = (true, true, false) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第六十七条　在没有道路通行的地方或者旅游景区游览路线以外的地方，组织开展穿越山岭、攀登山峰等具有危险性的健身探险旅游活动，组织者应当向参与者作出风险提示，并应当提前五日将活动时间、地点、路线、人员名单、保障措施、应急方案等向县级以上体育行政部门备案。地点、路线涉及军事设施保护区、自然保护区以及旅游景区的，依照相关法律、法规规定执行。
提前量 · 「提前五日」
-/
def check_115f71d614de_67 := leadDifference 5
theorem rule_115f71d614de_67 (actual : Nat) : check_115f71d614de_67 actual = 0 ↔ actual = 5 :=
  lead_exact 5 actual
example : (check_115f71d614de_67 4, check_115f71d614de_67 5, check_115f71d614de_67 6) = (-1, 0, 1) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第七十一条　县级以上旅游行政主管部门负责对旅行社、以及导游、领队等旅游从业人员和本条例规定的其他旅游经营者及其经营活动实施监督检查，并有权行使下列权力：
（一）进入旅游场所进行监督检查；
（二）询问当事人及相关人员，调查了解情况；
（三）依法收集与案件有关的证据；
（四）查阅、复制与案件有关的合同、票据、账簿等相关资料。
县级以上旅游行政主管部门依法实施监督检查，其监督检查人员不得少于两人，并应当出示合法证件。监督检查人员少于两人或者未出示合法证件的，被检查单位和个人有权利拒绝。
监督检查人员对在监督检查中知悉的被检查单位的商业秘密和个人信息应当依法保密。
数量下限 · 「不得少于两人」
-/
def check_115f71d614de_71 := floorMet 2
theorem rule_115f71d614de_71 (actual : Nat) : check_115f71d614de_71 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_115f71d614de_71 1, check_115f71d614de_71 2, check_115f71d614de_71 3) = (false, true, true) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文
第七十二条　利用公共资源建设的景区的门票及景区内的游览场所、交通工具等另行收费项目实行政府定价或者政府指导价；另行收费项目已收回投资成本的，县级以上发展和改革部门应当相应降低价格或者取消收费。
县级以上发展和改革部门拟制定或者提高旅游景区的门票价格，应当召开价格听证会，听取旅游者、旅游经营者和有关方面的意见，论证其必要性、可行性。旅游景区门票价格提高的，应当提前六个月向社会公布调整后的价格。
县级以上市场监督管理部门应当依法查处串通涨价、哄抬价格和价格欺诈等违法行为，维护旅游价格市场秩序。
提前量 · 「提前六个月」
-/
def check_115f71d614de_72 := leadDifference 6
theorem rule_115f71d614de_72 (actual : Nat) : check_115f71d614de_72 actual = 0 ↔ actual = 6 :=
  lead_exact 6 actual
example : (check_115f71d614de_72 5, check_115f71d614de_72 6, check_115f71d614de_72 7) = (-1, 0, 1) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第五条　〔组织实施〕村民委员会的换届选举由省人民政府统一部署，各级人民政府组织实施，民政部门负责日常工作。
村民委员会因特殊情况需要提前或者推后换届的，由乡镇人民政府提出，经村民会议讨论同意后，报县级人民政府批准。但提前或者延期选举的时间，不得超过三个月。
数量上限 · 「不得超过三个月」
-/
def check_9aa1d2537adf_5 := ceilingMet 3
theorem rule_9aa1d2537adf_5 (actual : Nat) : check_9aa1d2537adf_5 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_9aa1d2537adf_5 2, check_9aa1d2537adf_5 3, check_9aa1d2537adf_5 4) = (true, true, false) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第十二条　〔选举权被选举权〕年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
选民的年龄计算到本村选举日为止。
年满周岁 · 「年满十八周岁」
-/
def check_9aa1d2537adf_12 := floorMet 18
theorem rule_9aa1d2537adf_12 (actual : Nat) : check_9aa1d2537adf_12 actual = true ↔ 18 - actual = 0 :=
  floor_gap 18 actual
example : (check_9aa1d2537adf_12 17, check_9aa1d2537adf_12 18, check_9aa1d2537adf_12 19) = (false, true, true) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第二十五条　〔委托投票〕选民在选举日不能参加投票选举的，可以书面委托本村有选举权的近亲属代为投票。每一选民接受的委托不得超过三人。
村民选举委员会应当在投票选举前确认委托书，并公布委托人和被委托人名单。
数量上限 · 「不得超过三人」
-/
def check_9aa1d2537adf_25 := ceilingMet 3
theorem rule_9aa1d2537adf_25 (actual : Nat) : check_9aa1d2537adf_25 actual = true ↔ actual - 3 = 0 :=
  ceiling_excess 3 actual
example : (check_9aa1d2537adf_25 2, check_9aa1d2537adf_25 3, check_9aa1d2537adf_25 4) = (true, true, false) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第二十七条　〔投票有效规定〕选举村民委员会，有登记参加选举的村民过半数参加投票，选举有效；每次选举所投的票数，等于或者少于所发票数的，该次投票有效；每次选举所投的票数，多于所发票数的，该次投票无效。每一选票所选人数，等于或者少于应选人数的选票有效；多于应选人数的选票无效。
全部书写模糊无法辨认的选票无效；部分书写模糊的选票，可以辨认的部分有效，无法辨认的部分无效。
有效票、无效票，都应当计算为参加投票的选民人数。
外出一年以上的选民，经通知在选举日未回村参加选举、又未委托其他选民代行其选举权的，不计算在本次选举选民数内。
过半数 · 「过半数」
-/
def check_9aa1d2537adf_27 := moreThanHalf
theorem rule_9aa1d2537adf_27 (total yes : Nat) :
    check_9aa1d2537adf_27 total yes = true ↔ yes ≤ total ∧ total / 2 + 1 ≤ yes :=
  majority_floor total yes
example : (check_9aa1d2537adf_27 6 3, check_9aa1d2537adf_27 6 4, check_9aa1d2537adf_27 5 3, check_9aa1d2537adf_27 5 6, check_9aa1d2537adf_27 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第三十条　〔不提名候选人的选举〕经过三分之二以上的选民同意，可以不提名候选人，由选民直接投票选举村民委员会主任、副主任、委员，但其他程序应当按照本办法规定进行。
比例下限 · 「三分之二以上」
-/
def check_9aa1d2537adf_30 := fractionMin 2 3
theorem rule_9aa1d2537adf_30 (total part : Nat) :
    check_9aa1d2537adf_30 total part = true ↔ 0 < total ∧ part ≤ total ∧ 2 * total - 3 * part = 0 :=
  fraction_min_gap 2 3 total part
example : (check_9aa1d2537adf_30 3 1, check_9aa1d2537adf_30 3 2, check_9aa1d2537adf_30 3 3, check_9aa1d2537adf_30 0 0, check_9aa1d2537adf_30 3 4) =
    (false, true, true, false, false) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第三十五条　〔村委会成员罢免〕本村五分之一以上有选举权的村民或者三分之一以上的村民代表联名，可以提出罢免村民委员会成员的要求。罢免要求应当以书面形式向村民委员会或者乡镇人民政府提出，并写明要求罢免的理由。
村民或者村民代表提出罢免村民委员会主任的，乡镇人民政府应当在三十日内指导该村组织召集村民会议进行投票表决。
村民或者村民代表提出罢免村民委员会其他成员的，村民委员会应当在三十日内召集村民会议进行投票表决。村民会议在讨论表决罢免要求时，被提出罢免的村民委员会成员有权在村民会议上提出申辩意见。罢免村民委员会成员须有登记参加选举的村民过半数投票，并须经投票的村民过半数通过。
比例下限 · 「五分之一以上」
-/
def check_9aa1d2537adf_35 := fractionMin 1 5
theorem rule_9aa1d2537adf_35 (total part : Nat) :
    check_9aa1d2537adf_35 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_9aa1d2537adf_35 5 0, check_9aa1d2537adf_35 5 1, check_9aa1d2537adf_35 5 2, check_9aa1d2537adf_35 0 0, check_9aa1d2537adf_35 5 6) =
    (false, true, true, false, false) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文
第三十六条　〔村民小组长罢免〕村民小组五分之一以上有选举权的村民联名，可以提出罢免村民小组长的要求。
对罢免村民小组长的要求，村民委员会应当组织召开村民小组会议。村民小组会议在讨论表决罢免要求时，村民小组长有权提出申辩意见。罢免村民小组长须有本村民小组有选举权的村民过半数投票，并须经投票的村民过半数通过。
罢免村民小组长后应当按本办法规定重新推选，任期与本届村民委员会相同。
比例下限 · 「五分之一以上」
-/
def check_9aa1d2537adf_36 := fractionMin 1 5
theorem rule_9aa1d2537adf_36 (total part : Nat) :
    check_9aa1d2537adf_36 total part = true ↔ 0 < total ∧ part ≤ total ∧ 1 * total - 5 * part = 0 :=
  fraction_min_gap 1 5 total part
example : (check_9aa1d2537adf_36 5 0, check_9aa1d2537adf_36 5 1, check_9aa1d2537adf_36 5 2, check_9aa1d2537adf_36 0 0, check_9aa1d2537adf_36 5 6) =
    (false, true, true, false, false) := by decide

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文
第九条　县（市、区）人民政府应当综合考虑经济发展、实际需要等因素，加强对县乡两级民生实事项目的统筹协调。
县（市、区）、乡（镇）人民政府一般应当在每年第三季度启动下一年度民生实事建议项目集中征集工作，通过走访问卷、政务公开栏、广播电视、报刊网微、数字化平台等广泛征集人民群众和社会各界的意见和建议，并充分听取有关国家机关和组织的意见和建议。集中征集时间不少于三十日。
县（市、区）、乡（镇）人民政府应当逐步建立民生实事项目常态化征集机制，建立民生实事项目储备库。
数量下限 · 「不少于三十日」
-/
def check_5eb254539494_9 := floorMet 30
theorem rule_5eb254539494_9 (actual : Nat) : check_5eb254539494_9 actual = true ↔ 30 - actual = 0 :=
  floor_gap 30 actual
example : (check_5eb254539494_9 29, check_5eb254539494_9 30, check_5eb254539494_9 31) = (false, true, true) := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文
第三十七条　违反本条例第二十四条规定，伪造气象资料、篡改原始探测数据或者出具虚假论证结论的，由县级以上气象主管机构责令改正，给予警告，并处论证费用一倍以上三倍以下罚款;构成犯罪的，依法追究刑事责任。
倍数罚款 · 「一倍以上三倍以下罚款」
-/
def check_d97334135891_37 := scaledBand 1 3
theorem rule_d97334135891_37 (base paid : Nat) :
    check_d97334135891_37 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 2 * base :=
  scaled_offset 1 3 base paid (by decide)
example : (check_d97334135891_37 101 100, check_d97334135891_37 101 101, check_d97334135891_37 101 303, check_d97334135891_37 101 304, check_d97334135891_37 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文
第四十五条　水政监督检查人员履行监督检查职责时，不得少于两人，并应当出示执法证件。被检查单位或者个人对水土保持监督检查工作应当予以配合。
数量下限 · 「不得少于两人」
-/
def check_882d21ad74e2_45 := floorMet 2
theorem rule_882d21ad74e2_45 (actual : Nat) : check_882d21ad74e2_45 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_882d21ad74e2_45 1, check_882d21ad74e2_45 2, check_882d21ad74e2_45 3) = (false, true, true) := by decide

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文
第二十六条　水文监测环境保护范围，由水文测站所在地县级人民政府按照下列规定，组织划定：
（一）水文监测河段保护范围:沿河纵向水文基本监测断面上下游各不少于五百米之间的区域;沿河横向有堤防的河段为两岸河堤之间、无堤防的河段以两岸水文监测设施建筑物（构筑物）外二十米为界之间的区域。
（二）水文监测设施保护范围:以监测场地周围三十米、其他监测设施周围二十米为边界。
水文监测环境保护范围划定后，由水文机构设立保护标志或者界牌。
数量下限 · 「不少于五百米」
-/
def check_8b6c80f213af_26 := floorMet 500
theorem rule_8b6c80f213af_26 (actual : Nat) : check_8b6c80f213af_26 actual = true ↔ 500 - actual = 0 :=
  floor_gap 500 actual
example : (check_8b6c80f213af_26 499, check_8b6c80f213af_26 500, check_8b6c80f213af_26 501) = (false, true, true) := by decide

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文
第三十四条　违反本条例第二十五条规定，侵占、毁坏或者擅自使用、移动水文监测设施的，由水文机构责令停止违法行为，限期恢复原状或者采取补救措施，可以处五万元以下罚款。违反治安管理规定的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。
罚款上限 · 「五万元以下罚款」
-/
def check_8b6c80f213af_34 := ceilingMet 5000000
theorem rule_8b6c80f213af_34 (actual : Nat) : check_8b6c80f213af_34 actual = true ↔ actual - 5000000 = 0 :=
  ceiling_excess 5000000 actual
example : (check_8b6c80f213af_34 4999999, check_8b6c80f213af_34 5000000, check_8b6c80f213af_34 5000001) = (true, true, false) := by decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文
第十六条　根据堤防的重要程度、堤基土质条件等，县级以上人民政府可以在河道管理范围的相连地域，沿背河侧护堤地的边界向外划定堤防安全保护区。
黄河、渭河、汉江等重要河流堤防安全保护区的划定应当不少于五十米。
在堤防安全保护区内禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。
数量下限 · 「不少于五十米」
-/
def check_5ad3c0fecc48_16 := floorMet 50
theorem rule_5ad3c0fecc48_16 (actual : Nat) : check_5ad3c0fecc48_16 actual = true ↔ 50 - actual = 0 :=
  floor_gap 50 actual
example : (check_5ad3c0fecc48_16 49, check_5ad3c0fecc48_16 50, check_5ad3c0fecc48_16 51) = (false, true, true) := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文
第二十三条　本省基础测绘成果应当按照下列规定进行更新：
（一）全省统一布设的测绘控制网，十年至十五年更新一次；
（二）1∶5000、1∶10000国家基本比例尺地图、影像图和数字化产品至少三年更新一次；
（三）1∶500、1∶1000、1∶2000国家基本比例尺地图、影像图和数字化产品，自然灾害多发地区，以及国民经济、国防建设和社会发展急需的基础测绘成果应当及时更新。
数量下限 · 「至少三年」
-/
def check_089c427b2d2f_23 := floorMet 3
theorem rule_089c427b2d2f_23 (actual : Nat) : check_089c427b2d2f_23 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_089c427b2d2f_23 2, check_089c427b2d2f_23 3, check_089c427b2d2f_23 4) = (false, true, true) := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文
第四十二条　违反本条例第三十六条、第三十九条规定，擅自公布重要地理信息数据或者在对社会公众有影响的活动中使用未经公布的重要地理信息数据的，由省测绘地理信息主管部门或者其他有关部门依据职责责令改正，给予警告，可以并处五十万元以下的罚款；对负有直接责任的主管人员和其他直接责任人员依法给予处分。
罚款上限 · 「五十万元以下的罚款」
-/
def check_089c427b2d2f_42 := ceilingMet 50000000
theorem rule_089c427b2d2f_42 (actual : Nat) : check_089c427b2d2f_42 actual = true ↔ actual - 50000000 = 0 :=
  ceiling_excess 50000000 actual
example : (check_089c427b2d2f_42 49999999, check_089c427b2d2f_42 50000000, check_089c427b2d2f_42 50000001) = (true, true, false) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文
第十六条　基础测绘成果应当定期更新。
本省基础测绘成果应当按照下列规定进行更新：
（一）全省统一布设的测绘控制网，十年至十五年更新一次；
（二）1∶5000、1∶10000国家基本比例尺地图、影像图和数字化产品至少三年更新一次；
（三）1∶500、1∶1000、1∶2000国家基本比例尺地图、影像图和数字化产品，自然灾害多发地区，以及经济建设、国防建设、社会发展和生态保护急需的基础测绘成果应当及时更新。
数量下限 · 「至少三年」
-/
def check_e5abfe534a05_16 := floorMet 3
theorem rule_e5abfe534a05_16 (actual : Nat) : check_e5abfe534a05_16 actual = true ↔ 3 - actual = 0 :=
  floor_gap 3 actual
example : (check_e5abfe534a05_16 2, check_e5abfe534a05_16 3, check_e5abfe534a05_16 4) = (false, true, true) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文
第二十六条　经营者对其销售的商品应当承担修理义务，保修期限不得少于六个月；商品不符合质量要求的，应当免费修理。国家另有规定和消费者、经营者另有约定的除外。
经营者未在规定或者约定的期限内修复商品，按照商品性质能够提供替代品的，在逾期修理期间，应当提供同类商品供消费者在修理期间使用。
数量下限 · 「不得少于六个月」
-/
def check_79513a30ca8f_26 := floorMet 6
theorem rule_79513a30ca8f_26 (actual : Nat) : check_79513a30ca8f_26 actual = true ↔ 6 - actual = 0 :=
  floor_gap 6 actual
example : (check_79513a30ca8f_26 5, check_79513a30ca8f_26 6, check_79513a30ca8f_26 7) = (false, true, true) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文
第七十六条　违反本条例第二十四条第二款、第三十三条第一项至第十三项、第三十四条规定的，经营者除承担相应的民事责任外，其他有关法律、法规对处罚机关和处罚方式有规定的，依照法律、法规的规定执行；法律、法规未作规定的，由市场监督管理部门或者其他有关行政部门责令改正，可以根据情节单处或者并处警告、没收违法所得、处以违法所得一倍以上十倍以下的罚款，没有违法所得的，处以五十万元以下的罚款；情节严重的，责令停业整顿、吊销营业执照，并记入信用档案，向社会公布。
倍数罚款 · 「一倍以上十倍以下的罚款」
-/
def check_79513a30ca8f_76 := scaledBand 1 10
theorem rule_79513a30ca8f_76 (base paid : Nat) :
    check_79513a30ca8f_76 base paid = true ↔ 0 < base ∧ 1 * base ≤ paid ∧
      paid - 1 * base ≤ 9 * base :=
  scaled_offset 1 10 base paid (by decide)
example : (check_79513a30ca8f_76 101 100, check_79513a30ca8f_76 101 101, check_79513a30ca8f_76 101 1010, check_79513a30ca8f_76 101 1011, check_79513a30ca8f_76 0 0) =
    (false, true, true, false, false) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文
第五十三条　消防救援部门在消防监督检查中发现下列火灾隐患，不及时消除隐患可能严重危害公共安全的，应当依照规定对危险部位或者场所采取临时查封措施：
（一）疏散通道、安全出口数量不足或者严重堵塞，已不具备安全疏散条件的；
（二）建筑消防设施严重损坏，不再具备防火灭火功能的；
（三）人员密集场所违反消防安全规定，使用、储存易燃易爆危险品的；
（四）公众聚集场所违反消防技术标准，采用易燃、可燃材料装修，可能导致重大人员伤亡的；
（五）其他可能严重威胁公共安全的火灾隐患。
临时查封期限不得超过三十日，逾期未消除火灾隐患的，消防救援部门可以依法延长查封期限。
数量上限 · 「不得超过三十日」
-/
def check_a983eb2c3aed_53 := ceilingMet 30
theorem rule_a983eb2c3aed_53 (actual : Nat) : check_a983eb2c3aed_53 actual = true ↔ actual - 30 = 0 :=
  ceiling_excess 30 actual
example : (check_a983eb2c3aed_53 29, check_a983eb2c3aed_53 30, check_a983eb2c3aed_53 31) = (true, true, false) := by decide

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文
第十九条　建设项目确需临时占用湿地的，用地单位或者个人应当依据土地管理法、水法、森林法、草原法等有关法律法规的规定办理，并向有关主管部门提交湿地临时占用方案，明确湿地占用范围、期限、用途、相应的修复措施等。
临时占用湿地的期限一般不得超过二年，并不得在临时占用的湿地上修建永久性建筑物。
临时占用湿地期满后一年内，用地单位或者个人应当恢复湿地面积和生态条件。
数量上限 · 「不得超过二年」
-/
def check_ec8e9484c4d5_19 := ceilingMet 2
theorem rule_ec8e9484c4d5_19 (actual : Nat) : check_ec8e9484c4d5_19 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_ec8e9484c4d5_19 1, check_ec8e9484c4d5_19 2, check_ec8e9484c4d5_19 3) = (true, true, false) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第二十一条　管道燃气应当按照国家有关规定实行特许经营制度。
特许经营的实施方案由设区的市、县（市、区）燃气管理部门组织制定，并报本级人民政府批准。设区的市、县（市、区）人民政府应当通过招标、谈判等公开竞争方式选择管道燃气特许经营企业，并依法签订特许经营协议。
管道燃气项目运营中，燃气管理部门应当根据管道燃气特许经营协议，对管道燃气经营企业经营情况进行中期评估，评估周期一般不低于两年，特殊情况下可以实施年度评估。
数量下限 · 「不低于两年」
-/
def check_5a07a741cbbe_21 := floorMet 2
theorem rule_5a07a741cbbe_21 (actual : Nat) : check_5a07a741cbbe_21 actual = true ↔ 2 - actual = 0 :=
  floor_gap 2 actual
example : (check_5a07a741cbbe_21 1, check_5a07a741cbbe_21 2, check_5a07a741cbbe_21 3) = (false, true, true) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第二十六条　燃气燃烧器具安装维修企业，应当遵守下列规定：
（一）按照国家标准和规范安装、维修燃气燃烧器具，安装、维修材料和配件符合国家标准；
（二）不得擅自移动燃气计量表和表前燃气设施；
（三）燃气燃烧器具安装后，向用户提供安装检验合格证书；
（四）设定不低于一年的安装保修期。
对用户提供的不符合标准的燃气燃烧器具或者提出的不符合安全规范的要求，燃气燃烧器具安装维修人员有权拒绝安装维修。
数量下限 · 「不低于一年」
-/
def check_5a07a741cbbe_26 := floorMet 1
theorem rule_5a07a741cbbe_26 (actual : Nat) : check_5a07a741cbbe_26 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_5a07a741cbbe_26 0, check_5a07a741cbbe_26 1, check_5a07a741cbbe_26 2) = (false, true, true) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文
第四十八条　违反本条例规定，燃气用户及相关单位和个人有下列行为之一的，由县级以上燃气管理部门责令限期改正；逾期不改正的，对单位可以处十万元以下罚款，对个人可以处一千元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）进行危害燃气设施安全的装饰、装修活动；
（二）加热、摔、砸燃气气瓶或者在使用时倒卧燃气气瓶；
（三）擅自改动燃气管道；
（四）在同一房间内使用两种及以上燃气。
罚款上限 · 「十万元以下罚款」
-/
def check_5a07a741cbbe_48 := ceilingMet 10000000
theorem rule_5a07a741cbbe_48 (actual : Nat) : check_5a07a741cbbe_48 actual = true ↔ actual - 10000000 = 0 :=
  ceiling_excess 10000000 actual
example : (check_5a07a741cbbe_48 9999999, check_5a07a741cbbe_48 10000000, check_5a07a741cbbe_48 10000001) = (true, true, false) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文
第六十一条　  
物业管理委员会的任期一般不超过二年；超过二年的，街道办事处或者乡（镇）人民政府可以根据需要决定适当延长任期。
物业管理委员会应当在任期内推动成立业主大会、选举产生业主委员会；任期届满仍未成立业主大会、选举业主委员会的，由街道办事处或者乡（镇）人民政府、社区党组织重新组建物业管理委员会。
数量上限 · 「不超过二年」
-/
def check_8fbd45f5ed53_61 := ceilingMet 2
theorem rule_8fbd45f5ed53_61 (actual : Nat) : check_8fbd45f5ed53_61 actual = true ↔ actual - 2 = 0 :=
  ceiling_excess 2 actual
example : (check_8fbd45f5ed53_61 1, check_8fbd45f5ed53_61 2, check_8fbd45f5ed53_61 3) = (true, true, false) := by decide

end LocalLaw.Supplement
