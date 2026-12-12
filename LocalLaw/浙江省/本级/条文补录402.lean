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

/- 《浙江省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a77f0e1f2a
原文节选
第十四条（节选）　各级各类学校和其他教育机构应当每两年组织一次教师健康检查，并因地制宜安排教师休养。
并列义务
-/
def check_8862429a8bcc_14 : Clause := .both "各级各类学校和其他教育机构" "每两年组织一次教师健康检查" "因地制宜安排教师休养"
theorem rule_8862429a8bcc_14 (f : Key → Fact) :
    evaluate check_8862429a8bcc_14 f = .opposed ↔ Opposed check_8862429a8bcc_14 f :=
  opposed_iff _ _
example : probes check_8862429a8bcc_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d58e643bd
原文节选
第四十条（节选）　国家规定或者经营者承诺更有利于保护消费者权益的，应当按照国家规定或者经营者承诺执行。
条件义务
-/
def check_6e24f15f4f76_40 : Clause := .duty "国家规定或者经营者承诺更有利于保护消费者权益的" "" "按照国家规定或者经营者承诺执行"
theorem rule_6e24f15f4f76_40 (f : Key → Fact) :
    evaluate check_6e24f15f4f76_40 f = .opposed ↔ Opposed check_6e24f15f4f76_40 f :=
  opposed_iff _ _
example : probes check_6e24f15f4f76_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第九条（节选）　矿山建设工程安全设施未经验收或者验收不合格的，不得投入生产。
条件禁止
-/
def check_faaa796157c7_9 : Clause := .ban "矿山建设工程安全设施未经验收或者验收不合格的" "" "投入生产"
theorem rule_faaa796157c7_9 (f : Key → Fact) :
    evaluate check_faaa796157c7_9 f = .opposed ↔ Opposed check_faaa796157c7_9 f :=
  opposed_iff _ _
example : probes check_faaa796157c7_9 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十五条（节选）　经检测、检验不符合要求的，企业必须及时处理。
条件义务
-/
def check_faaa796157c7_15 : Clause := .duty "经检测、检验不符合要求的" "企业" "及时处理"
theorem rule_faaa796157c7_15 (f : Key → Fact) :
    evaluate check_faaa796157c7_15 f = .opposed ↔ Opposed check_faaa796157c7_15 f :=
  opposed_iff _ _
example : probes check_faaa796157c7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第十四条（节选）　老年人要求与赡养人签订赡养协议的，应当签订赡养协议。
条件义务
-/
def check_a606f180ae58_14 : Clause := .duty "老年人要求与赡养人签订赡养协议的" "" "签订赡养协议"
theorem rule_a606f180ae58_14 (f : Key → Fact) :
    evaluate check_a606f180ae58_14 f = .opposed ↔ Opposed check_a606f180ae58_14 f :=
  opposed_iff _ _
example : probes check_a606f180ae58_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176844476f31150
原文节选
第十九条（节选）　各级人民政府及其有关部门应当在科研计划立项上予以支持，并做好科研成果奖励及推广应用的组织工作。
并列义务
-/
def check_a606f180ae58_19 : Clause := .both "各级人民政府及其有关部门" "在科研计划立项上予以支持" "做好科研成果奖励及推广应用的组织工作"
theorem rule_a606f180ae58_19 (f : Key → Fact) :
    evaluate check_a606f180ae58_19 f = .opposed ↔ Opposed check_a606f180ae58_19 f :=
  opposed_iff _ _
example : probes check_a606f180ae58_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第十九条（节选）　未经节能验收或者验收不合格的，不得投入生产、使用。
条件禁止
-/
def check_c8c53797ea94_19 : Clause := .ban "未经节能验收或者验收不合格的" "" "投入生产、使用"
theorem rule_c8c53797ea94_19 (f : Key → Fact) :
    evaluate check_c8c53797ea94_19 f = .opposed ↔ Opposed check_c8c53797ea94_19 f :=
  opposed_iff _ _
example : probes check_c8c53797ea94_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第五十四条（节选）　医疗机构因医务人员、技术或者设备限制无法正常实施救治的，应当经必要的处置后派医护人员护送到具备救治条件的医疗机构救治。
条件义务
-/
def check_8466f6c8c5a3_54 : Clause := .duty "医疗机构因医务人员、技术或者设备限制无法正常实施救治的" "" "经必要的处置后派医护人员护送到具备救治条件的医疗机构救治"
theorem rule_8466f6c8c5a3_54 (f : Key → Fact) :
    evaluate check_8466f6c8c5a3_54 f = .opposed ↔ Opposed check_8466f6c8c5a3_54 f :=
  opposed_iff _ _
example : probes check_8466f6c8c5a3_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第九十四条（节选）　公安机关交通管理部门对拖拉机驾驶人作出记分处理的，应当及时将记分情况通报有关的农业（农业机械）管理部门。
条件义务
-/
def check_8466f6c8c5a3_94 : Clause := .duty "公安机关交通管理部门对拖拉机驾驶人作出记分处理的" "" "及时将记分情况通报有关的农业（农业机械）管理部门"
theorem rule_8466f6c8c5a3_94 (f : Key → Fact) :
    evaluate check_8466f6c8c5a3_94 f = .opposed ↔ Opposed check_8466f6c8c5a3_94 f :=
  opposed_iff _ _
example : probes check_8466f6c8c5a3_94 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第二十九条（节选）　审计机关在审计工作中发现重大案件线索的，应当及时向本级人民政府和上一级审计机关报告。
条件义务
-/
def check_0c47ceb99515_29 : Clause := .duty "审计机关在审计工作中发现重大案件线索的" "" "及时向本级人民政府和上一级审计机关报告"
theorem rule_0c47ceb99515_29 (f : Key → Fact) :
    evaluate check_0c47ceb99515_29 f = .opposed ↔ Opposed check_0c47ceb99515_29 f :=
  opposed_iff _ _
example : probes check_0c47ceb99515_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第四十条（节选）　审计机关通过公共数据平台取得的电子数据等资料能够满足需要的，不得要求被审计单位重复提供。
条件禁止
-/
def check_0c47ceb99515_40 : Clause := .ban "审计机关通过公共数据平台取得的电子数据等资料能够满足需要的" "" "要求被审计单位重复提供"
theorem rule_0c47ceb99515_40 (f : Key → Fact) :
    evaluate check_0c47ceb99515_40 f = .opposed ↔ Opposed check_0c47ceb99515_40 f :=
  opposed_iff _ _
example : probes check_0c47ceb99515_40 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c6c5adae57d09
原文节选
第二十九条（节选）　家政服务机构在社区设置服务网点的，发展改革主管部门应当明确其用水、用电、用气等费用实行居民价格的具体条件、办理单位、办理流程等事项。
条件义务
-/
def check_78ffd45f68da_29 : Clause := .duty "家政服务机构在社区设置服务网点的" "发展改革主管部门" "明确其用水、用电、用气等费用实行居民价格的具体条件、办理单位、办理流程等事项"
theorem rule_78ffd45f68da_29 (f : Key → Fact) :
    evaluate check_78ffd45f68da_29 f = .opposed ↔ Opposed check_78ffd45f68da_29 f :=
  opposed_iff _ _
example : probes check_78ffd45f68da_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第三条（节选）　各级人民政府应当组织开展民族团结进步创建工作，并为创建工作提供必要的经费保障。
并列义务
-/
def check_adda88e9c657_3 : Clause := .both "各级人民政府" "组织开展民族团结进步创建工作" "为创建工作提供必要的经费保障"
theorem rule_adda88e9c657_3 (f : Key → Fact) :
    evaluate check_adda88e9c657_3 f = .opposed ↔ Opposed check_adda88e9c657_3 f :=
  opposed_iff _ _
example : probes check_adda88e9c657_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第三十九条（节选）　少数民族公民因其合法权益受到侵犯或者受到歧视、侮辱而提出申诉、控告的，有关部门应当依法及时调查处理。
条件义务
-/
def check_adda88e9c657_39 : Clause := .duty "少数民族公民因其合法权益受到侵犯或者受到歧视、侮辱而提出申诉、控告的" "有关部门" "依法及时调查处理"
theorem rule_adda88e9c657_39 (f : Key → Fact) :
    evaluate check_adda88e9c657_39 f = .opposed ↔ Opposed check_adda88e9c657_39 f :=
  opposed_iff _ _
example : probes check_adda88e9c657_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第十三条（节选）　地方总工会、产业工会、基层工会的联合会的工会劳动法律监督员办理的监督事项与本人或者其近亲属有利害关系的，应当回避。
条件义务
-/
def check_27b8b8410cb3_13 : Clause := .duty "地方总工会、产业工会、基层工会的联合会的工会劳动法律监督员办理的监督事项与本人或者其近亲属有利害关系的" "" "回避"
theorem rule_27b8b8410cb3_13 (f : Key → Fact) :
    evaluate check_27b8b8410cb3_13 f = .opposed ↔ Opposed check_27b8b8410cb3_13 f :=
  opposed_iff _ _
example : probes check_27b8b8410cb3_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第十四条（节选）　受伤职工已参加工伤保险的，用人单位、受伤职工或者其近亲属、工会组织应当向市、县社会保险行政部门提出工伤认定申请。
条件义务
-/
def check_01e6c2befb13_14 : Clause := .duty "受伤职工已参加工伤保险的" "用人单位、受伤职工或者其近亲属、工会组织" "向市、县社会保险行政部门提出工伤认定申请"
theorem rule_01e6c2befb13_14 (f : Key → Fact) :
    evaluate check_01e6c2befb13_14 f = .opposed ↔ Opposed check_01e6c2befb13_14 f :=
  opposed_iff _ _
example : probes check_01e6c2befb13_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第三十七条（节选）　有关部门发现涉黑涉恶违法犯罪线索的，应当及时移送公安机关。
条件义务
-/
def check_444d655d7443_37 : Clause := .duty "有关部门发现涉黑涉恶违法犯罪线索的" "" "及时移送公安机关"
theorem rule_444d655d7443_37 (f : Key → Fact) :
    evaluate check_444d655d7443_37 f = .opposed ↔ Opposed check_444d655d7443_37 f :=
  opposed_iff _ _
example : probes check_444d655d7443_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第五条（节选）　连续播出多个音频广告的，应当在首个广告播出前作显著提示。
条件义务
-/
def check_f88a3c505d39_5 : Clause := .duty "连续播出多个音频广告的" "" "在首个广告播出前作显著提示"
theorem rule_f88a3c505d39_5 (f : Key → Fact) :
    evaluate check_f88a3c505d39_5 f = .opposed ↔ Opposed check_f88a3c505d39_5 f :=
  opposed_iff _ _
example : probes check_f88a3c505d39_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第十四条（节选）　广告经营者、广告发布者设计、制作、代理和发布金融产品或者服务广告的，应当核验广告主的相应资质。
条件义务
-/
def check_f88a3c505d39_14 : Clause := .duty "广告经营者、广告发布者设计、制作、代理和发布金融产品或者服务广告的" "" "核验广告主的相应资质"
theorem rule_f88a3c505d39_14 (f : Key → Fact) :
    evaluate check_f88a3c505d39_14 f = .opposed ↔ Opposed check_f88a3c505d39_14 f :=
  opposed_iff _ _
example : probes check_f88a3c505d39_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第二十一条（节选）　互联网广告发布者明知或者应知所发布的广告链接页面存在违法广告的，应当采取通知改正、删除、屏蔽、断开链接等措施予以制止。
条件义务
-/
def check_f88a3c505d39_21 : Clause := .duty "互联网广告发布者明知或者应知所发布的广告链接页面存在违法广告的" "" "采取通知改正、删除、屏蔽、断开链接等措施予以制止"
theorem rule_f88a3c505d39_21 (f : Key → Fact) :
    evaluate check_f88a3c505d39_21 f = .opposed ↔ Opposed check_f88a3c505d39_21 f :=
  opposed_iff _ _
example : probes check_f88a3c505d39_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第二十二条（节选）　互联网信息服务提供者参与广告设计、制作、代理和发布活动的，应当同时履行广告经营者、广告发布者的义务。
条件义务
-/
def check_f88a3c505d39_22 : Clause := .duty "互联网信息服务提供者参与广告设计、制作、代理和发布活动的" "" "同时履行广告经营者、广告发布者的义务"
theorem rule_f88a3c505d39_22 (f : Key → Fact) :
    evaluate check_f88a3c505d39_22 f = .opposed ↔ Opposed check_f88a3c505d39_22 f :=
  opposed_iff _ _
example : probes check_f88a3c505d39_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第十五条（节选）　确需变更的，应当事先报经原审批部门批准。
条件义务
-/
def check_572cf33c114c_15 : Clause := .duty "确需变更的" "" "事先报经原审批部门批准"
theorem rule_572cf33c114c_15 (f : Key → Fact) :
    evaluate check_572cf33c114c_15 f = .opposed ↔ Opposed check_572cf33c114c_15 f :=
  opposed_iff _ _
example : probes check_572cf33c114c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第十二条（节选）　未经验收或验收不合格的，业主不得擅自使用。
条件禁止
-/
def check_f1f575bc8621_12 : Clause := .ban "未经验收或验收不合格的" "业主" "擅自使用"
theorem rule_f1f575bc8621_12 (f : Key → Fact) :
    evaluate check_f1f575bc8621_12 f = .opposed ↔ Opposed check_f1f575bc8621_12 f :=
  opposed_iff _ _
example : probes check_f1f575bc8621_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第十七条（节选）　省外承包商来本省承接建设工程业务的，应当向省建设行政主管部门办理备案手续。
条件义务
-/
def check_f1f575bc8621_17 : Clause := .duty "省外承包商来本省承接建设工程业务的" "" "向省建设行政主管部门办理备案手续"
theorem rule_f1f575bc8621_17 (f : Key → Fact) :
    evaluate check_f1f575bc8621_17 f = .opposed ↔ Opposed check_f1f575bc8621_17 f :=
  opposed_iff _ _
example : probes check_f1f575bc8621_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第十四条（节选）　省外工程勘察设计单位来本省承接工程勘察设计业务的，应当到本省建设行政主管部门办理登记备案手续。
条件义务
-/
def check_9a4dde59e5ff_14 : Clause := .duty "省外工程勘察设计单位来本省承接工程勘察设计业务的" "" "到本省建设行政主管部门办理登记备案手续"
theorem rule_9a4dde59e5ff_14 (f : Key → Fact) :
    evaluate check_9a4dde59e5ff_14 f = .opposed ↔ Opposed check_9a4dde59e5ff_14 f :=
  opposed_iff _ _
example : probes check_9a4dde59e5ff_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第二十七条（节选）　需由该工程勘察设计单位修改工程勘察、设计文件的，不得另计工程勘察设计费用。
条件禁止
-/
def check_9a4dde59e5ff_27 : Clause := .ban "需由该工程勘察设计单位修改工程勘察、设计文件的" "" "另计工程勘察设计费用"
theorem rule_9a4dde59e5ff_27 (f : Key → Fact) :
    evaluate check_9a4dde59e5ff_27 f = .opposed ↔ Opposed check_9a4dde59e5ff_27 f :=
  opposed_iff _ _
example : probes check_9a4dde59e5ff_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第八条（节选）　取得监理工程师资格证书但未经注册的，不得以监理工程师的名义从事监理业务。
条件禁止
-/
def check_7de2d199d388_8 : Clause := .ban "取得监理工程师资格证书但未经注册的" "" "以监理工程师的名义从事监理业务"
theorem rule_7de2d199d388_8 (f : Key → Fact) :
    evaluate check_7de2d199d388_8 f = .opposed ↔ Opposed check_7de2d199d388_8 f :=
  opposed_iff _ _
example : probes check_7de2d199d388_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第十条（节选）　省外监理单位来本省从事建设工程监理业务的，应当向省建设行政主管部门办理备案手续。
条件义务
-/
def check_7de2d199d388_10 : Clause := .duty "省外监理单位来本省从事建设工程监理业务的" "" "向省建设行政主管部门办理备案手续"
theorem rule_7de2d199d388_10 (f : Key → Fact) :
    evaluate check_7de2d199d388_10 f = .opposed ↔ Opposed check_7de2d199d388_10 f :=
  opposed_iff _ _
example : probes check_7de2d199d388_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第十四条（节选）　业主委托监理的，应当和监理单位按照国家有关规定签订书面委托监理合同。
条件义务
-/
def check_7de2d199d388_14 : Clause := .duty "业主委托监理的" "" "和监理单位按照国家有关规定签订书面委托监理合同"
theorem rule_7de2d199d388_14 (f : Key → Fact) :
    evaluate check_7de2d199d388_14 f = .opposed ↔ Opposed check_7de2d199d388_14 f :=
  opposed_iff _ _
example : probes check_7de2d199d388_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第十六条（节选）　被监理单位应当接受监理单位的监督管理，并予以配合。
并列义务
-/
def check_7de2d199d388_16 : Clause := .both "被监理单位" "接受监理单位的监督管理" "予以配合"
theorem rule_7de2d199d388_16 (f : Key → Fact) :
    evaluate check_7de2d199d388_16 f = .opposed ↔ Opposed check_7de2d199d388_16 f :=
  opposed_iff _ _
example : probes check_7de2d199d388_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第十七条（节选）　监理单位承担施工阶段监理业务的，应当指派具备相应专业知识和管理能力的监理工程师进驻施工现场实行现场监理。
条件义务
-/
def check_7de2d199d388_17 : Clause := .duty "监理单位承担施工阶段监理业务的" "" "指派具备相应专业知识和管理能力的监理工程师进驻施工现场实行现场监理"
theorem rule_7de2d199d388_17 (f : Key → Fact) :
    evaluate check_7de2d199d388_17 f = .opposed ↔ Opposed check_7de2d199d388_17 f :=
  opposed_iff _ _
example : probes check_7de2d199d388_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省建设工程监理管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285521ca148a
原文节选
第十八条（节选）　监理工程师发现工程施工不符合工程设计要求、施工技术标准或者合同约定的，应当书面通知施工单位改正。
条件义务
-/
def check_7de2d199d388_18 : Clause := .duty "监理工程师发现工程施工不符合工程设计要求、施工技术标准或者合同约定的" "" "书面通知施工单位改正"
theorem rule_7de2d199d388_18 (f : Key → Fact) :
    evaluate check_7de2d199d388_18 f = .opposed ↔ Opposed check_7de2d199d388_18 f :=
  opposed_iff _ _
example : probes check_7de2d199d388_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369e67e62c9a
原文节选
第十五条（节选）　开发区管理机构应当在委托合同中明确运营公司的具体职责、工作要求等内容，并加强对运营公司的过程监管和绩效评价。
并列义务
-/
def check_5c1378a6bab0_15 : Clause := .both "开发区管理机构" "在委托合同中明确运营公司的具体职责、工作要求等内容" "加强对运营公司的过程监管和绩效评价"
theorem rule_5c1378a6bab0_15 (f : Key → Fact) :
    evaluate check_5c1378a6bab0_15 f = .opposed ↔ Opposed check_5c1378a6bab0_15 f :=
  opposed_iff _ _
example : probes check_5c1378a6bab0_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第十四条（节选）　兵役机关应当为适龄公民兵役登记、核验提供方便，并在兵役证上如实记载适龄公民应征、缓征、免征、不征、拒征、已征等情况。
并列义务
-/
def check_639556777e20_14 : Clause := .both "兵役机关" "为适龄公民兵役登记、核验提供方便" "在兵役证上如实记载适龄公民应征、缓征、免征、不征、拒征、已征等情况"
theorem rule_639556777e20_14 (f : Key → Fact) :
    evaluate check_639556777e20_14 f = .opposed ↔ Opposed check_639556777e20_14 f :=
  opposed_iff _ _
example : probes check_639556777e20_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第十九条（节选）　应征公民应当持本人户口簿、兵役证和预征对象通知书参加体格检查，并如实反映病史和健康状况。
并列义务
-/
def check_639556777e20_19 : Clause := .both "应征公民" "持本人户口簿、兵役证和预征对象通知书参加体格检查" "如实反映病史和健康状况"
theorem rule_639556777e20_19 (f : Key → Fact) :
    evaluate check_639556777e20_19 f = .opposed ↔ Opposed check_639556777e20_19 f :=
  opposed_iff _ _
example : probes check_639556777e20_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第十条（节选）　通过志愿服务组织进行注册的，志愿服务组织应当及时将相关信息录入志愿服务信息系统。
条件义务
-/
def check_9333a2f21fd9_10 : Clause := .duty "通过志愿服务组织进行注册的" "志愿服务组织" "及时将相关信息录入志愿服务信息系统"
theorem rule_9333a2f21fd9_10 (f : Key → Fact) :
    evaluate check_9333a2f21fd9_10 f = .opposed ↔ Opposed check_9333a2f21fd9_10 f :=
  opposed_iff _ _
example : probes check_9333a2f21fd9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第二十八条（节选）　快递经营企业要求办理分支机构登记的，市场监督管理部门应当予以办理。
条件义务
-/
def check_8621638f3179_28 : Clause := .duty "快递经营企业要求办理分支机构登记的" "市场监督管理部门" "予以办理"
theorem rule_8621638f3179_28 (f : Key → Fact) :
    evaluate check_8621638f3179_28 f = .opposed ↔ Opposed check_8621638f3179_28 f :=
  opposed_iff _ _
example : probes check_8621638f3179_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第三十八条（节选）　消费者交寄的快件因快递经营企业责任遗失或者损毁的，快递经营企业应当依照《浙江省实施〈中华人民共和国消费者权益保护法〉办法》相关规定赔偿。
条件义务
-/
def check_8621638f3179_38 : Clause := .duty "消费者交寄的快件因快递经营企业责任遗失或者损毁的" "快递经营企业" "依照《浙江省实施〈中华人民共和国消费者权益保护法〉办法》相关规定赔偿"
theorem rule_8621638f3179_38 (f : Key → Fact) :
    evaluate check_8621638f3179_38 f = .opposed ↔ Opposed check_8621638f3179_38 f :=
  opposed_iff _ _
example : probes check_8621638f3179_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第十四条（节选）　建筑幕墙设计使用年限届满后需要继续使用的，房屋使用安全责任人应当委托原设计单位或者具有相应资质等级的设计单位出具能否继续使用的意见。
条件义务
-/
def check_3386188d33d6_14 : Clause := .duty "建筑幕墙设计使用年限届满后需要继续使用的" "房屋使用安全责任人" "委托原设计单位或者具有相应资质等级的设计单位出具能否继续使用的意见"
theorem rule_3386188d33d6_14 (f : Key → Fact) :
    evaluate check_3386188d33d6_14 f = .opposed ↔ Opposed check_3386188d33d6_14 f :=
  opposed_iff _ _
example : probes check_3386188d33d6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十条（节选）　批准文件中有关事项需要调整的，应当按照原审批程序重新审批。
条件义务
-/
def check_bfbeabfd8dc9_10 : Clause := .duty "批准文件中有关事项需要调整的" "" "按照原审批程序重新审批"
theorem rule_bfbeabfd8dc9_10 (f : Key → Fact) :
    evaluate check_bfbeabfd8dc9_10 f = .opposed ↔ Opposed check_bfbeabfd8dc9_10 f :=
  opposed_iff _ _
example : probes check_bfbeabfd8dc9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十九条（节选）　缴款义务人未按照规定的期限、金额缴纳政府非税收入的，应当按照法律、法规的规定加收滞纳金。
条件义务
-/
def check_bfbeabfd8dc9_19 : Clause := .duty "缴款义务人未按照规定的期限、金额缴纳政府非税收入的" "" "按照法律、法规的规定加收滞纳金"
theorem rule_bfbeabfd8dc9_19 (f : Key → Fact) :
    evaluate check_bfbeabfd8dc9_19 f = .opposed ↔ Opposed check_bfbeabfd8dc9_19 f :=
  opposed_iff _ _
example : probes check_bfbeabfd8dc9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第三十条（节选）　政府非税收入依法需要纳税的，执收单位应当按照规定使用税务发票。
条件义务
-/
def check_bfbeabfd8dc9_30 : Clause := .duty "政府非税收入依法需要纳税的" "执收单位" "按照规定使用税务发票"
theorem rule_bfbeabfd8dc9_30 (f : Key → Fact) :
    evaluate check_bfbeabfd8dc9_30 f = .opposed ↔ Opposed check_bfbeabfd8dc9_30 f :=
  opposed_iff _ _
example : probes check_bfbeabfd8dc9_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第二十四条（节选）　教育督导机构应当进行调查核实，并及时反馈核实情况。
并列义务
-/
def check_2c00c8acf75e_24 : Clause := .both "教育督导机构" "进行调查核实" "及时反馈核实情况"
theorem rule_2c00c8acf75e_24 (f : Key → Fact) :
    evaluate check_2c00c8acf75e_24 f = .opposed ↔ Opposed check_2c00c8acf75e_24 f :=
  opposed_iff _ _
example : probes check_2c00c8acf75e_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第五十七条（节选）　平台经营者单险种参加工伤保险的，社会保险经办机构应当予以办理。
条件义务
-/
def check_8874c67ea657_57 : Clause := .duty "平台经营者单险种参加工伤保险的" "社会保险经办机构" "予以办理"
theorem rule_8874c67ea657_57 (f : Key → Fact) :
    evaluate check_8874c67ea657_57 f = .opposed ↔ Opposed check_8874c67ea657_57 f :=
  opposed_iff _ _
example : probes check_8874c67ea657_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第十八条（节选）　因自然或者意外原因损毁的，应当实行遗址保护。
条件义务
-/
def check_50e39c7537f2_18 : Clause := .duty "因自然或者意外原因损毁的" "" "实行遗址保护"
theorem rule_50e39c7537f2_18 (f : Key → Fact) :
    evaluate check_50e39c7537f2_18 f = .opposed ↔ Opposed check_50e39c7537f2_18 f :=
  opposed_iff _ _
example : probes check_50e39c7537f2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第二十六条（节选）　从事包价旅游业务的，应当取得旅行社业务经营许可。
条件义务
-/
def check_41aaf2065c3f_26 : Clause := .duty "从事包价旅游业务的" "" "取得旅行社业务经营许可"
theorem rule_41aaf2065c3f_26 (f : Key → Fact) :
    evaluate check_41aaf2065c3f_26 f = .opposed ↔ Opposed check_41aaf2065c3f_26 f :=
  opposed_iff _ _
example : probes check_41aaf2065c3f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第十五条（节选）　生产经营项目、场所、设施或者设备的发包人、出租人发现承包人、承租人有违法排放污染物行为的，应当及时制止并立即报告生态环境主管部门。
条件义务
-/
def check_cd402b52b1fa_15 : Clause := .duty "生产经营项目、场所、设施或者设备的发包人、出租人发现承包人、承租人有违法排放污染物行为的" "" "及时制止并立即报告生态环境主管部门"
theorem rule_cd402b52b1fa_15 (f : Key → Fact) :
    evaluate check_cd402b52b1fa_15 f = .opposed ↔ Opposed check_cd402b52b1fa_15 f :=
  opposed_iff _ _
example : probes check_cd402b52b1fa_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第二十四条（节选）　在曹娥江流域河道采砂的，应当依法取得河道采砂许可证。
条件义务
-/
def check_cd402b52b1fa_24 : Clause := .duty "在曹娥江流域河道采砂的" "" "依法取得河道采砂许可证"
theorem rule_cd402b52b1fa_24 (f : Key → Fact) :
    evaluate check_cd402b52b1fa_24 f = .opposed ↔ Opposed check_cd402b52b1fa_24 f :=
  opposed_iff _ _
example : probes check_cd402b52b1fa_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第五十八条（节选）　询问女性未成年被害人、证人的，应当由女性工作人员进行。
条件义务
-/
def check_ccccba7c81f0_58 : Clause := .duty "询问女性未成年被害人、证人的" "" "由女性工作人员进行"
theorem rule_ccccba7c81f0_58 (f : Key → Fact) :
    evaluate check_ccccba7c81f0_58 f = .opposed ↔ Opposed check_ccccba7c81f0_58 f :=
  opposed_iff _ _
example : probes check_ccccba7c81f0_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省机关运行保障工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6c41028c1d6b
原文节选
第八条（节选）　县级以上人民政府财政部门应当制定机关运行资产管理制度，并负责组织实施和监督检查。
并列义务
-/
def check_85e494e48f28_8 : Clause := .both "县级以上人民政府财政部门" "制定机关运行资产管理制度" "负责组织实施和监督检查"
theorem rule_85e494e48f28_8 (f : Key → Fact) :
    evaluate check_85e494e48f28_8 f = .opposed ↔ Opposed check_85e494e48f28_8 f :=
  opposed_iff _ _
example : probes check_85e494e48f28_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第七条（节选）　对提供违法行为线索并查证属实的，生态环境主管部门应当予以表彰或者奖励。
条件义务
-/
def check_77ad534b25e0_7 : Clause := .duty "对提供违法行为线索并查证属实的" "生态环境主管部门" "予以表彰或者奖励"
theorem rule_77ad534b25e0_7 (f : Key → Fact) :
    evaluate check_77ad534b25e0_7 f = .opposed ↔ Opposed check_77ad534b25e0_7 f :=
  opposed_iff _ _
example : probes check_77ad534b25e0_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第九条（节选）　销售车用燃油的经营者应当提供符合规定标准的车用燃油，并明示车用燃油标准。
并列义务
-/
def check_77ad534b25e0_9 : Clause := .both "销售车用燃油的经营者" "提供符合规定标准的车用燃油" "明示车用燃油标准"
theorem rule_77ad534b25e0_9 (f : Key → Fact) :
    evaluate check_77ad534b25e0_9 f = .opposed ↔ Opposed check_77ad534b25e0_9 f :=
  opposed_iff _ _
example : probes check_77ad534b25e0_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第十五条（节选）　未经检测合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_77ad534b25e0_15 : Clause := .ban "未经检测合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_77ad534b25e0_15 (f : Key → Fact) :
    evaluate check_77ad534b25e0_15 f = .opposed ↔ Opposed check_77ad534b25e0_15 f :=
  opposed_iff _ _
example : probes check_77ad534b25e0_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第二十条（节选）　在用机动车经排气污染检测不符合排放限值标准的，应当限期维修、重新进行排气污染检测。
条件义务
-/
def check_77ad534b25e0_20 : Clause := .duty "在用机动车经排气污染检测不符合排放限值标准的" "" "限期维修、重新进行排气污染检测"
theorem rule_77ad534b25e0_20 (f : Key → Fact) :
    evaluate check_77ad534b25e0_20 f = .opposed ↔ Opposed check_77ad534b25e0_20 f :=
  opposed_iff _ _
example : probes check_77ad534b25e0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第二十一条（节选）　在用机动车经排气污染检测不符合排放限值标准且无法修复的，应当按照国家有关规定予以强制报废。
条件义务
-/
def check_77ad534b25e0_21 : Clause := .duty "在用机动车经排气污染检测不符合排放限值标准且无法修复的" "" "按照国家有关规定予以强制报废"
theorem rule_77ad534b25e0_21 (f : Key → Fact) :
    evaluate check_77ad534b25e0_21 f = .opposed ↔ Opposed check_77ad534b25e0_21 f :=
  opposed_iff _ _
example : probes check_77ad534b25e0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第二十六条（节选）　机动车逾期后未重新检测合格的，不得上道路行驶。
条件禁止
-/
def check_77ad534b25e0_26 : Clause := .ban "机动车逾期后未重新检测合格的" "" "上道路行驶"
theorem rule_77ad534b25e0_26 (f : Key → Fact) :
    evaluate check_77ad534b25e0_26 f = .opposed ↔ Opposed check_77ad534b25e0_26 f :=
  opposed_iff _ _
example : probes check_77ad534b25e0_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第九条（节选）　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_0a37f9b61e1a_9 : Clause := .duty "村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_0a37f9b61e1a_9 (f : Key → Fact) :
    evaluate check_0a37f9b61e1a_9 f = .opposed ↔ Opposed check_0a37f9b61e1a_9 f :=
  opposed_iff _ _
example : probes check_0a37f9b61e1a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第三十条（节选）　遇特殊情况选举结果需要延迟公布的，应当经乡、镇村民委员会选举工作指导机构批准。
条件义务
-/
def check_0a37f9b61e1a_30 : Clause := .duty "遇特殊情况选举结果需要延迟公布的" "" "经乡、镇村民委员会选举工作指导机构批准"
theorem rule_0a37f9b61e1a_30 (f : Key → Fact) :
    evaluate check_0a37f9b61e1a_30 f = .opposed ↔ Opposed check_0a37f9b61e1a_30 f :=
  opposed_iff _ _
example : probes check_0a37f9b61e1a_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十一条（节选）　调出地县级以上防治检疫机构发放植物检疫证书的，应当同时将检疫情况告知调入地县级以上防治检疫机构。
条件义务
-/
def check_8c7969bfd8c5_11 : Clause := .duty "调出地县级以上防治检疫机构发放植物检疫证书的" "" "同时将检疫情况告知调入地县级以上防治检疫机构"
theorem rule_8c7969bfd8c5_11 (f : Key → Fact) :
    evaluate check_8c7969bfd8c5_11 f = .opposed ↔ Opposed check_8c7969bfd8c5_11 f :=
  opposed_iff _ _
example : probes check_8c7969bfd8c5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第二十二条（节选）　任何单位和个人发现松树有异常情况或者枯死的，应当及时向所在地县（市、区）林业行政主管部门或者当地监测人员报告。
条件义务
-/
def check_8c7969bfd8c5_22 : Clause := .duty "任何单位和个人发现松树有异常情况或者枯死的" "" "及时向所在地县（市、区）林业行政主管部门或者当地监测人员报告"
theorem rule_8c7969bfd8c5_22 (f : Key → Fact) :
    evaluate check_8c7969bfd8c5_22 f = .opposed ↔ Opposed check_8c7969bfd8c5_22 f :=
  opposed_iff _ _
example : probes check_8c7969bfd8c5_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第二十八条（节选）　企业实际执行标准发生变化的，应当即时更新自我声明公开的标准。
条件义务
-/
def check_93dc882ded32_28 : Clause := .duty "企业实际执行标准发生变化的" "" "即时更新自我声明公开的标准"
theorem rule_93dc882ded32_28 (f : Key → Fact) :
    evaluate check_93dc882ded32_28 f = .opposed ↔ Opposed check_93dc882ded32_28 f :=
  opposed_iff _ _
example : probes check_93dc882ded32_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十四条（节选）　检验机构的名称、住所、法定代表人或者负责人、授权签字人等事项发生变更的，应当向省市场监督管理部门办理相应的变更手续。
条件义务
-/
def check_07db8d648960_14 : Clause := .duty "检验机构的名称、住所、法定代表人或者负责人、授权签字人等事项发生变更的" "" "向省市场监督管理部门办理相应的变更手续"
theorem rule_07db8d648960_14 (f : Key → Fact) :
    evaluate check_07db8d648960_14 f = .opposed ↔ Opposed check_07db8d648960_14 f :=
  opposed_iff _ _
example : probes check_07db8d648960_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第十一条（节选）　国有林场、苗圃和自然保护区等单位应当根据林业长远规划编制森林经营方案，并按隶属关系报林业行政主管部门批准后实施。
并列义务
-/
def check_1c112990b7c6_11 : Clause := .both "国有林场、苗圃和自然保护区等单位" "根据林业长远规划编制森林经营方案" "按隶属关系报林业行政主管部门批准后实施"
theorem rule_1c112990b7c6_11 (f : Key → Fact) :
    evaluate check_1c112990b7c6_11 f = .opposed ↔ Opposed check_1c112990b7c6_11 f :=
  opposed_iff _ _
example : probes check_1c112990b7c6_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第二十条（节选）　因埋设、架设输电、通讯、广播等管道、线路需要采伐林木的，应当依法办理林木采伐许可证。
条件义务
-/
def check_1c112990b7c6_20 : Clause := .duty "因埋设、架设输电、通讯、广播等管道、线路需要采伐林木的" "" "依法办理林木采伐许可证"
theorem rule_1c112990b7c6_20 (f : Key → Fact) :
    evaluate check_1c112990b7c6_20 f = .opposed ↔ Opposed check_1c112990b7c6_20 f :=
  opposed_iff _ _
example : probes check_1c112990b7c6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第三十六条（节选）　运输木材或者采挖的树木出县、出省的，应当持有县级以上林业行政主管部门签发的木材运输证件。
条件义务
-/
def check_1c112990b7c6_36 : Clause := .duty "运输木材或者采挖的树木出县、出省的" "" "持有县级以上林业行政主管部门签发的木材运输证件"
theorem rule_1c112990b7c6_36 (f : Key → Fact) :
    evaluate check_1c112990b7c6_36 f = .opposed ↔ Opposed check_1c112990b7c6_36 f :=
  opposed_iff _ _
example : probes check_1c112990b7c6_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第十三条（节选）　非逐步推行火化区的人员死亡的，应当全部实行火化。
条件义务
-/
def check_a5d48e7916ba_13 : Clause := .duty "非逐步推行火化区的人员死亡的" "" "全部实行火化"
theorem rule_a5d48e7916ba_13 (f : Key → Fact) :
    evaluate check_a5d48e7916ba_13 f = .opposed ↔ Opposed check_a5d48e7916ba_13 f :=
  opposed_iff _ _
example : probes check_a5d48e7916ba_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第三十条（节选）　少数民族公民死亡后按其丧葬习俗需要实行土葬的，应当在公墓、乡村公益性墓地埋葬。
条件义务
-/
def check_a5d48e7916ba_30 : Clause := .duty "少数民族公民死亡后按其丧葬习俗需要实行土葬的" "" "在公墓、乡村公益性墓地埋葬"
theorem rule_a5d48e7916ba_30 (f : Key → Fact) :
    evaluate check_a5d48e7916ba_30 f = .opposed ↔ Opposed check_a5d48e7916ba_30 f :=
  opposed_iff _ _
example : probes check_a5d48e7916ba_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第十二条（节选）　设区的市、县（市、区）、乡镇人民政府应当及时将初步确定的民生实事候选项目送本级人大代表征求意见，并报送本级人民代表大会常务委员会、乡镇人民代表大会主席团审议。
并列义务
-/
def check_c7aa86c76a68_12 : Clause := .both "设区的市、县（市、区）、乡镇人民政府" "及时将初步确定的民生实事候选项目送本级人大代表征求意见" "报送本级人民代表大会常务委员会、乡镇人民代表大会主席团审议"
theorem rule_c7aa86c76a68_12 (f : Key → Fact) :
    evaluate check_c7aa86c76a68_12 f = .opposed ↔ Opposed check_c7aa86c76a68_12 f :=
  opposed_iff _ _
example : probes check_c7aa86c76a68_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第二十六条（节选）　在限制建设区域确需建设噪声敏感建筑物的，建设单位应当对噪声敏感建筑物进行建筑隔声设计并符合民用建筑隔声设计相关标准要求。
条件义务
-/
def check_a1ecc1898a52_26 : Clause := .duty "在限制建设区域确需建设噪声敏感建筑物的" "建设单位" "对噪声敏感建筑物进行建筑隔声设计并符合民用建筑隔声设计相关标准要求"
theorem rule_a1ecc1898a52_26 (f : Key → Fact) :
    evaluate check_a1ecc1898a52_26 f = .opposed ↔ Opposed check_a1ecc1898a52_26 f :=
  opposed_iff _ _
example : probes check_a1ecc1898a52_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第二十四条（节选）　金融机构根据民营企业授权等法定依据查询有关公共数据的，公共数据和电子政务工作机构应当依法予以支持。
条件义务
-/
def check_e1daa62f07b2_24 : Clause := .duty "金融机构根据民营企业授权等法定依据查询有关公共数据的" "公共数据和电子政务工作机构" "依法予以支持"
theorem rule_e1daa62f07b2_24 (f : Key → Fact) :
    evaluate check_e1daa62f07b2_24 f = .opposed ↔ Opposed check_e1daa62f07b2_24 f :=
  opposed_iff _ _
example : probes check_e1daa62f07b2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第四十二条（节选）　民营企业存在轻微违法行为的，行政机关应当教育、督促民营企业自觉纠正。
条件义务
-/
def check_e1daa62f07b2_42 : Clause := .duty "民营企业存在轻微违法行为的" "行政机关" "教育、督促民营企业自觉纠正"
theorem rule_e1daa62f07b2_42 (f : Key → Fact) :
    evaluate check_e1daa62f07b2_42 f = .opposed ↔ Opposed check_e1daa62f07b2_42 f :=
  opposed_iff _ _
example : probes check_e1daa62f07b2_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第二十四条（节选）　诉讼、保险理赔等活动需要气象主管机构提供气象灾害证明材料或者气象灾害评估报告的，气象主管机构应当提供气象证明材料或者组织有关专家对气象灾害进行调查鉴定后提供气象灾害评估报告。
条件义务
-/
def check_7934e130489a_24 : Clause := .duty "诉讼、保险理赔等活动需要气象主管机构提供气象灾害证明材料或者气象灾害评估报告的" "气象主管机构" "提供气象证明材料或者组织有关专家对气象灾害进行调查鉴定后提供气象灾害评估报告"
theorem rule_7934e130489a_24 (f : Key → Fact) :
    evaluate check_7934e130489a_24 f = .opposed ↔ Opposed check_7934e130489a_24 f :=
  opposed_iff _ _
example : probes check_7934e130489a_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第八条（节选）　县级以上人民政府应当组织气象主管机构、有关部门确定气象灾害防御重点单位，并向社会公布。
并列义务
-/
def check_97c2d006f5e4_8 : Clause := .both "县级以上人民政府" "组织气象主管机构、有关部门确定气象灾害防御重点单位" "向社会公布"
theorem rule_97c2d006f5e4_8 (f : Key → Fact) :
    evaluate check_97c2d006f5e4_8 f = .opposed ↔ Opposed check_97c2d006f5e4_8 f :=
  opposed_iff _ _
example : probes check_97c2d006f5e4_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十六条（节选）　客运经营企业确需在饮用水水源保护区的库（湖）区水域从事客运经营的，应当建立并实施安全营运和防治船舶污染管理体系。
条件义务
-/
def check_b99909327e05_26 : Clause := .duty "客运经营企业确需在饮用水水源保护区的库（湖）区水域从事客运经营的" "" "建立并实施安全营运和防治船舶污染管理体系"
theorem rule_b99909327e05_26 (f : Key → Fact) :
    evaluate check_b99909327e05_26 f = .opposed ↔ Opposed check_b99909327e05_26 f :=
  opposed_iff _ _
example : probes check_b99909327e05_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十七条（节选）　内河农（林）自用船舶的所有人应当向所在地乡镇人民政府、街道办事处申请办理船舶编号，并按规定在船舶显著位置设置船号牌。
并列义务
-/
def check_b99909327e05_27 : Clause := .both "内河农（林）自用船舶的所有人" "向所在地乡镇人民政府、街道办事处申请办理船舶编号" "按规定在船舶显著位置设置船号牌"
theorem rule_b99909327e05_27 (f : Key → Fact) :
    evaluate check_b99909327e05_27 f = .opposed ↔ Opposed check_b99909327e05_27 f :=
  opposed_iff _ _
example : probes check_b99909327e05_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第二十四条（节选）　水库等水利工程功能调整对水利工程管理单位或者利害关系人的利益造成损害的，应当给予补偿。
条件义务
-/
def check_5235ea733c1f_24 : Clause := .duty "水库等水利工程功能调整对水利工程管理单位或者利害关系人的利益造成损害的" "" "给予补偿"
theorem rule_5235ea733c1f_24 (f : Key → Fact) :
    evaluate check_5235ea733c1f_24 f = .opposed ↔ Opposed check_5235ea733c1f_24 f :=
  opposed_iff _ _
example : probes check_5235ea733c1f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第十三条（节选）　在农林生产中应用先进水土保持技术治理水土流失的，各级人民政府及其有关部门应当给予政策和资金扶持。
条件义务
-/
def check_db26658be02c_13 : Clause := .duty "在农林生产中应用先进水土保持技术治理水土流失的" "各级人民政府及其有关部门" "给予政策和资金扶持"
theorem rule_db26658be02c_13 (f : Key → Fact) :
    evaluate check_db26658be02c_13 f = .opposed ↔ Opposed check_db26658be02c_13 f :=
  opposed_iff _ _
example : probes check_db26658be02c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第十九条（节选）　生产建设单位没有能力编制水土保持方案的，应当委托具备相应技术条件的机构编制。
条件义务
-/
def check_db26658be02c_19 : Clause := .duty "生产建设单位没有能力编制水土保持方案的" "" "委托具备相应技术条件的机构编制"
theorem rule_db26658be02c_19 (f : Key → Fact) :
    evaluate check_db26658be02c_19 f = .opposed ↔ Opposed check_db26658be02c_19 f :=
  opposed_iff _ _
example : probes check_db26658be02c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第二十条（节选）　生产建设项目跨行政区域的，应当报共同上一级人民政府水行政主管部门审批。
条件义务
-/
def check_db26658be02c_20 : Clause := .duty "生产建设项目跨行政区域的" "" "报共同上一级人民政府水行政主管部门审批"
theorem rule_db26658be02c_20 (f : Key → Fact) :
    evaluate check_db26658be02c_20 f = .opposed ↔ Opposed check_db26658be02c_20 f :=
  opposed_iff _ _
example : probes check_db26658be02c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第三十三条（节选）　生产建设单位应当按照整改通知书的要求在规定期限内完成整改，并将整改结果报水行政主管部门。
并列义务
-/
def check_db26658be02c_33 : Clause := .both "生产建设单位" "按照整改通知书的要求在规定期限内完成整改" "将整改结果报水行政主管部门"
theorem rule_db26658be02c_33 (f : Key → Fact) :
    evaluate check_db26658be02c_33 f = .opposed ↔ Opposed check_db26658be02c_33 f :=
  opposed_iff _ _
example : probes check_db26658be02c_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第二十五条（节选）　因重大工程建设确需迁移国家基本水文测站的，建设单位应当在建设项目立项前报省水行政主管部门批准。
条件义务
-/
def check_611dfddf80fa_25 : Clause := .duty "因重大工程建设确需迁移国家基本水文测站的" "建设单位" "在建设项目立项前报省水行政主管部门批准"
theorem rule_611dfddf80fa_25 (f : Key → Fact) :
    evaluate check_611dfddf80fa_25 f = .opposed ↔ Opposed check_611dfddf80fa_25 f :=
  opposed_iff _ _
example : probes check_611dfddf80fa_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第十八条（节选）　饮用水水源受到污染的，所在地人民政府或者有关部门应当依法及时向社会发布有关饮用水水源污染状况、应急措施和恢复供水的信息。
条件义务
-/
def check_f995474ca4e9_18 : Clause := .duty "饮用水水源受到污染的" "所在地人民政府或者有关部门" "依法及时向社会发布有关饮用水水源污染状况、应急措施和恢复供水的信息"
theorem rule_f995474ca4e9_18 (f : Key → Fact) :
    evaluate check_f995474ca4e9_18 f = .opposed ↔ Opposed check_f995474ca4e9_18 f :=
  opposed_iff _ _
example : probes check_f995474ca4e9_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第三十五条（节选）　向环境或者向城镇污水集中处理设施排放水污染物的，不得超过国家和省规定的水污染物排放标准以及重点水污染物排放总量控制指标。
条件禁止
-/
def check_f995474ca4e9_35 : Clause := .ban "向环境或者向城镇污水集中处理设施排放水污染物的" "" "超过国家和省规定的水污染物排放标准以及重点水污染物排放总量控制指标"
theorem rule_f995474ca4e9_35 (f : Key → Fact) :
    evaluate check_f995474ca4e9_35 f = .opposed ↔ Opposed check_f995474ca4e9_35 f :=
  opposed_iff _ _
example : probes check_f995474ca4e9_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省水资源条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529c36a7600ca
原文节选
第十六条（节选）　申请取水的单位和个人需要同时办理取水建筑物或者构筑物占用河道审批手续的，县级以上人民政府水行政主管部门应当与取水许可一并办理相关审批手续。
条件义务
-/
def check_9a4be0f5e2d3_16 : Clause := .duty "申请取水的单位和个人需要同时办理取水建筑物或者构筑物占用河道审批手续的" "县级以上人民政府水行政主管部门" "与取水许可一并办理相关审批手续"
theorem rule_9a4be0f5e2d3_16 (f : Key → Fact) :
    evaluate check_9a4be0f5e2d3_16 f = .opposed ↔ Opposed check_9a4be0f5e2d3_16 f :=
  opposed_iff _ _
example : probes check_9a4be0f5e2d3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第二十五条（节选）　建设项目占用河湖水域的，建设单位应当建设符合水利相关技术标准、规范的等效替代工程或者功能补救工程。
条件义务
-/
def check_0f4c5c2f849f_25 : Clause := .duty "建设项目占用河湖水域的" "建设单位" "建设符合水利相关技术标准、规范的等效替代工程或者功能补救工程"
theorem rule_0f4c5c2f849f_25 (f : Key → Fact) :
    evaluate check_0f4c5c2f849f_25 f = .opposed ↔ Opposed check_0f4c5c2f849f_25 f :=
  opposed_iff _ _
example : probes check_0f4c5c2f849f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第三十四条（节选）　造成建设单位合法权益损失的，作出决定的人民政府应当依法予以补偿。
条件义务
-/
def check_0f4c5c2f849f_34 : Clause := .duty "造成建设单位合法权益损失的" "作出决定的人民政府" "依法予以补偿"
theorem rule_0f4c5c2f849f_34 (f : Key → Fact) :
    evaluate check_0f4c5c2f849f_34 f = .opposed ↔ Opposed check_0f4c5c2f849f_34 f :=
  opposed_iff _ _
example : probes check_0f4c5c2f849f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第十条（节选）　农村集体经济组织的池塘、塘坝等小微水体未列入河湖名录的，该农村集体经济组织应当落实水面保洁、水质维护、堤岸稳固等工作。
条件义务
-/
def check_f25a06d57161_10 : Clause := .duty "农村集体经济组织的池塘、塘坝等小微水体未列入河湖名录的" "该农村集体经济组织" "落实水面保洁、水质维护、堤岸稳固等工作"
theorem rule_f25a06d57161_10 (f : Key → Fact) :
    evaluate check_f25a06d57161_10 f = .opposed ↔ Opposed check_f25a06d57161_10 f :=
  opposed_iff _ _
example : probes check_f25a06d57161_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第十一条（节选）　河湖长接到投诉、举报的，应当如实记录和登记。
条件义务
-/
def check_f25a06d57161_11 : Clause := .duty "河湖长接到投诉、举报的" "" "如实记录和登记"
theorem rule_f25a06d57161_11 (f : Key → Fact) :
    evaluate check_f25a06d57161_11 f = .opposed ↔ Opposed check_f25a06d57161_11 f :=
  opposed_iff _ _
example : probes check_f25a06d57161_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第十二条（节选）　河湖长相关信息发生变更的，应当及时予以更新。
条件义务
-/
def check_f25a06d57161_12 : Clause := .duty "河湖长相关信息发生变更的" "" "及时予以更新"
theorem rule_f25a06d57161_12 (f : Key → Fact) :
    evaluate check_f25a06d57161_12 f = .opposed ↔ Opposed check_f25a06d57161_12 f :=
  opposed_iff _ _
example : probes check_f25a06d57161_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第二十六条（节选）　法律援助机构查证属实的，应当予以更换。
条件义务
-/
def check_8bd008931384_26 : Clause := .duty "法律援助机构查证属实的" "" "予以更换"
theorem rule_8bd008931384_26 (f : Key → Fact) :
    evaluate check_8bd008931384_26 f = .opposed ↔ Opposed check_8bd008931384_26 f :=
  opposed_iff _ _
example : probes check_8bd008931384_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第二十二条（节选）　《浙江省居住证》遗失的，应当办理补领手续。
条件义务
-/
def check_cd41d87a21bb_22 : Clause := .duty "《浙江省居住证》遗失的" "" "办理补领手续"
theorem rule_cd41d87a21bb_22 (f : Key → Fact) :
    evaluate check_cd41d87a21bb_22 f = .opposed ↔ Opposed check_cd41d87a21bb_22 f :=
  opposed_iff _ _
example : probes check_cd41d87a21bb_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第二十三条（节选）　换领或者补领的，应当按照规定缴纳证件工本费。
条件义务
-/
def check_cd41d87a21bb_23 : Clause := .duty "换领或者补领的" "" "按照规定缴纳证件工本费"
theorem rule_cd41d87a21bb_23 (f : Key → Fact) :
    evaluate check_cd41d87a21bb_23 f = .opposed ↔ Opposed check_cd41d87a21bb_23 f :=
  opposed_iff _ _
example : probes check_cd41d87a21bb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第十一条（节选）　沿海土地利用总体规划、城乡规划、港口规划涉及海域使用的，应当与海洋功能区划相衔接。
条件义务
-/
def check_9f30a973ea2c_11 : Clause := .duty "沿海土地利用总体规划、城乡规划、港口规划涉及海域使用的" "" "与海洋功能区划相衔接"
theorem rule_9f30a973ea2c_11 (f : Key → Fact) :
    evaluate check_9f30a973ea2c_11 f = .opposed ↔ Opposed check_9f30a973ea2c_11 f :=
  opposed_iff _ _
example : probes check_9f30a973ea2c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第十二条（节选）　工业、商业、旅游、娱乐和其他经营性项目用海以及同一海域有两个以上相同海域使用方式的意向用海者的，应当通过招标、拍卖、挂牌方式取得海域使用权。
条件义务
-/
def check_9f30a973ea2c_12 : Clause := .duty "工业、商业、旅游、娱乐和其他经营性项目用海以及同一海域有两个以上相同海域使用方式的意向用海者的" "" "通过招标、拍卖、挂牌方式取得海域使用权"
theorem rule_9f30a973ea2c_12 (f : Key → Fact) :
    evaluate check_9f30a973ea2c_12 f = .opposed ↔ Opposed check_9f30a973ea2c_12 f :=
  opposed_iff _ _
example : probes check_9f30a973ea2c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第二十一条（节选）　按照国家有关投资管理规定需要履行审批、核准手续的项目使用海域的，投资主管部门应当在项目审批、核准前征求海洋主管部门的意见。
条件义务
-/
def check_9f30a973ea2c_21 : Clause := .duty "按照国家有关投资管理规定需要履行审批、核准手续的项目使用海域的" "投资主管部门" "在项目审批、核准前征求海洋主管部门的意见"
theorem rule_9f30a973ea2c_21 (f : Key → Fact) :
    evaluate check_9f30a973ea2c_21 f = .opposed ↔ Opposed check_9f30a973ea2c_21 f :=
  opposed_iff _ _
example : probes check_9f30a973ea2c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第二十五条（节选）　单位和个人使用海域的，应当依法缴纳海域使用金。
条件义务
-/
def check_9f30a973ea2c_25 : Clause := .duty "单位和个人使用海域的" "" "依法缴纳海域使用金"
theorem rule_9f30a973ea2c_25 (f : Key → Fact) :
    evaluate check_9f30a973ea2c_25 f = .opposed ↔ Opposed check_9f30a973ea2c_25 f :=
  opposed_iff _ _
example : probes check_9f30a973ea2c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第二十九条（节选）　海域使用涉及港口岸线的，应当同时遵守港口管理法律、法规的规定。
条件义务
-/
def check_9f30a973ea2c_29 : Clause := .duty "海域使用涉及港口岸线的" "" "同时遵守港口管理法律、法规的规定"
theorem rule_9f30a973ea2c_29 (f : Key → Fact) :
    evaluate check_9f30a973ea2c_29 f = .opposed ↔ Opposed check_9f30a973ea2c_29 f :=
  opposed_iff _ _
example : probes check_9f30a973ea2c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第十三条（节选）　海塘建设项目的建设单位应当建立准确、完整的海塘建设项目数字化档案，并按照档案管理相关法律、法规规定进行保管。
并列义务
-/
def check_6ee22d207577_13 : Clause := .both "海塘建设项目的建设单位" "建立准确、完整的海塘建设项目数字化档案" "按照档案管理相关法律、法规规定进行保管"
theorem rule_6ee22d207577_13 (f : Key → Fact) :
    evaluate check_6ee22d207577_13 f = .opposed ↔ Opposed check_6ee22d207577_13 f :=
  opposed_iff _ _
example : probes check_6ee22d207577_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第二十六条（节选）　专业机构应当按照有关技术规范开展鉴定，并对出具的鉴定结论负责。
并列义务
-/
def check_6ee22d207577_26 : Clause := .both "专业机构" "按照有关技术规范开展鉴定" "对出具的鉴定结论负责"
theorem rule_6ee22d207577_26 (f : Key → Fact) :
    evaluate check_6ee22d207577_26 f = .opposed ↔ Opposed check_6ee22d207577_26 f :=
  opposed_iff _ _
example : probes check_6ee22d207577_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第十八条（节选）　未取得捕捞许可证的，不得从事捕捞作业。
条件禁止
-/
def check_1ff1733f35b3_18 : Clause := .ban "未取得捕捞许可证的" "" "从事捕捞作业"
theorem rule_1ff1733f35b3_18 (f : Key → Fact) :
    evaluate check_1ff1733f35b3_18 f = .opposed ↔ Opposed check_1ff1733f35b3_18 f :=
  opposed_iff _ _
example : probes check_1ff1733f35b3_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第二十一条（节选）　辅助渔船收购、转载渔获物的，应当如实记录。
条件义务
-/
def check_1ff1733f35b3_21 : Clause := .duty "辅助渔船收购、转载渔获物的" "" "如实记录"
theorem rule_1ff1733f35b3_21 (f : Key → Fact) :
    evaluate check_1ff1733f35b3_21 f = .opposed ↔ Opposed check_1ff1733f35b3_21 f :=
  opposed_iff _ _
example : probes check_1ff1733f35b3_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第二十六条（节选）　在渔业水域周边设置排污口的，应当符合保护渔业环境的要求。
条件义务
-/
def check_1ff1733f35b3_26 : Clause := .duty "在渔业水域周边设置排污口的" "" "符合保护渔业环境的要求"
theorem rule_1ff1733f35b3_26 (f : Key → Fact) :
    evaluate check_1ff1733f35b3_26 f = .opposed ↔ Opposed check_1ff1733f35b3_26 f :=
  opposed_iff _ _
example : probes check_1ff1733f35b3_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第十一条（节选）　因建设需要占用渔港陆域、水域和渔港设施的，应当经县级以上人民政府渔业行政主管部门同意。
条件义务
-/
def check_2b02537c1054_11 : Clause := .duty "因建设需要占用渔港陆域、水域和渔港设施的" "" "经县级以上人民政府渔业行政主管部门同意"
theorem rule_2b02537c1054_11 (f : Key → Fact) :
    evaluate check_2b02537c1054_11 f = .opposed ↔ Opposed check_2b02537c1054_11 f :=
  opposed_iff _ _
example : probes check_2b02537c1054_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第二十一条（节选）　未取得海洋捕捞渔船建造、更新指标的，不得新建、更新海洋捕捞渔船。
条件禁止
-/
def check_2b02537c1054_21 : Clause := .ban "未取得海洋捕捞渔船建造、更新指标的" "" "新建、更新海洋捕捞渔船"
theorem rule_2b02537c1054_21 (f : Key → Fact) :
    evaluate check_2b02537c1054_21 f = .opposed ↔ Opposed check_2b02537c1054_21 f :=
  opposed_iff _ _
example : probes check_2b02537c1054_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第二十八条（节选）　租赁、抵押渔业船舶的，应当向渔政渔港监督管理机构办理租赁或者抵押登记。
条件义务
-/
def check_2b02537c1054_28 : Clause := .duty "租赁、抵押渔业船舶的" "" "向渔政渔港监督管理机构办理租赁或者抵押登记"
theorem rule_2b02537c1054_28 (f : Key → Fact) :
    evaluate check_2b02537c1054_28 f = .opposed ↔ Opposed check_2b02537c1054_28 f :=
  opposed_iff _ _
example : probes check_2b02537c1054_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第三十七条（节选）　沿海县级以上人民政府应当建立海上抢险救助责任制，并对海上抢险救助有突出贡献的单位和个人予以奖励。
并列义务
-/
def check_2b02537c1054_37 : Clause := .both "沿海县级以上人民政府" "建立海上抢险救助责任制" "对海上抢险救助有突出贡献的单位和个人予以奖励"
theorem rule_2b02537c1054_37 (f : Key → Fact) :
    evaluate check_2b02537c1054_37 f = .opposed ↔ Opposed check_2b02537c1054_37 f :=
  opposed_iff _ _
example : probes check_2b02537c1054_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第三十八条（节选）　省林业主管部门应当加强修复湿地后期管理和动态监测，并开展修复效果后期评估。
并列义务
-/
def check_bb778b941e24_38 : Clause := .both "省林业主管部门" "加强修复湿地后期管理和动态监测" "开展修复效果后期评估"
theorem rule_bb778b941e24_38 (f : Key → Fact) :
    evaluate check_bb778b941e24_38 f = .opposed ↔ Opposed check_bb778b941e24_38 f :=
  opposed_iff _ _
example : probes check_bb778b941e24_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第二十一条（节选）　国家对从事燃气行业特定岗位有职业资格要求的，有关从业人员应当取得相应的职业资格证书。
条件义务
-/
def check_f8c3d578aea2_21 : Clause := .duty "国家对从事燃气行业特定岗位有职业资格要求的" "有关从业人员" "取得相应的职业资格证书"
theorem rule_f8c3d578aea2_21 (f : Key → Fact) :
    evaluate check_f8c3d578aea2_21 f = .opposed ↔ Opposed check_f8c3d578aea2_21 f :=
  opposed_iff _ _
example : probes check_f8c3d578aea2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第十一条（节选）　物业管理区域内有百分之二十以上的业主提议或者符合业主大会议事规则规定条件的，业主委员会应当组织召开业主大会临时会议。
条件义务
-/
def check_5c9164b4ade8_11 : Clause := .duty "物业管理区域内有百分之二十以上的业主提议或者符合业主大会议事规则规定条件的" "业主委员会" "组织召开业主大会临时会议"
theorem rule_5c9164b4ade8_11 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_11 f = .opposed ↔ Opposed check_5c9164b4ade8_11 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第十六条（节选）　业主委员会不按规定组织召开业主大会临时会议的，物业主管部门、街道办事处、乡镇人民政府、居民委员会应当指导业主召开。
条件义务
-/
def check_5c9164b4ade8_16 : Clause := .duty "业主委员会不按规定组织召开业主大会临时会议的" "物业主管部门、街道办事处、乡镇人民政府、居民委员会" "指导业主召开"
theorem rule_5c9164b4ade8_16 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_16 f = .opposed ↔ Opposed check_5c9164b4ade8_16 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第二十四条（节选）　物业未经竣工验收或者竣工验收不合格的，不得交付使用。
条件禁止
-/
def check_5c9164b4ade8_24 : Clause := .ban "物业未经竣工验收或者竣工验收不合格的" "" "交付使用"
theorem rule_5c9164b4ade8_24 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_24 f = .opposed ↔ Opposed check_5c9164b4ade8_24 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四十一条（节选）　确需临时改变的，应当依照《浙江省国土空间规划条例》的规定执行。
条件义务
-/
def check_5c9164b4ade8_41 : Clause := .duty "确需临时改变的" "" "依照《浙江省国土空间规划条例》的规定执行"
theorem rule_5c9164b4ade8_41 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_41 f = .opposed ↔ Opposed check_5c9164b4ade8_41 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第四十五条（节选）　业主或者非业主使用人装饰装修房屋的，应当事先告知物业服务人。
条件义务
-/
def check_5c9164b4ade8_45 : Clause := .duty "业主或者非业主使用人装饰装修房屋的" "" "事先告知物业服务人"
theorem rule_5c9164b4ade8_45 (f : Key → Fact) :
    evaluate check_5c9164b4ade8_45 f = .opposed ↔ Opposed check_5c9164b4ade8_45 f :=
  opposed_iff _ _
example : probes check_5c9164b4ade8_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第十二条（节选）　锅炉停用一年以上重新启用的，应当经检验、检测机构检验、检测合格。
条件义务
-/
def check_1b573c856149_12 : Clause := .duty "锅炉停用一年以上重新启用的" "" "经检验、检测机构检验、检测合格"
theorem rule_1b573c856149_12 (f : Key → Fact) :
    evaluate check_1b573c856149_12 f = .opposed ↔ Opposed check_1b573c856149_12 f :=
  opposed_iff _ _
example : probes check_1b573c856149_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第十三条（节选）　管理责任人不能按照要求进行日常维护保养的，应当委托依法取得许可的安装、改造、修理单位或者其他有日常维护保养能力的单位进行维护保养。
条件义务
-/
def check_1b573c856149_13 : Clause := .duty "管理责任人不能按照要求进行日常维护保养的" "" "委托依法取得许可的安装、改造、修理单位或者其他有日常维护保养能力的单位进行维护保养"
theorem rule_1b573c856149_13 (f : Key → Fact) :
    evaluate check_1b573c856149_13 f = .opposed ↔ Opposed check_1b573c856149_13 f :=
  opposed_iff _ _
example : probes check_1b573c856149_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第二十三条（节选）　建筑物外墙采用反光材料的，应当符合国家和省有关规定和标准。
条件义务
-/
def check_2f965052cd82_23 : Clause := .duty "建筑物外墙采用反光材料的" "" "符合国家和省有关规定和标准"
theorem rule_2f965052cd82_23 (f : Key → Fact) :
    evaluate check_2f965052cd82_23 f = .opposed ↔ Opposed check_2f965052cd82_23 f :=
  opposed_iff _ _
example : probes check_2f965052cd82_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第五十四条（节选）　出租人发现承租人利用出租场所从事生态环境违法行为的，应当及时向生态环境主管部门报告。
条件义务
-/
def check_2f965052cd82_54 : Clause := .duty "出租人发现承租人利用出租场所从事生态环境违法行为的" "" "及时向生态环境主管部门报告"
theorem rule_2f965052cd82_54 (f : Key → Fact) :
    evaluate check_2f965052cd82_54 f = .opposed ↔ Opposed check_2f965052cd82_54 f :=
  opposed_iff _ _
example : probes check_2f965052cd82_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第四十一条（节选）　跨县级以上行政区域转移处理生活垃圾的，移出方和接收方所在地的人民政府应当协商一致。
条件义务
-/
def check_8356279fe0f8_41 : Clause := .duty "跨县级以上行政区域转移处理生活垃圾的" "移出方和接收方所在地的人民政府" "协商一致"
theorem rule_8356279fe0f8_41 (f : Key → Fact) :
    evaluate check_8356279fe0f8_41 f = .opposed ↔ Opposed check_8356279fe0f8_41 f :=
  opposed_iff _ _
example : probes check_8356279fe0f8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第二十二条（节选）　在地面下沉基坑中设置开关站、配电站的，应当采取相应防水和排水措施。
条件义务
-/
def check_db3c70e51283_22 : Clause := .duty "在地面下沉基坑中设置开关站、配电站的" "" "采取相应防水和排水措施"
theorem rule_db3c70e51283_22 (f : Key → Fact) :
    evaluate check_db3c70e51283_22 f = .opposed ↔ Opposed check_db3c70e51283_22 f :=
  opposed_iff _ _
example : probes check_db3c70e51283_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六十条（节选）　县级以上人民政府自然资源、住房城乡建设、交通运输、林业等部门实施工程建设、城市绿化、采矿等相关行政许可涉及电力设施的，应当征求同级电力管理部门的意见。
条件义务
-/
def check_db3c70e51283_60 : Clause := .duty "县级以上人民政府自然资源、住房城乡建设、交通运输、林业等部门实施工程建设、城市绿化、采矿等相关行政许可涉及电力设施的" "" "征求同级电力管理部门的意见"
theorem rule_db3c70e51283_60 (f : Key → Fact) :
    evaluate check_db3c70e51283_60 f = .opposed ↔ Opposed check_db3c70e51283_60 f :=
  opposed_iff _ _
example : probes check_db3c70e51283_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第七十条（节选）　对于违法施工或者其他原因造成电力设施遭受外力破坏或者导致供电异常的，责任单位、个人应当按照国家有关规定向电力企业赔偿相应的经济损失。
条件义务
-/
def check_db3c70e51283_70 : Clause := .duty "对于违法施工或者其他原因造成电力设施遭受外力破坏或者导致供电异常的" "责任单位、个人" "按照国家有关规定向电力企业赔偿相应的经济损失"
theorem rule_db3c70e51283_70 (f : Key → Fact) :
    evaluate check_db3c70e51283_70 f = .opposed ↔ Opposed check_db3c70e51283_70 f :=
  opposed_iff _ _
example : probes check_db3c70e51283_70 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第十七条（节选）　电动自行车搭载六周岁以下未成年人的，应当在后座使用儿童座椅。
条件义务
-/
def check_a30362540735_17 : Clause := .duty "电动自行车搭载六周岁以下未成年人的" "" "在后座使用儿童座椅"
theorem rule_a30362540735_17 (f : Key → Fact) :
    evaluate check_a30362540735_17 f = .opposed ↔ Opposed check_a30362540735_17 f :=
  opposed_iff _ _
example : probes check_a30362540735_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第十九条（节选）　备案非标电动自行车自备案之日起使用期满七年的，不得上道路行驶。
条件禁止
-/
def check_a30362540735_19 : Clause := .ban "备案非标电动自行车自备案之日起使用期满七年的" "" "上道路行驶"
theorem rule_a30362540735_19 (f : Key → Fact) :
    evaluate check_a30362540735_19 f = .opposed ↔ Opposed check_a30362540735_19 f :=
  opposed_iff _ _
example : probes check_a30362540735_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第二十八条（节选）　公安机关交通管理部门依法扣留车辆的，应当告知当事人在规定期限内接受处理。
条件义务
-/
def check_a30362540735_28 : Clause := .duty "公安机关交通管理部门依法扣留车辆的" "" "告知当事人在规定期限内接受处理"
theorem rule_a30362540735_28 (f : Key → Fact) :
    evaluate check_a30362540735_28 f = .opposed ↔ Opposed check_a30362540735_28 f :=
  opposed_iff _ _
example : probes check_a30362540735_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第二条（节选）　网络社交、网络直播等网络服务提供者为经营者提供网络经营场所、商品浏览、订单生成、在线支付等网络交易平台服务的，应当依法履行电子商务平台经营者的义务。
条件义务
-/
def check_c1d8ab18291e_2 : Clause := .duty "网络社交、网络直播等网络服务提供者为经营者提供网络经营场所、商品浏览、订单生成、在线支付等网络交易平台服务的" "" "依法履行电子商务平台经营者的义务"
theorem rule_c1d8ab18291e_2 (f : Key → Fact) :
    evaluate check_c1d8ab18291e_2 f = .opposed ↔ Opposed check_c1d8ab18291e_2 f :=
  opposed_iff _ _
example : probes check_c1d8ab18291e_2 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第十三条（节选）　电子商务经营者根据消费者的兴趣爱好、消费习惯等特征向其展示页面或者提供商品、服务搜索结果的，应当同时提供不针对消费者个人特征的选项或者向消费者提供便捷的拒绝方式。
条件义务
-/
def check_c1d8ab18291e_13 : Clause := .duty "电子商务经营者根据消费者的兴趣爱好、消费习惯等特征向其展示页面或者提供商品、服务搜索结果的" "" "同时提供不针对消费者个人特征的选项或者向消费者提供便捷的拒绝方式"
theorem rule_c1d8ab18291e_13 (f : Key → Fact) :
    evaluate check_c1d8ab18291e_13 f = .opposed ↔ Opposed check_c1d8ab18291e_13 f :=
  opposed_iff _ _
example : probes check_c1d8ab18291e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第十八条（节选）　直播间运营者未经电子商务经营者同意修改其提供的直播内容的，应当对修改的部分承担相应法律责任。
条件义务
-/
def check_c1d8ab18291e_18 : Clause := .duty "直播间运营者未经电子商务经营者同意修改其提供的直播内容的" "" "对修改的部分承担相应法律责任"
theorem rule_c1d8ab18291e_18 (f : Key → Fact) :
    evaluate check_c1d8ab18291e_18 f = .opposed ↔ Opposed check_c1d8ab18291e_18 f :=
  opposed_iff _ _
example : probes check_c1d8ab18291e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第十九条（节选）　消费者对购买的商品或者接受的服务进行评价的，应当客观公正。
条件义务
-/
def check_c1d8ab18291e_19 : Clause := .duty "消费者对购买的商品或者接受的服务进行评价的" "" "客观公正"
theorem rule_c1d8ab18291e_19 (f : Key → Fact) :
    evaluate check_c1d8ab18291e_19 f = .opposed ↔ Opposed check_c1d8ab18291e_19 f :=
  opposed_iff _ _
example : probes check_c1d8ab18291e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第七条（节选）　因国土空间规划修改、地质结构变化等因素可能影响管道安全的，省发展改革（能源）、自然资源主管部门应当及时组织修改省管道发展和布局规划。
条件义务
-/
def check_2076f8be197a_7 : Clause := .duty "因国土空间规划修改、地质结构变化等因素可能影响管道安全的" "省发展改革（能源）、自然资源主管部门" "及时组织修改省管道发展和布局规划"
theorem rule_2076f8be197a_7 (f : Key → Fact) :
    evaluate check_2076f8be197a_7 f = .opposed ↔ Opposed check_2076f8be197a_7 f :=
  opposed_iff _ _
example : probes check_2076f8be197a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第十九条（节选）　管道未经竣工验收或者竣工验收不合格的，不得正式交付使用。
条件禁止
-/
def check_2076f8be197a_19 : Clause := .ban "管道未经竣工验收或者竣工验收不合格的" "" "正式交付使用"
theorem rule_2076f8be197a_19 (f : Key → Fact) :
    evaluate check_2076f8be197a_19 f = .opposed ↔ Opposed check_2076f8be197a_19 f :=
  opposed_iff _ _
example : probes check_2076f8be197a_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第二十五条（节选）　管道企业发现管道标志、警示牌毁损或者显示不清晰的，应当及时修复或者更新。
条件义务
-/
def check_2076f8be197a_25 : Clause := .duty "管道企业发现管道标志、警示牌毁损或者显示不清晰的" "" "及时修复或者更新"
theorem rule_2076f8be197a_25 (f : Key → Fact) :
    evaluate check_2076f8be197a_25 f = .opposed ↔ Opposed check_2076f8be197a_25 f :=
  opposed_iff _ _
example : probes check_2076f8be197a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第三十二条（节选）　对提供违法行为线索并查证属实的，发展改革（能源）主管部门或者公安机关应当予以表彰或者奖励。
条件义务
-/
def check_2076f8be197a_32 : Clause := .duty "对提供违法行为线索并查证属实的" "发展改革（能源）主管部门或者公安机关" "予以表彰或者奖励"
theorem rule_2076f8be197a_32 (f : Key → Fact) :
    evaluate check_2076f8be197a_32 f = .opposed ↔ Opposed check_2076f8be197a_32 f :=
  opposed_iff _ _
example : probes check_2076f8be197a_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二十四条（节选）　造成地质环境恶化、水土流失、植被破坏的，应当负责治理。
条件义务
-/
def check_92bb65534183_24 : Clause := .duty "造成地质环境恶化、水土流失、植被破坏的" "" "负责治理"
theorem rule_92bb65534183_24 (f : Key → Fact) :
    evaluate check_92bb65534183_24 f = .opposed ↔ Opposed check_92bb65534183_24 f :=
  opposed_iff _ _
example : probes check_92bb65534183_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第十四条（节选）　已建成的住宅小区无居家养老服务用房或者现有用房未达到省规定的社会养老服务设施配套建设标准的，应当通过购置、置换、租赁等方式解决居家养老服务用房。
条件义务
-/
def check_cc537830a43c_14 : Clause := .duty "已建成的住宅小区无居家养老服务用房或者现有用房未达到省规定的社会养老服务设施配套建设标准的" "" "通过购置、置换、租赁等方式解决居家养老服务用房"
theorem rule_cc537830a43c_14 (f : Key → Fact) :
    evaluate check_cc537830a43c_14 f = .opposed ↔ Opposed check_cc537830a43c_14 f :=
  opposed_iff _ _
example : probes check_cc537830a43c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第二十五条（节选）　民政部门应当督促养老机构实施安置方案，并及时为养老机构安置老年人提供帮助。
并列义务
-/
def check_cc537830a43c_25 : Clause := .both "民政部门" "督促养老机构实施安置方案" "及时为养老机构安置老年人提供帮助"
theorem rule_cc537830a43c_25 (f : Key → Fact) :
    evaluate check_cc537830a43c_25 f = .opposed ↔ Opposed check_cc537830a43c_25 f :=
  opposed_iff _ _
example : probes check_cc537830a43c_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第二十六条（节选）　养老机构投保政策性综合责任保险的，县级以上人民政府应当给予相应补助。
条件义务
-/
def check_cc537830a43c_26 : Clause := .duty "养老机构投保政策性综合责任保险的" "县级以上人民政府" "给予相应补助"
theorem rule_cc537830a43c_26 (f : Key → Fact) :
    evaluate check_cc537830a43c_26 f = .opposed ↔ Opposed check_cc537830a43c_26 f :=
  opposed_iff _ _
example : probes check_cc537830a43c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二十条（节选）　应急管理等部门应当及时核实本行政区域内居民住房恢复重建补助对象，并给予资金、物资等救助。
并列义务
-/
def check_f99aa438d81a_20 : Clause := .both "应急管理等部门" "及时核实本行政区域内居民住房恢复重建补助对象" "给予资金、物资等救助"
theorem rule_f99aa438d81a_20 (f : Key → Fact) :
    evaluate check_f99aa438d81a_20 f = .opposed ↔ Opposed check_f99aa438d81a_20 f :=
  opposed_iff _ _
example : probes check_f99aa438d81a_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第三十一条（节选）　强制隔离戒毒场所发现已接收的戒毒人员患有开放性肺结核、艾滋病、易肇事肇祸精神障碍等疾病的，应当将其转送至具备相应疾病治疗能力的强制隔离戒毒场所。
条件义务
-/
def check_45cded9256a2_31 : Clause := .duty "强制隔离戒毒场所发现已接收的戒毒人员患有开放性肺结核、艾滋病、易肇事肇祸精神障碍等疾病的" "" "将其转送至具备相应疾病治疗能力的强制隔离戒毒场所"
theorem rule_45cded9256a2_31 (f : Key → Fact) :
    evaluate check_45cded9256a2_31 f = .opposed ↔ Opposed check_45cded9256a2_31 f :=
  opposed_iff _ _
example : probes check_45cded9256a2_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第五十四条（节选）　提供大型科学仪器、设施开放共享服务的单位应当建立健全实验技术人员岗位管理、技术培训、考核评价、激励保障等制度，并将共享服务工作业绩作为工作考核和评奖评优的内容。
并列义务
-/
def check_84498656d85e_54 : Clause := .both "提供大型科学仪器、设施开放共享服务的单位" "建立健全实验技术人员岗位管理、技术培训、考核评价、激励保障等制度" "将共享服务工作业绩作为工作考核和评奖评优的内容"
theorem rule_84498656d85e_54 (f : Key → Fact) :
    evaluate check_84498656d85e_54 f = .opposed ↔ Opposed check_84498656d85e_54 f :=
  opposed_iff _ _
example : probes check_84498656d85e_54 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第四十三条（节选）　有关单位和粮食生产主体、经营者因承担粮食应急任务遭受损失的，下达粮食应急任务的人民政府应当依法给予相应补偿。
条件义务
-/
def check_eb63b04da706_43 : Clause := .duty "有关单位和粮食生产主体、经营者因承担粮食应急任务遭受损失的" "下达粮食应急任务的人民政府" "依法给予相应补偿"
theorem rule_eb63b04da706_43 (f : Key → Fact) :
    evaluate check_eb63b04da706_43 f = .opposed ↔ Opposed check_eb63b04da706_43 f :=
  opposed_iff _ _
example : probes check_eb63b04da706_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
