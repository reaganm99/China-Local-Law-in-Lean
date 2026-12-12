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

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第十六条（节选）　因国家利益、公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行；
分句条件义务
-/
def check_4042fff46363_16 : Branch := ⟨.d, "因国家利益、公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", ""⟩
theorem rule_4042fff46363_16 (e) :
    evaluate check_4042fff46363_16 e = .opposed ↔ Violated check_4042fff46363_16 e :=
  conflict_iff _ _
example : tests check_4042fff46363_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第十七条（节选）　国家机关、事业单位不得违反合同约定拖欠市场主体的货物、工程、服务等账款，也不得在约定付款方式之外变相延长付款期限。
两项禁止
-/
def check_4042fff46363_17 : Branch := ⟨.bb, "", "国家机关、事业单位", "违反合同约定拖欠市场主体的货物、工程、服务等账款", "在约定付款方式之外变相延长付款期限"⟩
theorem rule_4042fff46363_17 (e) :
    evaluate check_4042fff46363_17 e = .opposed ↔ Violated check_4042fff46363_17 e :=
  conflict_iff _ _
example : tests check_4042fff46363_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第六十五条（节选）　无法解决的，应当及时告知并说明情况。
分句条件义务
-/
def check_4042fff46363_65 : Branch := ⟨.d, "无法解决的", "", "及时告知并说明情况", ""⟩
theorem rule_4042fff46363_65 (e) :
    evaluate check_4042fff46363_65 e = .opposed ↔ Violated check_4042fff46363_65 e :=
  conflict_iff _ _
example : tests check_4042fff46363_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十一条（节选）　供热工程竣工后，供热企业、房地产开发企业等建设单位应当组织竣工验收；
分句条件义务
-/
def check_48a761f06ac4_11 : Branch := ⟨.d, "供热工程竣工后", "供热企业、房地产开发企业等建设单位", "组织竣工验收", ""⟩
theorem rule_48a761f06ac4_11 (e) :
    evaluate check_48a761f06ac4_11 e = .opposed ↔ Violated check_48a761f06ac4_11 e :=
  conflict_iff _ _
example : tests check_48a761f06ac4_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十一条（节选）　市、县人民政府在制定国土空间规划时，应当按照人均用地不少于零点三平方米的标准，分区分级规划设置养老服务设施。
分句条件义务
-/
def check_dfa819ccc36d_11 : Branch := ⟨.d, "市、县人民政府在制定国土空间规划时", "", "按照人均用地不少于零点三平方米的标准，分区分级规划设置养老服务设施", ""⟩
theorem rule_dfa819ccc36d_11 (e) :
    evaluate check_dfa819ccc36d_11 e = .opposed ↔ Violated check_dfa819ccc36d_11 e :=
  conflict_iff _ _
example : tests check_dfa819ccc36d_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十三条（节选）　已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定和标准的，所在地县（区）人民政府应当通过新建、改建、购置、置换、租赁等方式，按照每一百户不少于二十平方米的标准调剂解决。
分句条件义务
-/
def check_dfa819ccc36d_13 : Branch := ⟨.d, "已建成的城镇居住区未配套建设或者建设的配套社区养老服务设施不符合规定和标准的", "所在地县（区）人民政府", "通过新建、改建、购置、置换、租赁等方式，按照每一百户不少于二十平方米的标准调剂解决", ""⟩
theorem rule_dfa819ccc36d_13 (e) :
    evaluate check_dfa819ccc36d_13 e = .opposed ↔ Violated check_dfa819ccc36d_13 e :=
  conflict_iff _ _
example : tests check_dfa819ccc36d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十五条（节选）　在审查城镇居住区建设项目设计方案前，应当征求所在地县（区）人民政府民政部门意见。
分句条件义务
-/
def check_dfa819ccc36d_15 : Branch := ⟨.d, "在审查城镇居住区建设项目设计方案前", "", "征求所在地县（区）人民政府民政部门意见", ""⟩
theorem rule_dfa819ccc36d_15 (e) :
    evaluate check_dfa819ccc36d_15 e = .opposed ↔ Violated check_dfa819ccc36d_15 e :=
  conflict_iff _ _
example : tests check_dfa819ccc36d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文节选
第五条（节选）　经营者以发行预付卡方式提供商品或者服务的，应当依法与消费者订立书面合同，约定商品或者服务的具体内容、数量、质量、价款或者费用、履行期限和方式、预付款退还方式、违约责任等事项。
分句条件义务
-/
def check_dc396c7c52fb_5 : Branch := ⟨.d, "经营者以发行预付卡方式提供商品或者服务的", "", "依法与消费者订立书面合同，约定商品或者服务的具体内容、数量、质量、价款或者费用、履行期限和方式、预付款退还方式、违约责任等事项", ""⟩
theorem rule_dc396c7c52fb_5 (e) :
    evaluate check_dc396c7c52fb_5 e = .opposed ↔ Violated check_dc396c7c52fb_5 e :=
  conflict_iff _ _
example : tests check_dc396c7c52fb_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第十五条（节选）　结构损坏、墙面剥离或者外立面污损、变色的，应当及时修缮、维护和清洗。
分句条件义务
-/
def check_0321c164980a_15 : Branch := ⟨.d, "结构损坏、墙面剥离或者外立面污损、变色的", "", "及时修缮、维护和清洗", ""⟩
theorem rule_0321c164980a_15 (e) :
    evaluate check_0321c164980a_15 e = .opposed ↔ Violated check_0321c164980a_15 e :=
  conflict_iff _ _
example : tests check_0321c164980a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第二十四条（节选）　存在陈旧毁损、色彩剥蚀等影响城镇容貌情形的，设置单位或者个人应当及时修复、更新；
分句条件义务
-/
def check_0321c164980a_24 : Branch := ⟨.d, "存在陈旧毁损、色彩剥蚀等影响城镇容貌情形的", "设置单位或者个人", "及时修复、更新", ""⟩
theorem rule_0321c164980a_24 (e) :
    evaluate check_0321c164980a_24 e = .opposed ↔ Violated check_0321c164980a_24 e :=
  conflict_iff _ _
example : tests check_0321c164980a_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第三十二条（节选）　任何单位和个人不得占用、损坏环境卫生设施或者改变环境卫生设施用途，不得擅自迁移、拆除环境卫生设施。
两项禁止
-/
def check_0321c164980a_32 : Branch := ⟨.bb, "", "任何单位和个人", "占用、损坏环境卫生设施或者改变环境卫生设施用途", "擅自迁移、拆除环境卫生设施"⟩
theorem rule_0321c164980a_32 (e) :
    evaluate check_0321c164980a_32 e = .opposed ↔ Violated check_0321c164980a_32 e :=
  conflict_iff _ _
example : tests check_0321c164980a_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第三十三条（节选）　新建、改建公共厕所的，应当按照城市公共厕所设计标准设置厕位，并按照规定设置无障碍设施和第三卫生间。
条件下的两项义务
-/
def check_0321c164980a_33 : Branch := ⟨.dd, "新建、改建公共厕所的", "", "按照城市公共厕所设计标准设置厕位", "按照规定设置无障碍设施和第三卫生间"⟩
theorem rule_0321c164980a_33 (e) :
    evaluate check_0321c164980a_33 e = .opposed ↔ Violated check_0321c164980a_33 e :=
  conflict_iff _ _
example : tests check_0321c164980a_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91
原文节选
第四十条（节选）　属于违法行为的，应当及时告知有关行政执法部门。
分句条件义务
-/
def check_73eaa93fea6d_40 : Branch := ⟨.d, "属于违法行为的", "", "及时告知有关行政执法部门", ""⟩
theorem rule_73eaa93fea6d_40 (e) :
    evaluate check_73eaa93fea6d_40 e = .opposed ↔ Violated check_73eaa93fea6d_40 e :=
  conflict_iff _ _
example : tests check_73eaa93fea6d_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第二十八条（节选）　村民提出意见和建议的，村民委员会应当及时研究并反馈。
分句条件义务
-/
def check_a625f311ba97_28 : Branch := ⟨.d, "村民提出意见和建议的", "村民委员会", "及时研究并反馈", ""⟩
theorem rule_a625f311ba97_28 (e) :
    evaluate check_a625f311ba97_28 e = .opposed ↔ Violated check_a625f311ba97_28 e :=
  conflict_iff _ _
example : tests check_a625f311ba97_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三十三条（节选）　各级人民政府应当规范村级组织协助政府工作事项，不得违反规定增加村级组织的工作负担。
义务与禁止
-/
def check_a625f311ba97_33 : Branch := ⟨.db, "", "各级人民政府", "规范村级组织协助政府工作事项", "违反规定增加村级组织的工作负担"⟩
theorem rule_a625f311ba97_33 (e) :
    evaluate check_a625f311ba97_33 e = .opposed ↔ Violated check_a625f311ba97_33 e :=
  conflict_iff _ _
example : tests check_a625f311ba97_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第二十一条（节选）　建设单位在办理商品房预售许可证或者商品房现售备案前，应当拟定物业服务方案，并向街道办事处、乡镇人民政府申请确定前期物业服务等级。
条件下的两项义务
-/
def check_690be2bd64f6_21 : Branch := ⟨.dd, "建设单位在办理商品房预售许可证或者商品房现售备案前", "", "拟定物业服务方案", "向街道办事处、乡镇人民政府申请确定前期物业服务等级"⟩
theorem rule_690be2bd64f6_21 (e) :
    evaluate check_690be2bd64f6_21 e = .opposed ↔ Violated check_690be2bd64f6_21 e :=
  conflict_iff _ _
example : tests check_690be2bd64f6_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第三十四条（节选）　电动自行车使用人不得在公共门厅、疏散走道、楼梯间、安全出口以及消防车通道、消防车登高操作场地停放电动自行车，不得违反用电安全要求私拉电线和插座为电动自行车充电。
两项禁止
-/
def check_690be2bd64f6_34 : Branch := ⟨.bb, "", "电动自行车使用人", "在公共门厅、疏散走道、楼梯间、安全出口以及消防车通道、消防车登高操作场地停放电动自行车", "违反用电安全要求私拉电线和插座为电动自行车充电"⟩
theorem rule_690be2bd64f6_34 (e) :
    evaluate check_690be2bd64f6_34 e = .opposed ↔ Violated check_690be2bd64f6_34 e :=
  conflict_iff _ _
example : tests check_690be2bd64f6_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十一条（节选）　任何单位和个人不得擅自占用已纳入规划的电力设施用地、架空电力线路走廊、电力电缆通道和电力设施保护区，并不得擅自改变其用途。
两项禁止
-/
def check_a47a0798b4f2_11 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用已纳入规划的电力设施用地、架空电力线路走廊、电力电缆通道和电力设施保护区", "擅自改变其用途"⟩
theorem rule_a47a0798b4f2_11 (e) :
    evaluate check_a47a0798b4f2_11 e = .opposed ↔ Violated check_a47a0798b4f2_11 e :=
  conflict_iff _ _
example : tests check_a47a0798b4f2_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十六条（节选）　电源、储能等项目符合国家规定的并网条件、并网标准的，供电企业应当在规定期限内提供并网服务，不得擅自提高或者降低并网标准。
条件下的义务与禁止
-/
def check_a47a0798b4f2_16 : Branch := ⟨.db, "电源、储能等项目符合国家规定的并网条件、并网标准的", "供电企业", "在规定期限内提供并网服务", "擅自提高或者降低并网标准"⟩
theorem rule_a47a0798b4f2_16 (e) :
    evaluate check_a47a0798b4f2_16 e = .opposed ↔ Violated check_a47a0798b4f2_16 e :=
  conflict_iff _ _
example : tests check_a47a0798b4f2_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第二十五条（节选）　电力用户自备发电设备的，应当采取保安措施，并告知供电企业。
条件下的两项义务
-/
def check_a47a0798b4f2_25 : Branch := ⟨.dd, "电力用户自备发电设备的", "", "采取保安措施", "告知供电企业"⟩
theorem rule_a47a0798b4f2_25 (e) :
    evaluate check_a47a0798b4f2_25 e = .opposed ↔ Violated check_a47a0798b4f2_25 e :=
  conflict_iff _ _
example : tests check_a47a0798b4f2_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第二十八条（节选）　符合移交条件的，供电企业应当接收；
分句条件义务
-/
def check_a47a0798b4f2_28 : Branch := ⟨.d, "符合移交条件的", "供电企业", "接收", ""⟩
theorem rule_a47a0798b4f2_28 (e) :
    evaluate check_a47a0798b4f2_28 e = .opposed ↔ Violated check_a47a0798b4f2_28 e :=
  conflict_iff _ _
example : tests check_a47a0798b4f2_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第十九条（节选）　因特殊需要进行项目建设和工程施工的，建设、施工单位应当保证红色文化物质资源保护单位的安全和完整，不得破坏其历史风貌。
条件下的义务与禁止
-/
def check_8f262eb76525_19 : Branch := ⟨.db, "因特殊需要进行项目建设和工程施工的", "建设、施工单位", "保证红色文化物质资源保护单位的安全和完整", "破坏其历史风貌"⟩
theorem rule_8f262eb76525_19 (e) :
    evaluate check_8f262eb76525_19 e = .opposed ↔ Violated check_8f262eb76525_19 e :=
  conflict_iff _ _
example : tests check_8f262eb76525_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第三十八条（节选）　村民零星饲养家禽家畜的，应当及时对污水和畜禽粪便、尸体等进行收集、贮存、清运、处理，不得污染环境或者影响他人正常生活。
条件下的义务与禁止
-/
def check_43f16a4da418_38 : Branch := ⟨.db, "村民零星饲养家禽家畜的", "", "及时对污水和畜禽粪便、尸体等进行收集、贮存、清运、处理", "污染环境或者影响他人正常生活"⟩
theorem rule_43f16a4da418_38 (e) :
    evaluate check_43f16a4da418_38 e = .opposed ↔ Violated check_43f16a4da418_38 e :=
  conflict_iff _ _
example : tests check_43f16a4da418_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第二十条（节选）　在蒙山风景名胜区设立前已经建设的，应当按照蒙山风景名胜区规划，逐步迁出。
分句条件义务
-/
def check_211ac0401dbe_20 : Branch := ⟨.d, "在蒙山风景名胜区设立前已经建设的", "", "按照蒙山风景名胜区规划，逐步迁出", ""⟩
theorem rule_211ac0401dbe_20 (e) :
    evaluate check_211ac0401dbe_20 e = .opposed ↔ Violated check_211ac0401dbe_20 e :=
  conflict_iff _ _
example : tests check_211ac0401dbe_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第二十一条（节选）　市、县（区）人民政府公安机关在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆线路时，应当避开饮用水水源保护区；
分句条件义务
-/
def check_24b216551924_21 : Branch := ⟨.d, "市、县（区）人民政府公安机关在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆线路时", "", "避开饮用水水源保护区", ""⟩
theorem rule_24b216551924_21 (e) :
    evaluate check_24b216551924_21 e = .opposed ↔ Violated check_24b216551924_21 e :=
  conflict_iff _ _
example : tests check_24b216551924_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
