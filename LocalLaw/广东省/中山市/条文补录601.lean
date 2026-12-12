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

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第四十条（节选）　商业银行等金融机构应当向社会公开开设企业账户的服务标准、资费标准和办理时限，不得在授信中对民营企业、中小微企业设置歧视性要求。
义务与禁止
-/
def check_29b4573f3cc0_40 : Branch := ⟨.db, "", "商业银行等金融机构", "向社会公开开设企业账户的服务标准、资费标准和办理时限", "在授信中对民营企业、中小微企业设置歧视性要求"⟩
theorem rule_29b4573f3cc0_40 (e) :
    evaluate check_29b4573f3cc0_40 e = .opposed ↔ Violated check_29b4573f3cc0_40 e :=
  conflict_iff _ _
example : tests check_29b4573f3cc0_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《中山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce7247cee30d9
原文节选
第五十四条（节选）　政府规章、规范性文件出台后，规范性文件备案审查机关应当对政策开展审查，避免因政策叠加或者相互不协调对市场主体正常生产经营活动造成不利影响。
分句条件义务
-/
def check_29b4573f3cc0_54 : Branch := ⟨.d, "政府规章、规范性文件出台后", "规范性文件备案审查机关", "对政策开展审查，避免因政策叠加或者相互不协调对市场主体正常生产经营活动造成不利影响", ""⟩
theorem rule_29b4573f3cc0_54 (e) :
    evaluate check_29b4573f3cc0_54 e = .opposed ↔ Violated check_29b4573f3cc0_54 e :=
  conflict_iff _ _
example : tests check_29b4573f3cc0_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第十八条（节选）　抢修作业完成后，供水企业应当恢复原状或者依法给予相应补偿。
分句条件义务
-/
def check_16538e860a12_18 : Branch := ⟨.d, "抢修作业完成后", "供水企业", "恢复原状或者依法给予相应补偿", ""⟩
theorem rule_16538e860a12_18 (e) :
    evaluate check_16538e860a12_18 e = .opposed ↔ Violated check_16538e860a12_18 e :=
  conflict_iff _ _
example : tests check_16538e860a12_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第二十九条（节选）　需要采取交通管制措施的，应当在采取管制措施三个工作日前通过停车信息综合服务平台向社会公告。
分句条件义务
-/
def check_f0c272dc9683_29 : Branch := ⟨.d, "需要采取交通管制措施的", "", "在采取管制措施三个工作日前通过停车信息综合服务平台向社会公告", ""⟩
theorem rule_f0c272dc9683_29 (e) :
    evaluate check_f0c272dc9683_29 e = .opposed ↔ Violated check_f0c272dc9683_29 e :=
  conflict_iff _ _
example : tests check_f0c272dc9683_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第十六条（节选）　拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的，应当通过论证会、听证会等形式听取意见，并在提请市人民代表大会及其常务委员会审议时作出书面说明。
条件下的两项义务
-/
def check_b88b5d80b6ad_16 : Branch := ⟨.dd, "拟设定行政许可、行政处罚、行政强制以及其他涉及社会公众切身利益等内容的", "", "通过论证会、听证会等形式听取意见", "在提请市人民代表大会及其常务委员会审议时作出书面说明"⟩
theorem rule_b88b5d80b6ad_16 (e) :
    evaluate check_b88b5d80b6ad_16 e = .opposed ↔ Violated check_b88b5d80b6ad_16 e :=
  conflict_iff _ _
example : tests check_b88b5d80b6ad_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第十四条（节选）　产生工业固体废物的单位自行利用、处置工业固体废物的，应当依法进行环境影响评价，并遵守国家有关建设项目环境保护管理的规定。
条件下的两项义务
-/
def check_1d254aee1dd1_14 : Branch := ⟨.dd, "产生工业固体废物的单位自行利用、处置工业固体废物的", "", "依法进行环境影响评价", "遵守国家有关建设项目环境保护管理的规定"⟩
theorem rule_1d254aee1dd1_14 (e) :
    evaluate check_1d254aee1dd1_14 e = .opposed ↔ Violated check_1d254aee1dd1_14 e :=
  conflict_iff _ _
example : tests check_1d254aee1dd1_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十一条（节选）　需要配套建设污泥无害化处理处置设施的，应当与主体工程同步设计、同步建设、同步验收、同步使用。
分句条件义务
-/
def check_90f6773ccffc_21 : Branch := ⟨.d, "需要配套建设污泥无害化处理处置设施的", "", "与主体工程同步设计、同步建设、同步验收、同步使用", ""⟩
theorem rule_90f6773ccffc_21 (e) :
    evaluate check_90f6773ccffc_21 e = .opposed ↔ Violated check_90f6773ccffc_21 e :=
  conflict_iff _ _
example : tests check_90f6773ccffc_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第十六条（节选）　未建设连接管网等设施的，不得投入使用。
分句条件禁止
-/
def check_a0789d8a85d8_16 : Branch := ⟨.b, "未建设连接管网等设施的", "", "投入使用", ""⟩
theorem rule_a0789d8a85d8_16 (e) :
    evaluate check_a0789d8a85d8_16 e = .opposed ↔ Violated check_a0789d8a85d8_16 e :=
  conflict_iff _ _
example : tests check_a0789d8a85d8_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第十三条（节选）　施工单位应当严格按图施工，不得擅自去除、降低或者削减设计图纸中海绵城市设施的具体功能、标准等内容。
义务与禁止
-/
def check_946b43d36635_13 : Branch := ⟨.db, "", "施工单位", "严格按图施工", "擅自去除、降低或者削减设计图纸中海绵城市设施的具体功能、标准等内容"⟩
theorem rule_946b43d36635_13 (e) :
    evaluate check_946b43d36635_13 e = .opposed ↔ Violated check_946b43d36635_13 e :=
  conflict_iff _ _
example : tests check_946b43d36635_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第十五条（节选）　对不符合国家、省、市的海绵城市技术规范、标准要求的，建设单位应当按照审查意见进行修改完善。
分句条件义务
-/
def check_946b43d36635_15 : Branch := ⟨.d, "对不符合国家、省、市的海绵城市技术规范、标准要求的", "建设单位", "按照审查意见进行修改完善", ""⟩
theorem rule_946b43d36635_15 (e) :
    evaluate check_946b43d36635_15 e = .opposed ↔ Violated check_946b43d36635_15 e :=
  conflict_iff _ _
example : tests check_946b43d36635_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第八条（节选）　对不符合要求的，应当向申请人书面说明理由。
分句条件义务
-/
def check_67ee9cf28507_8 : Branch := ⟨.d, "对不符合要求的", "", "向申请人书面说明理由", ""⟩
theorem rule_67ee9cf28507_8 (e) :
    evaluate check_67ee9cf28507_8 e = .opposed ↔ Violated check_67ee9cf28507_8 e :=
  conflict_iff _ _
example : tests check_67ee9cf28507_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《中山市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a78a06d63
原文节选
第十一条（节选）　电力企业接到通知后，应当立即派员到现场实施安全指导。
分句条件义务
-/
def check_67ee9cf28507_11 : Branch := ⟨.d, "电力企业接到通知后", "", "立即派员到现场实施安全指导", ""⟩
theorem rule_67ee9cf28507_11 (e) :
    evaluate check_67ee9cf28507_11 e = .opposed ↔ Violated check_67ee9cf28507_11 e :=
  conflict_iff _ _
example : tests check_67ee9cf28507_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
