import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十八条（节选）　在考古调查、勘探中发现文物的，应当按照文物保护的要求制定文物保护方案；
分句条件义务
-/
def check_5c4892e7d977_18 : Branch := ⟨.d, "在考古调查、勘探中发现文物的", "", "按照文物保护的要求制定文物保护方案", ""⟩
theorem rule_5c4892e7d977_18 (e) :
    evaluate check_5c4892e7d977_18 e = .opposed ↔ Violated check_5c4892e7d977_18 e :=
  conflict_iff _ _
example : tests check_5c4892e7d977_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第二十六条（节选）　侵权产品已经入境的，不得销售、使用该侵权产品或者以任何其他形式将其投放市场；
分句条件禁止
-/
def check_a8fc664d59d5_26 : Branch := ⟨.b, "侵权产品已经入境的", "", "销售、使用该侵权产品或者以任何其他形式将其投放市场", ""⟩
theorem rule_a8fc664d59d5_26 (e) :
    evaluate check_a8fc664d59d5_26 e = .opposed ↔ Violated check_a8fc664d59d5_26 e :=
  conflict_iff _ _
example : tests check_a8fc664d59d5_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a289579a0951
原文节选
第十三条（节选）　在医疗活动中采用现代科学技术方法的，应当有利于发挥中医药特色和优势。
分句条件义务
-/
def check_67c369af68a3_13 : Branch := ⟨.d, "在医疗活动中采用现代科学技术方法的", "", "有利于发挥中医药特色和优势", ""⟩
theorem rule_67c369af68a3_13 (e) :
    evaluate check_67c369af68a3_13 e = .opposed ↔ Violated check_67c369af68a3_13 e :=
  conflict_iff _ _
example : tests check_67c369af68a3_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第二十九条（节选）　实习单位应当对实习学生加强安全保护，不得安排可能影响学生身心健康的实习活动。
义务与禁止
-/
def check_a5c6ea98f137_29 : Branch := ⟨.db, "", "实习单位", "对实习学生加强安全保护", "安排可能影响学生身心健康的实习活动"⟩
theorem rule_a5c6ea98f137_29 (e) :
    evaluate check_a5c6ea98f137_29 e = .opposed ↔ Violated check_a5c6ea98f137_29 e :=
  conflict_iff _ _
example : tests check_a5c6ea98f137_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第三十九条（节选）　有条件的，应当设置临时接送学生车辆的停车点；
分句条件义务
-/
def check_a5c6ea98f137_39 : Branch := ⟨.d, "有条件的", "", "设置临时接送学生车辆的停车点", ""⟩
theorem rule_a5c6ea98f137_39 (e) :
    evaluate check_a5c6ea98f137_39 e = .opposed ↔ Violated check_a5c6ea98f137_39 e :=
  conflict_iff _ _
example : tests check_a5c6ea98f137_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四十五条（节选）　发生教职工和学生伤亡的，应当及时告知受伤害者亲属和学生监护人。
分句条件义务
-/
def check_a5c6ea98f137_45 : Branch := ⟨.d, "发生教职工和学生伤亡的", "", "及时告知受伤害者亲属和学生监护人", ""⟩
theorem rule_a5c6ea98f137_45 (e) :
    evaluate check_a5c6ea98f137_45 e = .opposed ↔ Violated check_a5c6ea98f137_45 e :=
  conflict_iff _ _
example : tests check_a5c6ea98f137_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第十一条（节选）　学校不得采取或者变相采取考试、考核、测试等形式选拔学生，不得将各种竞赛成绩、各类考级证书、奖励、捐助等作为入学的条件和编班的依据。
两项禁止
-/
def check_94d3dd12bdde_11 : Branch := ⟨.bb, "", "学校", "采取或者变相采取考试、考核、测试等形式选拔学生", "将各种竞赛成绩、各类考级证书、奖励、捐助等作为入学的条件和编班的依据"⟩
theorem rule_94d3dd12bdde_11 (e) :
    evaluate check_94d3dd12bdde_11 e = .opposed ↔ Violated check_94d3dd12bdde_11 e :=
  conflict_iff _ _
example : tests check_94d3dd12bdde_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第十四条（节选）　学生因户籍变更或者其他原因需要转学的，转出和转入的学校应当及时办理有关手续，不得拒转、拒收或者附设条件。
条件下的义务与禁止
-/
def check_94d3dd12bdde_14 : Branch := ⟨.db, "学生因户籍变更或者其他原因需要转学的", "转出和转入的学校", "及时办理有关手续", "拒转、拒收或者附设条件"⟩
theorem rule_94d3dd12bdde_14 (e) :
    evaluate check_94d3dd12bdde_14 e = .opposed ↔ Violated check_94d3dd12bdde_14 e :=
  conflict_iff _ _
example : tests check_94d3dd12bdde_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第十五条（节选）　自行实施义务教育的，应当将招生情况、办学条件、课程设置和教学计划等，报所在地县（市、区）人民政府教育行政部门批准。
分句条件义务
-/
def check_94d3dd12bdde_15 : Branch := ⟨.d, "自行实施义务教育的", "", "将招生情况、办学条件、课程设置和教学计划等，报所在地县（市、区）人民政府教育行政部门批准", ""⟩
theorem rule_94d3dd12bdde_15 (e) :
    evaluate check_94d3dd12bdde_15 e = .opposed ↔ Violated check_94d3dd12bdde_15 e :=
  conflict_iff _ _
example : tests check_94d3dd12bdde_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第十九条（节选）　新建学校达不到标准的，不得投入使用；
分句条件禁止
-/
def check_94d3dd12bdde_19 : Branch := ⟨.b, "新建学校达不到标准的", "", "投入使用", ""⟩
theorem rule_94d3dd12bdde_19 (e) :
    evaluate check_94d3dd12bdde_19 e = .opposed ↔ Violated check_94d3dd12bdde_19 e :=
  conflict_iff _ _
example : tests check_94d3dd12bdde_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第二十五条（节选）　未经教育行政部门同意，任何单位不得到学校开展有关活动。
分句条件禁止
-/
def check_94d3dd12bdde_25 : Branch := ⟨.b, "未经教育行政部门同意", "任何单位", "到学校开展有关活动", ""⟩
theorem rule_94d3dd12bdde_25 (e) :
    evaluate check_94d3dd12bdde_25 e = .opposed ↔ Violated check_94d3dd12bdde_25 e :=
  conflict_iff _ _
example : tests check_94d3dd12bdde_25 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第四十二条（节选）　在岗教师经培训仍不能胜任教育教学工作的，应当安排其转岗或者解聘。
分句条件义务
-/
def check_94d3dd12bdde_42 : Branch := ⟨.d, "在岗教师经培训仍不能胜任教育教学工作的", "", "安排其转岗或者解聘", ""⟩
theorem rule_94d3dd12bdde_42 (e) :
    evaluate check_94d3dd12bdde_42 e = .opposed ↔ Violated check_94d3dd12bdde_42 e :=
  conflict_iff _ _
example : tests check_94d3dd12bdde_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第十三条（节选）　乡镇人民代表大会举行会议时，不是本级人民代表大会代表的乡镇人民政府领导人员应当列席会议；
分句条件义务
-/
def check_1c91a4cc3275_13 : Branch := ⟨.d, "乡镇人民代表大会举行会议时", "不是本级人民代表大会代表的乡镇人民政府领导人员", "列席会议", ""⟩
theorem rule_1c91a4cc3275_13 (e) :
    evaluate check_1c91a4cc3275_13 e = .opposed ↔ Violated check_1c91a4cc3275_13 e :=
  conflict_iff _ _
example : tests check_1c91a4cc3275_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第二十二条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_1c91a4cc3275_22 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_1c91a4cc3275_22 (e) :
    evaluate check_1c91a4cc3275_22 e = .opposed ↔ Violated check_1c91a4cc3275_22 e :=
  conflict_iff _ _
example : tests check_1c91a4cc3275_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省人民代表大会常务委员会立法听证规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd7e24e46
原文节选
第二十三条（节选）　省人大法制委员会在审议法规时，应当对听证会提出的意见进行审议，并在审议结果报告中对听证会提出的意见采纳情况予以说明。
条件下的两项义务
-/
def check_a407cbedce81_23 : Branch := ⟨.dd, "省人大法制委员会在审议法规时", "", "对听证会提出的意见进行审议", "在审议结果报告中对听证会提出的意见采纳情况予以说明"⟩
theorem rule_a407cbedce81_23 (e) :
    evaluate check_a407cbedce81_23 e = .opposed ↔ Violated check_a407cbedce81_23 e :=
  conflict_iff _ _
example : tests check_a407cbedce81_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_98e040e8498d_19 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_98e040e8498d_19 (e) :
    evaluate check_98e040e8498d_19 e = .opposed ↔ Violated check_98e040e8498d_19 e :=
  conflict_iff _ _
example : tests check_98e040e8498d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十一条（节选）　受质询的机关在代表团会议或者有关的专门委员会会议上答复质询的，有关的代表团或者专门委员会应当将答复质询案的情况向主席团报告。
分句条件义务
-/
def check_12b985e4e692_51 : Branch := ⟨.d, "受质询的机关在代表团会议或者有关的专门委员会会议上答复质询的", "有关的代表团或者专门委员会", "将答复质询案的情况向主席团报告", ""⟩
theorem rule_12b985e4e692_51 (e) :
    evaluate check_12b985e4e692_51 e = .opposed ↔ Violated check_12b985e4e692_51 e :=
  conflict_iff _ _
example : tests check_12b985e4e692_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省价格管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345c3a02f470a
原文节选
第四十二条（节选）　经营者对价格行政处罚决定不服的，应当先依法申请行政复议；
分句条件义务
-/
def check_1773282985a8_42 : Branch := ⟨.d, "经营者对价格行政处罚决定不服的", "", "先依法申请行政复议", ""⟩
theorem rule_1773282985a8_42 (e) :
    evaluate check_1773282985a8_42 e = .opposed ↔ Violated check_1773282985a8_42 e :=
  conflict_iff _ _
example : tests check_1773282985a8_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第十二条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对经营主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_b04f1925291a_12 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对经营主体因此受到的损失予以补偿"⟩
theorem rule_b04f1925291a_12 (e) :
    evaluate check_b04f1925291a_12 e = .opposed ↔ Violated check_b04f1925291a_12 e :=
  conflict_iff _ _
example : tests check_b04f1925291a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第十三条（节选）　大型企业不得利用或者变相利用优势地位要求中小微企业接受不合理付款期限、方式等交易条件，不得拒绝支付、拖欠中小微企业应收账款。
两项禁止
-/
def check_b04f1925291a_13 : Branch := ⟨.bb, "", "大型企业", "利用或者变相利用优势地位要求中小微企业接受不合理付款期限、方式等交易条件", "拒绝支付、拖欠中小微企业应收账款"⟩
theorem rule_b04f1925291a_13 (e) :
    evaluate check_b04f1925291a_13 e = .opposed ↔ Violated check_b04f1925291a_13 e :=
  conflict_iff _ _
example : tests check_b04f1925291a_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第三十五条（节选）　商业银行等金融机构应当按照国家有关规定规范收费行为，不得违规向服务对象收取不合理费用。
义务与禁止
-/
def check_b04f1925291a_35 : Branch := ⟨.db, "", "商业银行等金融机构", "按照国家有关规定规范收费行为", "违规向服务对象收取不合理费用"⟩
theorem rule_b04f1925291a_35 (e) :
    evaluate check_b04f1925291a_35 e = .opposed ↔ Violated check_b04f1925291a_35 e :=
  conflict_iff _ _
example : tests check_b04f1925291a_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第五十二条（节选）　任何单位和个人不得捏造虚假信息或者歪曲事实进行不实报道，不得利用新闻报道向经营主体索取财物或者谋取其他利益。
两项禁止
-/
def check_b04f1925291a_52 : Branch := ⟨.bb, "", "任何单位和个人", "捏造虚假信息或者歪曲事实进行不实报道", "利用新闻报道向经营主体索取财物或者谋取其他利益"⟩
theorem rule_b04f1925291a_52 (e) :
    evaluate check_b04f1925291a_52 e = .opposed ↔ Violated check_b04f1925291a_52 e :=
  conflict_iff _ _
example : tests check_b04f1925291a_52 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第八条（节选）　不具备设置条件的，应当委托经批准设立从事会计代理记账业务的中介机构代理记账，并签订书面委托合同。
条件下的两项义务
-/
def check_e3ba323f7c05_8 : Branch := ⟨.dd, "不具备设置条件的", "", "委托经批准设立从事会计代理记账业务的中介机构代理记账", "签订书面委托合同"⟩
theorem rule_e3ba323f7c05_8 (e) :
    evaluate check_e3ba323f7c05_8 e = .opposed ↔ Violated check_e3ba323f7c05_8 e :=
  conflict_iff _ _
example : tests check_e3ba323f7c05_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第二十三条（节选）　单位委托有相应资质的会计师事务所进行审计的，不得以任何方式要求注册会计师及其所在会计师事务所出具不实的审计报告；
分句条件禁止
-/
def check_e3ba323f7c05_23 : Branch := ⟨.b, "单位委托有相应资质的会计师事务所进行审计的", "", "以任何方式要求注册会计师及其所在会计师事务所出具不实的审计报告", ""⟩
theorem rule_e3ba323f7c05_23 (e) :
    evaluate check_e3ba323f7c05_23 e = .opposed ↔ Violated check_e3ba323f7c05_23 e :=
  conflict_iff _ _
example : tests check_e3ba323f7c05_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第四十四条（节选）　电力用户拒不整改的，供电企业应当报电力管理部门依法及时处理；
分句条件义务
-/
def check_ceb74e470c72_44 : Branch := ⟨.d, "电力用户拒不整改的", "供电企业", "报电力管理部门依法及时处理", ""⟩
theorem rule_ceb74e470c72_44 (e) :
    evaluate check_ceb74e470c72_44 e = .opposed ↔ Violated check_ceb74e470c72_44 e :=
  conflict_iff _ _
example : tests check_ceb74e470c72_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第四十七条（节选）　行业协会、商会等社会组织应当坚持入会自愿、退会自由的原则，不得依托政府部门、利用垄断优势和行业影响力强制或者变相强制中小企业入会、阻碍退会。
义务与禁止
-/
def check_8feb23118829_47 : Branch := ⟨.db, "", "行业协会、商会等社会组织", "坚持入会自愿、退会自由的原则", "依托政府部门、利用垄断优势和行业影响力强制或者变相强制中小企业入会、阻碍退会"⟩
theorem rule_8feb23118829_47 (e) :
    evaluate check_8feb23118829_47 e = .opposed ↔ Violated check_8feb23118829_47 e :=
  conflict_iff _ _
example : tests check_8feb23118829_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第五十四条（节选）　县级以上人民政府及其有关部门应当履行向中小企业依法作出的政策承诺以及在招商引资、政府与社会资本合作、政府采购招标等经济活动中与中小企业签订的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_8feb23118829_54 : Branch := ⟨.db, "", "县级以上人民政府及其有关部门", "履行向中小企业依法作出的政策承诺以及在招商引资、政府与社会资本合作、政府采购招标等经济活动中与中小企业签订的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_8feb23118829_54 (e) :
    evaluate check_8feb23118829_54 e = .opposed ↔ Violated check_8feb23118829_54 e :=
  conflict_iff _ _
example : tests check_8feb23118829_54 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第五十五条（节选）　机关、事业单位和大型企业不得要求中小企业接受不合理的付款期限、方式、条件和违约责任等交易条件，不得违约拖欠中小企业的货物、工程、服务款项。
两项禁止
-/
def check_8feb23118829_55 : Branch := ⟨.bb, "", "机关、事业单位和大型企业", "要求中小企业接受不合理的付款期限、方式、条件和违约责任等交易条件", "违约拖欠中小企业的货物、工程、服务款项"⟩
theorem rule_8feb23118829_55 (e) :
    evaluate check_8feb23118829_55 e = .opposed ↔ Violated check_8feb23118829_55 e :=
  conflict_iff _ _
example : tests check_8feb23118829_55 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第十八条（节选）　需要使用道路、医疗、空域、水域、无线电频率等社会公共资源的，应当依法办理相关手续。
分句条件义务
-/
def check_646e60b1800d_18 : Branch := ⟨.d, "需要使用道路、医疗、空域、水域、无线电频率等社会公共资源的", "", "依法办理相关手续", ""⟩
theorem rule_646e60b1800d_18 (e) :
    evaluate check_646e60b1800d_18 e = .opposed ↔ Violated check_646e60b1800d_18 e :=
  conflict_iff _ _
example : tests check_646e60b1800d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第二十四条（节选）　确需处置的，应当遵守国家有关处置文献信息的规定。
分句条件义务
-/
def check_096982c4a34c_24 : Branch := ⟨.d, "确需处置的", "", "遵守国家有关处置文献信息的规定", ""⟩
theorem rule_096982c4a34c_24 (e) :
    evaluate check_096982c4a34c_24 e = .opposed ↔ Violated check_096982c4a34c_24 e :=
  conflict_iff _ _
example : tests check_096982c4a34c_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第十二条（节选）　编制城市、村镇等规划或者审批建设用地涉及公路建筑控制区边界外缘邻近区域的，应当征求交通运输主管部门的意见，并依法注明建筑物、地面构筑物与公路的控制距离。
条件下的两项义务
-/
def check_85b302223cfa_12 : Branch := ⟨.dd, "编制城市、村镇等规划或者审批建设用地涉及公路建筑控制区边界外缘邻近区域的", "", "征求交通运输主管部门的意见", "依法注明建筑物、地面构筑物与公路的控制距离"⟩
theorem rule_85b302223cfa_12 (e) :
    evaluate check_85b302223cfa_12 e = .opposed ↔ Violated check_85b302223cfa_12 e :=
  conflict_iff _ _
example : tests check_85b302223cfa_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第三十四条（节选）　公路养护机构、公路经营管理单位在实施公路养护作业前，应当制定公路养护作业方案，并同步制定相应的交通组织方案。
条件下的两项义务
-/
def check_85b302223cfa_34 : Branch := ⟨.dd, "公路养护机构、公路经营管理单位在实施公路养护作业前", "", "制定公路养护作业方案", "同步制定相应的交通组织方案"⟩
theorem rule_85b302223cfa_34 (e) :
    evaluate check_85b302223cfa_34 e = .opposed ↔ Violated check_85b302223cfa_34 e :=
  conflict_iff _ _
example : tests check_85b302223cfa_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第五十五条（节选）　难以移动的，应当持续开启危险报警闪光灯，并在来车方向一百五十米以外设置故障车警告标志牌；
条件下的两项义务
-/
def check_85b302223cfa_55 : Branch := ⟨.dd, "难以移动的", "", "持续开启危险报警闪光灯", "在来车方向一百五十米以外设置故障车警告标志牌"⟩
theorem rule_85b302223cfa_55 (e) :
    evaluate check_85b302223cfa_55 e = .opposed ↔ Violated check_85b302223cfa_55 e :=
  conflict_iff _ _
example : tests check_85b302223cfa_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第五十七条（节选）　在其他公路上进行机动车驾驶培训的，应当遵守公安机关交通管理部门对于行驶时间和路段的规定，并确保不妨碍其他车辆安全通行。
条件下的两项义务
-/
def check_85b302223cfa_57 : Branch := ⟨.dd, "在其他公路上进行机动车驾驶培训的", "", "遵守公安机关交通管理部门对于行驶时间和路段的规定", "确保不妨碍其他车辆安全通行"⟩
theorem rule_85b302223cfa_57 (e) :
    evaluate check_85b302223cfa_57 e = .opposed ↔ Violated check_85b302223cfa_57 e :=
  conflict_iff _ _
example : tests check_85b302223cfa_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第二十七条（节选）　国家和本省没有制定标准的，应当按照双方签订的作业合同或者协议约定的标准执行。
分句条件义务
-/
def check_34baffc9cf3a_27 : Branch := ⟨.d, "国家和本省没有制定标准的", "", "按照双方签订的作业合同或者协议约定的标准执行", ""⟩
theorem rule_34baffc9cf3a_27 (e) :
    evaluate check_34baffc9cf3a_27 e = .opposed ↔ Violated check_34baffc9cf3a_27 e :=
  conflict_iff _ _
example : tests check_34baffc9cf3a_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三十条（节选）　包装销售的农产品有分级标准的，应当标明质量等级；
分句条件义务
-/
def check_f553e5b81196_30 : Branch := ⟨.d, "包装销售的农产品有分级标准的", "", "标明质量等级", ""⟩
theorem rule_f553e5b81196_30 (e) :
    evaluate check_f553e5b81196_30 e = .opposed ↔ Violated check_f553e5b81196_30 e :=
  conflict_iff _ _
example : tests check_f553e5b81196_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第十一条（节选）　确有必要关闭、闲置或者拆除的，应当经所在地的市（州）、县（市、区）人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_fb350007d8fa_11 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经所在地的市（州）、县（市、区）人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_fb350007d8fa_11 (e) :
    evaluate check_fb350007d8fa_11 e = .opposed ↔ Violated check_fb350007d8fa_11 e :=
  conflict_iff _ _
example : tests check_fb350007d8fa_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第三十一条（节选）　财务往来较多的，应当每月公布一次。
分句条件义务
-/
def check_2af2d57af4c8_31 : Branch := ⟨.d, "财务往来较多的", "", "每月公布一次", ""⟩
theorem rule_2af2d57af4c8_31 (e) :
    evaluate check_2af2d57af4c8_31 e = .opposed ↔ Violated check_2af2d57af4c8_31 e :=
  conflict_iff _ _
example : tests check_2af2d57af4c8_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十八条（节选）　农村饮用水集中供水工程竣工后，应当按照相关规定进行验收；
分句条件义务
-/
def check_8a8a1fd97796_18 : Branch := ⟨.d, "农村饮用水集中供水工程竣工后", "", "按照相关规定进行验收", ""⟩
theorem rule_8a8a1fd97796_18 (e) :
    evaluate check_8a8a1fd97796_18 e = .opposed ↔ Violated check_8a8a1fd97796_18 e :=
  conflict_iff _ _
example : tests check_8a8a1fd97796_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第三十一条（节选）　计量误差超过规定标准的，产权人应当更换水表，并承担检测费用；
条件下的两项义务
-/
def check_8a8a1fd97796_31 : Branch := ⟨.dd, "计量误差超过规定标准的", "产权人", "更换水表", "承担检测费用"⟩
theorem rule_8a8a1fd97796_31 (e) :
    evaluate check_8a8a1fd97796_31 e = .opposed ↔ Violated check_8a8a1fd97796_31 e :=
  conflict_iff _ _
example : tests check_8a8a1fd97796_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二十八条（节选）　种子、肥料、农药、兽药、饲料和饲料添加剂等农业投入品生产经营企业组织农民培训时，应当科学、客观地介绍产品功能，不得虚假宣传或者夸大产品功效。
条件下的义务与禁止
-/
def check_5eb2087f7e16_28 : Branch := ⟨.db, "种子、肥料、农药、兽药、饲料和饲料添加剂等农业投入品生产经营企业组织农民培训时", "", "科学、客观地介绍产品功能", "虚假宣传或者夸大产品功效"⟩
theorem rule_5eb2087f7e16_28 (e) :
    evaluate check_5eb2087f7e16_28 e = .opposed ↔ Violated check_5eb2087f7e16_28 e :=
  conflict_iff _ _
example : tests check_5eb2087f7e16_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第十二条（节选）　涉及其他备案审查机关的，应当由各制定机关分别向相关备案审查机关报送备案。
分句条件义务
-/
def check_d8449a05defa_12 : Branch := ⟨.d, "涉及其他备案审查机关的", "", "由各制定机关分别向相关备案审查机关报送备案", ""⟩
theorem rule_d8449a05defa_12 (e) :
    evaluate check_d8449a05defa_12 e = .opposed ↔ Violated check_d8449a05defa_12 e :=
  conflict_iff _ _
example : tests check_d8449a05defa_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十条（节选）　调解成立的，双方当事人应当签署调解协议或者订立新的合同；
分句条件义务
-/
def check_997b5354c23e_20 : Branch := ⟨.d, "调解成立的", "双方当事人", "签署调解协议或者订立新的合同", ""⟩
theorem rule_997b5354c23e_20 (e) :
    evaluate check_997b5354c23e_20 e = .opposed ↔ Violated check_997b5354c23e_20 e :=
  conflict_iff _ _
example : tests check_997b5354c23e_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第二十八条（节选）　工商行政管理部门和其他有关行政主管部门的工作人员依法执行公务时，应当出示执法检查证件，并为当事人保守商业秘密。
条件下的两项义务
-/
def check_997b5354c23e_28 : Branch := ⟨.dd, "工商行政管理部门和其他有关行政主管部门的工作人员依法执行公务时", "", "出示执法检查证件", "为当事人保守商业秘密"⟩
theorem rule_997b5354c23e_28 (e) :
    evaluate check_997b5354c23e_28 e = .opposed ↔ Violated check_997b5354c23e_28 e :=
  conflict_iff _ _
example : tests check_997b5354c23e_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十二条（节选）　经过其他噪声敏感建筑物集中区域的，应当在可能造成噪声污染的重点路段设置声屏障或者采取其他减少振动、降低噪声的措施。
分句条件义务
-/
def check_cf53ef22d39b_12 : Branch := ⟨.d, "经过其他噪声敏感建筑物集中区域的", "", "在可能造成噪声污染的重点路段设置声屏障或者采取其他减少振动、降低噪声的措施", ""⟩
theorem rule_cf53ef22d39b_12 (e) :
    evaluate check_cf53ef22d39b_12 e = .opposed ↔ Violated check_cf53ef22d39b_12 e :=
  conflict_iff _ _
example : tests check_cf53ef22d39b_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十三条（节选）　因铁路运行排放噪声造成严重污染的，铁路运输企业和市（州）、县（市、区）人民政府应当对噪声污染情况进行调查，制定噪声污染综合治理方案。
分句条件义务
-/
def check_cf53ef22d39b_13 : Branch := ⟨.d, "因铁路运行排放噪声造成严重污染的", "铁路运输企业和市（州）、县（市、区）人民政府", "对噪声污染情况进行调查，制定噪声污染综合治理方案", ""⟩
theorem rule_cf53ef22d39b_13 (e) :
    evaluate check_cf53ef22d39b_13 e = .opposed ↔ Violated check_cf53ef22d39b_13 e :=
  conflict_iff _ _
example : tests check_cf53ef22d39b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第五十九条（节选）　修订或者修正的，应当载明原法规通过的日期和机关、修订或者修正通过的日期和机关；
分句条件义务
-/
def check_32091514bb1a_59 : Branch := ⟨.d, "修订或者修正的", "", "载明原法规通过的日期和机关、修订或者修正通过的日期和机关", ""⟩
theorem rule_32091514bb1a_59 (e) :
    evaluate check_32091514bb1a_59 e = .opposed ↔ Violated check_32091514bb1a_59 e :=
  conflict_iff _ _
example : tests check_32091514bb1a_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第二十条（节选）　地震安全性评价报告编制完成后，建设单位应当将地震安全性评价报告报送省人民政府地震工作主管部门审定；
分句条件义务
-/
def check_d934c067feff_20 : Branch := ⟨.d, "地震安全性评价报告编制完成后", "建设单位", "将地震安全性评价报告报送省人民政府地震工作主管部门审定", ""⟩
theorem rule_d934c067feff_20 (e) :
    evaluate check_d934c067feff_20 e = .opposed ↔ Violated check_d934c067feff_20 e :=
  conflict_iff _ _
example : tests check_d934c067feff_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第十二条（节选）　确因季节原因不能完成的，应当确定绿化建设完成期限并在小区内公示；
分句条件义务
-/
def check_bd49e22160c2_12 : Branch := ⟨.d, "确因季节原因不能完成的", "", "确定绿化建设完成期限并在小区内公示", ""⟩
theorem rule_bd49e22160c2_12 (e) :
    evaluate check_bd49e22160c2_12 e = .opposed ↔ Violated check_bd49e22160c2_12 e :=
  conflict_iff _ _
example : tests check_bd49e22160c2_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第十四条（节选）　给买受人造成损失的，房地产开发企业应当依法承担赔偿责任。
分句条件义务
-/
def check_bd49e22160c2_14 : Branch := ⟨.d, "给买受人造成损失的", "房地产开发企业", "依法承担赔偿责任", ""⟩
theorem rule_bd49e22160c2_14 (e) :
    evaluate check_bd49e22160c2_14 e = .opposed ↔ Violated check_bd49e22160c2_14 e :=
  conflict_iff _ _
example : tests check_bd49e22160c2_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第十二条（节选）　对符合规定条件的，县（市、区）见义勇为工作机构应当在十五个工作日内组织评审委员会评审，提出评审意见。
分句条件义务
-/
def check_17d1838a5481_12 : Branch := ⟨.d, "对符合规定条件的", "县（市、区）见义勇为工作机构", "在十五个工作日内组织评审委员会评审，提出评审意见", ""⟩
theorem rule_17d1838a5481_12 (e) :
    evaluate check_17d1838a5481_12 e = .opposed ↔ Violated check_17d1838a5481_12 e :=
  conflict_iff _ _
example : tests check_17d1838a5481_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第十四条（节选）　公示期间无异议的，县（市、区）见义勇为工作机构应当予以认定，并书面告知申报人、推荐人。
条件下的两项义务
-/
def check_17d1838a5481_14 : Branch := ⟨.dd, "公示期间无异议的", "县（市、区）见义勇为工作机构", "予以认定", "书面告知申报人、推荐人"⟩
theorem rule_17d1838a5481_14 (e) :
    evaluate check_17d1838a5481_14 e = .opposed ↔ Violated check_17d1838a5481_14 e :=
  conflict_iff _ _
example : tests check_17d1838a5481_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十一条（节选）　申请从事个体经营活动、自主创业的，市场监督管理、税务、公安、卫生健康等部门应当依法优先办理证照、减免相关费用。
分句条件义务
-/
def check_17d1838a5481_31 : Branch := ⟨.d, "申请从事个体经营活动、自主创业的", "市场监督管理、税务、公安、卫生健康等部门", "依法优先办理证照、减免相关费用", ""⟩
theorem rule_17d1838a5481_31 (e) :
    evaluate check_17d1838a5481_31 e = .opposed ↔ Violated check_17d1838a5481_31 e :=
  conflict_iff _ _
example : tests check_17d1838a5481_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十四条（节选）　因见义勇为致使本人或者其近亲属人身、财产安全受到威胁的，公安机关应当采取有效措施予以保护；
分句条件义务
-/
def check_17d1838a5481_34 : Branch := ⟨.d, "因见义勇为致使本人或者其近亲属人身、财产安全受到威胁的", "公安机关", "采取有效措施予以保护", ""⟩
theorem rule_17d1838a5481_34 (e) :
    evaluate check_17d1838a5481_34 e = .opposed ↔ Violated check_17d1838a5481_34 e :=
  conflict_iff _ _
example : tests check_17d1838a5481_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十五条（节选）　见义勇为人员及其家属因见义勇为需要法律援助的，法律援助机构、群团组织、事业单位和社会组织应当依法提供法律援助；
分句条件义务
-/
def check_17d1838a5481_35 : Branch := ⟨.d, "见义勇为人员及其家属因见义勇为需要法律援助的", "法律援助机构、群团组织、事业单位和社会组织", "依法提供法律援助", ""⟩
theorem rule_17d1838a5481_35 (e) :
    evaluate check_17d1838a5481_35 e = .opposed ↔ Violated check_17d1838a5481_35 e :=
  conflict_iff _ _
example : tests check_17d1838a5481_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第十九条（节选）　对不符合国家生产质量管理规范或者卫生标准的，应当依法予以查处。
分句条件义务
-/
def check_572ccde5d809_19 : Branch := ⟨.d, "对不符合国家生产质量管理规范或者卫生标准的", "", "依法予以查处", ""⟩
theorem rule_572ccde5d809_19 (e) :
    evaluate check_572ccde5d809_19 e = .opposed ↔ Violated check_572ccde5d809_19 e :=
  conflict_iff _ _
example : tests check_572ccde5d809_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第十四条（节选）　从业人员在一百人以下的，应当配备专职或者兼职的安全生产管理人员。
分句条件义务
-/
def check_2c9bd9d35166_14 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职的安全生产管理人员", ""⟩
theorem rule_2c9bd9d35166_14 (e) :
    evaluate check_2c9bd9d35166_14 e = .opposed ↔ Violated check_2c9bd9d35166_14 e :=
  conflict_iff _ _
example : tests check_2c9bd9d35166_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十二条（节选）　发现安全隐患无法处理的，应当及时告知相关专业部门，并发出警示；
条件下的两项义务
-/
def check_2c9bd9d35166_32 : Branch := ⟨.dd, "发现安全隐患无法处理的", "", "及时告知相关专业部门", "发出警示"⟩
theorem rule_2c9bd9d35166_32 (e) :
    evaluate check_2c9bd9d35166_32 e = .opposed ↔ Violated check_2c9bd9d35166_32 e :=
  conflict_iff _ _
example : tests check_2c9bd9d35166_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十六条（节选）　尾矿库运行到设计最终标高或者不再进行排尾作业的，应当在一年内按照国家有关规定履行闭库程序，完成闭库。
分句条件义务
-/
def check_2c9bd9d35166_36 : Branch := ⟨.d, "尾矿库运行到设计最终标高或者不再进行排尾作业的", "", "在一年内按照国家有关规定履行闭库程序，完成闭库", ""⟩
theorem rule_2c9bd9d35166_36 (e) :
    evaluate check_2c9bd9d35166_36 e = .opposed ↔ Violated check_2c9bd9d35166_36 e :=
  conflict_iff _ _
example : tests check_2c9bd9d35166_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第三十八条（节选）　高新技术产业开发区、经济技术开发区内建设有化工园区的或者独立设置化工园区的，有关部门应当依据上下游产业链完备性、人才基础和管理能力等因素，完善落实安全防控措施。
分句条件义务
-/
def check_2c9bd9d35166_38 : Branch := ⟨.d, "高新技术产业开发区、经济技术开发区内建设有化工园区的或者独立设置化工园区的", "有关部门", "依据上下游产业链完备性、人才基础和管理能力等因素，完善落实安全防控措施", ""⟩
theorem rule_2c9bd9d35166_38 (e) :
    evaluate check_2c9bd9d35166_38 e = .opposed ↔ Violated check_2c9bd9d35166_38 e :=
  conflict_iff _ _
example : tests check_2c9bd9d35166_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第四十三条（节选）　发生生产安全事故后，生产经营单位应当及时采取措施救治有关人员；
分句条件义务
-/
def check_2c9bd9d35166_43 : Branch := ⟨.d, "发生生产安全事故后", "生产经营单位", "及时采取措施救治有关人员", ""⟩
theorem rule_2c9bd9d35166_43 (e) :
    evaluate check_2c9bd9d35166_43 e = .opposed ↔ Violated check_2c9bd9d35166_43 e :=
  conflict_iff _ _
example : tests check_2c9bd9d35166_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第六十四条（节选）　事故发生地县级以上人民政府以及负有安全生产监督管理职责的部门的负责人接到事故报告后，应当按照生产安全事故应急救援预案的要求立即到达事故现场，组织事故抢救。
分句条件义务
-/
def check_2c9bd9d35166_64 : Branch := ⟨.d, "事故发生地县级以上人民政府以及负有安全生产监督管理职责的部门的负责人接到事故报告后", "", "按照生产安全事故应急救援预案的要求立即到达事故现场，组织事故抢救", ""⟩
theorem rule_2c9bd9d35166_64 (e) :
    evaluate check_2c9bd9d35166_64 e = .opposed ↔ Violated check_2c9bd9d35166_64 e :=
  conflict_iff _ _
example : tests check_2c9bd9d35166_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_4bc68c1b298e_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_4bc68c1b298e_3 (e) :
    evaluate check_4bc68c1b298e_3 e = .opposed ↔ Violated check_4bc68c1b298e_3 e :=
  conflict_iff _ _
example : tests check_4bc68c1b298e_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三十八条（节选）　宗教活动场所中有文物但未设立专门管理机构的，宗教活动场所管理组织应当负责文物安全及保护管理工作，并接受文物行政部门的监督管理。
条件下的两项义务
-/
def check_4bc68c1b298e_38 : Branch := ⟨.dd, "宗教活动场所中有文物但未设立专门管理机构的", "宗教活动场所管理组织", "负责文物安全及保护管理工作", "接受文物行政部门的监督管理"⟩
theorem rule_4bc68c1b298e_38 (e) :
    evaluate check_4bc68c1b298e_38 e = .opposed ↔ Violated check_4bc68c1b298e_38 e :=
  conflict_iff _ _
example : tests check_4bc68c1b298e_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十四条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产，不得损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物。
两项禁止
-/
def check_4bc68c1b298e_64 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", "损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物"⟩
theorem rule_4bc68c1b298e_64 (e) :
    evaluate check_4bc68c1b298e_64 e = .opposed ↔ Violated check_4bc68c1b298e_64 e :=
  conflict_iff _ _
example : tests check_4bc68c1b298e_64 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十一条（节选）　任何单位或个人不得改变上述毕业生分配的指令性计划，不得截留改做其他工作。
两项禁止
-/
def check_8ea3a0226edc_21 : Branch := ⟨.bb, "", "任何单位或个人", "改变上述毕业生分配的指令性计划", "截留改做其他工作"⟩
theorem rule_8ea3a0226edc_21 (e) :
    evaluate check_8ea3a0226edc_21 e = .opposed ↔ Violated check_8ea3a0226edc_21 e :=
  conflict_iff _ _
example : tests check_8ea3a0226edc_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第三十三条（节选）　因主体工程完工无法修建或者逾期不修建的，应当缴纳易地建设费。
分句条件义务
-/
def check_02d3bc83e797_33 : Branch := ⟨.d, "因主体工程完工无法修建或者逾期不修建的", "", "缴纳易地建设费", ""⟩
theorem rule_02d3bc83e797_33 (e) :
    evaluate check_02d3bc83e797_33 e = .opposed ↔ Violated check_02d3bc83e797_33 e :=
  conflict_iff _ _
example : tests check_02d3bc83e797_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第八条（节选）　任何组织和个人不得组织、强迫、欺骗、教唆、引诱体育运动参加者在体育运动中使用兴奋剂，不得向体育运动参加者提供或者变相提供兴奋剂。
两项禁止
-/
def check_a6347e270ec6_8 : Branch := ⟨.bb, "", "任何组织和个人", "组织、强迫、欺骗、教唆、引诱体育运动参加者在体育运动中使用兴奋剂", "向体育运动参加者提供或者变相提供兴奋剂"⟩
theorem rule_a6347e270ec6_8 (e) :
    evaluate check_a6347e270ec6_8 e = .opposed ↔ Violated check_a6347e270ec6_8 e :=
  conflict_iff _ _
example : tests check_a6347e270ec6_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五十九条（节选）　当场不能回答的，应当在本次常务委员会会议期间答复；
分句条件义务
-/
def check_e774851a4655_59 : Branch := ⟨.d, "当场不能回答的", "", "在本次常务委员会会议期间答复", ""⟩
theorem rule_e774851a4655_59 (e) :
    evaluate check_e774851a4655_59 e = .opposed ↔ Violated check_e774851a4655_59 e :=
  conflict_iff _ _
example : tests check_e774851a4655_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第十八条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当按规定缴纳耕地开垦费，专款用于开垦新的耕地。
分句条件义务
-/
def check_b31370d62281_18 : Branch := ⟨.d, "没有条件开垦或者开垦的耕地不符合要求的", "", "按规定缴纳耕地开垦费，专款用于开垦新的耕地", ""⟩
theorem rule_b31370d62281_18 (e) :
    evaluate check_b31370d62281_18 e = .opposed ↔ Violated check_b31370d62281_18 e :=
  conflict_iff _ _
example : tests check_b31370d62281_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第十九条（节选）　该幅土地原为农民集体所有的，应当交由原农村集体经济组织恢复耕种。
分句条件义务
-/
def check_b31370d62281_19 : Branch := ⟨.d, "该幅土地原为农民集体所有的", "", "交由原农村集体经济组织恢复耕种", ""⟩
theorem rule_b31370d62281_19 (e) :
    evaluate check_b31370d62281_19 e = .opposed ↔ Violated check_b31370d62281_19 e :=
  conflict_iff _ _
example : tests check_b31370d62281_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十四条（节选）　涉及未利用地转为建设用地的，应当按照有关规定办理相关手续。
分句条件义务
-/
def check_b31370d62281_24 : Branch := ⟨.d, "涉及未利用地转为建设用地的", "", "按照有关规定办理相关手续", ""⟩
theorem rule_b31370d62281_24 (e) :
    evaluate check_b31370d62281_24 e = .opposed ↔ Violated check_b31370d62281_24 e :=
  conflict_iff _ _
example : tests check_b31370d62281_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十五条（节选）　需要办理选址意见书的，自然资源主管部门应当将建设项目用地选址和用地预审合并办理，核发建设项目用地预审与选址意见书。
分句条件义务
-/
def check_b31370d62281_25 : Branch := ⟨.d, "需要办理选址意见书的", "自然资源主管部门", "将建设项目用地选址和用地预审合并办理，核发建设项目用地预审与选址意见书", ""⟩
theorem rule_b31370d62281_25 (e) :
    evaluate check_b31370d62281_25 e = .opposed ↔ Violated check_b31370d62281_25 e :=
  conflict_iff _ _
example : tests check_b31370d62281_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十八条（节选）　县级以上人民政府拟申请征收土地的，应当开展拟征收土地现状调查和社会稳定风险评估，并发布征收土地预公告。
条件下的两项义务
-/
def check_b31370d62281_28 : Branch := ⟨.dd, "县级以上人民政府拟申请征收土地的", "", "开展拟征收土地现状调查和社会稳定风险评估", "发布征收土地预公告"⟩
theorem rule_b31370d62281_28 (e) :
    evaluate check_b31370d62281_28 e = .opposed ↔ Violated check_b31370d62281_28 e :=
  conflict_iff _ _
example : tests check_b31370d62281_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二十九条（节选）　未足额预存征地补偿款的，不得申办征地报批手续，也不得签订征收土地补偿、安置协议。
条件下的两项禁止
-/
def check_b31370d62281_29 : Branch := ⟨.bb, "未足额预存征地补偿款的", "", "申办征地报批手续", "签订征收土地补偿、安置协议"⟩
theorem rule_b31370d62281_29 (e) :
    evaluate check_b31370d62281_29 e = .opposed ↔ Violated check_b31370d62281_29 e :=
  conflict_iff _ _
example : tests check_b31370d62281_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十四条（节选）　讨论涉及女职工保护事项时，应当有女职工代表参加。
分句条件义务
-/
def check_78619d819541_34 : Branch := ⟨.d, "讨论涉及女职工保护事项时", "", "有女职工代表参加", ""⟩
theorem rule_78619d819541_34 (e) :
    evaluate check_78619d819541_34 e = .opposed ↔ Violated check_78619d819541_34 e :=
  conflict_iff _ _
example : tests check_78619d819541_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第三十五条（节选）　对公司重大问题行使参与决策或者监督权时，应当事先征求职工和工会的意见。
分句条件义务
-/
def check_78619d819541_35 : Branch := ⟨.d, "对公司重大问题行使参与决策或者监督权时", "", "事先征求职工和工会的意见", ""⟩
theorem rule_78619d819541_35 (e) :
    evaluate check_78619d819541_35 e = .opposed ↔ Violated check_78619d819541_35 e :=
  conflict_iff _ _
example : tests check_78619d819541_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第二十二条（节选）　归侨、侨眷的境外亲属来我省探亲时，被探望的归侨、侨眷所在单位应当为其安排一定的陪同时间，并提供方便。
条件下的两项义务
-/
def check_0bada2df6129_22 : Branch := ⟨.dd, "归侨、侨眷的境外亲属来我省探亲时", "被探望的归侨、侨眷所在单位", "为其安排一定的陪同时间", "提供方便"⟩
theorem rule_0bada2df6129_22 (e) :
    evaluate check_0bada2df6129_22 e = .opposed ↔ Violated check_0bada2df6129_22 e :=
  conflict_iff _ _
example : tests check_0bada2df6129_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第十一条（节选）　未成年人的父母或者其他监护人因外出务工等原因在一定期限内不能完全履行监护职责的，应当依法委托具有照护能力的完全民事行为能力人代为照护；
分句条件义务
-/
def check_48f5db816f89_11 : Branch := ⟨.d, "未成年人的父母或者其他监护人因外出务工等原因在一定期限内不能完全履行监护职责的", "", "依法委托具有照护能力的完全民事行为能力人代为照护", ""⟩
theorem rule_48f5db816f89_11 (e) :
    evaluate check_48f5db816f89_11 e = .opposed ↔ Violated check_48f5db816f89_11 e :=
  conflict_iff _ _
example : tests check_48f5db816f89_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第十五条（节选）　学校应当保障未成年学生受教育的权利，不得违反国家规定开除、变相开除未成年学生；
义务与禁止
-/
def check_48f5db816f89_15 : Branch := ⟨.db, "", "学校", "保障未成年学生受教育的权利", "违反国家规定开除、变相开除未成年学生"⟩
theorem rule_48f5db816f89_15 (e) :
    evaluate check_48f5db816f89_15 e = .opposed ↔ Violated check_48f5db816f89_15 e :=
  conflict_iff _ _
example : tests check_48f5db816f89_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第三十四条（节选）　情节严重的，应当及时向公安机关报告并协助做好后续的处置工作；
分句条件义务
-/
def check_48f5db816f89_34 : Branch := ⟨.d, "情节严重的", "", "及时向公安机关报告并协助做好后续的处置工作", ""⟩
theorem rule_48f5db816f89_34 (e) :
    evaluate check_48f5db816f89_34 e = .opposed ↔ Violated check_48f5db816f89_34 e :=
  conflict_iff _ _
example : tests check_48f5db816f89_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十八条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_48f5db816f89_48 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_48f5db816f89_48 (e) :
    evaluate check_48f5db816f89_48 e = .opposed ↔ Violated check_48f5db816f89_48 e :=
  conflict_iff _ _
example : tests check_48f5db816f89_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第三十八条（节选）　公益林划定涉及非国有林地的，应当与权利人签订书面协议，并给予合理补偿。
条件下的两项义务
-/
def check_f705b04fed9c_38 : Branch := ⟨.dd, "公益林划定涉及非国有林地的", "", "与权利人签订书面协议", "给予合理补偿"⟩
theorem rule_f705b04fed9c_38 (e) :
    evaluate check_f705b04fed9c_38 e = .opposed ↔ Violated check_f705b04fed9c_38 e :=
  conflict_iff _ _
example : tests check_f705b04fed9c_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第五十八条（节选）　确需变更的，应当经原审批机关批准。
分句条件义务
-/
def check_f705b04fed9c_58 : Branch := ⟨.d, "确需变更的", "", "经原审批机关批准", ""⟩
theorem rule_f705b04fed9c_58 (e) :
    evaluate check_f705b04fed9c_58 e = .opposed ↔ Violated check_f705b04fed9c_58 e :=
  conflict_iff _ _
example : tests check_f705b04fed9c_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280580f74723
原文节选
第十三条（节选）　孕妇无行为能力的，应当经其监护人同意，并签署意见。
条件下的两项义务
-/
def check_27584b7c4922_13 : Branch := ⟨.dd, "孕妇无行为能力的", "", "经其监护人同意", "签署意见"⟩
theorem rule_27584b7c4922_13 (e) :
    evaluate check_27584b7c4922_13 e = .opposed ↔ Violated check_27584b7c4922_13 e :=
  conflict_iff _ _
example : tests check_27584b7c4922_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第二十条（节选）　任何单位不得违反法律、法规向民营经济组织收取费用，不得实施没有法律、法规依据的罚款；
两项禁止
-/
def check_81029a0064d7_20 : Branch := ⟨.bb, "", "任何单位", "违反法律、法规向民营经济组织收取费用", "实施没有法律、法规依据的罚款"⟩
theorem rule_81029a0064d7_20 (e) :
    evaluate check_81029a0064d7_20 e = .opposed ↔ Violated check_81029a0064d7_20 e :=
  conflict_iff _ _
example : tests check_81029a0064d7_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b50472c5e4fbd
原文节选
第二十二条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并对民营经济组织因此受到的损失予以补偿。
条件下的两项义务
-/
def check_81029a0064d7_22 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "对民营经济组织因此受到的损失予以补偿"⟩
theorem rule_81029a0064d7_22 (e) :
    evaluate check_81029a0064d7_22 e = .opposed ↔ Violated check_81029a0064d7_22 e :=
  conflict_iff _ _
example : tests check_81029a0064d7_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420bb5810a1f
原文节选
第十五条（节选）　没有条件恢复、重建的，应当缴纳湿地恢复费。
分句条件义务
-/
def check_33c0bf768101_15 : Branch := ⟨.d, "没有条件恢复、重建的", "", "缴纳湿地恢复费", ""⟩
theorem rule_33c0bf768101_15 (e) :
    evaluate check_33c0bf768101_15 e = .opposed ↔ Violated check_33c0bf768101_15 e :=
  conflict_iff _ _
example : tests check_33c0bf768101_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1667bc82f228b
原文节选
第十七条（节选）　网络平台经营者知道或者发现平台存在违法野生动物交易行为的，应当及时采取删除、屏蔽、断开链接、终止交易和服务等必要措施，并按照有关部门要求提供相关数据和信息。
条件下的两项义务
-/
def check_32cd9c7b7453_17 : Branch := ⟨.dd, "网络平台经营者知道或者发现平台存在违法野生动物交易行为的", "", "及时采取删除、屏蔽、断开链接、终止交易和服务等必要措施", "按照有关部门要求提供相关数据和信息"⟩
theorem rule_32cd9c7b7453_17 (e) :
    evaluate check_32cd9c7b7453_17 e = .opposed ↔ Violated check_32cd9c7b7453_17 e :=
  conflict_iff _ _
example : tests check_32cd9c7b7453_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第八条（节选）　未经批准，任何单位和个人不得改变防沙治沙规划。
分句条件禁止
-/
def check_1355fee6d584_8 : Branch := ⟨.b, "未经批准", "任何单位和个人", "改变防沙治沙规划", ""⟩
theorem rule_1355fee6d584_8 (e) :
    evaluate check_1355fee6d584_8 e = .opposed ↔ Violated check_1355fee6d584_8 e :=
  conflict_iff _ _
example : tests check_1355fee6d584_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十六条（节选）　发现土地有沙化趋势或者沙化程度加重的，应当及时报告同级人民政府。
分句条件义务
-/
def check_1355fee6d584_16 : Branch := ⟨.d, "发现土地有沙化趋势或者沙化程度加重的", "", "及时报告同级人民政府", ""⟩
theorem rule_1355fee6d584_16 (e) :
    evaluate check_1355fee6d584_16 e = .opposed ↔ Violated check_1355fee6d584_16 e :=
  conflict_iff _ _
example : tests check_1355fee6d584_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第二十八条（节选）　已经开垦并对生态产生不良影响的，应当有计划地组织退耕还林还草。
分句条件义务
-/
def check_1355fee6d584_28 : Branch := ⟨.d, "已经开垦并对生态产生不良影响的", "", "有计划地组织退耕还林还草", ""⟩
theorem rule_1355fee6d584_28 (e) :
    evaluate check_1355fee6d584_28 e = .opposed ↔ Violated check_1355fee6d584_28 e :=
  conflict_iff _ _
example : tests check_1355fee6d584_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第十三条（节选）　安排施工时，应当按照水行政主管部门审查批准的位置和界限进行。
分句条件义务
-/
def check_1f2c3ed51a00_13 : Branch := ⟨.d, "安排施工时", "", "按照水行政主管部门审查批准的位置和界限进行", ""⟩
theorem rule_1f2c3ed51a00_13 (e) :
    evaluate check_1f2c3ed51a00_13 e = .opposed ↔ Violated check_1f2c3ed51a00_13 e :=
  conflict_iff _ _
example : tests check_1f2c3ed51a00_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第十六条（节选）　已经围垦的，应当按照国家规定的防洪标准进行治理，有计划地退地还湖。
分句条件义务
-/
def check_1f2c3ed51a00_16 : Branch := ⟨.d, "已经围垦的", "", "按照国家规定的防洪标准进行治理，有计划地退地还湖", ""⟩
theorem rule_1f2c3ed51a00_16 (e) :
    evaluate check_1f2c3ed51a00_16 e = .opposed ↔ Violated check_1f2c3ed51a00_16 e :=
  conflict_iff _ _
example : tests check_1f2c3ed51a00_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第十七条（节选）　采伐护堤护岸林木的，应当依法办理采伐许可手续，并完成规定的更新补种任务。
条件下的两项义务
-/
def check_1f2c3ed51a00_17 : Branch := ⟨.dd, "采伐护堤护岸林木的", "", "依法办理采伐许可手续", "完成规定的更新补种任务"⟩
theorem rule_1f2c3ed51a00_17 (e) :
    evaluate check_1f2c3ed51a00_17 e = .opposed ↔ Violated check_1f2c3ed51a00_17 e :=
  conflict_iff _ _
example : tests check_1f2c3ed51a00_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第二十九条（节选）　失业率达到预警线时，人力资源和社会保障部门应当及时向同级人民政府报告，并提出采取相应措施的建议。
条件下的两项义务
-/
def check_dfe0c77d9a1e_29 : Branch := ⟨.dd, "失业率达到预警线时", "人力资源和社会保障部门", "及时向同级人民政府报告", "提出采取相应措施的建议"⟩
theorem rule_dfe0c77d9a1e_29 (e) :
    evaluate check_dfe0c77d9a1e_29 e = .opposed ↔ Violated check_dfe0c77d9a1e_29 e :=
  conflict_iff _ _
example : tests check_dfe0c77d9a1e_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第四十二条（节选）　培训机构应当按照有关部门的要求提供培训服务，不得采取虚报培训人数或者培训时间等手段套取政府培训补贴。
义务与禁止
-/
def check_dfe0c77d9a1e_42 : Branch := ⟨.db, "", "培训机构", "按照有关部门的要求提供培训服务", "采取虚报培训人数或者培训时间等手段套取政府培训补贴"⟩
theorem rule_dfe0c77d9a1e_42 (e) :
    evaluate check_dfe0c77d9a1e_42 e = .opposed ↔ Violated check_dfe0c77d9a1e_42 e :=
  conflict_iff _ _
example : tests check_dfe0c77d9a1e_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第四十三条（节选）　经整改仍不合格的，不得申请职业培训补贴。
分句条件禁止
-/
def check_dfe0c77d9a1e_43 : Branch := ⟨.b, "经整改仍不合格的", "", "申请职业培训补贴", ""⟩
theorem rule_dfe0c77d9a1e_43 (e) :
    evaluate check_dfe0c77d9a1e_43 e = .opposed ↔ Violated check_dfe0c77d9a1e_43 e :=
  conflict_iff _ _
example : tests check_dfe0c77d9a1e_43 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二十四条（节选）　以电子信息方式发送广告的，应当明示发送者的真实身份和联系方式，并向接收者提供拒绝继续接收的方式。
条件下的两项义务
-/
def check_78669e779933_24 : Branch := ⟨.dd, "以电子信息方式发送广告的", "", "明示发送者的真实身份和联系方式", "向接收者提供拒绝继续接收的方式"⟩
theorem rule_78669e779933_24 (e) :
    evaluate check_78669e779933_24 e = .opposed ↔ Violated check_78669e779933_24 e :=
  conflict_iff _ _
example : tests check_78669e779933_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第十条（节选）　广播电视台（站）终止的，应当报经原审批机关批准；
分句条件义务
-/
def check_f2d1f22e0c42_10 : Branch := ⟨.d, "广播电视台（站）终止的", "", "报经原审批机关批准", ""⟩
theorem rule_f2d1f22e0c42_10 (e) :
    evaluate check_f2d1f22e0c42_10 e = .opposed ↔ Violated check_f2d1f22e0c42_10 e :=
  conflict_iff _ _
example : tests check_f2d1f22e0c42_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第二十五条（节选）　因传输、安装部门的原因逾期未能恢复中断信号的，应当及时告知用户，并退还故障期间的收视维护费。
条件下的两项义务
-/
def check_f2d1f22e0c42_25 : Branch := ⟨.dd, "因传输、安装部门的原因逾期未能恢复中断信号的", "", "及时告知用户", "退还故障期间的收视维护费"⟩
theorem rule_f2d1f22e0c42_25 (e) :
    evaluate check_f2d1f22e0c42_25 e = .opposed ↔ Violated check_f2d1f22e0c42_25 e :=
  conflict_iff _ _
example : tests check_f2d1f22e0c42_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第十八条（节选）　施工总承包单位或者专业承包单位进行劳务作业分包时，应当分包给具备相应作业能力的专业作业企业，并依法签订劳务合同。
条件下的两项义务
-/
def check_29f5b95a65f5_18 : Branch := ⟨.dd, "施工总承包单位或者专业承包单位进行劳务作业分包时", "", "分包给具备相应作业能力的专业作业企业", "依法签订劳务合同"⟩
theorem rule_29f5b95a65f5_18 (e) :
    evaluate check_29f5b95a65f5_18 e = .opposed ↔ Violated check_29f5b95a65f5_18 e :=
  conflict_iff _ _
example : tests check_29f5b95a65f5_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十四条（节选）　确需修改建设工程勘察、设计文件的，应当由原建设工程勘察、设计单位修改。
分句条件义务
-/
def check_87475d177329_24 : Branch := ⟨.d, "确需修改建设工程勘察、设计文件的", "", "由原建设工程勘察、设计单位修改", ""⟩
theorem rule_87475d177329_24 (e) :
    evaluate check_87475d177329_24 e = .opposed ↔ Violated check_87475d177329_24 e :=
  conflict_iff _ _
example : tests check_87475d177329_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十八条（节选）　工程项目完成后，应当将全部资料分类编目，归档保存。
分句条件义务
-/
def check_87475d177329_28 : Branch := ⟨.d, "工程项目完成后", "", "将全部资料分类编目，归档保存", ""⟩
theorem rule_87475d177329_28 (e) :
    evaluate check_87475d177329_28 e = .opposed ↔ Violated check_87475d177329_28 e :=
  conflict_iff _ _
example : tests check_87475d177329_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十九条（节选）　建设工程勘察、设计单位在建设工程勘察、设计资质证书规定的业务范围内跨部门、跨地区承揽勘察、设计业务的，有关地方人民政府及其所属部门不得设置障碍，不得违反国家规定收取任何费用。
条件下的两项禁止
-/
def check_87475d177329_29 : Branch := ⟨.bb, "建设工程勘察、设计单位在建设工程勘察、设计资质证书规定的业务范围内跨部门、跨地区承揽勘察、设计业务的", "有关地方人民政府及其所属部门", "设置障碍", "违反国家规定收取任何费用"⟩
theorem rule_87475d177329_29 (e) :
    evaluate check_87475d177329_29 e = .opposed ↔ Violated check_87475d177329_29 e :=
  conflict_iff _ _
example : tests check_87475d177329_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第十二条（节选）　建设单位在办理建设工程质量监督手续前，应当组织建设、勘察、设计、施工、监理等责任主体签署法人授权委托书和项目负责人工程质量终身责任承诺书，并建立责任主体项目负责人终身责任信息档案。
条件下的两项义务
-/
def check_40eb5e28222a_12 : Branch := ⟨.dd, "建设单位在办理建设工程质量监督手续前", "", "组织建设、勘察、设计、施工、监理等责任主体签署法人授权委托书和项目负责人工程质量终身责任承诺书", "建立责任主体项目负责人终身责任信息档案"⟩
theorem rule_40eb5e28222a_12 (e) :
    evaluate check_40eb5e28222a_12 e = .opposed ↔ Violated check_40eb5e28222a_12 e :=
  conflict_iff _ _
example : tests check_40eb5e28222a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第十四条（节选）　建设单位不得对勘察、设计、施工、监理、检测等单位提出不符合法律、法规和强制性标准规定的要求，不得违法指定工程分包单位及建设工程材料、建筑构配件、设备和预拌混凝土的供应单位。
两项禁止
-/
def check_40eb5e28222a_14 : Branch := ⟨.bb, "", "建设单位", "对勘察、设计、施工、监理、检测等单位提出不符合法律、法规和强制性标准规定的要求", "违法指定工程分包单位及建设工程材料、建筑构配件、设备和预拌混凝土的供应单位"⟩
theorem rule_40eb5e28222a_14 (e) :
    evaluate check_40eb5e28222a_14 e = .opposed ↔ Violated check_40eb5e28222a_14 e :=
  conflict_iff _ _
example : tests check_40eb5e28222a_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十三条（节选）　初步设计做重大调整时，应当对设计概算进行相应调整，并将形成的修正概算报原审批单位批准。
条件下的两项义务
-/
def check_e2086a87a87f_13 : Branch := ⟨.dd, "初步设计做重大调整时", "", "对设计概算进行相应调整", "将形成的修正概算报原审批单位批准"⟩
theorem rule_e2086a87a87f_13 (e) :
    evaluate check_e2086a87a87f_13 e = .opposed ↔ Violated check_e2086a87a87f_13 e :=
  conflict_iff _ _
example : tests check_e2086a87a87f_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第十七条（节选）　政府投资的建设工程招标的，应当设有最高投标限价；
分句条件义务
-/
def check_e2086a87a87f_17 : Branch := ⟨.d, "政府投资的建设工程招标的", "", "设有最高投标限价", ""⟩
theorem rule_e2086a87a87f_17 (e) :
    evaluate check_e2086a87a87f_17 e = .opposed ↔ Violated check_e2086a87a87f_17 e :=
  conflict_iff _ _
example : tests check_e2086a87a87f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第八条（节选）　征兵工作有关部门及其工作人员应当对征兵工作中依法收集的个人信息予以保密，不得以任何形式泄露或者向他人非法提供。
义务与禁止
-/
def check_f9888a05829f_8 : Branch := ⟨.db, "", "征兵工作有关部门及其工作人员", "对征兵工作中依法收集的个人信息予以保密", "以任何形式泄露或者向他人非法提供"⟩
theorem rule_f9888a05829f_8 (e) :
    evaluate check_f9888a05829f_8 e = .opposed ↔ Violated check_f9888a05829f_8 e :=
  conflict_iff _ _
example : tests check_f9888a05829f_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161f20cda0e3e
原文节选
第十九条（节选）　应征公民参加体格检查、政治考核、役前教育期间，其所在单位不得以扣减工资、奖金、福利、补贴等方式降低待遇，不得解除劳动关系。
条件下的两项禁止
-/
def check_f9888a05829f_19 : Branch := ⟨.bb, "应征公民参加体格检查、政治考核、役前教育期间", "其所在单位", "以扣减工资、奖金、福利、补贴等方式降低待遇", "解除劳动关系"⟩
theorem rule_f9888a05829f_19 (e) :
    evaluate check_f9888a05829f_19 e = .opposed ↔ Violated check_f9888a05829f_19 e :=
  conflict_iff _ _
example : tests check_f9888a05829f_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第五十二条（节选）　不具备综合利用条件的，应当委托具备条件的生产经营者进行综合利用或者无害化处置。
分句条件义务
-/
def check_4a43c0af6082_52 : Branch := ⟨.d, "不具备综合利用条件的", "", "委托具备条件的生产经营者进行综合利用或者无害化处置", ""⟩
theorem rule_4a43c0af6082_52 (e) :
    evaluate check_4a43c0af6082_52 e = .opposed ↔ Violated check_4a43c0af6082_52 e :=
  conflict_iff _ _
example : tests check_4a43c0af6082_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第十六条（节选）　任何单位和个人不得为招标人指定招标代理机构，不得以登记备案等方式变相限制招标代理机构跨区域开展业务。
两项禁止
-/
def check_bbe0c75b8c95_16 : Branch := ⟨.bb, "", "任何单位和个人", "为招标人指定招标代理机构", "以登记备案等方式变相限制招标代理机构跨区域开展业务"⟩
theorem rule_bbe0c75b8c95_16 (e) :
    evaluate check_bbe0c75b8c95_16 e = .opposed ↔ Violated check_bbe0c75b8c95_16 e :=
  conflict_iff _ _
example : tests check_bbe0c75b8c95_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第十七条（节选）　招标人不得对招标代理机构提出不符合法律、法规规定的要求，不得与招标代理机构相互串通损害国家利益、社会公共利益和他人合法权益。
两项禁止
-/
def check_bbe0c75b8c95_17 : Branch := ⟨.bb, "", "招标人", "对招标代理机构提出不符合法律、法规规定的要求", "与招标代理机构相互串通损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_bbe0c75b8c95_17 (e) :
    evaluate check_bbe0c75b8c95_17 e = .opposed ↔ Violated check_bbe0c75b8c95_17 e :=
  conflict_iff _ _
example : tests check_bbe0c75b8c95_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679b0e7b401e54
原文节选
第二十八条（节选）　投标人不能证明其报价合理性的，评标委员会应当将其作为无效投标处理。
分句条件义务
-/
def check_bbe0c75b8c95_28 : Branch := ⟨.d, "投标人不能证明其报价合理性的", "评标委员会", "将其作为无效投标处理", ""⟩
theorem rule_bbe0c75b8c95_28 (e) :
    evaluate check_bbe0c75b8c95_28 e = .opposed ↔ Violated check_bbe0c75b8c95_28 e :=
  conflict_iff _ _
example : tests check_bbe0c75b8c95_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第十五条（节选）　下级政府部门获得回流的政务数据后，应当按照履行职责的需要共享、使用，并保障相关政务数据安全。
条件下的两项义务
-/
def check_178da1c14f8d_15 : Branch := ⟨.dd, "下级政府部门获得回流的政务数据后", "", "按照履行职责的需要共享、使用", "保障相关政务数据安全"⟩
theorem rule_178da1c14f8d_15 (e) :
    evaluate check_178da1c14f8d_15 e = .opposed ↔ Violated check_178da1c14f8d_15 e :=
  conflict_iff _ _
example : tests check_178da1c14f8d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第十七条（节选）　公民应当文明上网，不得编造、发布和传播虚假信息、低俗淫秽信息以及危害国家安全、公共秩序和他人合法权益的其他信息。
义务与禁止
-/
def check_7b990d1ddba2_17 : Branch := ⟨.db, "", "公民", "文明上网", "编造、发布和传播虚假信息、低俗淫秽信息以及危害国家安全、公共秩序和他人合法权益的其他信息"⟩
theorem rule_7b990d1ddba2_17 (e) :
    evaluate check_7b990d1ddba2_17 e = .opposed ↔ Violated check_7b990d1ddba2_17 e :=
  conflict_iff _ _
example : tests check_7b990d1ddba2_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第十二条（节选）　利用自然资源、人文资源开展旅游活动的，应当依法保持自然风貌、历史风貌和民族特色，保护文物古迹。
分句条件义务
-/
def check_00a1e21648f1_12 : Branch := ⟨.d, "利用自然资源、人文资源开展旅游活动的", "", "依法保持自然风貌、历史风貌和民族特色，保护文物古迹", ""⟩
theorem rule_00a1e21648f1_12 (e) :
    evaluate check_00a1e21648f1_12 e = .opposed ↔ Violated check_00a1e21648f1_12 e :=
  conflict_iff _ _
example : tests check_00a1e21648f1_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十三条（节选）　任何组织和个人不得对旅游经营者及旅游从业人员进行非法检查、收费、处罚，不得强迫或者变相强迫旅游经营者及旅游从业人员提供不当或者非法服务。
两项禁止
-/
def check_00a1e21648f1_33 : Branch := ⟨.bb, "", "任何组织和个人", "对旅游经营者及旅游从业人员进行非法检查、收费、处罚", "强迫或者变相强迫旅游经营者及旅游从业人员提供不当或者非法服务"⟩
theorem rule_00a1e21648f1_33 (e) :
    evaluate check_00a1e21648f1_33 e = .opposed ↔ Violated check_00a1e21648f1_33 e :=
  conflict_iff _ _
example : tests check_00a1e21648f1_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十八条（节选）　通过网络经营旅行社业务的，应当依法取得旅行社业务经营许可，并在其网站主页的显著位置标明其业务经营许可证信息。
条件下的两项义务
-/
def check_00a1e21648f1_38 : Branch := ⟨.dd, "通过网络经营旅行社业务的", "", "依法取得旅行社业务经营许可", "在其网站主页的显著位置标明其业务经营许可证信息"⟩
theorem rule_00a1e21648f1_38 (e) :
    evaluate check_00a1e21648f1_38 e = .opposed ↔ Violated check_00a1e21648f1_38 e :=
  conflict_iff _ _
example : tests check_00a1e21648f1_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第六十一条（节选）　未取得质量标准等级的，不得使用相关质量等级的称谓和标识。
分句条件禁止
-/
def check_00a1e21648f1_61 : Branch := ⟨.b, "未取得质量标准等级的", "", "使用相关质量等级的称谓和标识", ""⟩
theorem rule_00a1e21648f1_61 (e) :
    evaluate check_00a1e21648f1_61 e = .opposed ↔ Violated check_00a1e21648f1_61 e :=
  conflict_iff _ _
example : tests check_00a1e21648f1_61 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第十四条（节选）　市场监督管理部门依法查处生产、销售假冒伪劣商品行为时，应当有两名以上行政执法人员在场，并出示执法证件。
条件下的两项义务
-/
def check_bcf33b333e4e_14 : Branch := ⟨.dd, "市场监督管理部门依法查处生产、销售假冒伪劣商品行为时", "", "有两名以上行政执法人员在场", "出示执法证件"⟩
theorem rule_bcf33b333e4e_14 (e) :
    evaluate check_bcf33b333e4e_14 e = .opposed ↔ Violated check_bcf33b333e4e_14 e :=
  conflict_iff _ _
example : tests check_bcf33b333e4e_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第十五条（节选）　对商品进行查封或者扣押时，应当出具书面通知，并送达当事人。
条件下的两项义务
-/
def check_bcf33b333e4e_15 : Branch := ⟨.dd, "对商品进行查封或者扣押时", "", "出具书面通知", "送达当事人"⟩
theorem rule_bcf33b333e4e_15 (e) :
    evaluate check_bcf33b333e4e_15 e = .opposed ↔ Violated check_bcf33b333e4e_15 e :=
  conflict_iff _ _
example : tests check_bcf33b333e4e_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十七条（节选）　遇到突发事件和紧急情况时，应当在保证人员安全的基础上，优先抢救档案。
分句条件义务
-/
def check_bc9a48e43f00_27 : Branch := ⟨.d, "遇到突发事件和紧急情况时", "", "在保证人员安全的基础上，优先抢救档案", ""⟩
theorem rule_bc9a48e43f00_27 (e) :
    evaluate check_bc9a48e43f00_27 e = .opposed ↔ Violated check_bc9a48e43f00_27 e :=
  conflict_iff _ _
example : tests check_bc9a48e43f00_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第三十一条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_bc9a48e43f00_31 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_bc9a48e43f00_31 (e) :
    evaluate check_bc9a48e43f00_31 e = .opposed ↔ Violated check_bc9a48e43f00_31 e :=
  conflict_iff _ _
example : tests check_bc9a48e43f00_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第三十五条（节选）　未经档案馆或者有关机关同意，任何组织和个人不得擅自公布档案。
分句条件禁止
-/
def check_bc9a48e43f00_35 : Branch := ⟨.b, "未经档案馆或者有关机关同意", "任何组织和个人", "擅自公布档案", ""⟩
theorem rule_bc9a48e43f00_35 (e) :
    evaluate check_bc9a48e43f00_35 e = .opposed ↔ Violated check_bc9a48e43f00_35 e :=
  conflict_iff _ _
example : tests check_bc9a48e43f00_35 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第四十一条（节选）　残疾人有工作单位的，所在单位应当给予支持，并在集训、演出、比赛期间保持其工资、奖金、福利待遇不变；
条件下的两项义务
-/
def check_f9605f80d088_41 : Branch := ⟨.dd, "残疾人有工作单位的", "所在单位", "给予支持", "在集训、演出、比赛期间保持其工资、奖金、福利待遇不变"⟩
theorem rule_f9605f80d088_41 (e) :
    evaluate check_f9605f80d088_41 e = .opposed ↔ Violated check_f9605f80d088_41 e :=
  conflict_iff _ _
example : tests check_f9605f80d088_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第十九条（节选）　编入后，编组县级人民政府兵役机关应当及时函告其户籍所在地县级人民政府兵役机关。
分句条件义务
-/
def check_42a50e4b00ba_19 : Branch := ⟨.d, "编入后", "编组县级人民政府兵役机关", "及时函告其户籍所在地县级人民政府兵役机关", ""⟩
theorem rule_42a50e4b00ba_19 (e) :
    evaluate check_42a50e4b00ba_19 e = .opposed ↔ Violated check_42a50e4b00ba_19 e :=
  conflict_iff _ _
example : tests check_42a50e4b00ba_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第十三条（节选）　未经依法批准，任何组织或者个人不得迁移气象台站；
分句条件禁止
-/
def check_5b1655f14cd9_13 : Branch := ⟨.b, "未经依法批准", "任何组织或者个人", "迁移气象台站", ""⟩
theorem rule_5b1655f14cd9_13 (e) :
    evaluate check_5b1655f14cd9_13 e = .opposed ↔ Violated check_5b1655f14cd9_13 e :=
  conflict_iff _ _
example : tests check_5b1655f14cd9_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第二十九条（节选）　广播、电视播出单位改变气象预报节目播发时间安排的，应当事先征得有关气象台站的同意；
分句条件义务
-/
def check_5b1655f14cd9_29 : Branch := ⟨.d, "广播、电视播出单位改变气象预报节目播发时间安排的", "", "事先征得有关气象台站的同意", ""⟩
theorem rule_5b1655f14cd9_29 (e) :
    evaluate check_5b1655f14cd9_29 e = .opposed ↔ Violated check_5b1655f14cd9_29 e :=
  conflict_iff _ _
example : tests check_5b1655f14cd9_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二十三条（节选）　确因国家战略和国计民生需要建设的，应当进行科学论证，并依法办理审批手续。
条件下的两项义务
-/
def check_bf5fd5d5fa35_23 : Branch := ⟨.dd, "确因国家战略和国计民生需要建设的", "", "进行科学论证", "依法办理审批手续"⟩
theorem rule_bf5fd5d5fa35_23 (e) :
    evaluate check_bf5fd5d5fa35_23 e = .opposed ↔ Violated check_bf5fd5d5fa35_23 e :=
  conflict_iff _ _
example : tests check_bf5fd5d5fa35_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二十六条（节选）　生产建设项目主体工程竣工验收前，生产建设单位应当完成水土保持设施自主验收，并向审批水土保持方案的部门报备验收材料；
条件下的两项义务
-/
def check_bf5fd5d5fa35_26 : Branch := ⟨.dd, "生产建设项目主体工程竣工验收前", "生产建设单位", "完成水土保持设施自主验收", "向审批水土保持方案的部门报备验收材料"⟩
theorem rule_bf5fd5d5fa35_26 (e) :
    evaluate check_bf5fd5d5fa35_26 e = .opposed ↔ Violated check_bf5fd5d5fa35_26 e :=
  conflict_iff _ _
example : tests check_bf5fd5d5fa35_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第二十四条（节选）　造成水体污染的，应当立即采取措施减少污染，并及时报告当地交通运输和生态环境部门。
条件下的两项义务
-/
def check_644bd831af48_24 : Branch := ⟨.dd, "造成水体污染的", "", "立即采取措施减少污染", "及时报告当地交通运输和生态环境部门"⟩
theorem rule_644bd831af48_24 (e) :
    evaluate check_644bd831af48_24 e = .opposed ↔ Violated check_644bd831af48_24 e :=
  conflict_iff _ _
example : tests check_644bd831af48_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第十一条（节选）　地方性法规、自治条例和单行条例、政府规章通过后，制定机关、实施部门应当通过及时召开新闻发布会、接受专访等方式进行宣传、解读，增强社会公众的认知和理解。
分句条件义务
-/
def check_6c35e2814077_11 : Branch := ⟨.d, "地方性法规、自治条例和单行条例、政府规章通过后", "制定机关、实施部门", "通过及时召开新闻发布会、接受专访等方式进行宣传、解读，增强社会公众的认知和理解", ""⟩
theorem rule_6c35e2814077_11 (e) :
    evaluate check_6c35e2814077_11 e = .opposed ↔ Violated check_6c35e2814077_11 e :=
  conflict_iff _ _
example : tests check_6c35e2814077_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第四十六条（节选）　中介服务机构不履行合同或者以虚假信息误导消费者的，应当退还消费者所付的全部费用，并依法承担赔偿责任。
条件下的两项义务
-/
def check_f0d85173c229_46 : Branch := ⟨.dd, "中介服务机构不履行合同或者以虚假信息误导消费者的", "", "退还消费者所付的全部费用", "依法承担赔偿责任"⟩
theorem rule_f0d85173c229_46 (e) :
    evaluate check_f0d85173c229_46 e = .opposed ↔ Violated check_f0d85173c229_46 e :=
  conflict_iff _ _
example : tests check_f0d85173c229_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第三十条（节选）　没有国家标准的，必须符合行业标准。
分句条件义务
-/
def check_94c68ecf1065_30 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_94c68ecf1065_30 (e) :
    evaluate check_94c68ecf1065_30 e = .opposed ↔ Violated check_94c68ecf1065_30 e :=
  conflict_iff _ _
example : tests check_94c68ecf1065_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第三十五条（节选）　没有国家标准的，必须符合行业标准。
分句条件义务
-/
def check_94c68ecf1065_35 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_94c68ecf1065_35 (e) :
    evaluate check_94c68ecf1065_35 e = .opposed ↔ Violated check_94c68ecf1065_35 e :=
  conflict_iff _ _
example : tests check_94c68ecf1065_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第三十九条（节选）　任何单位和个人不得擅自拆除、改造、移动燃气设施，不得擅自抽取管道燃气。
两项禁止
-/
def check_94c68ecf1065_39 : Branch := ⟨.bb, "", "任何单位和个人", "擅自拆除、改造、移动燃气设施", "擅自抽取管道燃气"⟩
theorem rule_94c68ecf1065_39 (e) :
    evaluate check_94c68ecf1065_39 e = .opposed ↔ Violated check_94c68ecf1065_39 e :=
  conflict_iff _ _
example : tests check_94c68ecf1065_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十七条（节选）　发生火灾时，应当对婴幼儿、学生、老人、残疾人和病人等采取优先保护措施。
分句条件义务
-/
def check_94c68ecf1065_47 : Branch := ⟨.d, "发生火灾时", "", "对婴幼儿、学生、老人、残疾人和病人等采取优先保护措施", ""⟩
theorem rule_94c68ecf1065_47 (e) :
    evaluate check_94c68ecf1065_47 e = .opposed ↔ Violated check_94c68ecf1065_47 e :=
  conflict_iff _ _
example : tests check_94c68ecf1065_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第三十八条（节选）　餐饮等行业的生产经营单位使用燃气的，应当安装燃气泄漏报警和切断装置，并保障其正常使用。
条件下的两项义务
-/
def check_35cd305b4b5f_38 : Branch := ⟨.dd, "餐饮等行业的生产经营单位使用燃气的", "", "安装燃气泄漏报警和切断装置", "保障其正常使用"⟩
theorem rule_35cd305b4b5f_38 (e) :
    evaluate check_35cd305b4b5f_38 e = .opposed ↔ Violated check_35cd305b4b5f_38 e :=
  conflict_iff _ _
example : tests check_35cd305b4b5f_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
