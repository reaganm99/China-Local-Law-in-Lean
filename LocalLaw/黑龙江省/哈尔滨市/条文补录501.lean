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

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案时，常务委员会组成人员应当围绕地方性法规案提出简洁、明确的审议意见。
阶段义务
-/
def check_bfd4409ecff7_41 : Clause := .duty "常务委员会会议审议地方性法规案时" "常务委员会组成人员" "围绕地方性法规案提出简洁、明确的审议意见"
theorem rule_bfd4409ecff7_41 (f : Key → Fact) :
    evaluate check_bfd4409ecff7_41 f = .opposed ↔ Opposed check_bfd4409ecff7_41 f :=
  opposed_iff _ _
example : probes check_bfd4409ecff7_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第四十五条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_bfd4409ecff7_45 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_bfd4409ecff7_45 (f : Key → Fact) :
    evaluate check_bfd4409ecff7_45 f = .opposed ↔ Opposed check_bfd4409ecff7_45 f :=
  opposed_iff _ _
example : probes check_bfd4409ecff7_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第五十六条（节选）　地方性法规公布后，应当在哈尔滨市人民代表大会常务委员会公报、哈尔滨市人大网站和本市官方媒体上刊登。
阶段义务
-/
def check_bfd4409ecff7_56 : Clause := .duty "地方性法规公布后" "" "在哈尔滨市人民代表大会常务委员会公报、哈尔滨市人大网站和本市官方媒体上刊登"
theorem rule_bfd4409ecff7_56 (f : Key → Fact) :
    evaluate check_bfd4409ecff7_56 f = .opposed ↔ Opposed check_bfd4409ecff7_56 f :=
  opposed_iff _ _
example : probes check_bfd4409ecff7_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第十九条（节选）　城乡规划行政部门在组织编制居民住宅区所在区域的控制性详细规划时，应当征求体育行政部门的意见。
阶段义务
-/
def check_9caed8fef630_19 : Clause := .duty "城乡规划行政部门在组织编制居民住宅区所在区域的控制性详细规划时" "" "征求体育行政部门的意见"
theorem rule_9caed8fef630_19 (f : Key → Fact) :
    evaluate check_9caed8fef630_19 f = .opposed ↔ Opposed check_9caed8fef630_19 f :=
  opposed_iff _ _
example : probes check_9caed8fef630_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第十七条（节选）　村民发现通信、广播电视等设施损坏、设置不规范、标识不清时，应当及时通知设施产权单位修复。
阶段义务
-/
def check_88a5f9195744_17 : Clause := .duty "村民发现通信、广播电视等设施损坏、设置不规范、标识不清时" "" "及时通知设施产权单位修复"
theorem rule_88a5f9195744_17 (f : Key → Fact) :
    evaluate check_88a5f9195744_17 f = .opposed ↔ Opposed check_88a5f9195744_17 f :=
  opposed_iff _ _
example : probes check_88a5f9195744_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第十二条（节选）　举报人举报劳动保障违法行为时，应当提供被举报用人单位的名称、住所和违法事实。
阶段义务
-/
def check_0827004afcca_12 : Clause := .duty "举报人举报劳动保障违法行为时" "" "提供被举报用人单位的名称、住所和违法事实"
theorem rule_0827004afcca_12 (f : Key → Fact) :
    evaluate check_0827004afcca_12 f = .opposed ↔ Opposed check_0827004afcca_12 f :=
  opposed_iff _ _
example : probes check_0827004afcca_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第四十六条（节选）　区县（市）人民政府在对征收范围内房屋的权属、用途、建筑面积等情况组织调查登记时，应当就征收范围内是否涉及历史建筑等事宜征求资源规划部门的意见。
阶段义务
-/
def check_826390397154_46 : Clause := .duty "区县（市）人民政府在对征收范围内房屋的权属、用途、建筑面积等情况组织调查登记时" "" "就征收范围内是否涉及历史建筑等事宜征求资源规划部门的意见"
theorem rule_826390397154_46 (f : Key → Fact) :
    evaluate check_826390397154_46 f = .opposed ↔ Opposed check_826390397154_46 f :=
  opposed_iff _ _
example : probes check_826390397154_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十五条（节选）　历史建筑修缮期间，施工单位应当在现场展示历史建筑的保护价值、修缮效果图等资料。
阶段义务
-/
def check_826390397154_55 : Clause := .duty "历史建筑修缮期间" "施工单位" "在现场展示历史建筑的保护价值、修缮效果图等资料"
theorem rule_826390397154_55 (f : Key → Fact) :
    evaluate check_826390397154_55 f = .opposed ↔ Opposed check_826390397154_55 f :=
  opposed_iff _ _
example : probes check_826390397154_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第二十八条（节选）　新建、扩建的城市道路竣工验收时，建设单位应当与市、县（市）市容环卫部门进行环境卫生保洁责任交接。
阶段义务
-/
def check_3dc8d3147aba_28 : Clause := .duty "新建、扩建的城市道路竣工验收时" "建设单位" "与市、县（市）市容环卫部门进行环境卫生保洁责任交接"
theorem rule_3dc8d3147aba_28 (f : Key → Fact) :
    evaluate check_3dc8d3147aba_28 f = .opposed ↔ Opposed check_3dc8d3147aba_28 f :=
  opposed_iff _ _
example : probes check_3dc8d3147aba_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十一条（节选）　报送审批时，应当将本级人民代表大会常务委员会组成人员或者镇人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送。
阶段义务
-/
def check_74a9f6ad62ef_11 : Clause := .duty "报送审批时" "" "将本级人民代表大会常务委员会组成人员或者镇人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送"
theorem rule_74a9f6ad62ef_11 (f : Key → Fact) :
    evaluate check_74a9f6ad62ef_11 f = .opposed ↔ Opposed check_74a9f6ad62ef_11 f :=
  opposed_iff _ _
example : probes check_74a9f6ad62ef_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十二条（节选）　相关行业主管部门组织编制涉及城乡规划的行业规划时，应当征求城乡规划主管部门意见。
阶段义务
-/
def check_74a9f6ad62ef_12 : Clause := .duty "相关行业主管部门组织编制涉及城乡规划的行业规划时" "" "征求城乡规划主管部门意见"
theorem rule_74a9f6ad62ef_12 (f : Key → Fact) :
    evaluate check_74a9f6ad62ef_12 f = .opposed ↔ Opposed check_74a9f6ad62ef_12 f :=
  opposed_iff _ _
example : probes check_74a9f6ad62ef_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十六条（节选）　乡规划在报送审批前，应当经乡人民代表大会审议。
阶段义务
-/
def check_74a9f6ad62ef_16 : Clause := .duty "乡规划在报送审批前" "" "经乡人民代表大会审议"
theorem rule_74a9f6ad62ef_16 (f : Key → Fact) :
    evaluate check_74a9f6ad62ef_16 f = .opposed ↔ Opposed check_74a9f6ad62ef_16 f :=
  opposed_iff _ _
example : probes check_74a9f6ad62ef_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第十八条（节选）　修改城市、镇总体规划或者制定新一轮近期建设规划前，组织编制机关应当先对城市、镇总体规划的实施情况进行评估。
阶段义务
-/
def check_74a9f6ad62ef_18 : Clause := .duty "修改城市、镇总体规划或者制定新一轮近期建设规划前" "组织编制机关" "先对城市、镇总体规划的实施情况进行评估"
theorem rule_74a9f6ad62ef_18 (f : Key → Fact) :
    evaluate check_74a9f6ad62ef_18 f = .opposed ↔ Opposed check_74a9f6ad62ef_18 f :=
  opposed_iff _ _
example : probes check_74a9f6ad62ef_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四十二条（节选）　建筑间距涉及有日照需求的建筑物时，应当符合国家强制标准有关日照的规定。
阶段义务
-/
def check_74a9f6ad62ef_42 : Clause := .duty "建筑间距涉及有日照需求的建筑物时" "" "符合国家强制标准有关日照的规定"
theorem rule_74a9f6ad62ef_42 (f : Key → Fact) :
    evaluate check_74a9f6ad62ef_42 f = .opposed ↔ Opposed check_74a9f6ad62ef_42 f :=
  opposed_iff _ _
example : probes check_74a9f6ad62ef_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第十二条（节选）　在重要隐蔽工程隐蔽前，施工单位应当通知城市公共供水企业。
阶段义务
-/
def check_5631913bfe46_12 : Clause := .duty "在重要隐蔽工程隐蔽前" "施工单位" "通知城市公共供水企业"
theorem rule_5631913bfe46_12 (f : Key → Fact) :
    evaluate check_5631913bfe46_12 f = .opposed ↔ Opposed check_5631913bfe46_12 f :=
  opposed_iff _ _
example : probes check_5631913bfe46_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三十二条（节选）　任何单位和个人发现供水水质安全事故或者安全隐患后，应当立即向相关供水单位、其他供水设施维护单位或者城市供水、水务、卫生等主管部门报告。
阶段义务
-/
def check_5631913bfe46_32 : Clause := .duty "任何单位和个人发现供水水质安全事故或者安全隐患后" "" "立即向相关供水单位、其他供水设施维护单位或者城市供水、水务、卫生等主管部门报告"
theorem rule_5631913bfe46_32 (f : Key → Fact) :
    evaluate check_5631913bfe46_32 f = .opposed ↔ Opposed check_5631913bfe46_32 f :=
  opposed_iff _ _
example : probes check_5631913bfe46_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第三十三条（节选）　遇有抢险救灾、突发事件等特殊情况时，公交企业应当服从市交通运输行政主管部门统一调度。
阶段义务
-/
def check_b5fb1aad4ce3_33 : Clause := .duty "遇有抢险救灾、突发事件等特殊情况时" "公交企业" "服从市交通运输行政主管部门统一调度"
theorem rule_b5fb1aad4ce3_33 (f : Key → Fact) :
    evaluate check_b5fb1aad4ce3_33 f = .opposed ↔ Opposed check_b5fb1aad4ce3_33 f :=
  opposed_iff _ _
example : probes check_b5fb1aad4ce3_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第九条（节选）　建设城市道路、桥涵等项目时，建设单位应当同步建设公共排水设施。
阶段义务
-/
def check_36aa82c3d685_9 : Clause := .duty "建设城市道路、桥涵等项目时" "建设单位" "同步建设公共排水设施"
theorem rule_36aa82c3d685_9 (f : Key → Fact) :
    evaluate check_36aa82c3d685_9 f = .opposed ↔ Opposed check_36aa82c3d685_9 f :=
  opposed_iff _ _
example : probes check_36aa82c3d685_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第十二条（节选）　市、区、县（市）人民政府在棚户区改造、新区建设时，应当优先安排环卫作业人员休息用房。
阶段义务
-/
def check_9f4c47e96ee3_12 : Clause := .duty "市、区、县（市）人民政府在棚户区改造、新区建设时" "" "优先安排环卫作业人员休息用房"
theorem rule_9f4c47e96ee3_12 (f : Key → Fact) :
    evaluate check_9f4c47e96ee3_12 f = .opposed ↔ Opposed check_9f4c47e96ee3_12 f :=
  opposed_iff _ _
example : probes check_9f4c47e96ee3_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第十六条（节选）　专业标志、安全防护器材、作业车辆出现破损、故障时，环卫作业单位应当及时修复或者更换。
阶段义务
-/
def check_9f4c47e96ee3_16 : Clause := .duty "专业标志、安全防护器材、作业车辆出现破损、故障时" "环卫作业单位" "及时修复或者更换"
theorem rule_9f4c47e96ee3_16 (f : Key → Fact) :
    evaluate check_9f4c47e96ee3_16 f = .opposed ↔ Opposed check_9f4c47e96ee3_16 f :=
  opposed_iff _ _
example : probes check_9f4c47e96ee3_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第十七条（节选）　环卫作业人员在日常人工作业时，应当使用安全警示标志。
阶段义务
-/
def check_9f4c47e96ee3_17 : Clause := .duty "环卫作业人员在日常人工作业时" "" "使用安全警示标志"
theorem rule_9f4c47e96ee3_17 (f : Key → Fact) :
    evaluate check_9f4c47e96ee3_17 f = .opposed ↔ Opposed check_9f4c47e96ee3_17 f :=
  opposed_iff _ _
example : probes check_9f4c47e96ee3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
原文节选
第二十四条（节选）　因突发事件等确需批量组织人工作业时，环卫部门、环卫作业单位应当通知公安交通管理部门。
阶段义务
-/
def check_9f4c47e96ee3_24 : Clause := .duty "因突发事件等确需批量组织人工作业时" "环卫部门、环卫作业单位" "通知公安交通管理部门"
theorem rule_9f4c47e96ee3_24 (f : Key → Fact) :
    evaluate check_9f4c47e96ee3_24 f = .opposed ↔ Opposed check_9f4c47e96ee3_24 f :=
  opposed_iff _ _
example : probes check_9f4c47e96ee3_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第十条（节选）　编制城市绿地系统规划时，应当广泛征求相关部门和社会各界意见。
阶段义务
-/
def check_89070957948b_10 : Clause := .duty "编制城市绿地系统规划时" "" "广泛征求相关部门和社会各界意见"
theorem rule_89070957948b_10 (f : Key → Fact) :
    evaluate check_89070957948b_10 f = .opposed ↔ Opposed check_89070957948b_10 f :=
  opposed_iff _ _
example : probes check_89070957948b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第十一条（节选）　编制城市绿地系统分期实施规划时，应当与松花江两岸城区段堤防升级改造相结合。
阶段义务
-/
def check_89070957948b_11 : Clause := .duty "编制城市绿地系统分期实施规划时" "" "与松花江两岸城区段堤防升级改造相结合"
theorem rule_89070957948b_11 (f : Key → Fact) :
    evaluate check_89070957948b_11 f = .opposed ↔ Opposed check_89070957948b_11 f :=
  opposed_iff _ _
example : probes check_89070957948b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第二十条（节选）　城市绿化工程取得建设工程规划许可证之前，市城市绿化主管部门应当按照有关规定在部门联合会审中对绿化工程相关内容进行审查。
阶段义务
-/
def check_89070957948b_20 : Clause := .duty "城市绿化工程取得建设工程规划许可证之前" "市城市绿化主管部门" "按照有关规定在部门联合会审中对绿化工程相关内容进行审查"
theorem rule_89070957948b_20 (f : Key → Fact) :
    evaluate check_89070957948b_20 f = .opposed ↔ Opposed check_89070957948b_20 f :=
  opposed_iff _ _
example : probes check_89070957948b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第三十五条（节选）　自然资源和规划主管部门在办理建设项目规划审批时，应当保护城市绿化成果。
阶段义务
-/
def check_89070957948b_35 : Clause := .duty "自然资源和规划主管部门在办理建设项目规划审批时" "" "保护城市绿化成果"
theorem rule_89070957948b_35 (f : Key → Fact) :
    evaluate check_89070957948b_35 f = .opposed ↔ Opposed check_89070957948b_35 f :=
  opposed_iff _ _
example : probes check_89070957948b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十七条（节选）　城市轨道交通工程建设期间，市公安机关交通管理部门应当会同市住房和城乡建设、交通运输、城市管理等有关部门和城市轨道交通经营单位制定交通疏解方案。
阶段义务
-/
def check_8bb90a4ad258_17 : Clause := .duty "城市轨道交通工程建设期间" "市公安机关交通管理部门" "会同市住房和城乡建设、交通运输、城市管理等有关部门和城市轨道交通经营单位制定交通疏解方案"
theorem rule_8bb90a4ad258_17 (f : Key → Fact) :
    evaluate check_8bb90a4ad258_17 f = .opposed ↔ Opposed check_8bb90a4ad258_17 f :=
  opposed_iff _ _
example : probes check_8bb90a4ad258_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第十八条（节选）　城市轨道交通建设工程完工后，应当按照国家有关规定和标准进行验收、试运行和初期运营。
阶段义务
-/
def check_8bb90a4ad258_18 : Clause := .duty "城市轨道交通建设工程完工后" "" "按照国家有关规定和标准进行验收、试运行和初期运营"
theorem rule_8bb90a4ad258_18 (f : Key → Fact) :
    evaluate check_8bb90a4ad258_18 f = .opposed ↔ Opposed check_8bb90a4ad258_18 f :=
  opposed_iff _ _
example : probes check_8bb90a4ad258_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第十一条（节选）　城市道路建设工程竣工验收合格后，建设单位应当按照规定向市城建档案馆报送工程建设档案。
阶段义务
-/
def check_764f5b15458f_11 : Clause := .duty "城市道路建设工程竣工验收合格后" "建设单位" "按照规定向市城建档案馆报送工程建设档案"
theorem rule_764f5b15458f_11 (f : Key → Fact) :
    evaluate check_764f5b15458f_11 f = .opposed ↔ Opposed check_764f5b15458f_11 f :=
  opposed_iff _ _
example : probes check_764f5b15458f_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第八条（节选）　市、区、县（市）人民政府在提供公共服务或者建设公共服务设施时，应当兼顾女性的特殊需求。
阶段义务
-/
def check_7cb2c352e524_8 : Clause := .duty "市、区、县（市）人民政府在提供公共服务或者建设公共服务设施时" "" "兼顾女性的特殊需求"
theorem rule_7cb2c352e524_8 (f : Key → Fact) :
    evaluate check_7cb2c352e524_8 f = .opposed ↔ Opposed check_7cb2c352e524_8 f :=
  opposed_iff _ _
example : probes check_7cb2c352e524_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第二十六条（节选）　公安机关接到报案后，应当及时出警并依法处理。
阶段义务
-/
def check_7cb2c352e524_26 : Clause := .duty "公安机关接到报案后" "" "及时出警并依法处理"
theorem rule_7cb2c352e524_26 (f : Key → Fact) :
    evaluate check_7cb2c352e524_26 f = .opposed ↔ Opposed check_7cb2c352e524_26 f :=
  opposed_iff _ _
example : probes check_7cb2c352e524_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第八条（节选）　自然资源和规划部门对涉及配套建设居家养老服务设施的住宅项目规划方案进行审查时，应当对居家养老服务设施的配套建设情况进行核实。
阶段义务
-/
def check_4e8c88a4fc02_8 : Clause := .duty "自然资源和规划部门对涉及配套建设居家养老服务设施的住宅项目规划方案进行审查时" "" "对居家养老服务设施的配套建设情况进行核实"
theorem rule_4e8c88a4fc02_8 (f : Key → Fact) :
    evaluate check_4e8c88a4fc02_8 f = .opposed ↔ Opposed check_4e8c88a4fc02_8 f :=
  opposed_iff _ _
example : probes check_4e8c88a4fc02_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第二十五条（节选）　房屋交易当事人在办理不动产转移登记前，应当自行结清房屋所欠供热、物业、水、电、气等费用。
阶段义务
-/
def check_149080b38a14_25 : Clause := .duty "房屋交易当事人在办理不动产转移登记前" "" "自行结清房屋所欠供热、物业、水、电、气等费用"
theorem rule_149080b38a14_25 (f : Key → Fact) :
    evaluate check_149080b38a14_25 f = .opposed ↔ Opposed check_149080b38a14_25 f :=
  opposed_iff _ _
example : probes check_149080b38a14_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第十七条（节选）　房屋装饰装修前，房屋使用安全责任人应当告知物业服务企业或者其他物业管理人。
阶段义务
-/
def check_5c720787244a_17 : Clause := .duty "房屋装饰装修前" "房屋使用安全责任人" "告知物业服务企业或者其他物业管理人"
theorem rule_5c720787244a_17 (f : Key → Fact) :
    evaluate check_5c720787244a_17 f = .opposed ↔ Opposed check_5c720787244a_17 f :=
  opposed_iff _ _
example : probes check_5c720787244a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第八条（节选）　物业服务人退出物业管理区域时，应当将物业服务用房移交给新选聘的物业服务人使用。
阶段义务
-/
def check_335e4d9a679b_8 : Clause := .duty "物业服务人退出物业管理区域时" "" "将物业服务用房移交给新选聘的物业服务人使用"
theorem rule_335e4d9a679b_8 (f : Key → Fact) :
    evaluate check_335e4d9a679b_8 f = .opposed ↔ Opposed check_335e4d9a679b_8 f :=
  opposed_iff _ _
example : probes check_335e4d9a679b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第二十条（节选）　停车场建设工程竣工后，建设单位应当向自然资源和规划管理部门申请竣工规划核实。
阶段义务
-/
def check_5bb1250bb6e6_20 : Clause := .duty "停车场建设工程竣工后" "建设单位" "向自然资源和规划管理部门申请竣工规划核实"
theorem rule_5bb1250bb6e6_20 (f : Key → Fact) :
    evaluate check_5bb1250bb6e6_20 f = .opposed ↔ Opposed check_5bb1250bb6e6_20 f :=
  opposed_iff _ _
example : probes check_5bb1250bb6e6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
原文节选
第二十一条（节选）　自然资源和规划管理部门办理房屋产权登记时，应当对符合标注条件的配建停车场予以明确标注。
阶段义务
-/
def check_5bb1250bb6e6_21 : Clause := .duty "自然资源和规划管理部门办理房屋产权登记时" "" "对符合标注条件的配建停车场予以明确标注"
theorem rule_5bb1250bb6e6_21 (f : Key → Fact) :
    evaluate check_5bb1250bb6e6_21 f = .opposed ↔ Opposed check_5bb1250bb6e6_21 f :=
  opposed_iff _ _
example : probes check_5bb1250bb6e6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第二十一条（节选）　市住房建设主管部门接到报告后，应当在一个小时内通报市生态环境、卫生健康、水务等部门。
阶段义务
-/
def check_56d712278cb2_21 : Clause := .duty "市住房建设主管部门接到报告后" "" "在一个小时内通报市生态环境、卫生健康、水务等部门"
theorem rule_56d712278cb2_21 (f : Key → Fact) :
    evaluate check_56d712278cb2_21 f = .opposed ↔ Opposed check_56d712278cb2_21 f :=
  opposed_iff _ _
example : probes check_56d712278cb2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第六条（节选）　松花江沿江旅游发展专项规划经市人民代表大会常务委员会表决通过后，不得擅自变更。
阶段禁止
-/
def check_f97717d27600_6 : Clause := .ban "松花江沿江旅游发展专项规划经市人民代表大会常务委员会表决通过后" "" "擅自变更"
theorem rule_f97717d27600_6 (f : Key → Fact) :
    evaluate check_f97717d27600_6 f = .opposed ↔ Opposed check_f97717d27600_6 f :=
  opposed_iff _ _
example : probes check_f97717d27600_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
原文节选
第十二条（节选）　市和区县（市）人民政府及其有关部门在制定政策、实施公共数据开放、分配能耗指标和主要污染物排污权指标等资源要素配置以及实施行政管理行为时，不得对民营企业设置不同的标准或者条件。
阶段禁止
-/
def check_afde33c0db01_12 : Clause := .ban "市和区县（市）人民政府及其有关部门在制定政策、实施公共数据开放、分配能耗指标和主要污染物排污权指标等资源要素配置以及实施行政管理行为时" "" "对民营企业设置不同的标准或者条件"
theorem rule_afde33c0db01_12 (f : Key → Fact) :
    evaluate check_afde33c0db01_12 f = .opposed ↔ Opposed check_afde33c0db01_12 f :=
  opposed_iff _ _
example : probes check_afde33c0db01_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第十三条（节选）　未经水行政主管部门同意，不得终止水生态监测或者改变水生态监测内容。
批准或同意等前提
-/
def check_06f057ae29d9_13 : Clause := .ban "未经水行政主管部门同意" "" "终止水生态监测或者改变水生态监测内容"
theorem rule_06f057ae29d9_13 (f : Key → Fact) :
    evaluate check_06f057ae29d9_13 f = .opposed ↔ Opposed check_06f057ae29d9_13 f :=
  opposed_iff _ _
example : probes check_06f057ae29d9_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第十八条（节选）　建设单位办理审批手续时，应当提交批准文件、设计文件及施工安排、施工期度汛措施、占用河道管理范围内土地情况等资料。
阶段义务
-/
def check_1011717703fe_18 : Clause := .duty "建设单位办理审批手续时" "" "提交批准文件、设计文件及施工安排、施工期度汛措施、占用河道管理范围内土地情况等资料"
theorem rule_1011717703fe_18 (f : Key → Fact) :
    evaluate check_1011717703fe_18 f = .opposed ↔ Opposed check_1011717703fe_18 f :=
  opposed_iff _ _
example : probes check_1011717703fe_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第三十四条（节选）　电梯维护保养单位接到电梯困人报警或者通知后，维修作业人员应当及时到达现场开展救援并做好记录。
阶段义务
-/
def check_7772e4cc1411_34 : Clause := .duty "电梯维护保养单位接到电梯困人报警或者通知后" "维修作业人员" "及时到达现场开展救援并做好记录"
theorem rule_7772e4cc1411_34 (f : Key → Fact) :
    evaluate check_7772e4cc1411_34 f = .opposed ↔ Opposed check_7772e4cc1411_34 f :=
  opposed_iff _ _
example : probes check_7772e4cc1411_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第四十八条（节选）　特种设备安全监督管理部门在接到电梯事故报告后，应当立即赶赴现场。
阶段义务
-/
def check_7772e4cc1411_48 : Clause := .duty "特种设备安全监督管理部门在接到电梯事故报告后" "" "立即赶赴现场"
theorem rule_7772e4cc1411_48 (f : Key → Fact) :
    evaluate check_7772e4cc1411_48 f = .opposed ↔ Opposed check_7772e4cc1411_48 f :=
  opposed_iff _ _
example : probes check_7772e4cc1411_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第十五条（节选）　在办理注册、审批、备案等事项时，应当如实提供相关信息。
阶段义务
-/
def check_94544702489d_15 : Clause := .duty "在办理注册、审批、备案等事项时" "" "如实提供相关信息"
theorem rule_94544702489d_15 (f : Key → Fact) :
    evaluate check_94544702489d_15 f = .opposed ↔ Opposed check_94544702489d_15 f :=
  opposed_iff _ _
example : probes check_94544702489d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第三十五条（节选）　未经社会信用主体书面授权，不得查询其非公开的社会信用信息。
批准或同意等前提
-/
def check_94544702489d_35 : Clause := .ban "未经社会信用主体书面授权" "" "查询其非公开的社会信用信息"
theorem rule_94544702489d_35 (f : Key → Fact) :
    evaluate check_94544702489d_35 f = .opposed ↔ Opposed check_94544702489d_35 f :=
  opposed_iff _ _
example : probes check_94544702489d_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二十条（节选）　强制拆除违法建设时，防控查处机关应当通知当事人到场并取走违法建设内的财物。
阶段义务
-/
def check_348b32b5451e_20 : Clause := .duty "强制拆除违法建设时" "防控查处机关" "通知当事人到场并取走违法建设内的财物"
theorem rule_348b32b5451e_20 (f : Key → Fact) :
    evaluate check_348b32b5451e_20 f = .opposed ↔ Opposed check_348b32b5451e_20 f :=
  opposed_iff _ _
example : probes check_348b32b5451e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第二十条（节选）　区文物行政部门接到报告后，应当立即采取保护措施。
阶段义务
-/
def check_0413cc6581f6_20 : Clause := .duty "区文物行政部门接到报告后" "" "立即采取保护措施"
theorem rule_0413cc6581f6_20 (f : Key → Fact) :
    evaluate check_0413cc6581f6_20 f = .opposed ↔ Opposed check_0413cc6581f6_20 f :=
  opposed_iff _ _
example : probes check_0413cc6581f6_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第十九条（节选）　雷电灾害应急响应启动后，市、区县（市）人民政府有关主管部门应当按照职责做好应急处置工作。
阶段义务
-/
def check_3f0691cf53a6_19 : Clause := .duty "雷电灾害应急响应启动后" "市、区县（市）人民政府有关主管部门" "按照职责做好应急处置工作"
theorem rule_3f0691cf53a6_19 (f : Key → Fact) :
    evaluate check_3f0691cf53a6_19 f = .opposed ↔ Opposed check_3f0691cf53a6_19 f :=
  opposed_iff _ _
example : probes check_3f0691cf53a6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
