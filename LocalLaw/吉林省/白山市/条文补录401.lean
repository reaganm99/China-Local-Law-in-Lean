import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_443cceb2e3e1_14 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_443cceb2e3e1_14 (f : Key → Fact) :
    evaluate check_443cceb2e3e1_14 f = .opposed ↔ Opposed check_443cceb2e3e1_14 f :=
  opposed_iff _ _
example : probes check_443cceb2e3e1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第十九条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_443cceb2e3e1_19 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_443cceb2e3e1_19 (f : Key → Fact) :
    evaluate check_443cceb2e3e1_19 f = .opposed ↔ Opposed check_443cceb2e3e1_19 f :=
  opposed_iff _ _
example : probes check_443cceb2e3e1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第四十三条（节选）　地方性法规实施满两年的，法规实施机关应当将法规实施情况书面报送有关的专门委员会、常务委员会工作机构。
条件义务
-/
def check_443cceb2e3e1_43 : Clause := .duty "地方性法规实施满两年的" "法规实施机关" "将法规实施情况书面报送有关的专门委员会、常务委员会工作机构"
theorem rule_443cceb2e3e1_43 (f : Key → Fact) :
    evaluate check_443cceb2e3e1_43 f = .opposed ↔ Opposed check_443cceb2e3e1_43 f :=
  opposed_iff _ _
example : probes check_443cceb2e3e1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第二十四条（节选）　犬只患有狂犬病的，应当立即捕杀。
条件义务
-/
def check_95e45d76a4ab_24 : Clause := .duty "犬只患有狂犬病的" "" "立即捕杀"
theorem rule_95e45d76a4ab_24 (f : Key → Fact) :
    evaluate check_95e45d76a4ab_24 f = .opposed ↔ Opposed check_95e45d76a4ab_24 f :=
  opposed_iff _ _
example : probes check_95e45d76a4ab_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第四条（节选）　村（居）民委员会应当组织制定和完善农村人居环境治理方面的村规民约、居民公约，并组织村民开展农村人居环境治理工作。
并列义务
-/
def check_1b4b68a579c9_4 : Clause := .both "村（居）民委员会" "组织制定和完善农村人居环境治理方面的村规民约、居民公约" "组织村民开展农村人居环境治理工作"
theorem rule_1b4b68a579c9_4 (f : Key → Fact) :
    evaluate check_1b4b68a579c9_4 f = .opposed ↔ Opposed check_1b4b68a579c9_4 f :=
  opposed_iff _ _
example : probes check_1b4b68a579c9_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第十五条（节选）　市、县（市、区）生态环境、农业农村、林业、水务（水利）等部门应当按照职责对农村人居环境质量和污染源进行动态监测，并定期向社会公开监测信息。
并列义务
-/
def check_1b4b68a579c9_15 : Clause := .both "市、县（市、区）生态环境、农业农村、林业、水务（水利）等部门" "按照职责对农村人居环境质量和污染源进行动态监测" "定期向社会公开监测信息"
theorem rule_1b4b68a579c9_15 (f : Key → Fact) :
    evaluate check_1b4b68a579c9_15 f = .opposed ↔ Opposed check_1b4b68a579c9_15 f :=
  opposed_iff _ _
example : probes check_1b4b68a579c9_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第二十条（节选）　残缺破损、存在安全隐患的，应当及时修复或者拆除。
条件义务
-/
def check_1b4b68a579c9_20 : Clause := .duty "残缺破损、存在安全隐患的" "" "及时修复或者拆除"
theorem rule_1b4b68a579c9_20 (f : Key → Fact) :
    evaluate check_1b4b68a579c9_20 f = .opposed ↔ Opposed check_1b4b68a579c9_20 f :=
  opposed_iff _ _
example : probes check_1b4b68a579c9_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第十六条（节选）　对计量水表准确度有异议的，应当向所在地人民政府计量行政部门申请仲裁检定。
条件义务
-/
def check_7c72b167ed04_16 : Clause := .duty "对计量水表准确度有异议的" "" "向所在地人民政府计量行政部门申请仲裁检定"
theorem rule_7c72b167ed04_16 (f : Key → Fact) :
    evaluate check_7c72b167ed04_16 f = .opposed ↔ Opposed check_7c72b167ed04_16 f :=
  opposed_iff _ _
example : probes check_7c72b167ed04_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第十三条（节选）　利用公共场地、公共设施等公共资源设置户外广告的，应当通过招标、拍卖等方式取得。
条件义务
-/
def check_966d6c2c0b57_13 : Clause := .duty "利用公共场地、公共设施等公共资源设置户外广告的" "" "通过招标、拍卖等方式取得"
theorem rule_966d6c2c0b57_13 (f : Key → Fact) :
    evaluate check_966d6c2c0b57_13 f = .opposed ↔ Opposed check_966d6c2c0b57_13 f :=
  opposed_iff _ _
example : probes check_966d6c2c0b57_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第十七条（节选）　居住区内树木生长严重影响居住采光、通风、安全需要修剪的，应当兼顾管线安全使用、树木健康生长和绿化景观效果等。
条件义务
-/
def check_a3f9aa505df8_17 : Clause := .duty "居住区内树木生长严重影响居住采光、通风、安全需要修剪的" "" "兼顾管线安全使用、树木健康生长和绿化景观效果等"
theorem rule_a3f9aa505df8_17 (f : Key → Fact) :
    evaluate check_a3f9aa505df8_17 f = .opposed ↔ Opposed check_a3f9aa505df8_17 f :=
  opposed_iff _ _
example : probes check_a3f9aa505df8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第六条（节选）　市、县（市、区）人民政府应当将室外公共体育设施建设纳入国土空间规划，并按照全民健身实施计划进行建设。
并列义务
-/
def check_c542d4b2f023_6 : Clause := .both "市、县（市、区）人民政府" "将室外公共体育设施建设纳入国土空间规划" "按照全民健身实施计划进行建设"
theorem rule_c542d4b2f023_6 (f : Key → Fact) :
    evaluate check_c542d4b2f023_6 f = .opposed ↔ Opposed check_c542d4b2f023_6 f :=
  opposed_iff _ _
example : probes check_c542d4b2f023_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第九条（节选）　未进行改造的老旧居民住宅区未配建室外公共体育设施或者已配建室外公共体育设施不符合标准的，应当自行配建或者更换。
条件义务
-/
def check_c542d4b2f023_9 : Clause := .duty "未进行改造的老旧居民住宅区未配建室外公共体育设施或者已配建室外公共体育设施不符合标准的" "" "自行配建或者更换"
theorem rule_c542d4b2f023_9 (f : Key → Fact) :
    evaluate check_c542d4b2f023_9 f = .opposed ↔ Opposed check_c542d4b2f023_9 f :=
  opposed_iff _ _
example : probes check_c542d4b2f023_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第十一条（节选）　共用消防设施发生故障或者存在重大火灾隐患的，物业服务人应当立即组织维修。
条件义务
-/
def check_2fd8bc6eea64_11 : Clause := .duty "共用消防设施发生故障或者存在重大火灾隐患的" "物业服务人" "立即组织维修"
theorem rule_2fd8bc6eea64_11 (f : Key → Fact) :
    evaluate check_2fd8bc6eea64_11 f = .opposed ↔ Opposed check_2fd8bc6eea64_11 f :=
  opposed_iff _ _
example : probes check_2fd8bc6eea64_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175b18f12515a
原文节选
第十三条（节选）　出租人或者承租人发现出租房屋存在火灾隐患的，应当及时消除。
条件义务
-/
def check_2fd8bc6eea64_13 : Clause := .duty "出租人或者承租人发现出租房屋存在火灾隐患的" "" "及时消除"
theorem rule_2fd8bc6eea64_13 (f : Key → Fact) :
    evaluate check_2fd8bc6eea64_13 f = .opposed ↔ Opposed check_2fd8bc6eea64_13 f :=
  opposed_iff _ _
example : probes check_2fd8bc6eea64_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第十三条（节选）　自建市政设施的单位或个人要求自行管理的，应当按照有关规定办理自管手续。
条件义务
-/
def check_d42ab9f75bbe_13 : Clause := .duty "自建市政设施的单位或个人要求自行管理的" "" "按照有关规定办理自管手续"
theorem rule_d42ab9f75bbe_13 (f : Key → Fact) :
    evaluate check_d42ab9f75bbe_13 f = .opposed ↔ Opposed check_d42ab9f75bbe_13 f :=
  opposed_iff _ _
example : probes check_d42ab9f75bbe_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第二十一条（节选）　需要临时占用、挖掘城市道路的，应当经市政设施行政主管部门和公安交通管理部门的批准。
条件义务
-/
def check_d42ab9f75bbe_21 : Clause := .duty "需要临时占用、挖掘城市道路的" "" "经市政设施行政主管部门和公安交通管理部门的批准"
theorem rule_d42ab9f75bbe_21 (f : Key → Fact) :
    evaluate check_d42ab9f75bbe_21 f = .opposed ↔ Opposed check_d42ab9f75bbe_21 f :=
  opposed_iff _ _
example : probes check_d42ab9f75bbe_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第三十四条（节选）　地面破损或者设施损坏的，市政设施维护管理责任人应当及时维修。
条件义务
-/
def check_d42ab9f75bbe_34 : Clause := .duty "地面破损或者设施损坏的" "市政设施维护管理责任人" "及时维修"
theorem rule_d42ab9f75bbe_34 (f : Key → Fact) :
    evaluate check_d42ab9f75bbe_34 f = .opposed ↔ Opposed check_d42ab9f75bbe_34 f :=
  opposed_iff _ _
example : probes check_d42ab9f75bbe_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十五条（节选）　市、县（市、区）精神文明建设工作机构和有关部门应当开展道德模范、身边好人、优秀志愿者等先进典型评选活动，并给予先进典型表扬激励。
并列义务
-/
def check_bc323a212755_25 : Clause := .both "市、县（市、区）精神文明建设工作机构和有关部门" "开展道德模范、身边好人、优秀志愿者等先进典型评选活动" "给予先进典型表扬激励"
theorem rule_bc323a212755_25 (f : Key → Fact) :
    evaluate check_bc323a212755_25 f = .opposed ↔ Opposed check_bc323a212755_25 f :=
  opposed_iff _ _
example : probes check_bc323a212755_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十条（节选）　市、区人民政府应当将浑江流域水环境保护纳入国土空间规划，并编制有关专项规划。
并列义务
-/
def check_d69535dbb2d1_10 : Clause := .both "市、区人民政府" "将浑江流域水环境保护纳入国土空间规划" "编制有关专项规划"
theorem rule_d69535dbb2d1_10 (f : Key → Fact) :
    evaluate check_d69535dbb2d1_10 f = .opposed ↔ Opposed check_d69535dbb2d1_10 f :=
  opposed_iff _ _
example : probes check_d69535dbb2d1_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十九条（节选）　省人民政府制定的水污染物排放标准高于国家标准的，应当执行省人民政府制定的水污染物排放标准。
条件义务
-/
def check_d69535dbb2d1_19 : Clause := .duty "省人民政府制定的水污染物排放标准高于国家标准的" "" "执行省人民政府制定的水污染物排放标准"
theorem rule_d69535dbb2d1_19 (f : Key → Fact) :
    evaluate check_d69535dbb2d1_19 f = .opposed ↔ Opposed check_d69535dbb2d1_19 f :=
  opposed_iff _ _
example : probes check_d69535dbb2d1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二十一条（节选）　企业事业单位和其他生产经营者应当按照法律法规和国家有关规定设置入河排污口，并按有关规定设置入河排污口固定标志。
并列义务
-/
def check_d69535dbb2d1_21 : Clause := .both "企业事业单位和其他生产经营者" "按照法律法规和国家有关规定设置入河排污口" "按有关规定设置入河排污口固定标志"
theorem rule_d69535dbb2d1_21 (f : Key → Fact) :
    evaluate check_d69535dbb2d1_21 f = .opposed ↔ Opposed check_d69535dbb2d1_21 f :=
  opposed_iff _ _
example : probes check_d69535dbb2d1_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二十九条（节选）　市、区人民政府应当依法划定浑江流域河道管理范围及堤防工程保护范围，并设置明显标识。
并列义务
-/
def check_d69535dbb2d1_29 : Clause := .both "市、区人民政府" "依法划定浑江流域河道管理范围及堤防工程保护范围" "设置明显标识"
theorem rule_d69535dbb2d1_29 (f : Key → Fact) :
    evaluate check_d69535dbb2d1_29 f = .opposed ↔ Opposed check_d69535dbb2d1_29 f :=
  opposed_iff _ _
example : probes check_d69535dbb2d1_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第十四条（节选）　建设单位应当在工程竣工验收报告中写明海绵城市相关工程措施落实情况，并提交备案机关。
并列义务
-/
def check_521d6bdf6a3e_14 : Clause := .both "建设单位" "在工程竣工验收报告中写明海绵城市相关工程措施落实情况" "提交备案机关"
theorem rule_521d6bdf6a3e_14 (f : Key → Fact) :
    evaluate check_521d6bdf6a3e_14 f = .opposed ↔ Opposed check_521d6bdf6a3e_14 f :=
  opposed_iff _ _
example : probes check_521d6bdf6a3e_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十八条（节选）　未达到国家大气环境质量标准的，当地人民政府应当编制大气环境质量限期达标计划。
条件义务
-/
def check_5aec7c0eed10_18 : Clause := .duty "未达到国家大气环境质量标准的" "当地人民政府" "编制大气环境质量限期达标计划"
theorem rule_5aec7c0eed10_18 (f : Key → Fact) :
    evaluate check_5aec7c0eed10_18 f = .opposed ↔ Opposed check_5aec7c0eed10_18 f :=
  opposed_iff _ _
example : probes check_5aec7c0eed10_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第二十条（节选）　市、江源区人民政府环境保护、水行政部门发现饮用水水源的水质未达到国家规定标准的，应当及时向同级人民政府报告。
条件义务
-/
def check_4c3cfbd4396d_20 : Clause := .duty "市、江源区人民政府环境保护、水行政部门发现饮用水水源的水质未达到国家规定标准的" "" "及时向同级人民政府报告"
theorem rule_4c3cfbd4396d_20 (f : Key → Fact) :
    evaluate check_4c3cfbd4396d_20 f = .opposed ↔ Opposed check_4c3cfbd4396d_20 f :=
  opposed_iff _ _
example : probes check_4c3cfbd4396d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
