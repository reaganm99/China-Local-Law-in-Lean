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

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第七条（节选）　国家重点工程建设和城市旧区改造确需占用或者拆迁中小学校的，应当按照审批程序报批。
条件义务
-/
def check_926f2a0c6d85_7 : Clause := .duty "国家重点工程建设和城市旧区改造确需占用或者拆迁中小学校的" "" "按照审批程序报批"
theorem rule_926f2a0c6d85_7 (f : Key → Fact) :
    evaluate check_926f2a0c6d85_7 f = .opposed ↔ Opposed check_926f2a0c6d85_7 f :=
  opposed_iff _ _
example : probes check_926f2a0c6d85_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市中小学校用地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969
原文节选
第十一条（节选）　确因需要改变中小学校用地权属和用途的，应当按照审批程序批准。
条件义务
-/
def check_926f2a0c6d85_11 : Clause := .duty "确因需要改变中小学校用地权属和用途的" "" "按照审批程序批准"
theorem rule_926f2a0c6d85_11 (f : Key → Fact) :
    evaluate check_926f2a0c6d85_11 f = .opposed ↔ Opposed check_926f2a0c6d85_11 f :=
  opposed_iff _ _
example : probes check_926f2a0c6d85_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第三十五条（节选）　有关意见未被采纳的，应当给予反馈。
条件义务
-/
def check_10332f7df3b4_35 : Clause := .duty "有关意见未被采纳的" "" "给予反馈"
theorem rule_10332f7df3b4_35 (f : Key → Fact) :
    evaluate check_10332f7df3b4_35 f = .opposed ↔ Opposed check_10332f7df3b4_35 f :=
  opposed_iff _ _
example : probes check_10332f7df3b4_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第四十三条（节选）　废止法规的，应当对废止的依据、理由和论证情况作出说明。
条件义务
-/
def check_10332f7df3b4_43 : Clause := .duty "废止法规的" "" "对废止的依据、理由和论证情况作出说明"
theorem rule_10332f7df3b4_43 (f : Key → Fact) :
    evaluate check_10332f7df3b4_43 f = .opposed ↔ Opposed check_10332f7df3b4_43 f :=
  opposed_iff _ _
example : probes check_10332f7df3b4_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第十三条（节选）　因病或者其他特殊原因不能出席的，应当通过常务委员会办事机构向常务委员会主任书面请假。
条件义务
-/
def check_1d64eb3027bf_13 : Clause := .duty "因病或者其他特殊原因不能出席的" "" "通过常务委员会办事机构向常务委员会主任书面请假"
theorem rule_1d64eb3027bf_13 (f : Key → Fact) :
    evaluate check_1d64eb3027bf_13 f = .opposed ↔ Opposed check_1d64eb3027bf_13 f :=
  opposed_iff _ _
example : probes check_1d64eb3027bf_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第二十三条（节选）　在历史街区的建设控制地带内新建建（构）筑物的，应当符合保护规划确定的建设控制要求并经所在地城乡规划行政主管部门批准。
条件义务
-/
def check_7677cf8e5ebb_23 : Clause := .duty "在历史街区的建设控制地带内新建建（构）筑物的" "" "符合保护规划确定的建设控制要求并经所在地城乡规划行政主管部门批准"
theorem rule_7677cf8e5ebb_23 (f : Key → Fact) :
    evaluate check_7677cf8e5ebb_23 f = .opposed ↔ Opposed check_7677cf8e5ebb_23 f :=
  opposed_iff _ _
example : probes check_7677cf8e5ebb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第二十一条（节选）　确需修改总体规划、控制性详细规划、修建性详细规划、项目规划的，应当由城乡规划委员会决定并依照法定程序和权限进行。
条件义务
-/
def check_50564963874a_21 : Clause := .duty "确需修改总体规划、控制性详细规划、修建性详细规划、项目规划的" "" "由城乡规划委员会决定并依照法定程序和权限进行"
theorem rule_50564963874a_21 (f : Key → Fact) :
    evaluate check_50564963874a_21 f = .opposed ↔ Opposed check_50564963874a_21 f :=
  opposed_iff _ _
example : probes check_50564963874a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三十七条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线、广场、地下工程、水利工程、绿化工程和其他工程建设的，建设单位或者个人应当向市、县（市）城乡规划行政主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证。
条件义务
-/
def check_50564963874a_37 : Clause := .duty "在城市、镇规划区内进行建筑物、构筑物、道路、管线、广场、地下工程、水利工程、绿化工程和其他工程建设的" "建设单位或者个人" "向市、县（市）城乡规划行政主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证"
theorem rule_50564963874a_37 (f : Key → Fact) :
    evaluate check_50564963874a_37 f = .opposed ↔ Opposed check_50564963874a_37 f :=
  opposed_iff _ _
example : probes check_50564963874a_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第四十一条（节选）　变更内容不符合控制性详细规划的，城乡规划行政主管部门不得批准。
条件禁止
-/
def check_50564963874a_41 : Clause := .ban "变更内容不符合控制性详细规划的" "城乡规划行政主管部门" "批准"
theorem rule_50564963874a_41 (f : Key → Fact) :
    evaluate check_50564963874a_41 f = .opposed ↔ Opposed check_50564963874a_41 f :=
  opposed_iff _ _
example : probes check_50564963874a_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第十二条（节选）　未设置安全防护装置或者设置不符合要求的，市、县（市）、区人民政府应当制定改造方案并组织实施。
条件义务
-/
def check_1245f874bc44_12 : Clause := .duty "未设置安全防护装置或者设置不符合要求的" "市、县（市）、区人民政府" "制定改造方案并组织实施"
theorem rule_1245f874bc44_12 (f : Key → Fact) :
    evaluate check_1245f874bc44_12 f = .opposed ↔ Opposed check_1245f874bc44_12 f :=
  opposed_iff _ _
example : probes check_1245f874bc44_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470
原文节选
第十二条（节选）　树木生长影响房屋采光需要修剪的，绿化管理责任单位应当在城市绿化行政主管部门指导下及时修剪。
条件义务
-/
def check_cfa8b89b2fd6_12 : Clause := .duty "树木生长影响房屋采光需要修剪的" "绿化管理责任单位" "在城市绿化行政主管部门指导下及时修剪"
theorem rule_cfa8b89b2fd6_12 (f : Key → Fact) :
    evaluate check_cfa8b89b2fd6_12 f = .opposed ↔ Opposed check_cfa8b89b2fd6_12 f :=
  opposed_iff _ _
example : probes check_cfa8b89b2fd6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第十条（节选）　单位或者个人投资建设城市道路的，应当符合城市道路发展规划并经规划、国土资源、建设行政主管部门批准。
条件义务
-/
def check_a8236ae3b22d_10 : Clause := .duty "单位或者个人投资建设城市道路的" "" "符合城市道路发展规划并经规划、国土资源、建设行政主管部门批准"
theorem rule_a8236ae3b22d_10 (f : Key → Fact) :
    evaluate check_a8236ae3b22d_10 f = .opposed ↔ Opposed check_a8236ae3b22d_10 f :=
  opposed_iff _ _
example : probes check_a8236ae3b22d_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第三十四条（节选）　经批准占用或者挖掘城市道路的，应当按照城市道路占用或者挖掘费的50%缴纳占、挖道押金。
条件义务
-/
def check_a8236ae3b22d_34 : Clause := .duty "经批准占用或者挖掘城市道路的" "" "按照城市道路占用或者挖掘费的50%缴纳占、挖道押金"
theorem rule_a8236ae3b22d_34 (f : Key → Fact) :
    evaluate check_a8236ae3b22d_34 f = .opposed ↔ Opposed check_a8236ae3b22d_34 f :=
  opposed_iff _ _
example : probes check_a8236ae3b22d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第十五条（节选）　燃气经营企业应当对其从事瓶装燃气送气服务的人员和车辆加强管理，并承担相应的责任。
并列义务
-/
def check_4cbf957d3e1e_15 : Clause := .both "燃气经营企业" "对其从事瓶装燃气送气服务的人员和车辆加强管理" "承担相应的责任"
theorem rule_4cbf957d3e1e_15 (f : Key → Fact) :
    evaluate check_4cbf957d3e1e_15 f = .opposed ↔ Opposed check_4cbf957d3e1e_15 f :=
  opposed_iff _ _
example : probes check_4cbf957d3e1e_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40
原文节选
第八条（节选）　新闻单位应当做好图片、声像档案的收集、归档工作，并向同级综合档案馆移交电子文本和复制件。
并列义务
-/
def check_a537dee8cf8f_8 : Clause := .both "新闻单位" "做好图片、声像档案的收集、归档工作" "向同级综合档案馆移交电子文本和复制件"
theorem rule_a537dee8cf8f_8 (f : Key → Fact) :
    evaluate check_a537dee8cf8f_8 f = .opposed ↔ Opposed check_a537dee8cf8f_8 f :=
  opposed_iff _ _
example : probes check_a537dee8cf8f_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第十九条（节选）　安排残疾人就业未达到规定比例的，应当按照国家和省的规定缴纳残疾人就业保障金。
条件义务
-/
def check_c2108b97db0c_19 : Clause := .duty "安排残疾人就业未达到规定比例的" "" "按照国家和省的规定缴纳残疾人就业保障金"
theorem rule_c2108b97db0c_19 (f : Key → Fact) :
    evaluate check_c2108b97db0c_19 f = .opposed ↔ Opposed check_c2108b97db0c_19 f :=
  opposed_iff _ _
example : probes check_c2108b97db0c_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第四十一条（节选）　停车场管理者应当保障专用停车泊位的有效使用，并免收停车费用。
并列义务
-/
def check_c2108b97db0c_41 : Clause := .both "停车场管理者" "保障专用停车泊位的有效使用" "免收停车费用"
theorem rule_c2108b97db0c_41 (f : Key → Fact) :
    evaluate check_c2108b97db0c_41 f = .opposed ↔ Opposed check_c2108b97db0c_41 f :=
  opposed_iff _ _
example : probes check_c2108b97db0c_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e
原文节选
第十一条（节选）　国家允许土葬的，应当在指定地点土葬。
条件义务
-/
def check_4c6156388635_11 : Clause := .duty "国家允许土葬的" "" "在指定地点土葬"
theorem rule_4c6156388635_11 (f : Key → Fact) :
    evaluate check_4c6156388635_11 f = .opposed ↔ Opposed check_4c6156388635_11 f :=
  opposed_iff _ _
example : probes check_4c6156388635_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第八条（节选）　规划确需修改的，应当按照编制规划程序重新办理报批和备案手续。
条件义务
-/
def check_a63113e4cea6_8 : Clause := .duty "规划确需修改的" "" "按照编制规划程序重新办理报批和备案手续"
theorem rule_a63113e4cea6_8 (f : Key → Fact) :
    evaluate check_a63113e4cea6_8 f = .opposed ↔ Opposed check_a63113e4cea6_8 f :=
  opposed_iff _ _
example : probes check_a63113e4cea6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第二十二条（节选）　在河道、湖泊和水库、渠道等水利工程内设置或者改建、扩建排污口的，应当经有管辖权的水行政主管部门同意。
条件义务
-/
def check_a63113e4cea6_22 : Clause := .duty "在河道、湖泊和水库、渠道等水利工程内设置或者改建、扩建排污口的" "" "经有管辖权的水行政主管部门同意"
theorem rule_a63113e4cea6_22 (f : Key → Fact) :
    evaluate check_a63113e4cea6_22 f = .opposed ↔ Opposed check_a63113e4cea6_22 f :=
  opposed_iff _ _
example : probes check_a63113e4cea6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2
原文节选
第二十七条（节选）　需要增加取水量的，应当经水行政主管部门批准。
条件义务
-/
def check_a63113e4cea6_27 : Clause := .duty "需要增加取水量的" "" "经水行政主管部门批准"
theorem rule_a63113e4cea6_27 (f : Key → Fact) :
    evaluate check_a63113e4cea6_27 f = .opposed ↔ Opposed check_a63113e4cea6_27 f :=
  opposed_iff _ _
example : probes check_a63113e4cea6_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《齐齐哈尔市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08
原文节选
第十一条（节选）　经批准养犬的，必须缴纳登记注册费。
条件义务
-/
def check_4db21f02bdcc_11 : Clause := .duty "经批准养犬的" "" "缴纳登记注册费"
theorem rule_4db21f02bdcc_11 (f : Key → Fact) :
    evaluate check_4db21f02bdcc_11 f = .opposed ↔ Opposed check_4db21f02bdcc_11 f :=
  opposed_iff _ _
example : probes check_4db21f02bdcc_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
