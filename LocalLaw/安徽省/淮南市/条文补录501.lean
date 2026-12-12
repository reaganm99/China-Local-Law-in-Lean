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

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
原文节选
第九条（节选）　国有企业分离自办中小学校时，应当将学校全部不动产移交当地教育行政部门。
阶段义务
-/
def check_e1c557807f48_9 : Clause := .duty "国有企业分离自办中小学校时" "" "将学校全部不动产移交当地教育行政部门"
theorem rule_e1c557807f48_9 (f : Key → Fact) :
    evaluate check_e1c557807f48_9 f = .opposed ↔ Opposed check_e1c557807f48_9 f :=
  opposed_iff _ _
example : probes check_e1c557807f48_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十二条（节选）　公共停车场建设单位按照基本建设程序取得相关手续后，应当严格按照批准的规划设计方案实施。
阶段义务
-/
def check_6c355f97f29f_12 : Clause := .duty "公共停车场建设单位按照基本建设程序取得相关手续后" "" "严格按照批准的规划设计方案实施"
theorem rule_6c355f97f29f_12 (f : Key → Fact) :
    evaluate check_6c355f97f29f_12 f = .opposed ↔ Opposed check_6c355f97f29f_12 f :=
  opposed_iff _ _
example : probes check_6c355f97f29f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第七条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_52f23aa4c87d_7 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_52f23aa4c87d_7 (f : Key → Fact) :
    evaluate check_52f23aa4c87d_7 f = .opposed ↔ Opposed check_52f23aa4c87d_7 f :=
  opposed_iff _ _
example : probes check_52f23aa4c87d_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
原文节选
第二十五条（节选）　建设单位在签订地下空间使用权出让合同后，应当向市、县城乡规划主管部门申请办理建设用地规划许可证。
阶段义务
-/
def check_52f23aa4c87d_25 : Clause := .duty "建设单位在签订地下空间使用权出让合同后" "" "向市、县城乡规划主管部门申请办理建设用地规划许可证"
theorem rule_52f23aa4c87d_25 (f : Key → Fact) :
    evaluate check_52f23aa4c87d_25 f = .opposed ↔ Opposed check_52f23aa4c87d_25 f :=
  opposed_iff _ _
example : probes check_52f23aa4c87d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第二十六条（节选）　工程竣工后，建设单位应当组织供水企业参与验收。
阶段义务
-/
def check_62594e7cd1ca_26 : Clause := .duty "工程竣工后" "建设单位" "组织供水企业参与验收"
theorem rule_62594e7cd1ca_26 (f : Key → Fact) :
    evaluate check_62594e7cd1ca_26 f = .opposed ↔ Opposed check_62594e7cd1ca_26 f :=
  opposed_iff _ _
example : probes check_62594e7cd1ca_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第二十六条（节选）　申请家庭在轮候期间，应当按照规定定期申报家庭人口、家庭成员基本情况、家庭收入状况、财产状况以及现住房状况。
阶段义务
-/
def check_9e2aeb89dcff_26 : Clause := .duty "申请家庭在轮候期间" "" "按照规定定期申报家庭人口、家庭成员基本情况、家庭收入状况、财产状况以及现住房状况"
theorem rule_9e2aeb89dcff_26 (f : Key → Fact) :
    evaluate check_9e2aeb89dcff_26 f = .opposed ↔ Opposed check_9e2aeb89dcff_26 f :=
  opposed_iff _ _
example : probes check_9e2aeb89dcff_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第十七条（节选）　出现损坏、丢失、溢漏或者踩空等安全隐患时，产权所有人或者其管理者应当及时修复。
阶段义务
-/
def check_8c9f6a70c9f2_17 : Clause := .duty "出现损坏、丢失、溢漏或者踩空等安全隐患时" "产权所有人或者其管理者" "及时修复"
theorem rule_8c9f6a70c9f2_17 (f : Key → Fact) :
    evaluate check_8c9f6a70c9f2_17 f = .opposed ↔ Opposed check_8c9f6a70c9f2_17 f :=
  opposed_iff _ _
example : probes check_8c9f6a70c9f2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第十一条（节选）　市、县自然资源和规划部门在审查工程建设项目规划设计方案时，应当征求城市绿化行政主管部门、住房和城乡建设部门对工程建设项目配套绿化工程设计方案的意见。
阶段义务
-/
def check_108a9d5d5014_11 : Clause := .duty "市、县自然资源和规划部门在审查工程建设项目规划设计方案时" "" "征求城市绿化行政主管部门、住房和城乡建设部门对工程建设项目配套绿化工程设计方案的意见"
theorem rule_108a9d5d5014_11 (f : Key → Fact) :
    evaluate check_108a9d5d5014_11 f = .opposed ↔ Opposed check_108a9d5d5014_11 f :=
  opposed_iff _ _
example : probes check_108a9d5d5014_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第十四条（节选）　城市供热管线按照城市供热专项规划进行穿越施工时，涉及单位和个人应当予以配合。
阶段义务
-/
def check_3915041743a0_14 : Clause := .duty "城市供热管线按照城市供热专项规划进行穿越施工时" "涉及单位和个人" "予以配合"
theorem rule_3915041743a0_14 (f : Key → Fact) :
    evaluate check_3915041743a0_14 f = .opposed ↔ Opposed check_3915041743a0_14 f :=
  opposed_iff _ _
example : probes check_3915041743a0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第二十七条（节选）　在法定重大节日和全市性重大活动期间，不得挖掘城市道路。
阶段禁止
-/
def check_060a05c4725d_27 : Clause := .ban "在法定重大节日和全市性重大活动期间" "" "挖掘城市道路"
theorem rule_060a05c4725d_27 (f : Key → Fact) :
    evaluate check_060a05c4725d_27 f = .opposed ↔ Opposed check_060a05c4725d_27 f :=
  opposed_iff _ _
example : probes check_060a05c4725d_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第三十条（节选）　穿越施工完成后，应当将相关资料报市政设施管理机构备案。
阶段义务
-/
def check_060a05c4725d_30 : Clause := .duty "穿越施工完成后" "" "将相关资料报市政设施管理机构备案"
theorem rule_060a05c4725d_30 (f : Key → Fact) :
    evaluate check_060a05c4725d_30 f = .opposed ↔ Opposed check_060a05c4725d_30 f :=
  opposed_iff _ _
example : probes check_060a05c4725d_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第六条（节选）　清明节期间，市、县、区人民政府应当组织开展祭奠烈士、缅怀英烈活动。
阶段义务
-/
def check_1733519e77a0_6 : Clause := .duty "清明节期间" "市、县、区人民政府" "组织开展祭奠烈士、缅怀英烈活动"
theorem rule_1733519e77a0_6 (f : Key → Fact) :
    evaluate check_1733519e77a0_6 f = .opposed ↔ Opposed check_1733519e77a0_6 f :=
  opposed_iff _ _
example : probes check_1733519e77a0_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第六条（节选）　经批准的规划需要修改时，应当按照规划编制程序经原批准机关批准。
阶段义务
-/
def check_7faa80535d7c_6 : Clause := .duty "经批准的规划需要修改时" "" "按照规划编制程序经原批准机关批准"
theorem rule_7faa80535d7c_6 (f : Key → Fact) :
    evaluate check_7faa80535d7c_6 f = .opposed ↔ Opposed check_7faa80535d7c_6 f :=
  opposed_iff _ _
example : probes check_7faa80535d7c_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第二十三条（节选）　在水事纠纷解决前，当事人不得单方面改变现状。
阶段禁止
-/
def check_7faa80535d7c_23 : Clause := .ban "在水事纠纷解决前" "当事人" "单方面改变现状"
theorem rule_7faa80535d7c_23 (f : Key → Fact) :
    evaluate check_7faa80535d7c_23 f = .opposed ↔ Opposed check_7faa80535d7c_23 f :=
  opposed_iff _ _
example : probes check_7faa80535d7c_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第十一条（节选）　对拟提拔任用的国家工作人员进行考察时，应当将其法律素质和依法办事能力纳入考察内容。
阶段义务
-/
def check_ab71613475ed_11 : Clause := .duty "对拟提拔任用的国家工作人员进行考察时" "" "将其法律素质和依法办事能力纳入考察内容"
theorem rule_ab71613475ed_11 (f : Key → Fact) :
    evaluate check_ab71613475ed_11 f = .opposed ↔ Opposed check_ab71613475ed_11 f :=
  opposed_iff _ _
example : probes check_ab71613475ed_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc
原文节选
第十二条（节选）　公安、城市管理行政执法、安全生产监督管理等部门接到举报后，应当及时查处并为举报人保密。
阶段义务
-/
def check_6401aaf6b1db_12 : Clause := .duty "公安、城市管理行政执法、安全生产监督管理等部门接到举报后" "" "及时查处并为举报人保密"
theorem rule_6401aaf6b1db_12 (f : Key → Fact) :
    evaluate check_6401aaf6b1db_12 f = .opposed ↔ Opposed check_6401aaf6b1db_12 f :=
  opposed_iff _ _
example : probes check_6401aaf6b1db_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第二十八条（节选）　在道路上进行维修、养护、保洁、绿化等作业时，应当采取必要的交通安全防护措施。
阶段义务
-/
def check_1310f342a142_28 : Clause := .duty "在道路上进行维修、养护、保洁、绿化等作业时" "" "采取必要的交通安全防护措施"
theorem rule_1310f342a142_28 (f : Key → Fact) :
    evaluate check_1310f342a142_28 f = .opposed ↔ Opposed check_1310f342a142_28 f :=
  opposed_iff _ _
example : probes check_1310f342a142_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第三十一条（节选）　机动车在高架道路、隧道、立交桥桥面或者下穿道路行驶时，不得逆向行驶、倒车、掉头、停车。
阶段禁止
-/
def check_1310f342a142_31 : Clause := .ban "机动车在高架道路、隧道、立交桥桥面或者下穿道路行驶时" "" "逆向行驶、倒车、掉头、停车"
theorem rule_1310f342a142_31 (f : Key → Fact) :
    evaluate check_1310f342a142_31 f = .opposed ↔ Opposed check_1310f342a142_31 f :=
  opposed_iff _ _
example : probes check_1310f342a142_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第四十八条（节选）　死亡人员身份确认后，道路交通事故社会救助基金管理机构应当将人身损害赔偿金交付损害赔偿权利人。
阶段义务
-/
def check_1310f342a142_48 : Clause := .duty "死亡人员身份确认后" "道路交通事故社会救助基金管理机构" "将人身损害赔偿金交付损害赔偿权利人"
theorem rule_1310f342a142_48 (f : Key → Fact) :
    evaluate check_1310f342a142_48 f = .opposed ↔ Opposed check_1310f342a142_48 f :=
  opposed_iff _ _
example : probes check_1310f342a142_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
