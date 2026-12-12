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

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_1f3ec6511c3a_8 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_1f3ec6511c3a_8 (f : Key → Fact) :
    evaluate check_1f3ec6511c3a_8 f = .opposed ↔ Opposed check_1f3ec6511c3a_8 f :=
  opposed_iff _ _
example : probes check_1f3ec6511c3a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
原文节选
第十五条（节选）　对有关专门委员会或者工作委员会的重要的审查意见没有采纳的，应当向有关专门委员会或者工作委员会反馈。
条件义务
-/
def check_1f3ec6511c3a_15 : Clause := .duty "对有关专门委员会或者工作委员会的重要的审查意见没有采纳的" "" "向有关专门委员会或者工作委员会反馈"
theorem rule_1f3ec6511c3a_15 (f : Key → Fact) :
    evaluate check_1f3ec6511c3a_15 f = .opposed ↔ Opposed check_1f3ec6511c3a_15 f :=
  opposed_iff _ _
example : probes check_1f3ec6511c3a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第二十九条（节选）　物业服务企业应当依法办理承接查验备案手续，并将承接查验情况在交房时书面告知业主。
并列义务
-/
def check_d5f2004d02a6_29 : Clause := .both "物业服务企业" "依法办理承接查验备案手续" "将承接查验情况在交房时书面告知业主"
theorem rule_d5f2004d02a6_29 (f : Key → Fact) :
    evaluate check_d5f2004d02a6_29 f = .opposed ↔ Opposed check_d5f2004d02a6_29 f :=
  opposed_iff _ _
example : probes check_d5f2004d02a6_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第十三条（节选）　住宅电梯未确定使用单位的，不得投入使用。
条件禁止
-/
def check_2f5904455293_13 : Clause := .ban "住宅电梯未确定使用单位的" "" "投入使用"
theorem rule_2f5904455293_13 (f : Key → Fact) :
    evaluate check_2f5904455293_13 f = .opposed ↔ Opposed check_2f5904455293_13 f :=
  opposed_iff _ _
example : probes check_2f5904455293_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第二十一条（节选）　在一般管理区内饲养烈性犬、大型犬的，应当实行圈养或者拴养。
条件义务
-/
def check_97f30cab418c_21 : Clause := .duty "在一般管理区内饲养烈性犬、大型犬的" "" "实行圈养或者拴养"
theorem rule_97f30cab418c_21 (f : Key → Fact) :
    evaluate check_97f30cab418c_21 f = .opposed ↔ Opposed check_97f30cab418c_21 f :=
  opposed_iff _ _
example : probes check_97f30cab418c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第二十四条（节选）　携带犬只乘坐出租车的，应当征得驾驶人、同乘人员同意。
条件义务
-/
def check_97f30cab418c_24 : Clause := .duty "携带犬只乘坐出租车的" "" "征得驾驶人、同乘人员同意"
theorem rule_97f30cab418c_24 (f : Key → Fact) :
    evaluate check_97f30cab418c_24 f = .opposed ↔ Opposed check_97f30cab418c_24 f :=
  opposed_iff _ _
example : probes check_97f30cab418c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第三十条（节选）　从事犬只诊疗活动的，应当依法取得许可。
条件义务
-/
def check_97f30cab418c_30 : Clause := .duty "从事犬只诊疗活动的" "" "依法取得许可"
theorem rule_97f30cab418c_30 (f : Key → Fact) :
    evaluate check_97f30cab418c_30 f = .opposed ↔ Opposed check_97f30cab418c_30 f :=
  opposed_iff _ _
example : probes check_97f30cab418c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第七条（节选）　县、区和乡镇人民政府应当保障农村村民住房建设管理工作经费，并纳入财政预算。
并列义务
-/
def check_ae117bee136b_7 : Clause := .both "县、区和乡镇人民政府" "保障农村村民住房建设管理工作经费" "纳入财政预算"
theorem rule_ae117bee136b_7 (f : Key → Fact) :
    evaluate check_ae117bee136b_7 f = .opposed ↔ Opposed check_ae117bee136b_7 f :=
  opposed_iff _ _
example : probes check_ae117bee136b_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第十七条（节选）　农村村民住房建设经依法批准占用永久基本农田以外耕地的，市和县、区人民政府应当按照有关规定落实耕地占补平衡。
条件义务
-/
def check_ae117bee136b_17 : Clause := .duty "农村村民住房建设经依法批准占用永久基本农田以外耕地的" "市和县、区人民政府" "按照有关规定落实耕地占补平衡"
theorem rule_ae117bee136b_17 (f : Key → Fact) :
    evaluate check_ae117bee136b_17 f = .opposed ↔ Opposed check_ae117bee136b_17 f :=
  opposed_iff _ _
example : probes check_ae117bee136b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第二十六条（节选）　确需变更批准书要求、许可证规定的，应当依法向原批准机关申请办理变更手续。
条件义务
-/
def check_ae117bee136b_26 : Clause := .duty "确需变更批准书要求、许可证规定的" "" "依法向原批准机关申请办理变更手续"
theorem rule_ae117bee136b_26 (f : Key → Fact) :
    evaluate check_ae117bee136b_26 f = .opposed ↔ Opposed check_ae117bee136b_26 f :=
  opposed_iff _ _
example : probes check_ae117bee136b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第十八条（节选）　城市管理行政主管部门应当组织建立、完善城市公共停车信息系统，并向社会实时公布停车信息。
并列义务
-/
def check_9ddf1a8e5ec8_18 : Clause := .both "城市管理行政主管部门" "组织建立、完善城市公共停车信息系统" "向社会实时公布停车信息"
theorem rule_9ddf1a8e5ec8_18 (f : Key → Fact) :
    evaluate check_9ddf1a8e5ec8_18 f = .opposed ↔ Opposed check_9ddf1a8e5ec8_18 f :=
  opposed_iff _ _
example : probes check_9ddf1a8e5ec8_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十条（节选）　宾馆、饭店、餐馆以及机关、院校等单位应当单独收集、存放所产生的餐厨垃圾，并交符合要求的生活垃圾收集、运输企业运至规定的生活垃圾处理场所。
并列义务
-/
def check_9ddf1a8e5ec8_30 : Clause := .both "宾馆、饭店、餐馆以及机关、院校等单位" "单独收集、存放所产生的餐厨垃圾" "交符合要求的生活垃圾收集、运输企业运至规定的生活垃圾处理场所"
theorem rule_9ddf1a8e5ec8_30 (f : Key → Fact) :
    evaluate check_9ddf1a8e5ec8_30 f = .opposed ↔ Opposed check_9ddf1a8e5ec8_30 f :=
  opposed_iff _ _
example : probes check_9ddf1a8e5ec8_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第五十条（节选）　当事人拒绝清理的，应当将当事人财物登记后运送到指定场所。
条件义务
-/
def check_9ddf1a8e5ec8_50 : Clause := .duty "当事人拒绝清理的" "" "将当事人财物登记后运送到指定场所"
theorem rule_9ddf1a8e5ec8_50 (f : Key → Fact) :
    evaluate check_9ddf1a8e5ec8_50 f = .opposed ↔ Opposed check_9ddf1a8e5ec8_50 f :=
  opposed_iff _ _
example : probes check_9ddf1a8e5ec8_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第五十三条（节选）　上级行政机关发现下级行政机关有违法或者不当行政行为的，应当责令其改正、限期履行法定职责或者直接撤销其行政行为。
条件义务
-/
def check_9ddf1a8e5ec8_53 : Clause := .duty "上级行政机关发现下级行政机关有违法或者不当行政行为的" "" "责令其改正、限期履行法定职责或者直接撤销其行政行为"
theorem rule_9ddf1a8e5ec8_53 (f : Key → Fact) :
    evaluate check_9ddf1a8e5ec8_53 f = .opposed ↔ Opposed check_9ddf1a8e5ec8_53 f :=
  opposed_iff _ _
example : probes check_9ddf1a8e5ec8_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024
原文节选
第十三条（节选）　居家养老服务用房未达到面积标准的，县区人民政府应当通过新建、改建、购置、置换、租赁、改造等方式推进配置。
条件义务
-/
def check_a25ae08e6792_13 : Clause := .duty "居家养老服务用房未达到面积标准的" "县区人民政府" "通过新建、改建、购置、置换、租赁、改造等方式推进配置"
theorem rule_a25ae08e6792_13 (f : Key → Fact) :
    evaluate check_a25ae08e6792_13 f = .opposed ↔ Opposed check_a25ae08e6792_13 f :=
  opposed_iff _ _
example : probes check_a25ae08e6792_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第八条（节选）　单位和个人发现松科植物有异常情况或者死亡的，应当及时向所在地林业行政主管部门或者林检机构报告。
条件义务
-/
def check_18ad8f5e61a1_8 : Clause := .duty "单位和个人发现松科植物有异常情况或者死亡的" "" "及时向所在地林业行政主管部门或者林检机构报告"
theorem rule_18ad8f5e61a1_8 (f : Key → Fact) :
    evaluate check_18ad8f5e61a1_8 f = .opposed ↔ Opposed check_18ad8f5e61a1_8 f :=
  opposed_iff _ _
example : probes check_18ad8f5e61a1_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710
原文节选
第十二条（节选）　省内调运松科植物及其制品的，应当经过检疫并取得《植物检疫证书》方可调运。
条件义务
-/
def check_18ad8f5e61a1_12 : Clause := .duty "省内调运松科植物及其制品的" "" "经过检疫并取得《植物检疫证书》方可调运"
theorem rule_18ad8f5e61a1_12 (f : Key → Fact) :
    evaluate check_18ad8f5e61a1_12 f = .opposed ↔ Opposed check_18ad8f5e61a1_12 f :=
  opposed_iff _ _
example : probes check_18ad8f5e61a1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第十九条（节选）　需要改变河道采砂许可证规定的事项和内容的，应当重新办理河道采砂许可证。
条件义务
-/
def check_5d04df693b27_19 : Clause := .duty "需要改变河道采砂许可证规定的事项和内容的" "" "重新办理河道采砂许可证"
theorem rule_5d04df693b27_19 (f : Key → Fact) :
    evaluate check_5d04df693b27_19 f = .opposed ↔ Opposed check_5d04df693b27_19 f :=
  opposed_iff _ _
example : probes check_5d04df693b27_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第二十五条（节选）　因水利工程和航道设施出现重大险情、水生态环境遭到严重破坏以及有重大水上活动等情况不宜采砂的，有关部门、单位应当及时通报市或者县、区人民政府水行政主管部门。
条件义务
-/
def check_5d04df693b27_25 : Clause := .duty "因水利工程和航道设施出现重大险情、水生态环境遭到严重破坏以及有重大水上活动等情况不宜采砂的" "有关部门、单位" "及时通报市或者县、区人民政府水行政主管部门"
theorem rule_5d04df693b27_25 (f : Key → Fact) :
    evaluate check_5d04df693b27_25 f = .opposed ↔ Opposed check_5d04df693b27_25 f :=
  opposed_iff _ _
example : probes check_5d04df693b27_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十二条（节选）　勘察、设计单位应当按照海绵城市建设的技术规范和标准进行勘察、设计，并对勘察、设计质量负责。
并列义务
-/
def check_6f9b970f7a58_12 : Clause := .both "勘察、设计单位" "按照海绵城市建设的技术规范和标准进行勘察、设计" "对勘察、设计质量负责"
theorem rule_6f9b970f7a58_12 (f : Key → Fact) :
    evaluate check_6f9b970f7a58_12 f = .opposed ↔ Opposed check_6f9b970f7a58_12 f :=
  opposed_iff _ _
example : probes check_6f9b970f7a58_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十八条（节选）　海绵城市建设项目未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_6f9b970f7a58_18 : Clause := .ban "海绵城市建设项目未经验收或者验收不合格的" "" "交付使用"
theorem rule_6f9b970f7a58_18 (f : Key → Fact) :
    evaluate check_6f9b970f7a58_18 f = .opposed ↔ Opposed check_6f9b970f7a58_18 f :=
  opposed_iff _ _
example : probes check_6f9b970f7a58_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第二十条（节选）　市和县、区人民政府审计机关应当加强对政府投资的海绵城市建设项目资金筹集、管理和使用的监督，并依法公布审计结果。
并列义务
-/
def check_6f9b970f7a58_20 : Clause := .both "市和县、区人民政府审计机关" "加强对政府投资的海绵城市建设项目资金筹集、管理和使用的监督" "依法公布审计结果"
theorem rule_6f9b970f7a58_20 (f : Key → Fact) :
    evaluate check_6f9b970f7a58_20 f = .opposed ↔ Opposed check_6f9b970f7a58_20 f :=
  opposed_iff _ _
example : probes check_6f9b970f7a58_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《池州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167
原文节选
第十五条（节选）　学校应当按照国家和省规定开设体育与健康课程，并保证学生在校期间每天参加一小时的体育活动。
并列义务
-/
def check_1d40e6196a55_15 : Clause := .both "学校" "按照国家和省规定开设体育与健康课程" "保证学生在校期间每天参加一小时的体育活动"
theorem rule_1d40e6196a55_15 (f : Key → Fact) :
    evaluate check_1d40e6196a55_15 f = .opposed ↔ Opposed check_1d40e6196a55_15 f :=
  opposed_iff _ _
example : probes check_1d40e6196a55_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
