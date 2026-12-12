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

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第三十条（节选）　在人行道上设置非机动车停车位的，应当保证设置后的人行道通行宽度不小于1.5米。
条件义务
-/
def check_e272a4ac54cd_30 : Clause := .duty "在人行道上设置非机动车停车位的" "" "保证设置后的人行道通行宽度不小于1.5米"
theorem rule_e272a4ac54cd_30 (f : Key → Fact) :
    evaluate check_e272a4ac54cd_30 f = .opposed ↔ Opposed check_e272a4ac54cd_30 f :=
  opposed_iff _ _
example : probes check_e272a4ac54cd_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第四条（节选）　市、县（市、区）人民政府应当积极争取上级资金支持，并保障公共文化体育设施专项资金专款专用。
并列义务
-/
def check_95eacf9f6f5d_4 : Clause := .both "市、县（市、区）人民政府" "积极争取上级资金支持" "保障公共文化体育设施专项资金专款专用"
theorem rule_95eacf9f6f5d_4 (f : Key → Fact) :
    evaluate check_95eacf9f6f5d_4 f = .opposed ↔ Opposed check_95eacf9f6f5d_4 f :=
  opposed_iff _ _
example : probes check_95eacf9f6f5d_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第十四条（节选）　有新增公共文化体育设施的，应当及时更新名录及台账内容。
条件义务
-/
def check_95eacf9f6f5d_14 : Clause := .duty "有新增公共文化体育设施的" "" "及时更新名录及台账内容"
theorem rule_95eacf9f6f5d_14 (f : Key → Fact) :
    evaluate check_95eacf9f6f5d_14 f = .opposed ↔ Opposed check_95eacf9f6f5d_14 f :=
  opposed_iff _ _
example : probes check_95eacf9f6f5d_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第四条（节选）　市、县（市、区）人民政府住房和城乡建设、交通运输、水利、农业农村、城市管理等部门应当将公共消防设施建设纳入相关基础设施建设范围，并在各自职责范围内依法做好公共消防设施监督管理工作。
并列义务
-/
def check_db3a414dc42e_4 : Clause := .both "市、县（市、区）人民政府住房和城乡建设、交通运输、水利、农业农村、城市管理等部门" "将公共消防设施建设纳入相关基础设施建设范围" "在各自职责范围内依法做好公共消防设施监督管理工作"
theorem rule_db3a414dc42e_4 (f : Key → Fact) :
    evaluate check_db3a414dc42e_4 f = .opposed ↔ Opposed check_db3a414dc42e_4 f :=
  opposed_iff _ _
example : probes check_db3a414dc42e_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第五条（节选）　村民委员会、居民委员会应当将保护公共消防设施纳入防火安全公约，并引导村民、居民自觉遵守。
并列义务
-/
def check_db3a414dc42e_5 : Clause := .both "村民委员会、居民委员会" "将保护公共消防设施纳入防火安全公约" "引导村民、居民自觉遵守"
theorem rule_db3a414dc42e_5 (f : Key → Fact) :
    evaluate check_db3a414dc42e_5 f = .opposed ↔ Opposed check_db3a414dc42e_5 f :=
  opposed_iff _ _
example : probes check_db3a414dc42e_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十一条（节选）　不具备建设市政消火栓或者消防取水平台条件的，所在地县（市、区）人民政府应当组织住房和城乡建设等部门修建消防水池等储水设施。
条件义务
-/
def check_db3a414dc42e_11 : Clause := .duty "不具备建设市政消火栓或者消防取水平台条件的" "所在地县（市、区）人民政府" "组织住房和城乡建设等部门修建消防水池等储水设施"
theorem rule_db3a414dc42e_11 (f : Key → Fact) :
    evaluate check_db3a414dc42e_11 f = .opposed ↔ Opposed check_db3a414dc42e_11 f :=
  opposed_iff _ _
example : probes check_db3a414dc42e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第二十八条（节选）　消防救援机构在监督检查中发现公共消防设施不符合消防安全要求的，应当由应急管理部门书面报告本级人民政府。
条件义务
-/
def check_db3a414dc42e_28 : Clause := .duty "消防救援机构在监督检查中发现公共消防设施不符合消防安全要求的" "" "由应急管理部门书面报告本级人民政府"
theorem rule_db3a414dc42e_28 (f : Key → Fact) :
    evaluate check_db3a414dc42e_28 f = .opposed ↔ Opposed check_db3a414dc42e_28 f :=
  opposed_iff _ _
example : probes check_db3a414dc42e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第十四条（节选）　确需调整的，应当按照有关程序报原批准机关批准。
条件义务
-/
def check_657404751534_14 : Clause := .duty "确需调整的" "" "按照有关程序报原批准机关批准"
theorem rule_657404751534_14 (f : Key → Fact) :
    evaluate check_657404751534_14 f = .opposed ↔ Opposed check_657404751534_14 f :=
  opposed_iff _ _
example : probes check_657404751534_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第十五条（节选）　未经验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_e378c312b932_15 : Clause := .ban "未经验收或者验收不合格的" "" "投入使用"
theorem rule_e378c312b932_15 (f : Key → Fact) :
    evaluate check_e378c312b932_15 f = .opposed ↔ Opposed check_e378c312b932_15 f :=
  opposed_iff _ _
example : probes check_e378c312b932_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第二十条（节选）　任何单位和个人发现城市二次供水水质异常变化或者存在安全隐患的，应当立即向城市二次供水设施管理单位或者二次供水主管部门报告。
条件义务
-/
def check_e378c312b932_20 : Clause := .duty "任何单位和个人发现城市二次供水水质异常变化或者存在安全隐患的" "" "立即向城市二次供水设施管理单位或者二次供水主管部门报告"
theorem rule_e378c312b932_20 (f : Key → Fact) :
    evaluate check_e378c312b932_20 f = .opposed ↔ Opposed check_e378c312b932_20 f :=
  opposed_iff _ _
example : probes check_e378c312b932_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第二十六条（节选）　利用莫土司衙署进行实景演出或者举办活动的，应当征得莫土司衙署管理机构同意。
条件义务
-/
def check_d6eb366b492e_26 : Clause := .duty "利用莫土司衙署进行实景演出或者举办活动的" "" "征得莫土司衙署管理机构同意"
theorem rule_d6eb366b492e_26 (f : Key → Fact) :
    evaluate check_d6eb366b492e_26 f = .opposed ↔ Opposed check_d6eb366b492e_26 f :=
  opposed_iff _ _
example : probes check_d6eb366b492e_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第十二条（节选）　市、县（市、区）人民政府应当组织制定秸秆露天禁烧工作方案，并向社会公布。
并列义务
-/
def check_cc5b01ca839c_12 : Clause := .both "市、县（市、区）人民政府" "组织制定秸秆露天禁烧工作方案" "向社会公布"
theorem rule_cc5b01ca839c_12 (f : Key → Fact) :
    evaluate check_cc5b01ca839c_12 f = .opposed ↔ Opposed check_cc5b01ca839c_12 f :=
  opposed_iff _ _
example : probes check_cc5b01ca839c_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第十八条（节选）　起草单位应当制定起草工作方案，并报送有关的专门委员会及常务委员会法制工作机构。
并列义务
-/
def check_7e25c278474b_18 : Clause := .both "起草单位" "制定起草工作方案" "报送有关的专门委员会及常务委员会法制工作机构"
theorem rule_7e25c278474b_18 (f : Key → Fact) :
    evaluate check_7e25c278474b_18 f = .opposed ↔ Opposed check_7e25c278474b_18 f :=
  opposed_iff _ _
example : probes check_7e25c278474b_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第二十一条（节选）　报送的相关材料不符合前三款规定的，应当补充完善。
条件义务
-/
def check_7e25c278474b_21 : Clause := .duty "报送的相关材料不符合前三款规定的" "" "补充完善"
theorem rule_7e25c278474b_21 (f : Key → Fact) :
    evaluate check_7e25c278474b_21 f = .opposed ↔ Opposed check_7e25c278474b_21 f :=
  opposed_iff _ _
example : probes check_7e25c278474b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_7e25c278474b_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_7e25c278474b_37 (f : Key → Fact) :
    evaluate check_7e25c278474b_37 f = .opposed ↔ Opposed check_7e25c278474b_37 f :=
  opposed_iff _ _
example : probes check_7e25c278474b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第四十三条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_7e25c278474b_43 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_7e25c278474b_43 (f : Key → Fact) :
    evaluate check_7e25c278474b_43 f = .opposed ↔ Opposed check_7e25c278474b_43 f :=
  opposed_iff _ _
example : probes check_7e25c278474b_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第五十五条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_7e25c278474b_55 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_7e25c278474b_55 (f : Key → Fact) :
    evaluate check_7e25c278474b_55 f = .opposed ↔ Opposed check_7e25c278474b_55 f :=
  opposed_iff _ _
example : probes check_7e25c278474b_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第六十四条（节选）　地方性法规所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的，应当及时予以修改或者废止。
条件义务
-/
def check_7e25c278474b_64 : Clause := .duty "地方性法规所依据的上位法已经修改或者废止、所规范的社会实际情况发生重大变化的" "" "及时予以修改或者废止"
theorem rule_7e25c278474b_64 (f : Key → Fact) :
    evaluate check_7e25c278474b_64 f = .opposed ↔ Opposed check_7e25c278474b_64 f :=
  opposed_iff _ _
example : probes check_7e25c278474b_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第六十八条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_7e25c278474b_68 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_7e25c278474b_68 (f : Key → Fact) :
    evaluate check_7e25c278474b_68 f = .opposed ↔ Opposed check_7e25c278474b_68 f :=
  opposed_iff _ _
example : probes check_7e25c278474b_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立健全经费保障机制，并随着经济和社会的发展逐步加大投入。
并列义务
-/
def check_414f7201db68_4 : Clause := .both "市、县（市、区）人民政府" "建立健全经费保障机制" "随着经济和社会的发展逐步加大投入"
theorem rule_414f7201db68_4 (f : Key → Fact) :
    evaluate check_414f7201db68_4 f = .opposed ↔ Opposed check_414f7201db68_4 f :=
  opposed_iff _ _
example : probes check_414f7201db68_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第二十二条（节选）　高层建筑设置有消防控制室的，值守人员应当立即启动应急处置程序。
条件义务
-/
def check_414f7201db68_22 : Clause := .duty "高层建筑设置有消防控制室的" "值守人员" "立即启动应急处置程序"
theorem rule_414f7201db68_22 (f : Key → Fact) :
    evaluate check_414f7201db68_22 f = .opposed ↔ Opposed check_414f7201db68_22 f :=
  opposed_iff _ _
example : probes check_414f7201db68_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
