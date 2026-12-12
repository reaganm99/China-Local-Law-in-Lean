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

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第三十四条（节选）　大型群众性活动的举办者需要设置临时性建筑物、构筑物及设施设备的，应当对其安全性进行检测、检验，保障建筑物、构筑物及设施设备的安全。
分句条件义务
-/
def check_003a0d56f5bc_34 : Branch := ⟨.d, "大型群众性活动的举办者需要设置临时性建筑物、构筑物及设施设备的", "", "对其安全性进行检测、检验，保障建筑物、构筑物及设施设备的安全", ""⟩
theorem rule_003a0d56f5bc_34 (e) :
    evaluate check_003a0d56f5bc_34 e = .opposed ↔ Violated check_003a0d56f5bc_34 e :=
  conflict_iff _ _
example : tests check_003a0d56f5bc_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二条（节选）　任何组织和个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）和不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_35d9f85b351c_2 : Branch := ⟨.bb, "", "任何组织和个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）和不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_35d9f85b351c_2 (e) :
    evaluate check_35d9f85b351c_2 e = .opposed ↔ Violated check_35d9f85b351c_2 e :=
  conflict_iff _ _
example : tests check_35d9f85b351c_2 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第二十七条（节选）　指定临时活动地点涉及公共利益或者与他人有重大利益关系的，应当举行听证会听取意见。
分句条件义务
-/
def check_35d9f85b351c_27 : Branch := ⟨.d, "指定临时活动地点涉及公共利益或者与他人有重大利益关系的", "", "举行听证会听取意见", ""⟩
theorem rule_35d9f85b351c_27 (e) :
    evaluate check_35d9f85b351c_27 e = .opposed ↔ Violated check_35d9f85b351c_27 e :=
  conflict_iff _ _
example : tests check_35d9f85b351c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三十五条（节选）　任何组织和个人不得利用宗教进行妨碍国家教育制度的活动，不得在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
两项禁止
-/
def check_35d9f85b351c_35 : Branch := ⟨.bb, "", "任何组织和个人", "利用宗教进行妨碍国家教育制度的活动", "在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_35d9f85b351c_35 (e) :
    evaluate check_35d9f85b351c_35 e = .opposed ↔ Violated check_35d9f85b351c_35 e :=
  conflict_iff _ _
example : tests check_35d9f85b351c_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第十二条（节选）　学校不得举行或者变相举行与入学相关的笔试、面试，不得将竞赛成绩、获奖情况或者考级证书作为入学的条件和编班的依据。
两项禁止
-/
def check_d8eb20f487d2_12 : Branch := ⟨.bb, "", "学校", "举行或者变相举行与入学相关的笔试、面试", "将竞赛成绩、获奖情况或者考级证书作为入学的条件和编班的依据"⟩
theorem rule_d8eb20f487d2_12 (e) :
    evaluate check_d8eb20f487d2_12 e = .opposed ↔ Violated check_d8eb20f487d2_12 e :=
  conflict_iff _ _
example : tests check_d8eb20f487d2_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第二十六条（节选）　本办法施行之前已经举办的，应当在省教育行政等部门规定的期限内完成整改。
分句条件义务
-/
def check_d8eb20f487d2_26 : Branch := ⟨.d, "本办法施行之前已经举办的", "", "在省教育行政等部门规定的期限内完成整改", ""⟩
theorem rule_d8eb20f487d2_26 (e) :
    evaluate check_d8eb20f487d2_26 e = .opposed ↔ Violated check_d8eb20f487d2_26 e :=
  conflict_iff _ _
example : tests check_d8eb20f487d2_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第二十七条（节选）　县级以上地方人民政府及其教育行政部门应当均衡配置辖区内的教育资源，不得将学校分为重点学校和非重点学校。
义务与禁止
-/
def check_d8eb20f487d2_27 : Branch := ⟨.db, "", "县级以上地方人民政府及其教育行政部门", "均衡配置辖区内的教育资源", "将学校分为重点学校和非重点学校"⟩
theorem rule_d8eb20f487d2_27 (e) :
    evaluate check_d8eb20f487d2_27 e = .opposed ↔ Violated check_d8eb20f487d2_27 e :=
  conflict_iff _ _
example : tests check_d8eb20f487d2_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三十二条（节选）　学校不得违反国家和省的规定收取费用，不得以向学生推销或者变相推销商品、服务等方式谋取利益。
两项禁止
-/
def check_d8eb20f487d2_32 : Branch := ⟨.bb, "", "学校", "违反国家和省的规定收取费用", "以向学生推销或者变相推销商品、服务等方式谋取利益"⟩
theorem rule_d8eb20f487d2_32 (e) :
    evaluate check_d8eb20f487d2_32 e = .opposed ↔ Violated check_d8eb20f487d2_32 e :=
  conflict_iff _ _
example : tests check_d8eb20f487d2_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第四十五条（节选）　任何组织和个人不得侵占、挪用义务教育经费，不得向学校非法收取或者摊派费用。
两项禁止
-/
def check_d8eb20f487d2_45 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、挪用义务教育经费", "向学校非法收取或者摊派费用"⟩
theorem rule_d8eb20f487d2_45 (e) :
    evaluate check_d8eb20f487d2_45 e = .opposed ↔ Violated check_d8eb20f487d2_45 e :=
  conflict_iff _ _
example : tests check_d8eb20f487d2_45 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第三十三条（节选）　因主体工程完工无法补建的，应当缴纳易地建设费，并处五万元以上十万元以下的罚款。
条件下的两项义务
-/
def check_51d89eaec1fd_33 : Branch := ⟨.dd, "因主体工程完工无法补建的", "", "缴纳易地建设费", "处五万元以上十万元以下的罚款"⟩
theorem rule_51d89eaec1fd_33 (e) :
    evaluate check_51d89eaec1fd_33 e = .opposed ↔ Violated check_51d89eaec1fd_33 e :=
  conflict_iff _ _
example : tests check_51d89eaec1fd_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19
原文节选
第四十二条（节选）　代表对答复或者办理情况不满意的，交办机关应当责成有关机关、组织重新办理，并在两个月内答复。
条件下的两项义务
-/
def check_082aca1a2496_42 : Branch := ⟨.dd, "代表对答复或者办理情况不满意的", "交办机关", "责成有关机关、组织重新办理", "在两个月内答复"⟩
theorem rule_082aca1a2496_42 (e) :
    evaluate check_082aca1a2496_42 e = .opposed ↔ Violated check_082aca1a2496_42 e :=
  conflict_iff _ _
example : tests check_082aca1a2496_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第二十一条（节选）　拒不改正的，所在单位应当作出处理。
分句条件义务
-/
def check_19eec91bc319_21 : Branch := ⟨.d, "拒不改正的", "所在单位", "作出处理", ""⟩
theorem rule_19eec91bc319_21 (e) :
    evaluate check_19eec91bc319_21 e = .opposed ↔ Violated check_19eec91bc319_21 e :=
  conflict_iff _ _
example : tests check_19eec91bc319_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第十条（节选）　职工较多的，应当配备其他专职工会工作人员。
分句条件义务
-/
def check_7c677d2a6b44_10 : Branch := ⟨.d, "职工较多的", "", "配备其他专职工会工作人员", ""⟩
theorem rule_7c677d2a6b44_10 (e) :
    evaluate check_7c677d2a6b44_10 e = .opposed ↔ Violated check_7c677d2a6b44_10 e :=
  conflict_iff _ _
example : tests check_7c677d2a6b44_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第三十四条（节选）　确需易地重建的，政府或者有关单位应当确保迁建所需土地和资金补偿。
分句条件义务
-/
def check_7c677d2a6b44_34 : Branch := ⟨.d, "确需易地重建的", "政府或者有关单位", "确保迁建所需土地和资金补偿", ""⟩
theorem rule_7c677d2a6b44_34 (e) :
    evaluate check_7c677d2a6b44_34 e = .opposed ↔ Violated check_7c677d2a6b44_34 e :=
  conflict_iff _ _
example : tests check_7c677d2a6b44_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十六条（节选）　在获得前往国家或者地区的入境签证之前，不得强令其辞职、停职、停薪、退学或者腾退住房，不得自行规定收取保证金、抵押金或者扣压土地权属证书和房屋产权证书。
条件下的两项禁止
-/
def check_1b8f62231854_16 : Branch := ⟨.bb, "在获得前往国家或者地区的入境签证之前", "", "强令其辞职、停职、停薪、退学或者腾退住房", "自行规定收取保证金、抵押金或者扣压土地权属证书和房屋产权证书"⟩
theorem rule_1b8f62231854_16 (e) :
    evaluate check_1b8f62231854_16 e = .opposed ↔ Violated check_1b8f62231854_16 e :=
  conflict_iff _ _
example : tests check_1b8f62231854_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第二十四条（节选）　需要提交村民会议或者村民代表会议的，应当召集会议讨论决定。
分句条件义务
-/
def check_390bd60ff713_24 : Branch := ⟨.d, "需要提交村民会议或者村民代表会议的", "", "召集会议讨论决定", ""⟩
theorem rule_390bd60ff713_24 (e) :
    evaluate check_390bd60ff713_24 e = .opposed ↔ Violated check_390bd60ff713_24 e :=
  conflict_iff _ _
example : tests check_390bd60ff713_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十八条（节选）　未经林业主管部门批准，不得采伐、采集。
分句条件禁止
-/
def check_00d744c7fbe9_28 : Branch := ⟨.b, "未经林业主管部门批准", "", "采伐、采集", ""⟩
theorem rule_00d744c7fbe9_28 (e) :
    evaluate check_00d744c7fbe9_28 e = .opposed ↔ Violated check_00d744c7fbe9_28 e :=
  conflict_iff _ _
example : tests check_00d744c7fbe9_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第九条（节选）　以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威的，必须经本单位主要负责人批准；
分句条件义务
-/
def check_222e627e9f62_9 : Branch := ⟨.d, "以国家机关、社会团体、企业事业组织的名义组织或者参加集会、游行、示威的", "", "经本单位主要负责人批准", ""⟩
theorem rule_222e627e9f62_9 (e) :
    evaluate check_222e627e9f62_9 e = .opposed ↔ Violated check_222e627e9f62_9 e :=
  conflict_iff _ _
example : tests check_222e627e9f62_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第七十七条（节选）　零就业家庭有登记失业高校毕业生、退役军人、因生育中断就业的女性劳动者的，应当采取公益性岗位安置等措施优先确保其就业。
分句条件义务
-/
def check_496d2491ef89_77 : Branch := ⟨.d, "零就业家庭有登记失业高校毕业生、退役军人、因生育中断就业的女性劳动者的", "", "采取公益性岗位安置等措施优先确保其就业", ""⟩
theorem rule_496d2491ef89_77 (e) :
    evaluate check_496d2491ef89_77 e = .opposed ↔ Violated check_496d2491ef89_77 e :=
  conflict_iff _ _
example : tests check_496d2491ef89_77 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108
原文节选
第十七条（节选）　情况重大的，应当及时向上一级工会劳动法律监督组织报告。
分句条件义务
-/
def check_9ceba6c05c3d_17 : Branch := ⟨.d, "情况重大的", "", "及时向上一级工会劳动法律监督组织报告", ""⟩
theorem rule_9ceba6c05c3d_17 (e) :
    evaluate check_9ceba6c05c3d_17 e = .opposed ↔ Violated check_9ceba6c05c3d_17 e :=
  conflict_iff _ _
example : tests check_9ceba6c05c3d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第三十一条（节选）　用人单位没有安排劳动者工作的，应当按照不低于当地最低工资标准的百分之八十支付劳动者生活费。
分句条件义务
-/
def check_3a48a7636af6_31 : Branch := ⟨.d, "用人单位没有安排劳动者工作的", "", "按照不低于当地最低工资标准的百分之八十支付劳动者生活费", ""⟩
theorem rule_3a48a7636af6_31 (e) :
    evaluate check_3a48a7636af6_31 e = .opposed ↔ Violated check_3a48a7636af6_31 e :=
  conflict_iff _ _
example : tests check_3a48a7636af6_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第五十二条（节选）　用人单位未明示拒绝支付工资的，应当从劳动者实际追偿之日起算。
分句条件义务
-/
def check_3a48a7636af6_52 : Branch := ⟨.d, "用人单位未明示拒绝支付工资的", "", "从劳动者实际追偿之日起算", ""⟩
theorem rule_3a48a7636af6_52 (e) :
    evaluate check_3a48a7636af6_52 e = .opposed ↔ Violated check_3a48a7636af6_52 e :=
  conflict_iff _ _
example : tests check_3a48a7636af6_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4
原文节选
第十一条（节选）　不属于街道职权范围的，应当向常务委员会报告并按照有关规定办理。
分句条件义务
-/
def check_123c48696ff8_11 : Branch := ⟨.d, "不属于街道职权范围的", "", "向常务委员会报告并按照有关规定办理", ""⟩
theorem rule_123c48696ff8_11 (e) :
    evaluate check_123c48696ff8_11 e = .opposed ↔ Violated check_123c48696ff8_11 e :=
  conflict_iff _ _
example : tests check_123c48696ff8_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二十六条（节选）　以电子信息方式发送广告的，应当明示发送者的真实身份和联系方式，并向当事人提供拒绝继续接受的方式。
条件下的两项义务
-/
def check_48cf6f57df5d_26 : Branch := ⟨.dd, "以电子信息方式发送广告的", "", "明示发送者的真实身份和联系方式", "向当事人提供拒绝继续接受的方式"⟩
theorem rule_48cf6f57df5d_26 (e) :
    evaluate check_48cf6f57df5d_26 e = .opposed ↔ Violated check_48cf6f57df5d_26 e :=
  conflict_iff _ _
example : tests check_48cf6f57df5d_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第六条（节选）　任何单位和个人不得违法限制或者排斥本地区、本系统以外的法人或者其他组织参加竞争，不得以任何方式扰乱建筑市场秩序。
两项禁止
-/
def check_1c8035c2d78a_6 : Branch := ⟨.bb, "", "任何单位和个人", "违法限制或者排斥本地区、本系统以外的法人或者其他组织参加竞争", "以任何方式扰乱建筑市场秩序"⟩
theorem rule_1c8035c2d78a_6 (e) :
    evaluate check_1c8035c2d78a_6 e = .opposed ↔ Violated check_1c8035c2d78a_6 e :=
  conflict_iff _ _
example : tests check_1c8035c2d78a_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第八条（节选）　发包人不具有与发包工程项目相适应的技术、经济管理人员的，应当委托具有相应人员的单位代理。
分句条件义务
-/
def check_1c8035c2d78a_8 : Branch := ⟨.d, "发包人不具有与发包工程项目相适应的技术、经济管理人员的", "", "委托具有相应人员的单位代理", ""⟩
theorem rule_1c8035c2d78a_8 (e) :
    evaluate check_1c8035c2d78a_8 e = .opposed ↔ Violated check_1c8035c2d78a_8 e :=
  conflict_iff _ _
example : tests check_1c8035c2d78a_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二十二条（节选）　工程建设中介服务机构应当在资格（资质）证书许可的业务范围内承接业务并自行完成，不得转让。
义务与禁止
-/
def check_1c8035c2d78a_22 : Branch := ⟨.db, "", "工程建设中介服务机构", "在资格（资质）证书许可的业务范围内承接业务并自行完成", "转让"⟩
theorem rule_1c8035c2d78a_22 (e) :
    evaluate check_1c8035c2d78a_22 e = .opposed ↔ Violated check_1c8035c2d78a_22 e :=
  conflict_iff _ _
example : tests check_1c8035c2d78a_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第二十八条（节选）　工程监理人员在监理过程中发现设计文件不符合工程质量标准或者合同约定的质量要求的，应当报告建设单位要求设计单位改正；
分句条件义务
-/
def check_1c8035c2d78a_28 : Branch := ⟨.d, "工程监理人员在监理过程中发现设计文件不符合工程质量标准或者合同约定的质量要求的", "", "报告建设单位要求设计单位改正", ""⟩
theorem rule_1c8035c2d78a_28 (e) :
    evaluate check_1c8035c2d78a_28 e = .opposed ↔ Violated check_1c8035c2d78a_28 e :=
  conflict_iff _ _
example : tests check_1c8035c2d78a_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第十八条（节选）　开发区更名、调整规划面积或者区位的，应当符合规定条件，并按照设立申报程序报请批准。
条件下的两项义务
-/
def check_4b9c0512a750_18 : Branch := ⟨.dd, "开发区更名、调整规划面积或者区位的", "", "符合规定条件", "按照设立申报程序报请批准"⟩
theorem rule_4b9c0512a750_18 (e) :
    evaluate check_4b9c0512a750_18 e = .opposed ↔ Violated check_4b9c0512a750_18 e :=
  conflict_iff _ _
example : tests check_4b9c0512a750_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306
原文节选
第二十五条（节选）　有关部门及其工作人员应当对征兵工作中收集的个人信息依法予以保密，不得泄露或者向他人非法提供。
义务与禁止
-/
def check_53d5586fa099_25 : Branch := ⟨.db, "", "有关部门及其工作人员", "对征兵工作中收集的个人信息依法予以保密", "泄露或者向他人非法提供"⟩
theorem rule_53d5586fa099_25 (e) :
    evaluate check_53d5586fa099_25 e = .opposed ↔ Violated check_53d5586fa099_25 e :=
  conflict_iff _ _
example : tests check_53d5586fa099_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第八条（节选）　政府有关部门接到举报、投诉后，应当及时查处，并将处理结果告知举报人、投诉人。
条件下的两项义务
-/
def check_e3de8dab7a2d_8 : Branch := ⟨.dd, "政府有关部门接到举报、投诉后", "", "及时查处", "将处理结果告知举报人、投诉人"⟩
theorem rule_e3de8dab7a2d_8 (e) :
    evaluate check_e3de8dab7a2d_8 e = .opposed ↔ Violated check_e3de8dab7a2d_8 e :=
  conflict_iff _ _
example : tests check_e3de8dab7a2d_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第三十五条（节选）　不具备条件的，应当委托具备条件的生产经营者进行无害化处理或者综合利用。
分句条件义务
-/
def check_e3de8dab7a2d_35 : Branch := ⟨.d, "不具备条件的", "", "委托具备条件的生产经营者进行无害化处理或者综合利用", ""⟩
theorem rule_e3de8dab7a2d_35 (e) :
    evaluate check_e3de8dab7a2d_35 e = .opposed ↔ Violated check_e3de8dab7a2d_35 e :=
  conflict_iff _ _
example : tests check_e3de8dab7a2d_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第四十二条（节选）　因第三人的原因受到人身、财产损害的，志愿服务组织应当协助志愿者或者其近亲属依法向第三人索赔。
分句条件义务
-/
def check_1baaeea07f40_42 : Branch := ⟨.d, "因第三人的原因受到人身、财产损害的", "志愿服务组织", "协助志愿者或者其近亲属依法向第三人索赔", ""⟩
theorem rule_1baaeea07f40_42 (e) :
    evaluate check_1baaeea07f40_42 e = .opposed ↔ Violated check_1baaeea07f40_42 e :=
  conflict_iff _ _
example : tests check_1baaeea07f40_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第十七条（节选）　不予受理的，应当及时说明原因和理由。
分句条件义务
-/
def check_afb0a8326d07_17 : Branch := ⟨.d, "不予受理的", "", "及时说明原因和理由", ""⟩
theorem rule_afb0a8326d07_17 (e) :
    evaluate check_afb0a8326d07_17 e = .opposed ↔ Violated check_afb0a8326d07_17 e :=
  conflict_iff _ _
example : tests check_afb0a8326d07_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第十六条（节选）　任何单位和个人不得以任何方式为其指定代理机构，也不得违法限定招标人选择招标代理机构的方式或者范围。
两项禁止
-/
def check_1f012bf1d8d5_16 : Branch := ⟨.bb, "", "任何单位和个人", "以任何方式为其指定代理机构", "违法限定招标人选择招标代理机构的方式或者范围"⟩
theorem rule_1f012bf1d8d5_16 (e) :
    evaluate check_1f012bf1d8d5_16 e = .opposed ↔ Violated check_1f012bf1d8d5_16 e :=
  conflict_iff _ _
example : tests check_1f012bf1d8d5_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第二十七条（节选）　招标项目需要划分标段、确定工期的，招标人应当合理划分标段、确定工期，并在招标文件中载明。
条件下的两项义务
-/
def check_1f012bf1d8d5_27 : Branch := ⟨.dd, "招标项目需要划分标段、确定工期的", "招标人", "合理划分标段、确定工期", "在招标文件中载明"⟩
theorem rule_1f012bf1d8d5_27 (e) :
    evaluate check_1f012bf1d8d5_27 e = .opposed ↔ Violated check_1f012bf1d8d5_27 e :=
  conflict_iff _ _
example : tests check_1f012bf1d8d5_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第三十条（节选）　提供电子招标文件、资格预审文件的，不得收取费用。
分句条件禁止
-/
def check_1f012bf1d8d5_30 : Branch := ⟨.b, "提供电子招标文件、资格预审文件的", "", "收取费用", ""⟩
theorem rule_1f012bf1d8d5_30 (e) :
    evaluate check_1f012bf1d8d5_30 e = .opposed ↔ Violated check_1f012bf1d8d5_30 e :=
  conflict_iff _ _
example : tests check_1f012bf1d8d5_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第五十四条（节选）　招标人、评标委员会成员和与评标活动有关的人员不得泄露、侵犯投标人的技术秘密和商业秘密，不得泄露对投标文件的比较和评审、中标候选人的推荐情况以及与评标有关的其他情况。
两项禁止
-/
def check_1f012bf1d8d5_54 : Branch := ⟨.bb, "", "招标人、评标委员会成员和与评标活动有关的人员", "泄露、侵犯投标人的技术秘密和商业秘密", "泄露对投标文件的比较和评审、中标候选人的推荐情况以及与评标有关的其他情况"⟩
theorem rule_1f012bf1d8d5_54 (e) :
    evaluate check_1f012bf1d8d5_54 e = .opposed ↔ Violated check_1f012bf1d8d5_54 e :=
  conflict_iff _ _
example : tests check_1f012bf1d8d5_54 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第五十六条（节选）　中标候选人公示期满无异议后，招标人应当向中标人发出中标通知书，同时将中标结果书面通知所有未中标的投标人。
分句条件义务
-/
def check_1f012bf1d8d5_56 : Branch := ⟨.d, "中标候选人公示期满无异议后", "招标人", "向中标人发出中标通知书，同时将中标结果书面通知所有未中标的投标人", ""⟩
theorem rule_1f012bf1d8d5_56 (e) :
    evaluate check_1f012bf1d8d5_56 e = .opposed ↔ Violated check_1f012bf1d8d5_56 e :=
  conflict_iff _ _
example : tests check_1f012bf1d8d5_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第二十二条（节选）　在收费公路沿线设立平交道口的，应当征求收费公路经营管理者的意见，并经交通运输主管部门批准。
条件下的两项义务
-/
def check_1fe930c4113d_22 : Branch := ⟨.dd, "在收费公路沿线设立平交道口的", "", "征求收费公路经营管理者的意见", "经交通运输主管部门批准"⟩
theorem rule_1fe930c4113d_22 (e) :
    evaluate check_1fe930c4113d_22 e = .opposed ↔ Violated check_1fe930c4113d_22 e :=
  conflict_iff _ _
example : tests check_1fe930c4113d_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第二十六条（节选）　任何单位和个人不得故意堵塞收费道口、强行冲卡、殴打收费公路管理人员，不得破坏、擅自移动收费公路设施或者从事其他扰乱收费公路经营管理秩序的活动。
两项禁止
-/
def check_1fe930c4113d_26 : Branch := ⟨.bb, "", "任何单位和个人", "故意堵塞收费道口、强行冲卡、殴打收费公路管理人员", "破坏、擅自移动收费公路设施或者从事其他扰乱收费公路经营管理秩序的活动"⟩
theorem rule_1fe930c4113d_26 (e) :
    evaluate check_1fe930c4113d_26 e = .opposed ↔ Violated check_1fe930c4113d_26 e :=
  conflict_iff _ _
example : tests check_1fe930c4113d_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第二十八条（节选）　确需行驶的，应当依法办理审批手续。
分句条件义务
-/
def check_1fe930c4113d_28 : Branch := ⟨.d, "确需行驶的", "", "依法办理审批手续", ""⟩
theorem rule_1fe930c4113d_28 (e) :
    evaluate check_1fe930c4113d_28 e = .opposed ↔ Violated check_1fe930c4113d_28 e :=
  conflict_iff _ _
example : tests check_1fe930c4113d_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第三十四条（节选）　不能满足车辆快速通过要求的，应当及时增设收费道口。
分句条件义务
-/
def check_1fe930c4113d_34 : Branch := ⟨.d, "不能满足车辆快速通过要求的", "", "及时增设收费道口", ""⟩
theorem rule_1fe930c4113d_34 (e) :
    evaluate check_1fe930c4113d_34 e = .opposed ↔ Violated check_1fe930c4113d_34 e :=
  conflict_iff _ _
example : tests check_1fe930c4113d_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第二十八条（节选）　综合督导或者专项督导结束后，教育督导机构应当向本级人民政府提交督导报告，同时报上一级教育督导机构备案。
分句条件义务
-/
def check_762e8b9b192b_28 : Branch := ⟨.d, "综合督导或者专项督导结束后", "教育督导机构", "向本级人民政府提交督导报告，同时报上一级教育督导机构备案", ""⟩
theorem rule_762e8b9b192b_28 (e) :
    evaluate check_762e8b9b192b_28 e = .opposed ↔ Violated check_762e8b9b192b_28 e :=
  conflict_iff _ _
example : tests check_762e8b9b192b_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第二十一条（节选）　已经建成的，应当整合归并至公共数据平台。
分句条件义务
-/
def check_6b8312be9606_21 : Branch := ⟨.d, "已经建成的", "", "整合归并至公共数据平台", ""⟩
theorem rule_6b8312be9606_21 (e) :
    evaluate check_6b8312be9606_21 e = .opposed ↔ Violated check_6b8312be9606_21 e :=
  conflict_iff _ _
example : tests check_6b8312be9606_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第五十九条（节选）　发生自然灾害、流行疾病或者其他有可能危及旅游者人身财产安全情形的，县级以上地方人民政府旅游主管部门应当依据有关部门发布的通告，及时向旅游经营者和旅游者发布旅游安全警示信息。
分句条件义务
-/
def check_744ed1c0d3b9_59 : Branch := ⟨.d, "发生自然灾害、流行疾病或者其他有可能危及旅游者人身财产安全情形的", "县级以上地方人民政府旅游主管部门", "依据有关部门发布的通告，及时向旅游经营者和旅游者发布旅游安全警示信息", ""⟩
theorem rule_744ed1c0d3b9_59 (e) :
    evaluate check_744ed1c0d3b9_59 e = .opposed ↔ Violated check_744ed1c0d3b9_59 e :=
  conflict_iff _ _
example : tests check_744ed1c0d3b9_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第十二条（节选）　任何单位和个人不得为他人非法设置、使用无线电台（站）提供场所、设备等便利条件，不得擅自编制、使用无线电台识别码（含呼号）。
两项禁止
-/
def check_e2af60b177f9_12 : Branch := ⟨.bb, "", "任何单位和个人", "为他人非法设置、使用无线电台（站）提供场所、设备等便利条件", "擅自编制、使用无线电台识别码（含呼号）"⟩
theorem rule_e2af60b177f9_12 (e) :
    evaluate check_e2af60b177f9_12 e = .opposed ↔ Violated check_e2af60b177f9_12 e :=
  conflict_iff _ _
example : tests check_e2af60b177f9_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第二十条（节选）　因开展新技术、新产品和新场景应用等需要进行无线电实效发射试验的，应当依法向无线电管理部门申请办理频率使用和临时设置、使用无线电台（站）手续；
分句条件义务
-/
def check_e2af60b177f9_20 : Branch := ⟨.d, "因开展新技术、新产品和新场景应用等需要进行无线电实效发射试验的", "", "依法向无线电管理部门申请办理频率使用和临时设置、使用无线电台（站）手续", ""⟩
theorem rule_e2af60b177f9_20 (e) :
    evaluate check_e2af60b177f9_20 e = .opposed ↔ Violated check_e2af60b177f9_20 e :=
  conflict_iff _ _
example : tests check_e2af60b177f9_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十一条（节选）　任何单位和个人不得组织、胁迫、诱骗、利用未成年人乞讨，不得胁迫或者诱骗未成年人参加营利性的表演、礼仪、选美等活动。
两项禁止
-/
def check_46d6ebc11c89_41 : Branch := ⟨.bb, "", "任何单位和个人", "组织、胁迫、诱骗、利用未成年人乞讨", "胁迫或者诱骗未成年人参加营利性的表演、礼仪、选美等活动"⟩
theorem rule_46d6ebc11c89_41 (e) :
    evaluate check_46d6ebc11c89_41 e = .opposed ↔ Violated check_46d6ebc11c89_41 e :=
  conflict_iff _ _
example : tests check_46d6ebc11c89_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第四十九条（节选）　任何组织和个人应当尊重残疾未成年人的人格尊严，不得歧视、侮辱、虐待、伤害、遗弃残疾未成年人。
义务与禁止
-/
def check_46d6ebc11c89_49 : Branch := ⟨.db, "", "任何组织和个人", "尊重残疾未成年人的人格尊严", "歧视、侮辱、虐待、伤害、遗弃残疾未成年人"⟩
theorem rule_46d6ebc11c89_49 (e) :
    evaluate check_46d6ebc11c89_49 e = .opposed ↔ Violated check_46d6ebc11c89_49 e :=
  conflict_iff _ _
example : tests check_46d6ebc11c89_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第八条（节选）　生态环境主管部门和有关部门接到举报的，应当及时处理并对举报人的相关信息予以保密；
分句条件义务
-/
def check_8efdf5b0b9d4_8 : Branch := ⟨.d, "生态环境主管部门和有关部门接到举报的", "", "及时处理并对举报人的相关信息予以保密", ""⟩
theorem rule_8efdf5b0b9d4_8 (e) :
    evaluate check_8efdf5b0b9d4_8 e = .opposed ↔ Violated check_8efdf5b0b9d4_8 e :=
  conflict_iff _ _
example : tests check_8efdf5b0b9d4_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第三十七条（节选）　复检不合格的，不得上道路行驶。
分句条件禁止
-/
def check_8efdf5b0b9d4_37 : Branch := ⟨.b, "复检不合格的", "", "上道路行驶", ""⟩
theorem rule_8efdf5b0b9d4_37 (e) :
    evaluate check_8efdf5b0b9d4_37 e = .opposed ↔ Violated check_8efdf5b0b9d4_37 e :=
  conflict_iff _ _
example : tests check_8efdf5b0b9d4_37 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第六条（节选）　在设区的市城市市区范围内从事机动车维修经营活动的，应当向市交通运输主管部门进行备案，并按照国家有关规定附送相关材料。
条件下的两项义务
-/
def check_dfc0bd9a91ff_6 : Branch := ⟨.dd, "在设区的市城市市区范围内从事机动车维修经营活动的", "", "向市交通运输主管部门进行备案", "按照国家有关规定附送相关材料"⟩
theorem rule_dfc0bd9a91ff_6 (e) :
    evaluate check_dfc0bd9a91ff_6 e = .opposed ↔ Violated check_dfc0bd9a91ff_6 e :=
  conflict_iff _ _
example : tests check_dfc0bd9a91ff_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第十五条（节选）　机动车维修经营者在安装使用托修人提供的维修配件时，应当查验配件合格证明；
分句条件义务
-/
def check_dfc0bd9a91ff_15 : Branch := ⟨.d, "机动车维修经营者在安装使用托修人提供的维修配件时", "", "查验配件合格证明", ""⟩
theorem rule_dfc0bd9a91ff_15 (e) :
    evaluate check_dfc0bd9a91ff_15 e = .opposed ↔ Violated check_dfc0bd9a91ff_15 e :=
  conflict_iff _ _
example : tests check_dfc0bd9a91ff_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第十七条（节选）　经审查不符合规定条件的，不得确认为候选人。
分句条件禁止
-/
def check_64d5cea611c1_17 : Branch := ⟨.b, "经审查不符合规定条件的", "", "确认为候选人", ""⟩
theorem rule_64d5cea611c1_17 (e) :
    evaluate check_64d5cea611c1_17 e = .opposed ↔ Violated check_64d5cea611c1_17 e :=
  conflict_iff _ _
example : tests check_64d5cea611c1_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第十九条（节选）　候选人名额不足的，应当在原投票提名候选人中，按照得票多少依次递补并公告。
分句条件义务
-/
def check_64d5cea611c1_19 : Branch := ⟨.d, "候选人名额不足的", "", "在原投票提名候选人中，按照得票多少依次递补并公告", ""⟩
theorem rule_64d5cea611c1_19 (e) :
    evaluate check_64d5cea611c1_19 e = .opposed ↔ Violated check_64d5cea611c1_19 e :=
  conflict_iff _ _
example : tests check_64d5cea611c1_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第四十条（节选）　发生重大林业有害生物灾害和突发林业有害生物事件时，所在地县级以上地方人民政府应当按照有关规定及时启动应急预案，组织林业主管部门和有关部门按照应急预案开展除治救灾工作。
分句条件义务
-/
def check_e69e766c658f_40 : Branch := ⟨.d, "发生重大林业有害生物灾害和突发林业有害生物事件时", "所在地县级以上地方人民政府", "按照有关规定及时启动应急预案，组织林业主管部门和有关部门按照应急预案开展除治救灾工作", ""⟩
theorem rule_e69e766c658f_40 (e) :
    evaluate check_e69e766c658f_40 e = .opposed ↔ Violated check_e69e766c658f_40 e :=
  conflict_iff _ _
example : tests check_e69e766c658f_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第十一条（节选）　能力验证结果不合格的，应当暂停从事相应的检验检测活动，并按照检验检测监督管理部门的要求进行整改。
条件下的两项义务
-/
def check_b8e7e3acf88d_11 : Branch := ⟨.dd, "能力验证结果不合格的", "", "暂停从事相应的检验检测活动", "按照检验检测监督管理部门的要求进行整改"⟩
theorem rule_b8e7e3acf88d_11 (e) :
    evaluate check_b8e7e3acf88d_11 e = .opposed ↔ Violated check_b8e7e3acf88d_11 e :=
  conflict_iff _ _
example : tests check_b8e7e3acf88d_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第十二条（节选）　信息内容发生变化的，应当及时更新。
分句条件义务
-/
def check_b8e7e3acf88d_12 : Branch := ⟨.d, "信息内容发生变化的", "", "及时更新", ""⟩
theorem rule_b8e7e3acf88d_12 (e) :
    evaluate check_b8e7e3acf88d_12 e = .opposed ↔ Violated check_b8e7e3acf88d_12 e :=
  conflict_iff _ _
example : tests check_b8e7e3acf88d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第三十五条（节选）　检验检测监督管理部门接到投诉、举报后，应当依法及时调查处理，并为投诉、举报人保密。
条件下的两项义务
-/
def check_b8e7e3acf88d_35 : Branch := ⟨.dd, "检验检测监督管理部门接到投诉、举报后", "", "依法及时调查处理", "为投诉、举报人保密"⟩
theorem rule_b8e7e3acf88d_35 (e) :
    evaluate check_b8e7e3acf88d_35 e = .opposed ↔ Violated check_b8e7e3acf88d_35 e :=
  conflict_iff _ _
example : tests check_b8e7e3acf88d_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第五十七条（节选）　不具备改造条件的，公共交通运输工具的运营单位应当采取必要的替代性措施。
分句条件义务
-/
def check_fa87354493a0_57 : Branch := ⟨.d, "不具备改造条件的", "公共交通运输工具的运营单位", "采取必要的替代性措施", ""⟩
theorem rule_fa87354493a0_57 (e) :
    evaluate check_fa87354493a0_57 e = .opposed ↔ Violated check_fa87354493a0_57 e :=
  conflict_iff _ _
example : tests check_fa87354493a0_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第十五条（节选）　有土葬习俗的少数民族居民依法实行遗体土葬的，应当在当地人民政府指定的安葬地安葬；
分句条件义务
-/
def check_13b1277af2ef_15 : Branch := ⟨.d, "有土葬习俗的少数民族居民依法实行遗体土葬的", "", "在当地人民政府指定的安葬地安葬", ""⟩
theorem rule_13b1277af2ef_15 (e) :
    evaluate check_13b1277af2ef_15 e = .opposed ↔ Violated check_13b1277af2ef_15 e :=
  conflict_iff _ _
example : tests check_13b1277af2ef_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第二十一条（节选）　航班发生延误或者取消时，机场管理机构、航空运输企业应当及时公开发布有关航班延误或者取消的信息、原因及补救措施；
分句条件义务
-/
def check_7995fee0d640_21 : Branch := ⟨.d, "航班发生延误或者取消时", "机场管理机构、航空运输企业", "及时公开发布有关航班延误或者取消的信息、原因及补救措施", ""⟩
theorem rule_7995fee0d640_21 (e) :
    evaluate check_7995fee0d640_21 e = .opposed ↔ Violated check_7995fee0d640_21 e :=
  conflict_iff _ _
example : tests check_7995fee0d640_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第三十五条（节选）　任何单位和个人应当遵守国家有关通用机场安全环境保护的规定，不得从事影响通用机场安全运营的活动。
义务与禁止
-/
def check_7995fee0d640_35 : Branch := ⟨.db, "", "任何单位和个人", "遵守国家有关通用机场安全环境保护的规定", "从事影响通用机场安全运营的活动"⟩
theorem rule_7995fee0d640_35 (e) :
    evaluate check_7995fee0d640_35 e = .opposed ↔ Violated check_7995fee0d640_35 e :=
  conflict_iff _ _
example : tests check_7995fee0d640_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第十一条（节选）　县级以上地方人民政府以及有关部门不得对市场准入负面清单以外的领域违法设置审批程序，不得以备案、登记、年检、认定、认证、指定、违法要求设立分支机构等形式设定或者变相设定准入障碍；
两项禁止
-/
def check_4db926376db4_11 : Branch := ⟨.bb, "", "县级以上地方人民政府以及有关部门", "对市场准入负面清单以外的领域违法设置审批程序", "以备案、登记、年检、认定、认证、指定、违法要求设立分支机构等形式设定或者变相设定准入障碍"⟩
theorem rule_4db926376db4_11 (e) :
    evaluate check_4db926376db4_11 e = .opposed ↔ Violated check_4db926376db4_11 e :=
  conflict_iff _ _
example : tests check_4db926376db4_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第五十二条（节选）　采用非强制性手段能够达到行政管理目的的，不得实施行政强制；
分句条件禁止
-/
def check_4db926376db4_52 : Branch := ⟨.b, "采用非强制性手段能够达到行政管理目的的", "", "实施行政强制", ""⟩
theorem rule_4db926376db4_52 (e) :
    evaluate check_4db926376db4_52 e = .opposed ↔ Violated check_4db926376db4_52 e :=
  conflict_iff _ _
example : tests check_4db926376db4_52 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第六十六条（节选）　地方各级人民政府以及有关部门应当履行依法作出的政策承诺和依法签订的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由不履行政策承诺或者违反合同约定。
义务与禁止
-/
def check_4db926376db4_66 : Branch := ⟨.db, "", "地方各级人民政府以及有关部门", "履行依法作出的政策承诺和依法签订的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由不履行政策承诺或者违反合同约定"⟩
theorem rule_4db926376db4_66 (e) :
    evaluate check_4db926376db4_66 e = .opposed ↔ Violated check_4db926376db4_66 e :=
  conflict_iff _ _
example : tests check_4db926376db4_66 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第七十一条（节选）　涉案账户为正常生产经营的民营经济组织账户的，应当依法慎用资金冻结措施；
分句条件义务
-/
def check_4db926376db4_71 : Branch := ⟨.d, "涉案账户为正常生产经营的民营经济组织账户的", "", "依法慎用资金冻结措施", ""⟩
theorem rule_4db926376db4_71 (e) :
    evaluate check_4db926376db4_71 e = .opposed ↔ Violated check_4db926376db4_71 e :=
  conflict_iff _ _
example : tests check_4db926376db4_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第九条（节选）　未经上级气象主管机构批准，不得中止气候资源探测。
分句条件禁止
-/
def check_e79c9ce463b2_9 : Branch := ⟨.b, "未经上级气象主管机构批准", "", "中止气候资源探测", ""⟩
theorem rule_e79c9ce463b2_9 (e) :
    evaluate check_e79c9ce463b2_9 e = .opposed ↔ Violated check_e79c9ce463b2_9 e :=
  conflict_iff _ _
example : tests check_e79c9ce463b2_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第二十三条（节选）　在可能发生气象灾害时，有关监测网络成员单位应当进行加密观测；
分句条件义务
-/
def check_4eaed6f18972_23 : Branch := ⟨.d, "在可能发生气象灾害时", "有关监测网络成员单位", "进行加密观测", ""⟩
theorem rule_4eaed6f18972_23 (e) :
    evaluate check_4eaed6f18972_23 e = .opposed ↔ Violated check_4eaed6f18972_23 e :=
  conflict_iff _ _
example : tests check_4eaed6f18972_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第三十条（节选）　中止原因消除的，应当立即恢复水上搜寻救助行动。
分句条件义务
-/
def check_87c1b1e47fd8_30 : Branch := ⟨.d, "中止原因消除的", "", "立即恢复水上搜寻救助行动", ""⟩
theorem rule_87c1b1e47fd8_30 (e) :
    evaluate check_87c1b1e47fd8_30 e = .opposed ↔ Violated check_87c1b1e47fd8_30 e :=
  conflict_iff _ _
example : tests check_87c1b1e47fd8_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第三十二条（节选）　确需退出的，应当经水上搜救中心同意。
分句条件义务
-/
def check_87c1b1e47fd8_32 : Branch := ⟨.d, "确需退出的", "", "经水上搜救中心同意", ""⟩
theorem rule_87c1b1e47fd8_32 (e) :
    evaluate check_87c1b1e47fd8_32 e = .opposed ↔ Violated check_87c1b1e47fd8_32 e :=
  conflict_iff _ _
example : tests check_87c1b1e47fd8_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第十二条（节选）　任何单位和个人不得漏报、迟报、错报、瞒报水文监测数据，不得伪造水文监测资料。
两项禁止
-/
def check_ea3356327426_12 : Branch := ⟨.bb, "", "任何单位和个人", "漏报、迟报、错报、瞒报水文监测数据", "伪造水文监测资料"⟩
theorem rule_ea3356327426_12 (e) :
    evaluate check_ea3356327426_12 e = .opposed ↔ Violated check_ea3356327426_12 e :=
  conflict_iff _ _
example : tests check_ea3356327426_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第二十七条（节选）　任何单位和个人不得侵占、毁坏水文站房、水文缆道、测船码头、监测场地、监测井、专用道路、水文通信设施等水文监测设施，不得擅自使用、移动水文监测设施。
两项禁止
-/
def check_ea3356327426_27 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁坏水文站房、水文缆道、测船码头、监测场地、监测井、专用道路、水文通信设施等水文监测设施", "擅自使用、移动水文监测设施"⟩
theorem rule_ea3356327426_27 (e) :
    evaluate check_ea3356327426_27 e = .opposed ↔ Violated check_ea3356327426_27 e :=
  conflict_iff _ _
example : tests check_ea3356327426_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第十八条（节选）　对不符合国家和省有关规定的，应当依法处理。
分句条件义务
-/
def check_68c7c935e7ba_18 : Branch := ⟨.d, "对不符合国家和省有关规定的", "", "依法处理", ""⟩
theorem rule_68c7c935e7ba_18 (e) :
    evaluate check_68c7c935e7ba_18 e = .opposed ↔ Violated check_68c7c935e7ba_18 e :=
  conflict_iff _ _
example : tests check_68c7c935e7ba_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第二十二条（节选）　属于危险废物的，应当按照有关危险废物的管理规定进行管理。
分句条件义务
-/
def check_68c7c935e7ba_22 : Branch := ⟨.d, "属于危险废物的", "", "按照有关危险废物的管理规定进行管理", ""⟩
theorem rule_68c7c935e7ba_22 (e) :
    evaluate check_68c7c935e7ba_22 e = .opposed ↔ Violated check_68c7c935e7ba_22 e :=
  conflict_iff _ _
example : tests check_68c7c935e7ba_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第二十四条（节选）　向污水集中处理设施排放工业废水的，应当按照国家和省有关规定进行预处理，符合国家、省有关标准和污水集中处理设施的接纳要求。
分句条件义务
-/
def check_68c7c935e7ba_24 : Branch := ⟨.d, "向污水集中处理设施排放工业废水的", "", "按照国家和省有关规定进行预处理，符合国家、省有关标准和污水集中处理设施的接纳要求", ""⟩
theorem rule_68c7c935e7ba_24 (e) :
    evaluate check_68c7c935e7ba_24 e = .opposed ↔ Violated check_68c7c935e7ba_24 e :=
  conflict_iff _ _
example : tests check_68c7c935e7ba_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第二十六条（节选）　工业集聚区经过处理的废水排入河流、湖泊等水体的，生态环境主管部门应当在入河排污口下游设置控制断面，加强水质监测。
分句条件义务
-/
def check_68c7c935e7ba_26 : Branch := ⟨.d, "工业集聚区经过处理的废水排入河流、湖泊等水体的", "生态环境主管部门", "在入河排污口下游设置控制断面，加强水质监测", ""⟩
theorem rule_68c7c935e7ba_26 (e) :
    evaluate check_68c7c935e7ba_26 e = .opposed ↔ Violated check_68c7c935e7ba_26 e :=
  conflict_iff _ _
example : tests check_68c7c935e7ba_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第四十七条（节选）　属于危险废物的，应当按照有关危险废物的管理规定进行管理。
分句条件义务
-/
def check_68c7c935e7ba_47 : Branch := ⟨.d, "属于危险废物的", "", "按照有关危险废物的管理规定进行管理", ""⟩
theorem rule_68c7c935e7ba_47 (e) :
    evaluate check_68c7c935e7ba_47 e = .opposed ↔ Violated check_68c7c935e7ba_47 e :=
  conflict_iff _ _
example : tests check_68c7c935e7ba_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第七十四条（节选）　应急处置工作结束后，有关地方人民政府应当按照规定及时组织开展突发生态环境事件生态环境影响和损失评估工作，并及时向社会公布评估结果。
条件下的两项义务
-/
def check_68c7c935e7ba_74 : Branch := ⟨.dd, "应急处置工作结束后", "有关地方人民政府", "按照规定及时组织开展突发生态环境事件生态环境影响和损失评估工作", "及时向社会公布评估结果"⟩
theorem rule_68c7c935e7ba_74 (e) :
    evaluate check_68c7c935e7ba_74 e = .opposed ↔ Violated check_68c7c935e7ba_74 e :=
  conflict_iff _ _
example : tests check_68c7c935e7ba_74 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第十六条（节选）　用水单位用水量高于行业用水定额的，不得增加用水计划，不得新建自备取用水设施。
条件下的两项禁止
-/
def check_2ec49ccdef84_16 : Branch := ⟨.bb, "用水单位用水量高于行业用水定额的", "", "增加用水计划", "新建自备取用水设施"⟩
theorem rule_2ec49ccdef84_16 (e) :
    evaluate check_2ec49ccdef84_16 e = .opposed ↔ Violated check_2ec49ccdef84_16 e :=
  conflict_iff _ _
example : tests check_2ec49ccdef84_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第四十七条（节选）　在监督检查中发现渡口存在安全隐患的，应当责令立即消除安全隐患或者限期整改。
分句条件义务
-/
def check_cea0c0e1bcaa_47 : Branch := ⟨.d, "在监督检查中发现渡口存在安全隐患的", "", "责令立即消除安全隐患或者限期整改", ""⟩
theorem rule_cea0c0e1bcaa_47 (e) :
    evaluate check_cea0c0e1bcaa_47 e = .opposed ↔ Violated check_cea0c0e1bcaa_47 e :=
  conflict_iff _ _
example : tests check_cea0c0e1bcaa_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第五十条（节选）　未经检验或者检验不合格的，不得出厂。
分句条件禁止
-/
def check_cea0c0e1bcaa_50 : Branch := ⟨.b, "未经检验或者检验不合格的", "", "出厂", ""⟩
theorem rule_cea0c0e1bcaa_50 (e) :
    evaluate check_cea0c0e1bcaa_50 e = .opposed ↔ Violated check_cea0c0e1bcaa_50 e :=
  conflict_iff _ _
example : tests check_cea0c0e1bcaa_50 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第十九条（节选）　工程竣工验收时，应当将上述工程一并验收，并将有关资料（包括不动产权属证书）移交工程管理单位。
条件下的两项义务
-/
def check_8acff79b0580_19 : Branch := ⟨.dd, "工程竣工验收时", "", "将上述工程一并验收", "将有关资料（包括不动产权属证书）移交工程管理单位"⟩
theorem rule_8acff79b0580_19 (e) :
    evaluate check_8acff79b0580_19 e = .opposed ↔ Violated check_8acff79b0580_19 e :=
  conflict_iff _ _
example : tests check_8acff79b0580_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第四十一条（节选）　涉及航道的，水行政主管部门应当征求交通运输主管部门的意见。
分句条件义务
-/
def check_8acff79b0580_41 : Branch := ⟨.d, "涉及航道的", "水行政主管部门", "征求交通运输主管部门的意见", ""⟩
theorem rule_8acff79b0580_41 (e) :
    evaluate check_8acff79b0580_41 e = .opposed ↔ Violated check_8acff79b0580_41 e :=
  conflict_iff _ _
example : tests check_8acff79b0580_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第二十一条（节选）　犯罪嫌疑人认罪认罚的，人民检察院应当依法通知法律援助机构安排值班律师为其提供法律帮助。
分句条件义务
-/
def check_32614bfcebe5_21 : Branch := ⟨.d, "犯罪嫌疑人认罪认罚的", "人民检察院", "依法通知法律援助机构安排值班律师为其提供法律帮助", ""⟩
theorem rule_32614bfcebe5_21 (e) :
    evaluate check_32614bfcebe5_21 e = .opposed ↔ Violated check_32614bfcebe5_21 e :=
  conflict_iff _ _
example : tests check_32614bfcebe5_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第二十八条（节选）　法律援助机构请求有关部门和单位协助核查申请人的经济困难状况的，有关部门和单位应当及时予以协助；
分句条件义务
-/
def check_32614bfcebe5_28 : Branch := ⟨.d, "法律援助机构请求有关部门和单位协助核查申请人的经济困难状况的", "有关部门和单位", "及时予以协助", ""⟩
theorem rule_32614bfcebe5_28 (e) :
    evaluate check_32614bfcebe5_28 e = .opposed ↔ Violated check_32614bfcebe5_28 e :=
  conflict_iff _ _
example : tests check_32614bfcebe5_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第二十二条（节选）　本省有关部门和单位确需向外国组织或者个人及外商投资企业提供涉密测绘成果资料的，应当进行保密技术处理，并按照国家有关规定报批。
条件下的两项义务
-/
def check_c6c452e0011e_22 : Branch := ⟨.dd, "本省有关部门和单位确需向外国组织或者个人及外商投资企业提供涉密测绘成果资料的", "", "进行保密技术处理", "按照国家有关规定报批"⟩
theorem rule_c6c452e0011e_22 (e) :
    evaluate check_c6c452e0011e_22 e = .opposed ↔ Violated check_c6c452e0011e_22 e :=
  conflict_iff _ _
example : tests check_c6c452e0011e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第三十条（节选）　生产制作附有国界线或者省级行政区域界线的示意性地图图形的音像制品、标牌、广告以及玩具、纪念品、工艺品的，应当使用国务院批准公布的标准画法图图形；
分句条件义务
-/
def check_c6c452e0011e_30 : Branch := ⟨.d, "生产制作附有国界线或者省级行政区域界线的示意性地图图形的音像制品、标牌、广告以及玩具、纪念品、工艺品的", "", "使用国务院批准公布的标准画法图图形", ""⟩
theorem rule_c6c452e0011e_30 (e) :
    evaluate check_c6c452e0011e_30 e = .opposed ↔ Violated check_c6c452e0011e_30 e :=
  conflict_iff _ _
example : tests check_c6c452e0011e_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第四十四条（节选）　占用建筑物的，设置单位应当给予适当补偿。
分句条件义务
-/
def check_c6c452e0011e_44 : Branch := ⟨.d, "占用建筑物的", "设置单位", "给予适当补偿", ""⟩
theorem rule_c6c452e0011e_44 (e) :
    evaluate check_c6c452e0011e_44 e = .opposed ↔ Violated check_c6c452e0011e_44 e :=
  conflict_iff _ _
example : tests check_c6c452e0011e_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第四十条（节选）　有关自然资源行政主管部门不收回的，本级人民政府或者上一级自然资源行政主管部门应当责令其限期收回。
分句条件义务
-/
def check_4a1e892b9c1c_40 : Branch := ⟨.d, "有关自然资源行政主管部门不收回的", "本级人民政府或者上一级自然资源行政主管部门", "责令其限期收回", ""⟩
theorem rule_4a1e892b9c1c_40 (e) :
    evaluate check_4a1e892b9c1c_40 e = .opposed ↔ Violated check_4a1e892b9c1c_40 e :=
  conflict_iff _ _
example : tests check_4a1e892b9c1c_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第十九条（节选）　有特殊需要确需建设的，应当在工程建设的同时采取必要的海洋生态环境保护或者海洋生态修复措施。
分句条件义务
-/
def check_aed9ba28e3b9_19 : Branch := ⟨.d, "有特殊需要确需建设的", "", "在工程建设的同时采取必要的海洋生态环境保护或者海洋生态修复措施", ""⟩
theorem rule_aed9ba28e3b9_19 (e) :
    evaluate check_aed9ba28e3b9_19 e = .opposed ↔ Violated check_aed9ba28e3b9_19 e :=
  conflict_iff _ _
example : tests check_aed9ba28e3b9_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第二十一条（节选）　因科学研究、技术推广等需要引进境外海洋动植物物种的，必须按照有关法律、法规规定报有关部门批准，并先在指定的区域进行完全可控制的试验和论证。
条件下的两项义务
-/
def check_aed9ba28e3b9_21 : Branch := ⟨.dd, "因科学研究、技术推广等需要引进境外海洋动植物物种的", "", "按照有关法律、法规规定报有关部门批准", "先在指定的区域进行完全可控制的试验和论证"⟩
theorem rule_aed9ba28e3b9_21 (e) :
    evaluate check_aed9ba28e3b9_21 e = .opposed ↔ Violated check_aed9ba28e3b9_21 e :=
  conflict_iff _ _
example : tests check_aed9ba28e3b9_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第七条（节选）　没有相关标准的，应当符合社会普遍公认的安全、卫生、环保要求。
分句条件义务
-/
def check_5105daa0642a_7 : Branch := ⟨.d, "没有相关标准的", "", "符合社会普遍公认的安全、卫生、环保要求", ""⟩
theorem rule_5105daa0642a_7 (e) :
    evaluate check_5105daa0642a_7 e = .opposed ↔ Violated check_5105daa0642a_7 e :=
  conflict_iff _ _
example : tests check_5105daa0642a_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第十二条（节选）　经营者提供的商品达不到规定的标准等级但仍有使用价值的，应当在醒目位置标明，并在给消费者的购货凭证上予以注明。
条件下的两项义务
-/
def check_5105daa0642a_12 : Branch := ⟨.dd, "经营者提供的商品达不到规定的标准等级但仍有使用价值的", "", "在醒目位置标明", "在给消费者的购货凭证上予以注明"⟩
theorem rule_5105daa0642a_12 (e) :
    evaluate check_5105daa0642a_12 e = .opposed ↔ Violated check_5105daa0642a_12 e :=
  conflict_iff _ _
example : tests check_5105daa0642a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第十五条（节选）　造成消费者损失的，应当依法给予赔偿。
分句条件义务
-/
def check_5105daa0642a_15 : Branch := ⟨.d, "造成消费者损失的", "", "依法给予赔偿", ""⟩
theorem rule_5105daa0642a_15 (e) :
    evaluate check_5105daa0642a_15 e = .opposed ↔ Violated check_5105daa0642a_15 e :=
  conflict_iff _ _
example : tests check_5105daa0642a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第三十三条（节选）　检查、维护设施设备影响消费者正常使用的，应当按照法律、法规规定的时间提前告知消费者；
分句条件义务
-/
def check_5105daa0642a_33 : Branch := ⟨.d, "检查、维护设施设备影响消费者正常使用的", "", "按照法律、法规规定的时间提前告知消费者", ""⟩
theorem rule_5105daa0642a_33 (e) :
    evaluate check_5105daa0642a_33 e = .opposed ↔ Violated check_5105daa0642a_33 e :=
  conflict_iff _ _
example : tests check_5105daa0642a_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11
原文节选
第四十一条（节选）　中介服务机构不履行合同或者以虚假信息误导消费者的，应当退还消费者所付的全部费用，并依法承担赔偿责任。
条件下的两项义务
-/
def check_5105daa0642a_41 : Branch := ⟨.dd, "中介服务机构不履行合同或者以虚假信息误导消费者的", "", "退还消费者所付的全部费用", "依法承担赔偿责任"⟩
theorem rule_5105daa0642a_41 (e) :
    evaluate check_5105daa0642a_41 e = .opposed ↔ Violated check_5105daa0642a_41 e :=
  conflict_iff _ _
example : tests check_5105daa0642a_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四十三条（节选）　逾期不维修、更新或者改造的，消防救援机构应当报告本级人民政府；
分句条件义务
-/
def check_01a9c73ee46d_43 : Branch := ⟨.d, "逾期不维修、更新或者改造的", "消防救援机构", "报告本级人民政府", ""⟩
theorem rule_01a9c73ee46d_43 (e) :
    evaluate check_01a9c73ee46d_43 e = .opposed ↔ Violated check_01a9c73ee46d_43 e :=
  conflict_iff _ _
example : tests check_01a9c73ee46d_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第五十条（节选）　发生火灾等突发事件时，现场工作人员应当迅速引导、协助乘客疏散、逃生。
分句条件义务
-/
def check_01a9c73ee46d_50 : Branch := ⟨.d, "发生火灾等突发事件时", "现场工作人员", "迅速引导、协助乘客疏散、逃生", ""⟩
theorem rule_01a9c73ee46d_50 (e) :
    evaluate check_01a9c73ee46d_50 e = .opposed ↔ Violated check_01a9c73ee46d_50 e :=
  conflict_iff _ _
example : tests check_01a9c73ee46d_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第六十八条（节选）　申请人选择不采用告知承诺方式办理的，消防救援机构应当对该场所进行检查；
分句条件义务
-/
def check_01a9c73ee46d_68 : Branch := ⟨.d, "申请人选择不采用告知承诺方式办理的", "消防救援机构", "对该场所进行检查", ""⟩
theorem rule_01a9c73ee46d_68 (e) :
    evaluate check_01a9c73ee46d_68 e = .opposed ↔ Violated check_01a9c73ee46d_68 e :=
  conflict_iff _ _
example : tests check_01a9c73ee46d_68 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第三十九条（节选）　渔业船舶所有人或者经营人不得雇佣未取得相应的职务船员证书或者普通船员证书的人员上船作业，不得指使从业人员违规或者冒险作业。
两项禁止
-/
def check_8b440ac3f355_39 : Branch := ⟨.bb, "", "渔业船舶所有人或者经营人", "雇佣未取得相应的职务船员证书或者普通船员证书的人员上船作业", "指使从业人员违规或者冒险作业"⟩
theorem rule_8b440ac3f355_39 (e) :
    evaluate check_8b440ac3f355_39 e = .opposed ↔ Violated check_8b440ac3f355_39 e :=
  conflict_iff _ _
example : tests check_8b440ac3f355_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第四十一条（节选）　渔业船舶发生突发事件时，事故现场有关人员应当及时发出呼救信号，并采取积极有效的自救、互救措施。
条件下的两项义务
-/
def check_8b440ac3f355_41 : Branch := ⟨.dd, "渔业船舶发生突发事件时", "事故现场有关人员", "及时发出呼救信号", "采取积极有效的自救、互救措施"⟩
theorem rule_8b440ac3f355_41 (e) :
    evaluate check_8b440ac3f355_41 e = .opposed ↔ Violated check_8b440ac3f355_41 e :=
  conflict_iff _ _
example : tests check_8b440ac3f355_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第八条（节选）　期满需延期的，应当于期满前三十日向审批机关提出申请，办理续展手续。
分句条件义务
-/
def check_9467bd115ba2_8 : Branch := ⟨.d, "期满需延期的", "", "于期满前三十日向审批机关提出申请，办理续展手续", ""⟩
theorem rule_9467bd115ba2_8 (e) :
    evaluate check_9467bd115ba2_8 e = .opposed ↔ Violated check_9467bd115ba2_8 e :=
  conflict_iff _ _
example : tests check_9467bd115ba2_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第十八条（节选）　捕捞作业时误捕的，应当及时放生；
分句条件义务
-/
def check_9467bd115ba2_18 : Branch := ⟨.d, "捕捞作业时误捕的", "", "及时放生", ""⟩
theorem rule_9467bd115ba2_18 (e) :
    evaluate check_9467bd115ba2_18 e = .opposed ↔ Violated check_9467bd115ba2_18 e :=
  conflict_iff _ _
example : tests check_9467bd115ba2_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第十七条（节选）　已经圈圩从事水产养殖的，不得在现有的基础上加高加宽圩堤，不得转作他用。
条件下的两项禁止
-/
def check_d6e230d5e98c_17 : Branch := ⟨.bb, "已经圈圩从事水产养殖的", "", "在现有的基础上加高加宽圩堤", "转作他用"⟩
theorem rule_d6e230d5e98c_17 (e) :
    evaluate check_d6e230d5e98c_17 e = .opposed ↔ Violated check_d6e230d5e98c_17 e :=
  conflict_iff _ _
example : tests check_d6e230d5e98c_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第二十七条（节选）　确需引进的，应当进行科学评估，并依法取得批准。
条件下的两项义务
-/
def check_76bd6ac33b75_27 : Branch := ⟨.dd, "确需引进的", "", "进行科学评估", "依法取得批准"⟩
theorem rule_76bd6ac33b75_27 (e) :
    evaluate check_76bd6ac33b75_27 e = .opposed ↔ Violated check_76bd6ac33b75_27 e :=
  conflict_iff _ _
example : tests check_76bd6ac33b75_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第二十四条（节选）　瓶装燃气经营者应当使用符合危险货物安全运输要求的车辆运输燃气气瓶，不得使用厢体封闭等不符合安全要求的车辆运输。
义务与禁止
-/
def check_bd58f25bb91e_24 : Branch := ⟨.db, "", "瓶装燃气经营者", "使用符合危险货物安全运输要求的车辆运输燃气气瓶", "使用厢体封闭等不符合安全要求的车辆运输"⟩
theorem rule_bd58f25bb91e_24 (e) :
    evaluate check_bd58f25bb91e_24 e = .opposed ↔ Violated check_bd58f25bb91e_24 e :=
  conflict_iff _ _
example : tests check_bd58f25bb91e_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第三十八条（节选）　发生燃气泄漏等威胁公共安全情形的，管道燃气经营者应当立即停止供应燃气，并报告燃气主管部门。
条件下的两项义务
-/
def check_bd58f25bb91e_38 : Branch := ⟨.dd, "发生燃气泄漏等威胁公共安全情形的", "管道燃气经营者", "立即停止供应燃气", "报告燃气主管部门"⟩
theorem rule_bd58f25bb91e_38 (e) :
    evaluate check_bd58f25bb91e_38 e = .opposed ↔ Violated check_bd58f25bb91e_38 e :=
  conflict_iff _ _
example : tests check_bd58f25bb91e_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第四十二条（节选）　发现事故隐患的，应当及时整改和消除。
分句条件义务
-/
def check_bd58f25bb91e_42 : Branch := ⟨.d, "发现事故隐患的", "", "及时整改和消除", ""⟩
theorem rule_bd58f25bb91e_42 (e) :
    evaluate check_bd58f25bb91e_42 e = .opposed ↔ Violated check_bd58f25bb91e_42 e :=
  conflict_iff _ _
example : tests check_bd58f25bb91e_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第四十八条（节选）　因工程施工确需改装、迁移或者拆除燃气设施的，建设单位和施工单位应当会同燃气经营者制定相应的安全措施方案，并报经当地燃气主管部门批准后实施。
条件下的两项义务
-/
def check_bd58f25bb91e_48 : Branch := ⟨.dd, "因工程施工确需改装、迁移或者拆除燃气设施的", "建设单位和施工单位", "会同燃气经营者制定相应的安全措施方案", "报经当地燃气主管部门批准后实施"⟩
theorem rule_bd58f25bb91e_48 (e) :
    evaluate check_bd58f25bb91e_48 e = .opposed ↔ Violated check_bd58f25bb91e_48 e :=
  conflict_iff _ _
example : tests check_bd58f25bb91e_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第五十七条（节选）　重大事故隐患消除前或者消除过程中无法保证安全的，应当责令从危险区域内撤出人员，并停止使用相关设施设备；
条件下的两项义务
-/
def check_bd58f25bb91e_57 : Branch := ⟨.dd, "重大事故隐患消除前或者消除过程中无法保证安全的", "", "责令从危险区域内撤出人员", "停止使用相关设施设备"⟩
theorem rule_bd58f25bb91e_57 (e) :
    evaluate check_bd58f25bb91e_57 e = .opposed ↔ Violated check_bd58f25bb91e_57 e :=
  conflict_iff _ _
example : tests check_bd58f25bb91e_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十七条（节选）　对难以判明是否已成年的，应当要求其出示身份证件。
分句条件义务
-/
def check_2229c3ad0e74_37 : Branch := ⟨.d, "对难以判明是否已成年的", "", "要求其出示身份证件", ""⟩
theorem rule_2229c3ad0e74_37 (e) :
    evaluate check_2229c3ad0e74_37 e = .opposed ↔ Violated check_2229c3ad0e74_37 e :=
  conflict_iff _ _
example : tests check_2229c3ad0e74_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第八条（节选）　新建物业出售前，建设单位应当将划定的物业管理区域向物业所在地的县（市、区）物业管理行政主管部门备案，并将经备案的物业管理区域在商品房买卖合同中明示。
条件下的两项义务
-/
def check_4ba1afce5484_8 : Branch := ⟨.dd, "新建物业出售前", "建设单位", "将划定的物业管理区域向物业所在地的县（市、区）物业管理行政主管部门备案", "将经备案的物业管理区域在商品房买卖合同中明示"⟩
theorem rule_4ba1afce5484_8 (e) :
    evaluate check_4ba1afce5484_8 e = .opposed ↔ Violated check_4ba1afce5484_8 e :=
  conflict_iff _ _
example : tests check_4ba1afce5484_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第三十七条（节选）　建设单位在组织竣工验收时，应当通知供水、供电、供气、供热等专业经营单位参加；
分句条件义务
-/
def check_4ba1afce5484_37 : Branch := ⟨.d, "建设单位在组织竣工验收时", "", "通知供水、供电、供气、供热等专业经营单位参加", ""⟩
theorem rule_4ba1afce5484_37 (e) :
    evaluate check_4ba1afce5484_37 e = .opposed ↔ Violated check_4ba1afce5484_37 e :=
  conflict_iff _ _
example : tests check_4ba1afce5484_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第五十条（节选）　实行酬金制收费方式的，物业服务企业应当按照规定对物业服务各项资金的收支建立台账，并接受业主委员会的核查。
条件下的两项义务
-/
def check_4ba1afce5484_50 : Branch := ⟨.dd, "实行酬金制收费方式的", "物业服务企业", "按照规定对物业服务各项资金的收支建立台账", "接受业主委员会的核查"⟩
theorem rule_4ba1afce5484_50 (e) :
    evaluate check_4ba1afce5484_50 e = .opposed ↔ Violated check_4ba1afce5484_50 e :=
  conflict_iff _ _
example : tests check_4ba1afce5484_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第七十八条（节选）　住宅专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照国家和省相关规定以及业主大会的决定，续筹住宅专项维修资金。
分句条件义务
-/
def check_4ba1afce5484_78 : Branch := ⟨.d, "住宅专项维修资金余额不足首期筹集金额百分之三十的", "业主", "按照国家和省相关规定以及业主大会的决定，续筹住宅专项维修资金", ""⟩
theorem rule_4ba1afce5484_78 (e) :
    evaluate check_4ba1afce5484_78 e = .opposed ↔ Violated check_4ba1afce5484_78 e :=
  conflict_iff _ _
example : tests check_4ba1afce5484_78 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第二十二条（节选）　充装单位应当按照国家规定和安全技术规范的要求对移动式压力容器、气瓶进行充装，不得充装未经检验或者经检验不合格的移动式压力容器、气瓶。
义务与禁止
-/
def check_0f7841316b79_22 : Branch := ⟨.db, "", "充装单位", "按照国家规定和安全技术规范的要求对移动式压力容器、气瓶进行充装", "充装未经检验或者经检验不合格的移动式压力容器、气瓶"⟩
theorem rule_0f7841316b79_22 (e) :
    evaluate check_0f7841316b79_22 e = .opposed ↔ Violated check_0f7841316b79_22 e :=
  conflict_iff _ _
example : tests check_0f7841316b79_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第二十六条（节选）　公民医疗临床用血时，应当按照国家统一制定的收费标准，交纳用于血液采集、储存、分离、检验等项费用（以下简称医疗临床用血费用）。
分句条件义务
-/
def check_1d40a7474914_26 : Branch := ⟨.d, "公民医疗临床用血时", "", "按照国家统一制定的收费标准，交纳用于血液采集、储存、分离、检验等项费用（以下简称医疗临床用血费用）", ""⟩
theorem rule_1d40a7474914_26 (e) :
    evaluate check_1d40a7474914_26 e = .opposed ↔ Violated check_1d40a7474914_26 e :=
  conflict_iff _ _
example : tests check_1d40a7474914_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第十条（节选）　生产经营单位在辨识安全风险过程中，应当对照目录排查、确定较大以上安全风险，不得遗漏。
条件下的义务与禁止
-/
def check_b926d136596c_10 : Branch := ⟨.db, "生产经营单位在辨识安全风险过程中", "", "对照目录排查、确定较大以上安全风险", "遗漏"⟩
theorem rule_b926d136596c_10 (e) :
    evaluate check_b926d136596c_10 e = .opposed ↔ Violated check_b926d136596c_10 e :=
  conflict_iff _ _
example : tests check_b926d136596c_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第十五条（节选）　已发林权证未标明生态公益林类别的，应当及时进行类别补充登记。
分句条件义务
-/
def check_d0f5e6a79d4f_15 : Branch := ⟨.d, "已发林权证未标明生态公益林类别的", "", "及时进行类别补充登记", ""⟩
theorem rule_d0f5e6a79d4f_15 (e) :
    evaluate check_d0f5e6a79d4f_15 e = .opposed ↔ Violated check_d0f5e6a79d4f_15 e :=
  conflict_iff _ _
example : tests check_d0f5e6a79d4f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十三条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_494db03361b4_53 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_494db03361b4_53 (e) :
    evaluate check_494db03361b4_53 e = .opposed ↔ Violated check_494db03361b4_53 e :=
  conflict_iff _ _
example : tests check_494db03361b4_53 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第十九条（节选）　涉水产品生产企业应当按照卫生许可批准的技术参数组织生产，不得使用国家禁用的有毒有害原材料和回收的废旧材料。
义务与禁止
-/
def check_9ee561c83228_19 : Branch := ⟨.db, "", "涉水产品生产企业", "按照卫生许可批准的技术参数组织生产", "使用国家禁用的有毒有害原材料和回收的废旧材料"⟩
theorem rule_9ee561c83228_19 (e) :
    evaluate check_9ee561c83228_19 e = .opposed ↔ Violated check_9ee561c83228_19 e :=
  conflict_iff _ _
example : tests check_9ee561c83228_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第四十八条（节选）　县级以上地方人民政府及其有关部门编制和修改国土空间总体规划以及相关规划依法开展生态环境影响评价的，应当对可能造成的生物多样性影响作出分析、预测和评估，提出预防或者减轻对生物多样性产生负面影响的对策和措施。
分句条件义务
-/
def check_022ee3b00685_48 : Branch := ⟨.d, "县级以上地方人民政府及其有关部门编制和修改国土空间总体规划以及相关规划依法开展生态环境影响评价的", "", "对可能造成的生物多样性影响作出分析、预测和评估，提出预防或者减轻对生物多样性产生负面影响的对策和措施", ""⟩
theorem rule_022ee3b00685_48 (e) :
    evaluate check_022ee3b00685_48 e = .opposed ↔ Violated check_022ee3b00685_48 e :=
  conflict_iff _ _
example : tests check_022ee3b00685_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第二十条（节选）　220千伏及以下架空电力线路跨越房屋的，电力建设单位应当按照国家有关技术规程采取安全措施，确保跨越安全距离。
分句条件义务
-/
def check_f19cabe5c762_20 : Branch := ⟨.d, "220千伏及以下架空电力线路跨越房屋的", "电力建设单位", "按照国家有关技术规程采取安全措施，确保跨越安全距离", ""⟩
theorem rule_f19cabe5c762_20 (e) :
    evaluate check_f19cabe5c762_20 e = .opposed ↔ Violated check_f19cabe5c762_20 e :=
  conflict_iff _ _
example : tests check_f19cabe5c762_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第五十一条（节选）　用电设备危及人身和电力运行安全时，应当立即检修或者停用。
分句条件义务
-/
def check_f19cabe5c762_51 : Branch := ⟨.d, "用电设备危及人身和电力运行安全时", "", "立即检修或者停用", ""⟩
theorem rule_f19cabe5c762_51 (e) :
    evaluate check_f19cabe5c762_51 e = .opposed ↔ Violated check_f19cabe5c762_51 e :=
  conflict_iff _ _
example : tests check_f19cabe5c762_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第四十七条（节选）　负有知识产权管理职责的部门应当对举报人信息予以保密，不得将举报人个人信息、举报办理情况等泄露给被举报人或者与办理举报工作无关的人员。
义务与禁止
-/
def check_62f02681b3e1_47 : Branch := ⟨.db, "", "负有知识产权管理职责的部门", "对举报人信息予以保密", "将举报人个人信息、举报办理情况等泄露给被举报人或者与办理举报工作无关的人员"⟩
theorem rule_62f02681b3e1_47 (e) :
    evaluate check_62f02681b3e1_47 e = .opposed ↔ Violated check_62f02681b3e1_47 e :=
  conflict_iff _ _
example : tests check_62f02681b3e1_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第六十五条（节选）　侵权特征无法消除的，应当予以无害化销毁。
分句条件义务
-/
def check_62f02681b3e1_65 : Branch := ⟨.d, "侵权特征无法消除的", "", "予以无害化销毁", ""⟩
theorem rule_62f02681b3e1_65 (e) :
    evaluate check_62f02681b3e1_65 e = .opposed ↔ Violated check_62f02681b3e1_65 e :=
  conflict_iff _ _
example : tests check_62f02681b3e1_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第三十条（节选）　发生预警信息时，预警发生地社会保险等相关行政部门应当及时组织核查；
分句条件义务
-/
def check_c4ffbea6240c_30 : Branch := ⟨.d, "发生预警信息时", "预警发生地社会保险等相关行政部门", "及时组织核查", ""⟩
theorem rule_c4ffbea6240c_30 (e) :
    evaluate check_c4ffbea6240c_30 e = .opposed ↔ Violated check_c4ffbea6240c_30 e :=
  conflict_iff _ _
example : tests check_c4ffbea6240c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第三十三条（节选）　监督检查需要其他组织和个人配合时，相关组织和个人应当支持、协助监督检查工作，并如实提供与检查事项有关的证明材料。
条件下的两项义务
-/
def check_c4ffbea6240c_33 : Branch := ⟨.dd, "监督检查需要其他组织和个人配合时", "相关组织和个人", "支持、协助监督检查工作", "如实提供与检查事项有关的证明材料"⟩
theorem rule_c4ffbea6240c_33 (e) :
    evaluate check_c4ffbea6240c_33 e = .opposed ↔ Violated check_c4ffbea6240c_33 e :=
  conflict_iff _ _
example : tests check_c4ffbea6240c_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第二十三条（节选）　社会保险行政部门、税务机关的工作人员在履行监督检查职责时，应当出示执行公务的证件；
分句条件义务
-/
def check_5503d16dbad6_23 : Branch := ⟨.d, "社会保险行政部门、税务机关的工作人员在履行监督检查职责时", "", "出示执行公务的证件", ""⟩
theorem rule_5503d16dbad6_23 (e) :
    evaluate check_5503d16dbad6_23 e = .opposed ↔ Violated check_5503d16dbad6_23 e :=
  conflict_iff _ _
example : tests check_5503d16dbad6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第十条（节选）　各级人民政府、有关部门应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_1e7b9c7ee0a1_10 : Branch := ⟨.db, "", "各级人民政府、有关部门", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_1e7b9c7ee0a1_10 (e) :
    evaluate check_1e7b9c7ee0a1_10 e = .opposed ↔ Violated check_1e7b9c7ee0a1_10 e :=
  conflict_iff _ _
example : tests check_1e7b9c7ee0a1_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第三十一条（节选）　行业领域信用管理部门作出将信用主体列入严重失信主体名单决定前，应当告知当事人作出决定的事由和依据、失信惩戒措施提示、当事人依法享有的权利；
分句条件义务
-/
def check_1e7b9c7ee0a1_31 : Branch := ⟨.d, "行业领域信用管理部门作出将信用主体列入严重失信主体名单决定前", "", "告知当事人作出决定的事由和依据、失信惩戒措施提示、当事人依法享有的权利", ""⟩
theorem rule_1e7b9c7ee0a1_31 (e) :
    evaluate check_1e7b9c7ee0a1_31 e = .opposed ↔ Violated check_1e7b9c7ee0a1_31 e :=
  conflict_iff _ _
example : tests check_1e7b9c7ee0a1_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第六十七条（节选）　失信信息因公示期限届满、信用修复等原因停止公示的，采集、使用该信用信息的信用服务机构等单位应当停止使用，并及时在其对外提供服务的平台上撤除该失信信息。
条件下的两项义务
-/
def check_1e7b9c7ee0a1_67 : Branch := ⟨.dd, "失信信息因公示期限届满、信用修复等原因停止公示的", "采集、使用该信用信息的信用服务机构等单位", "停止使用", "及时在其对外提供服务的平台上撤除该失信信息"⟩
theorem rule_1e7b9c7ee0a1_67 (e) :
    evaluate check_1e7b9c7ee0a1_67 e = .opposed ↔ Violated check_1e7b9c7ee0a1_67 e :=
  conflict_iff _ _
example : tests check_1e7b9c7ee0a1_67 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第二十四条（节选）　制止无效的，应当立即通知公安机关到场处置。
分句条件义务
-/
def check_a6691669b07e_24 : Branch := ⟨.d, "制止无效的", "", "立即通知公安机关到场处置", ""⟩
theorem rule_a6691669b07e_24 (e) :
    evaluate check_a6691669b07e_24 e = .opposed ↔ Violated check_a6691669b07e_24 e :=
  conflict_iff _ _
example : tests check_a6691669b07e_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第四十八条（节选）　发现社区矫正工作违反法律规定的，应当依法提出纠正意见、检察建议。
分句条件义务
-/
def check_a6691669b07e_48 : Branch := ⟨.d, "发现社区矫正工作违反法律规定的", "", "依法提出纠正意见、检察建议", ""⟩
theorem rule_a6691669b07e_48 (e) :
    evaluate check_a6691669b07e_48 e = .opposed ↔ Violated check_a6691669b07e_48 e :=
  conflict_iff _ _
example : tests check_a6691669b07e_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第七条（节选）　采集或者采伐省重点保护的天然种质资源的，应当报省人民政府农业、林业主管部门批准。
分句条件义务
-/
def check_29db3561825c_7 : Branch := ⟨.d, "采集或者采伐省重点保护的天然种质资源的", "", "报省人民政府农业、林业主管部门批准", ""⟩
theorem rule_29db3561825c_7 (e) :
    evaluate check_29db3561825c_7 e = .opposed ↔ Violated check_29db3561825c_7 e :=
  conflict_iff _ _
example : tests check_29db3561825c_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十二条（节选）　因科研和育种等需要利用种质资源库（圃）中的种质资源的，应当按照规定程序向有关种质资源库（圃）提出申请；
分句条件义务
-/
def check_29db3561825c_12 : Branch := ⟨.d, "因科研和育种等需要利用种质资源库（圃）中的种质资源的", "", "按照规定程序向有关种质资源库（圃）提出申请", ""⟩
theorem rule_29db3561825c_12 (e) :
    evaluate check_29db3561825c_12 e = .opposed ↔ Violated check_29db3561825c_12 e :=
  conflict_iff _ _
example : tests check_29db3561825c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第二十五条（节选）　发现疑似精神障碍患者受到虐待、遗弃、被限制人身自由等非法侵害的，应当及时向公安机关报告，并提供保护和帮助。
条件下的两项义务
-/
def check_ac36e71ba5c1_25 : Branch := ⟨.dd, "发现疑似精神障碍患者受到虐待、遗弃、被限制人身自由等非法侵害的", "", "及时向公安机关报告", "提供保护和帮助"⟩
theorem rule_ac36e71ba5c1_25 (e) :
    evaluate check_ac36e71ba5c1_25 e = .opposed ↔ Violated check_ac36e71ba5c1_25 e :=
  conflict_iff _ _
example : tests check_ac36e71ba5c1_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第五十六条（节选）　符合法律援助条件的，法律援助机构应当依法为其提供法律援助。
分句条件义务
-/
def check_ac36e71ba5c1_56 : Branch := ⟨.d, "符合法律援助条件的", "法律援助机构", "依法为其提供法律援助", ""⟩
theorem rule_ac36e71ba5c1_56 (e) :
    evaluate check_ac36e71ba5c1_56 e = .opposed ↔ Violated check_ac36e71ba5c1_56 e :=
  conflict_iff _ _
example : tests check_ac36e71ba5c1_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
