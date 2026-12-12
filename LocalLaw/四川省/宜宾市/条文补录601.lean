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

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第二十七条（节选）　确因国家发展战略和国计民生需要建设的，应当经科学论证，并依法办理审批手续。
条件下的两项义务
-/
def check_3e0cae0666fa_27 : Branch := ⟨.dd, "确因国家发展战略和国计民生需要建设的", "", "经科学论证", "依法办理审批手续"⟩
theorem rule_3e0cae0666fa_27 (e) :
    evaluate check_3e0cae0666fa_27 e = .opposed ↔ Violated check_3e0cae0666fa_27 e :=
  conflict_iff _ _
example : tests check_3e0cae0666fa_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市南广河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b
原文节选
第三十七条（节选）　新建公共排水管网的，应当同步建设雨水、污水收集管网；
分句条件义务
-/
def check_3e0cae0666fa_37 : Branch := ⟨.d, "新建公共排水管网的", "", "同步建设雨水、污水收集管网", ""⟩
theorem rule_3e0cae0666fa_37 (e) :
    evaluate check_3e0cae0666fa_37 e = .opposed ↔ Violated check_3e0cae0666fa_37 e :=
  conflict_iff _ _
example : tests check_3e0cae0666fa_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第十二条（节选）　新建、改建、扩建地下管线的，建设单位应当依法向县级以上人民政府城乡规划主管部门申请办理建设工程规划许可手续；
分句条件义务
-/
def check_5791222809b9_12 : Branch := ⟨.d, "新建、改建、扩建地下管线的", "建设单位", "依法向县级以上人民政府城乡规划主管部门申请办理建设工程规划许可手续", ""⟩
theorem rule_5791222809b9_12 (e) :
    evaluate check_5791222809b9_12 e = .opposed ↔ Violated check_5791222809b9_12 e :=
  conflict_iff _ _
example : tests check_5791222809b9_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第十七条（节选）　新建、改建、扩建道路的，应当将依附于道路的地下管线同步建设；
分句条件义务
-/
def check_5791222809b9_17 : Branch := ⟨.d, "新建、改建、扩建道路的", "", "将依附于道路的地下管线同步建设", ""⟩
theorem rule_5791222809b9_17 (e) :
    evaluate check_5791222809b9_17 e = .opposed ↔ Violated check_5791222809b9_17 e :=
  conflict_iff _ _
example : tests check_5791222809b9_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第四十一条（节选）　市、县级人民政府自然资源主管部门在规划编制及建设工程设计方案审查时，应当对公园类重点绿地周边建筑的体量、高度、色彩和造型等实施规划控制，促进整体协调。
分句条件义务
-/
def check_861b96fa9ff0_41 : Branch := ⟨.d, "市、县级人民政府自然资源主管部门在规划编制及建设工程设计方案审查时", "", "对公园类重点绿地周边建筑的体量、高度、色彩和造型等实施规划控制，促进整体协调", ""⟩
theorem rule_861b96fa9ff0_41 (e) :
    evaluate check_861b96fa9ff0_41 e = .opposed ↔ Violated check_861b96fa9ff0_41 e :=
  conflict_iff _ _
example : tests check_861b96fa9ff0_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第十七条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经住房城乡建设主管部门会同自然资源规划、文物主管部门批准，并依法办理相关手续。
条件下的两项义务
-/
def check_d25f127fa427_17 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经住房城乡建设主管部门会同自然资源规划、文物主管部门批准", "依法办理相关手续"⟩
theorem rule_d25f127fa427_17 (e) :
    evaluate check_d25f127fa427_17 e = .opposed ↔ Violated check_d25f127fa427_17 e :=
  conflict_iff _ _
example : tests check_d25f127fa427_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301
原文节选
第十三条（节选）　开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量。
分句条件义务
-/
def check_bc812ecb41d5_13 : Branch := ⟨.d, "开展河床、护坡整治作业时", "", "采用促进水生态修复的技术措施改善水环境质量", ""⟩
theorem rule_bc812ecb41d5_13 (e) :
    evaluate check_bc812ecb41d5_13 e = .opposed ↔ Violated check_bc812ecb41d5_13 e :=
  conflict_iff _ _
example : tests check_bc812ecb41d5_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e
原文节选
第二十五条（节选）　劝导、制止无效的，应当及时向消防救援部门报告。
分句条件义务
-/
def check_9c7c73fd3ca0_25 : Branch := ⟨.d, "劝导、制止无效的", "", "及时向消防救援部门报告", ""⟩
theorem rule_9c7c73fd3ca0_25 (e) :
    evaluate check_9c7c73fd3ca0_25 e = .opposed ↔ Violated check_9c7c73fd3ca0_25 e :=
  conflict_iff _ _
example : tests check_9c7c73fd3ca0_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第十一条（节选）　未依法办理审批手续的，不得在蜀南竹海风景名胜区内进行各类建设活动；
分句条件禁止
-/
def check_f07a1a038f03_11 : Branch := ⟨.b, "未依法办理审批手续的", "", "在蜀南竹海风景名胜区内进行各类建设活动", ""⟩
theorem rule_f07a1a038f03_11 (e) :
    evaluate check_f07a1a038f03_11 e = .opposed ↔ Violated check_f07a1a038f03_11 e :=
  conflict_iff _ _
example : tests check_f07a1a038f03_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第十四条（节选）　村（居）民委员会等组织在本片区区域内发现违法建设的，应当予以劝阻，并及时报告查处机关。
条件下的两项义务
-/
def check_dbf9364c4ded_14 : Branch := ⟨.dd, "村（居）民委员会等组织在本片区区域内发现违法建设的", "", "予以劝阻", "及时报告查处机关"⟩
theorem rule_dbf9364c4ded_14 (e) :
    evaluate check_dbf9364c4ded_14 e = .opposed ↔ Violated check_dbf9364c4ded_14 e :=
  conflict_iff _ _
example : tests check_dbf9364c4ded_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宜宾市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95
原文节选
第十五条（节选）　有关主管部门在行政管理中发现违法建设的，应当及时劝阻，并将违法建设信息移送查处机关。
条件下的两项义务
-/
def check_dbf9364c4ded_15 : Branch := ⟨.dd, "有关主管部门在行政管理中发现违法建设的", "", "及时劝阻", "将违法建设信息移送查处机关"⟩
theorem rule_dbf9364c4ded_15 (e) :
    evaluate check_dbf9364c4ded_15 e = .opposed ↔ Violated check_dbf9364c4ded_15 e :=
  conflict_iff _ _
example : tests check_dbf9364c4ded_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
