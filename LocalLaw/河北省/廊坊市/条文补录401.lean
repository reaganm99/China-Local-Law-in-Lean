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

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第二十四条（节选）　其他单位和个人发现犬只疑似感染狂犬病的，应当立即向农业农村部门报告。
条件义务
-/
def check_c37eababe586_24 : Clause := .duty "其他单位和个人发现犬只疑似感染狂犬病的" "" "立即向农业农村部门报告"
theorem rule_c37eababe586_24 (f : Key → Fact) :
    evaluate check_c37eababe586_24 f = .opposed ↔ Opposed check_c37eababe586_24 f :=
  opposed_iff _ _
example : probes check_c37eababe586_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当统筹规划建设动物和动物产品无害化处理场所，并向社会公布。
并列义务
-/
def check_c37eababe586_25 : Clause := .both "市、县（市、区）人民政府" "统筹规划建设动物和动物产品无害化处理场所" "向社会公布"
theorem rule_c37eababe586_25 (f : Key → Fact) :
    evaluate check_c37eababe586_25 f = .opposed ↔ Opposed check_c37eababe586_25 f :=
  opposed_iff _ _
example : probes check_c37eababe586_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第十二条（节选）　养老机构在原备案机关辖区内变更服务场所的，应当及时向原备案民政部门办理变更备案。
条件义务
-/
def check_33cafc872240_12 : Clause := .duty "养老机构在原备案机关辖区内变更服务场所的" "" "及时向原备案民政部门办理变更备案"
theorem rule_33cafc872240_12 (f : Key → Fact) :
    evaluate check_33cafc872240_12 f = .opposed ↔ Opposed check_33cafc872240_12 f :=
  opposed_iff _ _
example : probes check_33cafc872240_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市养老机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993
原文节选
第十三条（节选）　老年人需要安置的，养老机构应当根据服务协议约定与老年人或者其代理人协商确定安置事宜。
条件义务
-/
def check_33cafc872240_13 : Clause := .duty "老年人需要安置的" "养老机构" "根据服务协议约定与老年人或者其代理人协商确定安置事宜"
theorem rule_33cafc872240_13 (f : Key → Fact) :
    evaluate check_33cafc872240_13 f = .opposed ↔ Opposed check_33cafc872240_13 f :=
  opposed_iff _ _
example : probes check_33cafc872240_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当对农村人居环境治理工作进行定期督导和检查，并将农村人居环境治理工作纳入对本级人民政府有关部门和下级人民政府实施乡村振兴考核内容。
并列义务
-/
def check_863980df5f08_37 : Clause := .both "市、县（市、区）人民政府" "对农村人居环境治理工作进行定期督导和检查" "将农村人居环境治理工作纳入对本级人民政府有关部门和下级人民政府实施乡村振兴考核内容"
theorem rule_863980df5f08_37 (f : Key → Fact) :
    evaluate check_863980df5f08_37 f = .opposed ↔ Opposed check_863980df5f08_37 f :=
  opposed_iff _ _
example : probes check_863980df5f08_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_3fee6be7c462_13 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_3fee6be7c462_13 (f : Key → Fact) :
    evaluate check_3fee6be7c462_13 f = .opposed ↔ Opposed check_3fee6be7c462_13 f :=
  opposed_iff _ _
example : probes check_3fee6be7c462_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第十七条（节选）　在农村公路上进行涉路施工活动的，应当依法办理行政许可手续。
条件义务
-/
def check_3fee6be7c462_17 : Clause := .duty "在农村公路上进行涉路施工活动的" "" "依法办理行政许可手续"
theorem rule_3fee6be7c462_17 (f : Key → Fact) :
    evaluate check_3fee6be7c462_17 f = .opposed ↔ Opposed check_3fee6be7c462_17 f :=
  opposed_iff _ _
example : probes check_3fee6be7c462_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第二十条（节选）　设置限高、限宽设施和动态检测技术监控设备的，应当进行技术论证。
条件义务
-/
def check_3fee6be7c462_20 : Clause := .duty "设置限高、限宽设施和动态检测技术监控设备的" "" "进行技术论证"
theorem rule_3fee6be7c462_20 (f : Key → Fact) :
    evaluate check_3fee6be7c462_20 f = .opposed ↔ Opposed check_3fee6be7c462_20 f :=
  opposed_iff _ _
example : probes check_3fee6be7c462_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第三十条（节选）　农村公路养护所需的用地、砂石料场以及需要挖砂、采石、取土、取水的，县（市、区）人民政府和乡镇人民政府应当给予支持和协助。
条件义务
-/
def check_3fee6be7c462_30 : Clause := .duty "农村公路养护所需的用地、砂石料场以及需要挖砂、采石、取土、取水的" "县（市、区）人民政府和乡镇人民政府" "给予支持和协助"
theorem rule_3fee6be7c462_30 (f : Key → Fact) :
    evaluate check_3fee6be7c462_30 f = .opposed ↔ Opposed check_3fee6be7c462_30 f :=
  opposed_iff _ _
example : probes check_3fee6be7c462_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第十条（节选）　市、县（市、区）人民政府城市绿化主管部门应当根据城市绿地系统规划制定城市绿化年度实施计划，并分解绿化责任指标。
并列义务
-/
def check_ed712c418b8c_10 : Clause := .both "市、县（市、区）人民政府城市绿化主管部门" "根据城市绿地系统规划制定城市绿化年度实施计划" "分解绿化责任指标"
theorem rule_ed712c418b8c_10 (f : Key → Fact) :
    evaluate check_ed712c418b8c_10 f = .opposed ↔ Opposed check_ed712c418b8c_10 f :=
  opposed_iff _ _
example : probes check_ed712c418b8c_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb
原文节选
第二十四条（节选）　国土绿化责任部门和单位发生变更的，应当办理变更移交手续。
条件义务
-/
def check_ed712c418b8c_24 : Clause := .duty "国土绿化责任部门和单位发生变更的" "" "办理变更移交手续"
theorem rule_ed712c418b8c_24 (f : Key → Fact) :
    evaluate check_ed712c418b8c_24 f = .opposed ↔ Opposed check_ed712c418b8c_24 f :=
  opposed_iff _ _
example : probes check_ed712c418b8c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第十八条（节选）　堆放的物料可能对环境造成污染的，应当做好防尘降尘、防污措施。
条件义务
-/
def check_7b42560fa6aa_18 : Clause := .duty "堆放的物料可能对环境造成污染的" "" "做好防尘降尘、防污措施"
theorem rule_7b42560fa6aa_18 (f : Key → Fact) :
    evaluate check_7b42560fa6aa_18 f = .opposed ↔ Opposed check_7b42560fa6aa_18 f :=
  opposed_iff _ _
example : probes check_7b42560fa6aa_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第二十七条（节选）　志愿服务组织接受境外经费资助的，应当依法向民政部门备案。
条件义务
-/
def check_17ad3fe628fc_27 : Clause := .duty "志愿服务组织接受境外经费资助的" "" "依法向民政部门备案"
theorem rule_17ad3fe628fc_27 (f : Key → Fact) :
    evaluate check_17ad3fe628fc_27 f = .opposed ↔ Opposed check_17ad3fe628fc_27 f :=
  opposed_iff _ _
example : probes check_17ad3fe628fc_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第二十条（节选）　快件无法投递又无法退回的，应当依照法律法规处理。
条件义务
-/
def check_f974640b952f_20 : Clause := .duty "快件无法投递又无法退回的" "" "依照法律法规处理"
theorem rule_f974640b952f_20 (f : Key → Fact) :
    evaluate check_f974640b952f_20 f = .opposed ↔ Opposed check_f974640b952f_20 f :=
  opposed_iff _ _
example : probes check_f974640b952f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f
原文节选
第三十四条（节选）　经营快递业务的企业在快递业务量高峰时段临时聘用人员的，应当按照国家、省、市的相关规定为其参加工伤保险。
条件义务
-/
def check_f974640b952f_34 : Clause := .duty "经营快递业务的企业在快递业务量高峰时段临时聘用人员的" "" "按照国家、省、市的相关规定为其参加工伤保险"
theorem rule_f974640b952f_34 (f : Key → Fact) :
    evaluate check_f974640b952f_34 f = .opposed ↔ Opposed check_f974640b952f_34 f :=
  opposed_iff _ _
example : probes check_f974640b952f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立健全文明行为促进工作目标责任制和考评制度，并对落实情况进行检查、考评。
并列义务
-/
def check_f0b9aacd1562_17 : Clause := .both "市、县（市、区）人民政府" "建立健全文明行为促进工作目标责任制和考评制度" "对落实情况进行检查、考评"
theorem rule_f0b9aacd1562_17 (f : Key → Fact) :
    evaluate check_f0b9aacd1562_17 f = .opposed ↔ Opposed check_f0b9aacd1562_17 f :=
  opposed_iff _ _
example : probes check_f0b9aacd1562_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第二十七条（节选）　指挥调度人员、医师、护士、驾驶员、担架员、医疗救护员等急救人员应当经市急救中心进行上岗前培训和定期培训，并对其业务水平、工作成绩和职业道德等情况进行管理和考核。
并列义务
-/
def check_47fff0524dc5_27 : Clause := .both "指挥调度人员、医师、护士、驾驶员、担架员、医疗救护员等急救人员" "经市急救中心进行上岗前培训和定期培训" "对其业务水平、工作成绩和职业道德等情况进行管理和考核"
theorem rule_47fff0524dc5_27 (f : Key → Fact) :
    evaluate check_47fff0524dc5_27 f = .opposed ↔ Opposed check_47fff0524dc5_27 f :=
  opposed_iff _ _
example : probes check_47fff0524dc5_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第三十六条（节选）　患者及其家属因自身原因拒绝接受急救中心已派出的院前急救救护车提供院前医疗急救服务的，应当支付已经发生的院前急救救护车运行等产生的各项费用。
条件义务
-/
def check_47fff0524dc5_36 : Clause := .duty "患者及其家属因自身原因拒绝接受急救中心已派出的院前急救救护车提供院前医疗急救服务的" "" "支付已经发生的院前急救救护车运行等产生的各项费用"
theorem rule_47fff0524dc5_36 (f : Key → Fact) :
    evaluate check_47fff0524dc5_36 f = .opposed ↔ Opposed check_47fff0524dc5_36 f :=
  opposed_iff _ _
example : probes check_47fff0524dc5_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第五十条（节选）　市、县（市、区）卫生健康行政主管部门应当设立院前医疗急救服务投诉、举报信息平台，并向社会公布。
并列义务
-/
def check_47fff0524dc5_50 : Clause := .both "市、县（市、区）卫生健康行政主管部门" "设立院前医疗急救服务投诉、举报信息平台" "向社会公布"
theorem rule_47fff0524dc5_50 (f : Key → Fact) :
    evaluate check_47fff0524dc5_50 f = .opposed ↔ Opposed check_47fff0524dc5_50 f :=
  opposed_iff _ _
example : probes check_47fff0524dc5_50 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
