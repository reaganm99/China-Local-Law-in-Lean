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

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_abaac634bcf3_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_abaac634bcf3_8 (f : Key → Fact) :
    evaluate check_abaac634bcf3_8 f = .opposed ↔ Opposed check_abaac634bcf3_8 f :=
  opposed_iff _ _
example : probes check_abaac634bcf3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec
原文节选
第十七条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_abaac634bcf3_17 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_abaac634bcf3_17 (f : Key → Fact) :
    evaluate check_abaac634bcf3_17 f = .opposed ↔ Opposed check_abaac634bcf3_17 f :=
  opposed_iff _ _
example : probes check_abaac634bcf3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第十五条（节选）　养犬人变更住所地、联系方式的，应当在三十日内办理变更养犬登记手续。
条件义务
-/
def check_4442d830991b_15 : Clause := .duty "养犬人变更住所地、联系方式的" "" "在三十日内办理变更养犬登记手续"
theorem rule_4442d830991b_15 (f : Key → Fact) :
    evaluate check_4442d830991b_15 f = .opposed ↔ Opposed check_4442d830991b_15 f :=
  opposed_iff _ _
example : probes check_4442d830991b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
原文节选
第二十五条（节选）　从事犬只销售、护理、展览、训练等经营活动的，应当依法履行动物防疫义务。
条件义务
-/
def check_4442d830991b_25 : Clause := .duty "从事犬只销售、护理、展览、训练等经营活动的" "" "依法履行动物防疫义务"
theorem rule_4442d830991b_25 (f : Key → Fact) :
    evaluate check_4442d830991b_25 f = .opposed ↔ Opposed check_4442d830991b_25 f :=
  opposed_iff _ _
example : probes check_4442d830991b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第十条（节选）　公共信息标识出现污损、脱落的，管理单位应当及时清洗、修复或者更换。
条件义务
-/
def check_f4b7ae0af577_10 : Clause := .duty "公共信息标识出现污损、脱落的" "管理单位" "及时清洗、修复或者更换"
theorem rule_f4b7ae0af577_10 (f : Key → Fact) :
    evaluate check_f4b7ae0af577_10 f = .opposed ↔ Opposed check_f4b7ae0af577_10 f :=
  opposed_iff _ _
example : probes check_f4b7ae0af577_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第九条（节选）　已建成住宅小区没有居家养老服务用房的，市、县（区）人民政府应当通过购置、置换、租赁等方式配置。
条件义务
-/
def check_1904fff16654_9 : Clause := .duty "已建成住宅小区没有居家养老服务用房的" "市、县（区）人民政府" "通过购置、置换、租赁等方式配置"
theorem rule_1904fff16654_9 (f : Key → Fact) :
    evaluate check_1904fff16654_9 f = .opposed ↔ Opposed check_1904fff16654_9 f :=
  opposed_iff _ _
example : probes check_1904fff16654_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
原文节选
第十一条（节选）　经济困难的失能、残疾、高龄老年人家庭实施无障碍改造的，市、县（区）人民政府应当按照规定给予补贴。
条件义务
-/
def check_1904fff16654_11 : Clause := .duty "经济困难的失能、残疾、高龄老年人家庭实施无障碍改造的" "市、县（区）人民政府" "按照规定给予补贴"
theorem rule_1904fff16654_11 (f : Key → Fact) :
    evaluate check_1904fff16654_11 f = .opposed ↔ Opposed check_1904fff16654_11 f :=
  opposed_iff _ _
example : probes check_1904fff16654_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
原文节选
第十九条（节选）　使用财政性资金进行采购的，应当优先采购再生产品。
条件义务
-/
def check_307eb7b3cb39_19 : Clause := .duty "使用财政性资金进行采购的" "" "优先采购再生产品"
theorem rule_307eb7b3cb39_19 (f : Key → Fact) :
    evaluate check_307eb7b3cb39_19 f = .opposed ↔ Opposed check_307eb7b3cb39_19 f :=
  opposed_iff _ _
example : probes check_307eb7b3cb39_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第十四条（节选）　房屋使用安全主管部门发现房屋需要安全鉴定的，应当督促房屋使用安全责任人委托房屋安全鉴定。
条件义务
-/
def check_c2db54eb4bf2_14 : Clause := .duty "房屋使用安全主管部门发现房屋需要安全鉴定的" "" "督促房屋使用安全责任人委托房屋安全鉴定"
theorem rule_c2db54eb4bf2_14 (f : Key → Fact) :
    evaluate check_c2db54eb4bf2_14 f = .opposed ↔ Opposed check_c2db54eb4bf2_14 f :=
  opposed_iff _ _
example : probes check_c2db54eb4bf2_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
原文节选
第十八条（节选）　房屋在保修范围和保修期限内发生质量问题成为危险房屋的，房屋建设相关单位应当依法履行保修义务、消除房屋安全隐患。
条件义务
-/
def check_c2db54eb4bf2_18 : Clause := .duty "房屋在保修范围和保修期限内发生质量问题成为危险房屋的" "房屋建设相关单位" "依法履行保修义务、消除房屋安全隐患"
theorem rule_c2db54eb4bf2_18 (f : Key → Fact) :
    evaluate check_c2db54eb4bf2_18 f = .opposed ↔ Opposed check_c2db54eb4bf2_18 f :=
  opposed_iff _ _
example : probes check_c2db54eb4bf2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第十七条（节选）　已经围垦的，应当按照国家规定的防洪标准有计划地退地还湖。
条件义务
-/
def check_f9994dfa1545_17 : Clause := .duty "已经围垦的" "" "按照国家规定的防洪标准有计划地退地还湖"
theorem rule_f9994dfa1545_17 (f : Key → Fact) :
    evaluate check_f9994dfa1545_17 f = .opposed ↔ Opposed check_f9994dfa1545_17 f :=
  opposed_iff _ _
example : probes check_f9994dfa1545_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1
原文节选
第五条（节选）　住房和城乡建设部门应当督促建设、施工等单位遵守烟花爆竹燃放管理的有关规定，并督促物业服务企业做好服务区域内烟花爆竹燃放管理工作。
并列义务
-/
def check_20cef27b6b12_5 : Clause := .both "住房和城乡建设部门" "督促建设、施工等单位遵守烟花爆竹燃放管理的有关规定" "督促物业服务企业做好服务区域内烟花爆竹燃放管理工作"
theorem rule_20cef27b6b12_5 (f : Key → Fact) :
    evaluate check_20cef27b6b12_5 f = .opposed ↔ Opposed check_20cef27b6b12_5 f :=
  opposed_iff _ _
example : probes check_20cef27b6b12_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第七条（节选）　市、县（市）区人民政府应当推动城乡用气一体化，并采取措施鼓励餐饮经营单位使用管道燃气、减少使用瓶装燃气。
并列义务
-/
def check_ad0bf28ba75d_7 : Clause := .both "市、县（市）区人民政府" "推动城乡用气一体化" "采取措施鼓励餐饮经营单位使用管道燃气、减少使用瓶装燃气"
theorem rule_ad0bf28ba75d_7 (f : Key → Fact) :
    evaluate check_ad0bf28ba75d_7 f = .opposed ↔ Opposed check_ad0bf28ba75d_7 f :=
  opposed_iff _ _
example : probes check_ad0bf28ba75d_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
原文节选
第二十一条（节选）　通过网格化管理发现瓶装燃气安全隐患的，居民委员会、村民委员会应当及时提醒瓶装燃气用户并向住房和城乡建设部门报告。
条件义务
-/
def check_ad0bf28ba75d_21 : Clause := .duty "通过网格化管理发现瓶装燃气安全隐患的" "居民委员会、村民委员会" "及时提醒瓶装燃气用户并向住房和城乡建设部门报告"
theorem rule_ad0bf28ba75d_21 (f : Key → Fact) :
    evaluate check_ad0bf28ba75d_21 f = .opposed ↔ Opposed check_ad0bf28ba75d_21 f :=
  opposed_iff _ _
example : probes check_ad0bf28ba75d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
原文节选
第九条（节选）　已有的生活垃圾收集设施不符合生活垃圾分类标准的，应当予以改造。
条件义务
-/
def check_2488ea1ba969_9 : Clause := .duty "已有的生活垃圾收集设施不符合生活垃圾分类标准的" "" "予以改造"
theorem rule_2488ea1ba969_9 (f : Key → Fact) :
    evaluate check_2488ea1ba969_9 f = .opposed ↔ Opposed check_2488ea1ba969_9 f :=
  opposed_iff _ _
example : probes check_2488ea1ba969_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第八条（节选）　电梯的选型、配置不符合安全技术规范及相关标准的，电梯检验机构不得出具监督检验合格证明。
条件禁止
-/
def check_6ff06faa899d_8 : Clause := .ban "电梯的选型、配置不符合安全技术规范及相关标准的" "电梯检验机构" "出具监督检验合格证明"
theorem rule_6ff06faa899d_8 (f : Key → Fact) :
    evaluate check_6ff06faa899d_8 f = .opposed ↔ Opposed check_6ff06faa899d_8 f :=
  opposed_iff _ _
example : probes check_6ff06faa899d_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第九条（节选）　电梯土建工程的设计不符合国家相关规定和标准的，施工图审查机构不得发放审查合格文件。
条件禁止
-/
def check_6ff06faa899d_9 : Clause := .ban "电梯土建工程的设计不符合国家相关规定和标准的" "施工图审查机构" "发放审查合格文件"
theorem rule_6ff06faa899d_9 (f : Key → Fact) :
    evaluate check_6ff06faa899d_9 f = .opposed ↔ Opposed check_6ff06faa899d_9 f :=
  opposed_iff _ _
example : probes check_6ff06faa899d_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第二十三条（节选）　相关信息变更的，应当及时报送。
条件义务
-/
def check_6ff06faa899d_23 : Clause := .duty "相关信息变更的" "" "及时报送"
theorem rule_6ff06faa899d_23 (f : Key → Fact) :
    evaluate check_6ff06faa899d_23 f = .opposed ↔ Opposed check_6ff06faa899d_23 f :=
  opposed_iff _ _
example : probes check_6ff06faa899d_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
原文节选
第二十四条（节选）　市、县（区）人民政府负责特种设备安全监督管理的部门应当对电梯安装、改造、修理、维护保养、检验检测的质量实施监督抽查，并公布抽查结果。
并列义务
-/
def check_6ff06faa899d_24 : Clause := .both "市、县（区）人民政府负责特种设备安全监督管理的部门" "对电梯安装、改造、修理、维护保养、检验检测的质量实施监督抽查" "公布抽查结果"
theorem rule_6ff06faa899d_24 (f : Key → Fact) :
    evaluate check_6ff06faa899d_24 f = .opposed ↔ Opposed check_6ff06faa899d_24 f :=
  opposed_iff _ _
example : probes check_6ff06faa899d_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
