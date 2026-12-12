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

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第十九条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_de56739a2c3a_19 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_de56739a2c3a_19 (f : Key → Fact) :
    evaluate check_de56739a2c3a_19 f = .opposed ↔ Opposed check_de56739a2c3a_19 f :=
  opposed_iff _ _
example : probes check_de56739a2c3a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第四十四条（节选）　有关国家机关未能在规定期限内制定配套规定的，应当向常务委员会说明情况。
条件义务
-/
def check_de56739a2c3a_44 : Clause := .duty "有关国家机关未能在规定期限内制定配套规定的" "" "向常务委员会说明情况"
theorem rule_de56739a2c3a_44 (f : Key → Fact) :
    evaluate check_de56739a2c3a_44 f = .opposed ↔ Opposed check_de56739a2c3a_44 f :=
  opposed_iff _ _
example : probes check_de56739a2c3a_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第二十九条（节选）　不出售或者尚未出售的，应当优先出租给本居民住宅区的业主、物业使用人停放车辆。
条件义务
-/
def check_566527715ce2_29 : Clause := .duty "不出售或者尚未出售的" "" "优先出租给本居民住宅区的业主、物业使用人停放车辆"
theorem rule_566527715ce2_29 (f : Key → Fact) :
    evaluate check_566527715ce2_29 f = .opposed ↔ Opposed check_566527715ce2_29 f :=
  opposed_iff _ _
example : probes check_566527715ce2_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41f101967e3b
原文节选
第三十条（节选）　利用人防工程设置停车场的，应当遵守人防工程管理相关规定。
条件义务
-/
def check_566527715ce2_30 : Clause := .duty "利用人防工程设置停车场的" "" "遵守人防工程管理相关规定"
theorem rule_566527715ce2_30 (f : Key → Fact) :
    evaluate check_566527715ce2_30 f = .opposed ↔ Opposed check_566527715ce2_30 f :=
  opposed_iff _ _
example : probes check_566527715ce2_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第十九条（节选）　市政设施损坏的，应当及时维修、更换。
条件义务
-/
def check_0ed34c737008_19 : Clause := .duty "市政设施损坏的" "" "及时维修、更换"
theorem rule_0ed34c737008_19 (f : Key → Fact) :
    evaluate check_0ed34c737008_19 f = .opposed ↔ Opposed check_0ed34c737008_19 f :=
  opposed_iff _ _
example : probes check_0ed34c737008_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第二十四条（节选）　举行婚庆、丧葬、悼念等活动的，不得影响他人生活和环境卫生。
条件禁止
-/
def check_0ed34c737008_24 : Clause := .ban "举行婚庆、丧葬、悼念等活动的" "" "影响他人生活和环境卫生"
theorem rule_0ed34c737008_24 (f : Key → Fact) :
    evaluate check_0ed34c737008_24 f = .opposed ↔ Opposed check_0ed34c737008_24 f :=
  opposed_iff _ _
example : probes check_0ed34c737008_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第二十五条（节选）　城乡居民自宰自食家畜家禽的，应当及时清理血污、毛屑、粪便等废弃物。
条件义务
-/
def check_0ed34c737008_25 : Clause := .duty "城乡居民自宰自食家畜家禽的" "" "及时清理血污、毛屑、粪便等废弃物"
theorem rule_0ed34c737008_25 (f : Key → Fact) :
    evaluate check_0ed34c737008_25 f = .opposed ↔ Opposed check_0ed34c737008_25 f :=
  opposed_iff _ _
example : probes check_0ed34c737008_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第三十三条（节选）　村域内新建、改建项目毗邻河渠湖泊、铁路公路、通信电力、管道设施以及其他规划控制线的，应当根据法律、法规的规定予以退让。
条件义务
-/
def check_d03d68c0bed9_33 : Clause := .duty "村域内新建、改建项目毗邻河渠湖泊、铁路公路、通信电力、管道设施以及其他规划控制线的" "" "根据法律、法规的规定予以退让"
theorem rule_d03d68c0bed9_33 (f : Key → Fact) :
    evaluate check_d03d68c0bed9_33 f = .opposed ↔ Opposed check_d03d68c0bed9_33 f :=
  opposed_iff _ _
example : probes check_d03d68c0bed9_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第四十九条（节选）　建设单位或者个人未取得验线确认手续的，不得擅自施工。
条件禁止
-/
def check_d03d68c0bed9_49 : Clause := .ban "建设单位或者个人未取得验线确认手续的" "" "擅自施工"
theorem rule_d03d68c0bed9_49 (f : Key → Fact) :
    evaluate check_d03d68c0bed9_49 f = .opposed ↔ Opposed check_d03d68c0bed9_49 f :=
  opposed_iff _ _
example : probes check_d03d68c0bed9_49 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第八条（节选）　经批准的海绵城市建设专项规划需要修改的，应当按照原审批程序报批。
条件义务
-/
def check_437c84a13893_8 : Clause := .duty "经批准的海绵城市建设专项规划需要修改的" "" "按照原审批程序报批"
theorem rule_437c84a13893_8 (f : Key → Fact) :
    evaluate check_437c84a13893_8 f = .opposed ↔ Opposed check_437c84a13893_8 f :=
  opposed_iff _ _
example : probes check_437c84a13893_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第十九条（节选）　市、县级人民政府应当督促指导职能部门履行海绵城市建设管理职责，并对海绵城市建设管理工作进行绩效评价。
并列义务
-/
def check_437c84a13893_19 : Clause := .both "市、县级人民政府" "督促指导职能部门履行海绵城市建设管理职责" "对海绵城市建设管理工作进行绩效评价"
theorem rule_437c84a13893_19 (f : Key → Fact) :
    evaluate check_437c84a13893_19 f = .opposed ↔ Opposed check_437c84a13893_19 f :=
  opposed_iff _ _
example : probes check_437c84a13893_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eda09d4ce2c85
原文节选
第二十三条（节选）　接到反映的有关主管部门应当及时调查处理，并督促运行维护责任人修复。
并列义务
-/
def check_437c84a13893_23 : Clause := .both "接到反映的有关主管部门" "及时调查处理" "督促运行维护责任人修复"
theorem rule_437c84a13893_23 (f : Key → Fact) :
    evaluate check_437c84a13893_23 f = .opposed ↔ Opposed check_437c84a13893_23 f :=
  opposed_iff _ _
example : probes check_437c84a13893_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十条（节选）　造成水土流失的，应当按照国家相关标准进行治理。
条件义务
-/
def check_53c37b4b4f46_10 : Clause := .duty "造成水土流失的" "" "按照国家相关标准进行治理"
theorem rule_53c37b4b4f46_10 (f : Key → Fact) :
    evaluate check_53c37b4b4f46_10 f = .opposed ↔ Opposed check_53c37b4b4f46_10 f :=
  opposed_iff _ _
example : probes check_53c37b4b4f46_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第十八条（节选）　红色文化遗址进行原址保护、迁移保护或者修缮维护的，应当保持红色文化遗址原状和历史风貌。
条件义务
-/
def check_7dbe70dc532a_18 : Clause := .duty "红色文化遗址进行原址保护、迁移保护或者修缮维护的" "" "保持红色文化遗址原状和历史风貌"
theorem rule_7dbe70dc532a_18 (f : Key → Fact) :
    evaluate check_7dbe70dc532a_18 f = .opposed ↔ Opposed check_7dbe70dc532a_18 f :=
  opposed_iff _ _
example : probes check_7dbe70dc532a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
