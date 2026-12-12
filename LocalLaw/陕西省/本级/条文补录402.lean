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

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第三十三条（节选）　因建设征收、征用或者使用草原的，应当缴纳草原植被恢复费。
条件义务
-/
def check_f7d01ea47b07_33 : Clause := .duty "因建设征收、征用或者使用草原的" "" "缴纳草原植被恢复费"
theorem rule_f7d01ea47b07_33 (f : Key → Fact) :
    evaluate check_f7d01ea47b07_33 f = .opposed ↔ Opposed check_f7d01ea47b07_33 f :=
  opposed_iff _ _
example : probes check_f7d01ea47b07_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第十四条（节选）　雇用机动车驾驶人的，应当要求被雇用人提供交通安全记录。
条件义务
-/
def check_d4eb0b0ee6bd_14 : Clause := .duty "雇用机动车驾驶人的" "" "要求被雇用人提供交通安全记录"
theorem rule_d4eb0b0ee6bd_14 (f : Key → Fact) :
    evaluate check_d4eb0b0ee6bd_14 f = .opposed ↔ Opposed check_d4eb0b0ee6bd_14 f :=
  opposed_iff _ _
example : probes check_d4eb0b0ee6bd_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第三十二条（节选）　确需临时占用停车场的，应当征得县级以上公安机关交通管理部门同意。
条件义务
-/
def check_d4eb0b0ee6bd_32 : Clause := .duty "确需临时占用停车场的" "" "征得县级以上公安机关交通管理部门同意"
theorem rule_d4eb0b0ee6bd_32 (f : Key → Fact) :
    evaluate check_d4eb0b0ee6bd_32 f = .opposed ↔ Opposed check_d4eb0b0ee6bd_32 f :=
  opposed_iff _ _
example : probes check_d4eb0b0ee6bd_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第五十九条（节选）　有人员伤亡的，应当即时通知急救、医疗、消防等有关部门。
条件义务
-/
def check_d4eb0b0ee6bd_59 : Clause := .duty "有人员伤亡的" "" "即时通知急救、医疗、消防等有关部门"
theorem rule_d4eb0b0ee6bd_59 (f : Key → Fact) :
    evaluate check_d4eb0b0ee6bd_59 f = .opposed ↔ Opposed check_d4eb0b0ee6bd_59 f :=
  opposed_iff _ _
example : probes check_d4eb0b0ee6bd_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee65346d0f34
原文节选
第三十一条（节选）　县级以上野生动物保护主管部门和其他负有野生动物保护职责的部门发现违法事实涉嫌犯罪的，应当将犯罪线索移送公安机关。
条件义务
-/
def check_0c9f6a7a60d7_31 : Clause := .duty "县级以上野生动物保护主管部门和其他负有野生动物保护职责的部门发现违法事实涉嫌犯罪的" "" "将犯罪线索移送公安机关"
theorem rule_0c9f6a7a60d7_31 (f : Key → Fact) :
    evaluate check_0c9f6a7a60d7_31 f = .opposed ↔ Opposed check_0c9f6a7a60d7_31 f :=
  opposed_iff _ _
example : probes check_0c9f6a7a60d7_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第十四条（节选）　未取得有关水行政主管部门签署的符合防洪规划要求的规划同意书的，建设单位不得开工建设。
条件禁止
-/
def check_0fe6b905fee2_14 : Clause := .ban "未取得有关水行政主管部门签署的符合防洪规划要求的规划同意书的" "建设单位" "开工建设"
theorem rule_0fe6b905fee2_14 (f : Key → Fact) :
    evaluate check_0fe6b905fee2_14 f = .opposed ↔ Opposed check_0fe6b905fee2_14 f :=
  opposed_iff _ _
example : probes check_0fe6b905fee2_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十条（节选）　洪水影响评价报告未经有关水行政主管部门审查批准的，建设单位不得开工建设。
条件禁止
-/
def check_0fe6b905fee2_20 : Clause := .ban "洪水影响评价报告未经有关水行政主管部门审查批准的" "建设单位" "开工建设"
theorem rule_0fe6b905fee2_20 (f : Key → Fact) :
    evaluate check_0fe6b905fee2_20 f = .opposed ↔ Opposed check_0fe6b905fee2_20 f :=
  opposed_iff _ _
example : probes check_0fe6b905fee2_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_a67d45cffd37_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_a67d45cffd37_9 (f : Key → Fact) :
    evaluate check_a67d45cffd37_9 f = .opposed ↔ Opposed check_a67d45cffd37_9 f :=
  opposed_iff _ _
example : probes check_a67d45cffd37_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十三条（节选）　未成年人的父母或者其他监护人、学校、村民委员会、居民委员会等发现有人教唆、胁迫、引诱未成年人实施严重不良行为的，应当立即向公安机关报告。
条件义务
-/
def check_77f92a76a749_23 : Clause := .duty "未成年人的父母或者其他监护人、学校、村民委员会、居民委员会等发现有人教唆、胁迫、引诱未成年人实施严重不良行为的" "" "立即向公安机关报告"
theorem rule_77f92a76a749_23 (f : Key → Fact) :
    evaluate check_77f92a76a749_23 f = .opposed ↔ Opposed check_77f92a76a749_23 f :=
  opposed_iff _ _
example : probes check_77f92a76a749_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第十九条（节选）　迁移异地保护、拆除或者灭失的，应当在原址设立必要的标志和说明。
条件义务
-/
def check_d3a5f625d69f_19 : Clause := .duty "迁移异地保护、拆除或者灭失的" "" "在原址设立必要的标志和说明"
theorem rule_d3a5f625d69f_19 (f : Key → Fact) :
    evaluate check_d3a5f625d69f_19 f = .opposed ↔ Opposed check_d3a5f625d69f_19 f :=
  opposed_iff _ _
example : probes check_d3a5f625d69f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十一条（节选）　尚不具备开放条件的，应当设立便于公众辨识和了解的说明牌。
条件义务
-/
def check_d3a5f625d69f_31 : Clause := .duty "尚不具备开放条件的" "" "设立便于公众辨识和了解的说明牌"
theorem rule_d3a5f625d69f_31 (f : Key → Fact) :
    evaluate check_d3a5f625d69f_31 f = .opposed ↔ Opposed check_d3a5f625d69f_31 f :=
  opposed_iff _ _
example : probes check_d3a5f625d69f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第十九条（节选）　已设置的户外广告、门头牌匾、霓虹灯、泛光照明等设施不符合重点保护建筑保护类别要求的，应当限期拆除。
条件义务
-/
def check_08393770acca_19 : Clause := .duty "已设置的户外广告、门头牌匾、霓虹灯、泛光照明等设施不符合重点保护建筑保护类别要求的" "" "限期拆除"
theorem rule_08393770acca_19 (f : Key → Fact) :
    evaluate check_08393770acca_19 f = .opposed ↔ Opposed check_08393770acca_19 f :=
  opposed_iff _ _
example : probes check_08393770acca_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第十三条（节选）　取得资质证书的单位分立、合并或终止的，必须到原颁发资质证书的部门重新办理资质手续或注销登记。
条件义务
-/
def check_7e62a9b07b49_13 : Clause := .duty "取得资质证书的单位分立、合并或终止的" "" "到原颁发资质证书的部门重新办理资质手续或注销登记"
theorem rule_7e62a9b07b49_13 (f : Key → Fact) :
    evaluate check_7e62a9b07b49_13 f = .opposed ↔ Opposed check_7e62a9b07b49_13 f :=
  opposed_iff _ _
example : probes check_7e62a9b07b49_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第十九条（节选）　实行设计总包的，建设单位不得将设计进行专业分包。
条件禁止
-/
def check_7e62a9b07b49_19 : Clause := .ban "实行设计总包的" "建设单位" "将设计进行专业分包"
theorem rule_7e62a9b07b49_19 (f : Key → Fact) :
    evaluate check_7e62a9b07b49_19 f = .opposed ↔ Opposed check_7e62a9b07b49_19 f :=
  opposed_iff _ _
example : probes check_7e62a9b07b49_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第七条（节选）　勘察、设计、施工、工程监理、施工图审查、工程质量检测等单位及其从业人员应当依法取得相应的资质证书和资格证书，并在其资质、资格允许的范围内从事相应业务活动。
并列义务
-/
def check_942a65b11222_7 : Clause := .both "勘察、设计、施工、工程监理、施工图审查、工程质量检测等单位及其从业人员" "依法取得相应的资质证书和资格证书" "在其资质、资格允许的范围内从事相应业务活动"
theorem rule_942a65b11222_7 (f : Key → Fact) :
    evaluate check_942a65b11222_7 f = .opposed ↔ Opposed check_942a65b11222_7 f :=
  opposed_iff _ _
example : probes check_942a65b11222_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第二十七条（节选）　施工图审查单位发现勘察成果文件、施工图设计文件违反法律、法规和工程建设技术标准的，应当退回建设单位并书面说明原因。
条件义务
-/
def check_942a65b11222_27 : Clause := .duty "施工图审查单位发现勘察成果文件、施工图设计文件违反法律、法规和工程建设技术标准的" "" "退回建设单位并书面说明原因"
theorem rule_942a65b11222_27 (f : Key → Fact) :
    evaluate check_942a65b11222_27 f = .opposed ↔ Opposed check_942a65b11222_27 f :=
  opposed_iff _ _
example : probes check_942a65b11222_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第三十一条（节选）　建设工程施工可能对毗邻建筑物、构筑物和地下管线等造成损害的，施工单位应当采取专项防护措施。
条件义务
-/
def check_942a65b11222_31 : Clause := .duty "建设工程施工可能对毗邻建筑物、构筑物和地下管线等造成损害的" "施工单位" "采取专项防护措施"
theorem rule_942a65b11222_31 (f : Key → Fact) :
    evaluate check_942a65b11222_31 f = .opposed ↔ Opposed check_942a65b11222_31 f :=
  opposed_iff _ _
example : probes check_942a65b11222_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第四十四条（节选）　工程监理单位与被监理工程的施工单位、质量检测单位有隶属关系或者其他利害关系的，不得承担该项建设工程的监理业务。
条件禁止
-/
def check_942a65b11222_44 : Clause := .ban "工程监理单位与被监理工程的施工单位、质量检测单位有隶属关系或者其他利害关系的" "" "承担该项建设工程的监理业务"
theorem rule_942a65b11222_44 (f : Key → Fact) :
    evaluate check_942a65b11222_44 f = .opposed ↔ Opposed check_942a65b11222_44 f :=
  opposed_iff _ _
example : probes check_942a65b11222_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十四条（节选）　退回人员原是机关、团体、企业事业组织工作人员的，原单位应当按照有关规定准予复工、复职。
条件义务
-/
def check_bdb3d05b3392_34 : Clause := .duty "退回人员原是机关、团体、企业事业组织工作人员的" "原单位" "按照有关规定准予复工、复职"
theorem rule_bdb3d05b3392_34 (f : Key → Fact) :
    evaluate check_bdb3d05b3392_34 f = .opposed ↔ Opposed check_bdb3d05b3392_34 f :=
  opposed_iff _ _
example : probes check_bdb3d05b3392_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十八条（节选）　批准入伍地的县（市、区）人民政府应当按照规定的标准及时足额发放义务兵家庭优待金，并落实其他优待保障。
并列义务
-/
def check_bdb3d05b3392_38 : Clause := .both "批准入伍地的县（市、区）人民政府" "按照规定的标准及时足额发放义务兵家庭优待金" "落实其他优待保障"
theorem rule_bdb3d05b3392_38 (f : Key → Fact) :
    evaluate check_bdb3d05b3392_38 f = .opposed ↔ Opposed check_bdb3d05b3392_38 f :=
  opposed_iff _ _
example : probes check_bdb3d05b3392_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三十七条（节选）　受理申请的人民法院不同意的，应当书面告知并说明理由。
条件义务
-/
def check_90dd1051502b_37 : Clause := .duty "受理申请的人民法院不同意的" "" "书面告知并说明理由"
theorem rule_90dd1051502b_37 (f : Key → Fact) :
    evaluate check_90dd1051502b_37 f = .opposed ↔ Opposed check_90dd1051502b_37 f :=
  opposed_iff _ _
example : probes check_90dd1051502b_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第五十六条（节选）　司法行政部门对律师或者其他个人作出一万元以上、对律师事务所作出五万元以上罚款处罚决定或者没收相当数额违法所得的，应当告知当事人有要求听证的权利。
条件义务
-/
def check_90dd1051502b_56 : Clause := .duty "司法行政部门对律师或者其他个人作出一万元以上、对律师事务所作出五万元以上罚款处罚决定或者没收相当数额违法所得的" "" "告知当事人有要求听证的权利"
theorem rule_90dd1051502b_56 (f : Key → Fact) :
    evaluate check_90dd1051502b_56 f = .opposed ↔ Opposed check_90dd1051502b_56 f :=
  opposed_iff _ _
example : probes check_90dd1051502b_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十五条（节选）　生产企业超过资源消耗和废物排放限额的，必须削减产量或者限期进行技术改造。
条件义务
-/
def check_3d8e0b707c23_25 : Clause := .duty "生产企业超过资源消耗和废物排放限额的" "" "削减产量或者限期进行技术改造"
theorem rule_3d8e0b707c23_25 (f : Key → Fact) :
    evaluate check_3d8e0b707c23_25 f = .opposed ↔ Opposed check_3d8e0b707c23_25 f :=
  opposed_iff _ _
example : probes check_3d8e0b707c23_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十六条（节选）　新建、扩建和改建项目涉及淘汰名录所列技术、工艺、设备、材料和产品的，有关行政主管部门不得审批和办理相关手续。
条件禁止
-/
def check_3d8e0b707c23_26 : Clause := .ban "新建、扩建和改建项目涉及淘汰名录所列技术、工艺、设备、材料和产品的" "有关行政主管部门" "审批和办理相关手续"
theorem rule_3d8e0b707c23_26 (f : Key → Fact) :
    evaluate check_3d8e0b707c23_26 f = .opposed ↔ Opposed check_3d8e0b707c23_26 f :=
  opposed_iff _ _
example : probes check_3d8e0b707c23_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第三十四条（节选）　乡（镇）人民政府、街道办事处和基层群众性自治组织、企业事业单位应当支持、帮助志愿服务组织和志愿者开展志愿服务活动，并提供便利条件。
并列义务
-/
def check_9a8640773da2_34 : Clause := .both "乡（镇）人民政府、街道办事处和基层群众性自治组织、企业事业单位" "支持、帮助志愿服务组织和志愿者开展志愿服务活动" "提供便利条件"
theorem rule_9a8640773da2_34 (f : Key → Fact) :
    evaluate check_9a8640773da2_34 f = .opposed ↔ Opposed check_9a8640773da2_34 f :=
  opposed_iff _ _
example : probes check_9a8640773da2_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第十四条（节选）　新型墙体材料没有国家标准或者行业标准的，省市场监督管理部门应当会同省住房和城乡建设部门制定地方标准。
条件义务
-/
def check_0dc05f45e9b9_14 : Clause := .duty "新型墙体材料没有国家标准或者行业标准的" "省市场监督管理部门" "会同省住房和城乡建设部门制定地方标准"
theorem rule_0dc05f45e9b9_14 (f : Key → Fact) :
    evaluate check_0dc05f45e9b9_14 f = .opposed ↔ Opposed check_0dc05f45e9b9_14 f :=
  opposed_iff _ _
example : probes check_0dc05f45e9b9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第三十八条（节选）　旅行社临时聘用导游为旅游者提供服务的，应当全额向导游支付约定的导游服务费用。
条件义务
-/
def check_115f71d614de_38 : Clause := .duty "旅行社临时聘用导游为旅游者提供服务的" "" "全额向导游支付约定的导游服务费用"
theorem rule_115f71d614de_38 (f : Key → Fact) :
    evaluate check_115f71d614de_38 f = .opposed ↔ Opposed check_115f71d614de_38 f :=
  opposed_iff _ _
example : probes check_115f71d614de_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第二十五条（节选）　无线电监测设施与通信、市政等基础设施及其附属设施适宜共建共享的，应当实行共建共享。
条件义务
-/
def check_7b73e7fdc556_25 : Clause := .duty "无线电监测设施与通信、市政等基础设施及其附属设施适宜共建共享的" "" "实行共建共享"
theorem rule_7b73e7fdc556_25 (f : Key → Fact) :
    evaluate check_7b73e7fdc556_25 f = .opposed ↔ Opposed check_7b73e7fdc556_25 f :=
  opposed_iff _ _
example : probes check_7b73e7fdc556_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第二十七条（节选）　辐射无线电波的非无线电设备对已依法设置、使用的无线电台（站）产生有害干扰的，设备所有人、管理人或者使用人应当采取措施予以消除。
条件义务
-/
def check_7b73e7fdc556_27 : Clause := .duty "辐射无线电波的非无线电设备对已依法设置、使用的无线电台（站）产生有害干扰的" "设备所有人、管理人或者使用人" "采取措施予以消除"
theorem rule_7b73e7fdc556_27 (f : Key → Fact) :
    evaluate check_7b73e7fdc556_27 f = .opposed ↔ Opposed check_7b73e7fdc556_27 f :=
  opposed_iff _ _
example : probes check_7b73e7fdc556_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第三十三条（节选）　省无线电主管部门及其派出机构在无线电监测、检查工作中发现涉嫌违法犯罪活动的，应当及时通报公安机关并配合调查处理。
条件义务
-/
def check_7b73e7fdc556_33 : Clause := .duty "省无线电主管部门及其派出机构在无线电监测、检查工作中发现涉嫌违法犯罪活动的" "" "及时通报公安机关并配合调查处理"
theorem rule_7b73e7fdc556_33 (f : Key → Fact) :
    evaluate check_7b73e7fdc556_33 f = .opposed ↔ Opposed check_7b73e7fdc556_33 f :=
  opposed_iff _ _
example : probes check_7b73e7fdc556_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第十五条（节选）　重要会议、重大活动、临时机构和同级机关需要配置资产的，应当优先从公物仓调剂使用。
条件义务
-/
def check_c400b3f14503_15 : Clause := .duty "重要会议、重大活动、临时机构和同级机关需要配置资产的" "" "优先从公物仓调剂使用"
theorem rule_c400b3f14503_15 (f : Key → Fact) :
    evaluate check_c400b3f14503_15 f = .opposed ↔ Opposed check_c400b3f14503_15 f :=
  opposed_iff _ _
example : probes check_c400b3f14503_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第九条（节选）　村民选举委员会成员被确定为村民委员会成员正式候选人的，应当退出村民选举委员会。
条件义务
-/
def check_9aa1d2537adf_9 : Clause := .duty "村民选举委员会成员被确定为村民委员会成员正式候选人的" "" "退出村民选举委员会"
theorem rule_9aa1d2537adf_9 (f : Key → Fact) :
    evaluate check_9aa1d2537adf_9 f = .opposed ↔ Opposed check_9aa1d2537adf_9 f :=
  opposed_iff _ _
example : probes check_9aa1d2537adf_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十八条（节选）　在疫区施工的，应当依法销毁。
条件义务
-/
def check_c71534bd0c83_28 : Clause := .duty "在疫区施工的" "" "依法销毁"
theorem rule_c71534bd0c83_28 (f : Key → Fact) :
    evaluate check_c71534bd0c83_28 f = .opposed ↔ Opposed check_c71534bd0c83_28 f :=
  opposed_iff _ _
example : probes check_c71534bd0c83_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第二十九条（节选）　单位或者个人办理运输、携带、寄递应施检疫的林业植物及其产品的，应当提供植物检疫证书。
条件义务
-/
def check_c71534bd0c83_29 : Clause := .duty "单位或者个人办理运输、携带、寄递应施检疫的林业植物及其产品的" "" "提供植物检疫证书"
theorem rule_c71534bd0c83_29 (f : Key → Fact) :
    evaluate check_c71534bd0c83_29 f = .opposed ↔ Opposed check_c71534bd0c83_29 f :=
  opposed_iff _ _
example : probes check_c71534bd0c83_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第三十二条（节选）　单位或者个人从境外引进林木种苗和其他繁殖材料的，应当向省林检机构申请办理检疫审批手续。
条件义务
-/
def check_c71534bd0c83_32 : Clause := .duty "单位或者个人从境外引进林木种苗和其他繁殖材料的" "" "向省林检机构申请办理检疫审批手续"
theorem rule_c71534bd0c83_32 (f : Key → Fact) :
    evaluate check_c71534bd0c83_32 f = .opposed ↔ Opposed check_c71534bd0c83_32 f :=
  opposed_iff _ _
example : probes check_c71534bd0c83_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第十二条（节选）　确需变更的，应当报原批准机关批准。
条件义务
-/
def check_b0d0a0fc89a5_12 : Clause := .duty "确需变更的" "" "报原批准机关批准"
theorem rule_b0d0a0fc89a5_12 (f : Key → Fact) :
    evaluate check_b0d0a0fc89a5_12 f = .opposed ↔ Opposed check_b0d0a0fc89a5_12 f :=
  opposed_iff _ _
example : probes check_b0d0a0fc89a5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第十三条（节选）　因科研等特殊情况需要采集或者采伐省重点保护的天然果树种质资源的，应当依法经省果业行政主管部门批准。
条件义务
-/
def check_b0d0a0fc89a5_13 : Clause := .duty "因科研等特殊情况需要采集或者采伐省重点保护的天然果树种质资源的" "" "依法经省果业行政主管部门批准"
theorem rule_b0d0a0fc89a5_13 (f : Key → Fact) :
    evaluate check_b0d0a0fc89a5_13 f = .opposed ↔ Opposed check_b0d0a0fc89a5_13 f :=
  opposed_iff _ _
example : probes check_b0d0a0fc89a5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第二十三条（节选）　新建、改建、扩建建设项目的，应当将对果品质量安全的影响因素作为环境影响评价的内容。
条件义务
-/
def check_b0d0a0fc89a5_23 : Clause := .duty "新建、改建、扩建建设项目的" "" "将对果品质量安全的影响因素作为环境影响评价的内容"
theorem rule_b0d0a0fc89a5_23 (f : Key → Fact) :
    evaluate check_b0d0a0fc89a5_23 f = .opposed ↔ Opposed check_b0d0a0fc89a5_23 f :=
  opposed_iff _ _
example : probes check_b0d0a0fc89a5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第十五条（节选）　未成立标准化技术委员会的，应当成立专家组。
条件义务
-/
def check_68fd06760ad0_15 : Clause := .duty "未成立标准化技术委员会的" "" "成立专家组"
theorem rule_68fd06760ad0_15 (f : Key → Fact) :
    evaluate check_68fd06760ad0_15 f = .opposed ↔ Opposed check_68fd06760ad0_15 f :=
  opposed_iff _ _
example : probes check_68fd06760ad0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第十七条（节选）　地方标准完成起草的，地方标准起草单位应当将地方标准送审稿与提出立项申请的主管部门意见、编制说明、征求意见采纳情况以及提出立项申请的行政主管部门审查意见等材料一并报送标准化行政主管部门。
条件义务
-/
def check_68fd06760ad0_17 : Clause := .duty "地方标准完成起草的" "地方标准起草单位" "将地方标准送审稿与提出立项申请的主管部门意见、编制说明、征求意见采纳情况以及提出立项申请的行政主管部门审查意见等材料一并报送标准化行政主管部门"
theorem rule_68fd06760ad0_17 (f : Key → Fact) :
    evaluate check_68fd06760ad0_17 f = .opposed ↔ Opposed check_68fd06760ad0_17 f :=
  opposed_iff _ _
example : probes check_68fd06760ad0_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第三十条（节选）　企业标准的功能指标、性能指标项目未达到推荐性国家标准、行业标准、地方标准要求的，应当在自我声明公开时进行明示。
条件义务
-/
def check_68fd06760ad0_30 : Clause := .duty "企业标准的功能指标、性能指标项目未达到推荐性国家标准、行业标准、地方标准要求的" "" "在自我声明公开时进行明示"
theorem rule_68fd06760ad0_30 (f : Key → Fact) :
    evaluate check_68fd06760ad0_30 f = .opposed ↔ Opposed check_68fd06760ad0_30 f :=
  opposed_iff _ _
example : probes check_68fd06760ad0_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第三十一条（节选）　通过电子商务平台销售商品或者提供服务的，应当在商品或者服务信息页面明示执行的标准编号。
条件义务
-/
def check_68fd06760ad0_31 : Clause := .duty "通过电子商务平台销售商品或者提供服务的" "" "在商品或者服务信息页面明示执行的标准编号"
theorem rule_68fd06760ad0_31 (f : Key → Fact) :
    evaluate check_68fd06760ad0_31 f = .opposed ↔ Opposed check_68fd06760ad0_31 f :=
  opposed_iff _ _
example : probes check_68fd06760ad0_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第十八条（节选）　特殊情况需要提前或者延迟移交的，应当征得本级档案行政管理部门同意。
条件义务
-/
def check_39788490fa08_18 : Clause := .duty "特殊情况需要提前或者延迟移交的" "" "征得本级档案行政管理部门同意"
theorem rule_39788490fa08_18 (f : Key → Fact) :
    evaluate check_39788490fa08_18 f = .opposed ↔ Opposed check_39788490fa08_18 f :=
  opposed_iff _ _
example : probes check_39788490fa08_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第二十一条（节选）　档案出境以及档案复制件向国外组织或者个人赠送、交换、出卖的，应当按照国家有关规定办理。
条件义务
-/
def check_39788490fa08_21 : Clause := .duty "档案出境以及档案复制件向国外组织或者个人赠送、交换、出卖的" "" "按照国家有关规定办理"
theorem rule_39788490fa08_21 (f : Key → Fact) :
    evaluate check_39788490fa08_21 f = .opposed ↔ Opposed check_39788490fa08_21 f :=
  opposed_iff _ _
example : probes check_39788490fa08_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第十六条（节选）　森林公园分立、合并、更名、改变隶属关系、调整经营面积的，应当报省林业行政主管部门批准。
条件义务
-/
def check_47c4715ba7f8_16 : Clause := .duty "森林公园分立、合并、更名、改变隶属关系、调整经营面积的" "" "报省林业行政主管部门批准"
theorem rule_47c4715ba7f8_16 (f : Key → Fact) :
    evaluate check_47c4715ba7f8_16 f = .opposed ↔ Opposed check_47c4715ba7f8_16 f :=
  opposed_iff _ _
example : probes check_47c4715ba7f8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三十五条（节选）　接到投诉的部门应当及时调查处理，并将处理结果书面告知当事人。
并列义务
-/
def check_47c4715ba7f8_35 : Clause := .both "接到投诉的部门" "及时调查处理" "将处理结果书面告知当事人"
theorem rule_47c4715ba7f8_35 (f : Key → Fact) :
    evaluate check_47c4715ba7f8_35 f = .opposed ↔ Opposed check_47c4715ba7f8_35 f :=
  opposed_iff _ _
example : probes check_47c4715ba7f8_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三十六条（节选）　损坏林木和森林公园设施的，应当予以赔偿。
条件义务
-/
def check_47c4715ba7f8_36 : Clause := .duty "损坏林木和森林公园设施的" "" "予以赔偿"
theorem rule_47c4715ba7f8_36 (f : Key → Fact) :
    evaluate check_47c4715ba7f8_36 f = .opposed ↔ Opposed check_47c4715ba7f8_36 f :=
  opposed_iff _ _
example : probes check_47c4715ba7f8_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第三十八条（节选）　申请采伐人工商品林超过林业主管部门规定面积或者蓄积量的，采伐林木的单位和个人应当根据年采伐限额编制作业设计。
条件义务
-/
def check_d5a3e04a9e1a_38 : Clause := .duty "申请采伐人工商品林超过林业主管部门规定面积或者蓄积量的" "采伐林木的单位和个人" "根据年采伐限额编制作业设计"
theorem rule_d5a3e04a9e1a_38 (f : Key → Fact) :
    evaluate check_d5a3e04a9e1a_38 f = .opposed ↔ Opposed check_d5a3e04a9e1a_38 f :=
  opposed_iff _ _
example : probes check_d5a3e04a9e1a_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第二十二条（节选）　新建、扩建民办学校应当符合土地利用总体规划，并按照国家公益事业用地及建设的规定享受优惠。
并列义务
-/
def check_87562f6119c7_22 : Clause := .both "新建、扩建民办学校" "符合土地利用总体规划" "按照国家公益事业用地及建设的规定享受优惠"
theorem rule_87562f6119c7_22 (f : Key → Fact) :
    evaluate check_87562f6119c7_22 f = .opposed ↔ Opposed check_87562f6119c7_22 f :=
  opposed_iff _ _
example : probes check_87562f6119c7_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十二条（节选）　县（市、区）、乡（镇）人民政府应当就初步确定的民生实事候选项目征求本级人大代表意见，并提请县（市、区）人民代表大会常务委员会审议、乡（镇）人民代表大会主席团讨论。
并列义务
-/
def check_5eb254539494_12 : Clause := .both "县（市、区）、乡（镇）人民政府" "就初步确定的民生实事候选项目征求本级人大代表意见" "提请县（市、区）人民代表大会常务委员会审议、乡（镇）人民代表大会主席团讨论"
theorem rule_5eb254539494_12 (f : Key → Fact) :
    evaluate check_5eb254539494_12 f = .opposed ↔ Opposed check_5eb254539494_12 f :=
  opposed_iff _ _
example : probes check_5eb254539494_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十三条（节选）　县（市、区）、乡（镇）人民政府应当将民生实事候选项目提请本级人民代表大会审议，并就候选项目的必要性、可行性、环境影响、资金土地、风险评估、完成时限、责任单位及合法性审查意见等予以说明。
并列义务
-/
def check_5eb254539494_13 : Clause := .both "县（市、区）、乡（镇）人民政府" "将民生实事候选项目提请本级人民代表大会审议" "就候选项目的必要性、可行性、环境影响、资金土地、风险评估、完成时限、责任单位及合法性审查意见等予以说明"
theorem rule_5eb254539494_13 (f : Key → Fact) :
    evaluate check_5eb254539494_13 f = .opposed ↔ Opposed check_5eb254539494_13 f :=
  opposed_iff _ _
example : probes check_5eb254539494_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第二十一条（节选）　施工单位应当按照施工图设计文件和技术规范的要求进行施工，并在建筑工程施工现场公示建筑节能、绿色建筑等级等主要技术指标。
并列义务
-/
def check_60dc079f50f2_21 : Clause := .both "施工单位" "按照施工图设计文件和技术规范的要求进行施工" "在建筑工程施工现场公示建筑节能、绿色建筑等级等主要技术指标"
theorem rule_60dc079f50f2_21 (f : Key → Fact) :
    evaluate check_60dc079f50f2_21 f = .opposed ↔ Opposed check_60dc079f50f2_21 f :=
  opposed_iff _ _
example : probes check_60dc079f50f2_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第二十四条（节选）　对不符合民用建筑节能强制性标准或者绿色建筑等级标准的，不得出具竣工验收合格报告。
条件禁止
-/
def check_60dc079f50f2_24 : Clause := .ban "对不符合民用建筑节能强制性标准或者绿色建筑等级标准的" "" "出具竣工验收合格报告"
theorem rule_60dc079f50f2_24 (f : Key → Fact) :
    evaluate check_60dc079f50f2_24 f = .opposed ↔ Opposed check_60dc079f50f2_24 f :=
  opposed_iff _ _
example : probes check_60dc079f50f2_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第九条（节选）　其他单位或者个人需要通过建立探测站点开展气候资源探测活动的，应当按照国家有关规定备案。
条件义务
-/
def check_d97334135891_9 : Clause := .duty "其他单位或者个人需要通过建立探测站点开展气候资源探测活动的" "" "按照国家有关规定备案"
theorem rule_d97334135891_9 (f : Key → Fact) :
    evaluate check_d97334135891_9 f = .opposed ↔ Opposed check_d97334135891_9 f :=
  opposed_iff _ _
example : probes check_d97334135891_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第三十八条（节选）　县级以上气象主管机构作出三万元以上罚款处罚的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_d97334135891_38 : Clause := .duty "县级以上气象主管机构作出三万元以上罚款处罚的" "" "告知当事人有要求举行听证的权利"
theorem rule_d97334135891_38 (f : Key → Fact) :
    evaluate check_d97334135891_38 f = .opposed ↔ Opposed check_d97334135891_38 f :=
  opposed_iff _ _
example : probes check_d97334135891_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十九条（节选）　广播、电视台站改变气象预报节目播出时间的，应当事先征得有关气象台站的同意。
条件义务
-/
def check_b8f78d49542e_19 : Clause := .duty "广播、电视台站改变气象预报节目播出时间的" "" "事先征得有关气象台站的同意"
theorem rule_b8f78d49542e_19 (f : Key → Fact) :
    evaluate check_b8f78d49542e_19 f = .opposed ↔ Opposed check_b8f78d49542e_19 f :=
  opposed_iff _ _
example : probes check_b8f78d49542e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第三十九条（节选）　气象主管机构做出对个人五千元以上、对单位三万元以上罚款处罚的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_b8f78d49542e_39 : Clause := .duty "气象主管机构做出对个人五千元以上、对单位三万元以上罚款处罚的" "" "告知当事人有要求举行听证的权利"
theorem rule_b8f78d49542e_39 (f : Key → Fact) :
    evaluate check_b8f78d49542e_39 f = .opposed ↔ Opposed check_b8f78d49542e_39 f :=
  opposed_iff _ _
example : probes check_b8f78d49542e_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第二十一条（节选）　没有能力编制水土保持方案的，应当委托具备相应技术条件的机构编制。
条件义务
-/
def check_882d21ad74e2_21 : Clause := .duty "没有能力编制水土保持方案的" "" "委托具备相应技术条件的机构编制"
theorem rule_882d21ad74e2_21 (f : Key → Fact) :
    evaluate check_882d21ad74e2_21 f = .opposed ↔ Opposed check_882d21ad74e2_21 f :=
  opposed_iff _ _
example : probes check_882d21ad74e2_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第三十六条（节选）　施工单位拒不整改或者不停止施工的，监理单位应当告知建设单位和所在地县级水行政主管部门。
条件义务
-/
def check_882d21ad74e2_36 : Clause := .duty "施工单位拒不整改或者不停止施工的" "监理单位" "告知建设单位和所在地县级水行政主管部门"
theorem rule_882d21ad74e2_36 (f : Key → Fact) :
    evaluate check_882d21ad74e2_36 f = .opposed ↔ Opposed check_882d21ad74e2_36 f :=
  opposed_iff _ _
example : probes check_882d21ad74e2_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第三十六条（节选）　水文机构对个人作出五千元以上、对单位作出三万元以上罚款处罚的，应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_8b6c80f213af_36 : Clause := .duty "水文机构对个人作出五千元以上、对单位作出三万元以上罚款处罚的" "" "告知当事人有要求举行听证的权利"
theorem rule_8b6c80f213af_36 (f : Key → Fact) :
    evaluate check_8b6c80f213af_36 f = .opposed ↔ Opposed check_8b6c80f213af_36 f :=
  opposed_iff _ _
example : probes check_8b6c80f213af_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第二十条（节选）　船舶检验机构应当对船舶修造企业资质和建造、维修图纸进行审查，并对建造和维修过程进行建造检验。
并列义务
-/
def check_6a6d80b280cc_20 : Clause := .both "船舶检验机构" "对船舶修造企业资质和建造、维修图纸进行审查" "对建造和维修过程进行建造检验"
theorem rule_6a6d80b280cc_20 (f : Key → Fact) :
    evaluate check_6a6d80b280cc_20 f = .opposed ↔ Opposed check_6a6d80b280cc_20 f :=
  opposed_iff _ _
example : probes check_6a6d80b280cc_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第二十一条（节选）　购置外省建造的船舶在本省登记的，应当持建造地法定船舶检验机构颁发的船舶检验证书以及船舶设计图纸和技术文件到登记地提交上述资料并存档。
条件义务
-/
def check_6a6d80b280cc_21 : Clause := .duty "购置外省建造的船舶在本省登记的" "" "持建造地法定船舶检验机构颁发的船舶检验证书以及船舶设计图纸和技术文件到登记地提交上述资料并存档"
theorem rule_6a6d80b280cc_21 (f : Key → Fact) :
    evaluate check_6a6d80b280cc_21 f = .opposed ↔ Opposed check_6a6d80b280cc_21 f :=
  opposed_iff _ _
example : probes check_6a6d80b280cc_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第八条（节选）　对不符合国土空间用途许可条件的，县级以上自然资源主管部门不得办理国土空间用途许可。
条件禁止
-/
def check_57107dad1d56_8 : Clause := .ban "对不符合国土空间用途许可条件的" "县级以上自然资源主管部门" "办理国土空间用途许可"
theorem rule_57107dad1d56_8 (f : Key → Fact) :
    evaluate check_57107dad1d56_8 f = .opposed ↔ Opposed check_57107dad1d56_8 f :=
  opposed_iff _ _
example : probes check_57107dad1d56_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第九条（节选）　确实无法避免降低行洪和调蓄能力、缩小水域面积的，应当同时建设等效替代工程或者采取其他功能补救措施。
条件义务
-/
def check_5ad3c0fecc48_9 : Clause := .duty "确实无法避免降低行洪和调蓄能力、缩小水域面积的" "" "同时建设等效替代工程或者采取其他功能补救措施"
theorem rule_5ad3c0fecc48_9 (f : Key → Fact) :
    evaluate check_5ad3c0fecc48_9 f = .opposed ↔ Opposed check_5ad3c0fecc48_9 f :=
  opposed_iff _ _
example : probes check_5ad3c0fecc48_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第十二条（节选）　已经围垦的，应当按照国家规定的防洪标准有计划地退地还湖。
条件义务
-/
def check_5ad3c0fecc48_12 : Clause := .duty "已经围垦的" "" "按照国家规定的防洪标准有计划地退地还湖"
theorem rule_5ad3c0fecc48_12 (f : Key → Fact) :
    evaluate check_5ad3c0fecc48_12 f = .opposed ↔ Opposed check_5ad3c0fecc48_12 f :=
  opposed_iff _ _
example : probes check_5ad3c0fecc48_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第十七条（节选）　大件运输车辆确需在公路上行驶的，货物运输经营者应当按照《公路安全保护条例》的规定办理公路超限运输许可。
条件义务
-/
def check_11747e6df200_17 : Clause := .duty "大件运输车辆确需在公路上行驶的" "货物运输经营者" "按照《公路安全保护条例》的规定办理公路超限运输许可"
theorem rule_11747e6df200_17 (f : Key → Fact) :
    evaluate check_11747e6df200_17 f = .opposed ↔ Opposed check_11747e6df200_17 f :=
  opposed_iff _ _
example : probes check_11747e6df200_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第二十二条（节选）　需要对原有站址作出调整的，应当经省交通运输主管部门同意。
条件义务
-/
def check_11747e6df200_22 : Clause := .duty "需要对原有站址作出调整的" "" "经省交通运输主管部门同意"
theorem rule_11747e6df200_22 (f : Key → Fact) :
    evaluate check_11747e6df200_22 f = .opposed ↔ Opposed check_11747e6df200_22 f :=
  opposed_iff _ _
example : probes check_11747e6df200_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第二十三条（节选）　超限超载运输可解体物品的，交通运输综合执法机构或者公安机关交通管理部门应当扣留车辆并责令承运人自行卸载、分装。
条件义务
-/
def check_11747e6df200_23 : Clause := .duty "超限超载运输可解体物品的" "交通运输综合执法机构或者公安机关交通管理部门" "扣留车辆并责令承运人自行卸载、分装"
theorem rule_11747e6df200_23 (f : Key → Fact) :
    evaluate check_11747e6df200_23 f = .opposed ↔ Opposed check_11747e6df200_23 f :=
  opposed_iff _ _
example : probes check_11747e6df200_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第二十八条（节选）　未按照规定申请检定或者检定不合格的，不得使用。
条件禁止
-/
def check_11747e6df200_28 : Clause := .ban "未按照规定申请检定或者检定不合格的" "" "使用"
theorem rule_11747e6df200_28 (f : Key → Fact) :
    evaluate check_11747e6df200_28 f = .opposed ↔ Opposed check_11747e6df200_28 f :=
  opposed_iff _ _
example : probes check_11747e6df200_28 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194e4b4937e1c48
原文节选
第二十五条（节选）　申请事项不属于本法律援助机构管辖范围的，应当告知申请人向有管辖权的法律援助机构申请或者转交有管辖权的法律援助机构。
条件义务
-/
def check_2567c2f6331b_25 : Clause := .duty "申请事项不属于本法律援助机构管辖范围的" "" "告知申请人向有管辖权的法律援助机构申请或者转交有管辖权的法律援助机构"
theorem rule_2567c2f6331b_25 (f : Key → Fact) :
    evaluate check_2567c2f6331b_25 f = .opposed ↔ Opposed check_2567c2f6331b_25 f :=
  opposed_iff _ _
example : probes check_2567c2f6331b_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十四条（节选）　维修用于存储、处理涉及国家秘密测绘成果的计算机、办公自动化设备或者销毁涉及国家秘密测绘成果资料的，应当遵守相关保密管理规定。
条件义务
-/
def check_089c427b2d2f_34 : Clause := .duty "维修用于存储、处理涉及国家秘密测绘成果的计算机、办公自动化设备或者销毁涉及国家秘密测绘成果资料的" "" "遵守相关保密管理规定"
theorem rule_089c427b2d2f_34 (f : Key → Fact) :
    evaluate check_089c427b2d2f_34 f = .opposed ↔ Opposed check_089c427b2d2f_34 f :=
  opposed_iff _ _
example : probes check_089c427b2d2f_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第三十五条（节选）　测制的测绘成果属于国家秘密的，测绘单位应当在开展野外作业前书面告知测绘活动所在地设区的市测绘地理信息主管部门。
条件义务
-/
def check_089c427b2d2f_35 : Clause := .duty "测制的测绘成果属于国家秘密的" "测绘单位" "在开展野外作业前书面告知测绘活动所在地设区的市测绘地理信息主管部门"
theorem rule_089c427b2d2f_35 (f : Key → Fact) :
    evaluate check_089c427b2d2f_35 f = .opposed ↔ Opposed check_089c427b2d2f_35 f :=
  opposed_iff _ _
example : probes check_089c427b2d2f_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第九条（节选）　在本省行政区域内建设卫星导航定位基准站的，建设单位应当按照国家有关规定报省测绘地理信息主管部门备案。
条件义务
-/
def check_e5abfe534a05_9 : Clause := .duty "在本省行政区域内建设卫星导航定位基准站的" "建设单位" "按照国家有关规定报省测绘地理信息主管部门备案"
theorem rule_e5abfe534a05_9 (f : Key → Fact) :
    evaluate check_e5abfe534a05_9 f = .opposed ↔ Opposed check_e5abfe534a05_9 f :=
  opposed_iff _ _
example : probes check_e5abfe534a05_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第十条（节选）　卫星导航定位基准站的建设和运行维护单位应当建立数据安全保障制度，并遵守保密法律、法规的规定。
并列义务
-/
def check_e5abfe534a05_10 : Clause := .both "卫星导航定位基准站的建设和运行维护单位" "建立数据安全保障制度" "遵守保密法律、法规的规定"
theorem rule_e5abfe534a05_10 (f : Key → Fact) :
    evaluate check_e5abfe534a05_10 f = .opposed ↔ Opposed check_e5abfe534a05_10 f :=
  opposed_iff _ _
example : probes check_e5abfe534a05_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第二十四条（节选）　申请甲级测绘资质的，应当报国务院测绘地理信息主管部门审查、发放测绘资质证书。
条件义务
-/
def check_e5abfe534a05_24 : Clause := .duty "申请甲级测绘资质的" "" "报国务院测绘地理信息主管部门审查、发放测绘资质证书"
theorem rule_e5abfe534a05_24 (f : Key → Fact) :
    evaluate check_e5abfe534a05_24 f = .opposed ↔ Opposed check_e5abfe534a05_24 f :=
  opposed_iff _ _
example : probes check_e5abfe534a05_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第六十七条（节选）　消费者权益保护委员会或者有关行政主管部门进行调解的，消费者应当提供身份证明以及商品实物、购货凭证、服务单据等能够证明消费关系存在的证据。
条件义务
-/
def check_79513a30ca8f_67 : Clause := .duty "消费者权益保护委员会或者有关行政主管部门进行调解的" "消费者" "提供身份证明以及商品实物、购货凭证、服务单据等能够证明消费关系存在的证据"
theorem rule_79513a30ca8f_67 (f : Key → Fact) :
    evaluate check_79513a30ca8f_67 f = .opposed ↔ Opposed check_79513a30ca8f_67 f :=
  opposed_iff _ _
example : probes check_79513a30ca8f_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十一条（节选）　网络交易平台提供者作出更有利于消费者的承诺的，应当履行承诺。
条件义务
-/
def check_79513a30ca8f_71 : Clause := .duty "网络交易平台提供者作出更有利于消费者的承诺的" "" "履行承诺"
theorem rule_79513a30ca8f_71 (f : Key → Fact) :
    evaluate check_79513a30ca8f_71 f = .opposed ↔ Opposed check_79513a30ca8f_71 f :=
  opposed_iff _ _
example : probes check_79513a30ca8f_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十二条（节选）　广告经营者、发布者不能提供经营者的真实名称、地址和有效联系方式的，应当承担赔偿责任。
条件义务
-/
def check_79513a30ca8f_72 : Clause := .duty "广告经营者、发布者不能提供经营者的真实名称、地址和有效联系方式的" "" "承担赔偿责任"
theorem rule_79513a30ca8f_72 (f : Key → Fact) :
    evaluate check_79513a30ca8f_72 f = .opposed ↔ Opposed check_79513a30ca8f_72 f :=
  opposed_iff _ _
example : probes check_79513a30ca8f_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二十二条（节选）　住宅区物业服务企业或者其他管理人劝阻、制止占用疏散通道等消防安全违法行为无效的，应当及时向消防救援部门、乡镇人民政府或者街道办事处等报告。
条件义务
-/
def check_a983eb2c3aed_22 : Clause := .duty "住宅区物业服务企业或者其他管理人劝阻、制止占用疏散通道等消防安全违法行为无效的" "" "及时向消防救援部门、乡镇人民政府或者街道办事处等报告"
theorem rule_a983eb2c3aed_22 (f : Key → Fact) :
    evaluate check_a983eb2c3aed_22 f = .opposed ↔ Opposed check_a983eb2c3aed_22 f :=
  opposed_iff _ _
example : probes check_a983eb2c3aed_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第二十九条（节选）　住房城乡建设部门应当及时将消防验收、备案和抽查情况告知同级消防救援部门，并与消防救援部门共享建筑平面图、消防设施平面布置图、消防设施系统图等资料。
并列义务
-/
def check_a983eb2c3aed_29 : Clause := .both "住房城乡建设部门" "及时将消防验收、备案和抽查情况告知同级消防救援部门" "与消防救援部门共享建筑平面图、消防设施平面布置图、消防设施系统图等资料"
theorem rule_a983eb2c3aed_29 (f : Key → Fact) :
    evaluate check_a983eb2c3aed_29 f = .opposed ↔ Opposed check_a983eb2c3aed_29 f :=
  opposed_iff _ _
example : probes check_a983eb2c3aed_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三十条（节选）　非施工区域继续正常使用的，应当与施工区域采取防火分隔措施。
条件义务
-/
def check_a983eb2c3aed_30 : Clause := .duty "非施工区域继续正常使用的" "" "与施工区域采取防火分隔措施"
theorem rule_a983eb2c3aed_30 (f : Key → Fact) :
    evaluate check_a983eb2c3aed_30 f = .opposed ↔ Opposed check_a983eb2c3aed_30 f :=
  opposed_iff _ _
example : probes check_a983eb2c3aed_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第七十二条（节选）　财产被征用或者征用后损毁、灭失的，应当依法予以补偿。
条件义务
-/
def check_a983eb2c3aed_72 : Clause := .duty "财产被征用或者征用后损毁、灭失的" "" "依法予以补偿"
theorem rule_a983eb2c3aed_72 (f : Key → Fact) :
    evaluate check_a983eb2c3aed_72 f = .opposed ↔ Opposed check_a983eb2c3aed_72 f :=
  opposed_iff _ _
example : probes check_a983eb2c3aed_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第十八条（节选）　需要向涉案财物相关单位和个人了解情况、收集资料的，提出机关应当予以协助。
条件义务
-/
def check_9667a1721f6c_18 : Clause := .duty "需要向涉案财物相关单位和个人了解情况、收集资料的" "提出机关" "予以协助"
theorem rule_9667a1721f6c_18 (f : Key → Fact) :
    evaluate check_9667a1721f6c_18 f = .opposed ↔ Opposed check_9667a1721f6c_18 f :=
  opposed_iff _ _
example : probes check_9667a1721f6c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第二十二条（节选）　对个人罚款三千元以上、对企业罚款二万元以上的，实施处罚的机关应当告知当事人有要求举行听证的权利。
条件义务
-/
def check_20aa1fb37fbd_22 : Clause := .duty "对个人罚款三千元以上、对企业罚款二万元以上的" "实施处罚的机关" "告知当事人有要求举行听证的权利"
theorem rule_20aa1fb37fbd_22 (f : Key → Fact) :
    evaluate check_20aa1fb37fbd_22 f = .opposed ↔ Opposed check_20aa1fb37fbd_22 f :=
  opposed_iff _ _
example : probes check_20aa1fb37fbd_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第二十一条（节选）　未进行规划水资源论证或者经论证认定不符合水资源强制性约束控制指标的，规划审批机关不得批准相关规划。
条件禁止
-/
def check_872bf1468634_21 : Clause := .ban "未进行规划水资源论证或者经论证认定不符合水资源强制性约束控制指标的" "规划审批机关" "批准相关规划"
theorem rule_872bf1468634_21 (f : Key → Fact) :
    evaluate check_872bf1468634_21 f = .opposed ↔ Opposed check_872bf1468634_21 f :=
  opposed_iff _ _
example : probes check_872bf1468634_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第十七条（节选）　不动产登记机构办理自然资源权属登记涉及湿地的，应当按照规定记载湿地类型、面积、空间范围、地理坐标等相关信息。
条件义务
-/
def check_ec8e9484c4d5_17 : Clause := .duty "不动产登记机构办理自然资源权属登记涉及湿地的" "" "按照规定记载湿地类型、面积、空间范围、地理坐标等相关信息"
theorem rule_ec8e9484c4d5_17 (f : Key → Fact) :
    evaluate check_ec8e9484c4d5_17 f = .opposed ↔ Opposed check_ec8e9484c4d5_17 f :=
  opposed_iff _ _
example : probes check_ec8e9484c4d5_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6f16409654a
原文节选
第四十四条（节选）　省林业主管部门应当加强修复湿地后期管理和动态监测，并适时开展修复效果评估。
并列义务
-/
def check_ec8e9484c4d5_44 : Clause := .both "省林业主管部门" "加强修复湿地后期管理和动态监测" "适时开展修复效果评估"
theorem rule_ec8e9484c4d5_44 (f : Key → Fact) :
    evaluate check_ec8e9484c4d5_44 f = .opposed ↔ Opposed check_ec8e9484c4d5_44 f :=
  opposed_iff _ _
example : probes check_ec8e9484c4d5_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第三十八条（节选）　石油、天然气开发单位应当对技术关闭井、报废井实施安全封堵，并将相关资料报县级自然资源主管部门备案。
并列义务
-/
def check_92a292533651_38 : Clause := .both "石油、天然气开发单位" "对技术关闭井、报废井实施安全封堵" "将相关资料报县级自然资源主管部门备案"
theorem rule_92a292533651_38 (f : Key → Fact) :
    evaluate check_92a292533651_38 f = .opposed ↔ Opposed check_92a292533651_38 f :=
  opposed_iff _ _
example : probes check_92a292533651_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省煤炭石油天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee64eb760ead
原文节选
第四十条（节选）　因煤炭、石油、天然气开发造成生态环境破坏的，开发单位应当依法承担生态修复责任。
条件义务
-/
def check_92a292533651_40 : Clause := .duty "因煤炭、石油、天然气开发造成生态环境破坏的" "开发单位" "依法承担生态修复责任"
theorem rule_92a292533651_40 (f : Key → Fact) :
    evaluate check_92a292533651_40 f = .opposed ↔ Opposed check_92a292533651_40 f :=
  opposed_iff _ _
example : probes check_92a292533651_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第三十一条（节选）　经批准在燃气设施安全保护范围内施工的，燃气企业应当予以配合。
条件义务
-/
def check_5a07a741cbbe_31 : Clause := .duty "经批准在燃气设施安全保护范围内施工的" "燃气企业" "予以配合"
theorem rule_5a07a741cbbe_31 (f : Key → Fact) :
    evaluate check_5a07a741cbbe_31 f = .opposed ↔ Opposed check_5a07a741cbbe_31 f :=
  opposed_iff _ _
example : probes check_5a07a741cbbe_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第二十六条（节选）　复验仍与竣工验收资料不符的，不得承接。
条件禁止
-/
def check_8fbd45f5ed53_26 : Clause := .ban "复验仍与竣工验收资料不符的" "" "承接"
theorem rule_8fbd45f5ed53_26 (f : Key → Fact) :
    evaluate check_8fbd45f5ed53_26 f = .opposed ↔ Opposed check_8fbd45f5ed53_26 f :=
  opposed_iff _ _
example : probes check_8fbd45f5ed53_26 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第六十七条（节选）　决定采用协议方式选聘物业服务人的，业主委员会或者物业管理委员会应当将两家以上备选物业服务人的基本情况、拟签订物业服务合同的主要内容在物业服务区域内显著位置公示。
条件义务
-/
def check_8fbd45f5ed53_67 : Clause := .duty "决定采用协议方式选聘物业服务人的" "业主委员会或者物业管理委员会" "将两家以上备选物业服务人的基本情况、拟签订物业服务合同的主要内容在物业服务区域内显著位置公示"
theorem rule_8fbd45f5ed53_67 (f : Key → Fact) :
    evaluate check_8fbd45f5ed53_67 f = .opposed ↔ Opposed check_8fbd45f5ed53_67 f :=
  opposed_iff _ _
example : probes check_8fbd45f5ed53_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第六十九条（节选）　物业服务人提供的服务达不到合同约定的等级和标准的，不得按照约定的等级和标准收取费用。
条件禁止
-/
def check_8fbd45f5ed53_69 : Clause := .ban "物业服务人提供的服务达不到合同约定的等级和标准的" "" "按照约定的等级和标准收取费用"
theorem rule_8fbd45f5ed53_69 (f : Key → Fact) :
    evaluate check_8fbd45f5ed53_69 f = .opposed ↔ Opposed check_8fbd45f5ed53_69 f :=
  opposed_iff _ _
example : probes check_8fbd45f5ed53_69 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第七十一条（节选）　物业服务人将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的，应当就该部分专项服务事项向业主负责。
条件义务
-/
def check_8fbd45f5ed53_71 : Clause := .duty "物业服务人将物业服务区域内的部分专项服务事项委托给专业性服务组织或者其他第三人的" "" "就该部分专项服务事项向业主负责"
theorem rule_8fbd45f5ed53_71 (f : Key → Fact) :
    evaluate check_8fbd45f5ed53_71 f = .opposed ↔ Opposed check_8fbd45f5ed53_71 f :=
  opposed_iff _ _
example : probes check_8fbd45f5ed53_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第七十四条（节选）　物业服务人应当制定物业服务区域内突发公共事件应急预案，并定期组织演练。
并列义务
-/
def check_8fbd45f5ed53_74 : Clause := .both "物业服务人" "制定物业服务区域内突发公共事件应急预案" "定期组织演练"
theorem rule_8fbd45f5ed53_74 (f : Key → Fact) :
    evaluate check_8fbd45f5ed53_74 f = .opposed ↔ Opposed check_8fbd45f5ed53_74 f :=
  opposed_iff _ _
example : probes check_8fbd45f5ed53_74 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十一条（节选）　业主违反房屋装修装饰规定、管理规约（临时管理规约）的，物业服务人应当予以制止。
条件义务
-/
def check_8fbd45f5ed53_81 : Clause := .duty "业主违反房屋装修装饰规定、管理规约（临时管理规约）的" "物业服务人" "予以制止"
theorem rule_8fbd45f5ed53_81 (f : Key → Fact) :
    evaluate check_8fbd45f5ed53_81 f = .opposed ↔ Opposed check_8fbd45f5ed53_81 f :=
  opposed_iff _ _
example : probes check_8fbd45f5ed53_81 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第八十四条（节选）　建设单位、物业服务人利用物业服务区域内共有部分、共用设施设备进行经营的，应当经业主共同决定。
条件义务
-/
def check_8fbd45f5ed53_84 : Clause := .duty "建设单位、物业服务人利用物业服务区域内共有部分、共用设施设备进行经营的" "" "经业主共同决定"
theorem rule_8fbd45f5ed53_84 (f : Key → Fact) :
    evaluate check_8fbd45f5ed53_84 f = .opposed ↔ Opposed check_8fbd45f5ed53_84 f :=
  opposed_iff _ _
example : probes check_8fbd45f5ed53_84 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第十六条（节选）　特种设备安装、改造、维修的施工单位应当在施工前履行告知义务，并按照安全技术规范以及施工方案的要求施工。
并列义务
-/
def check_0d63188a0bfd_16 : Clause := .both "特种设备安装、改造、维修的施工单位" "在施工前履行告知义务" "按照安全技术规范以及施工方案的要求施工"
theorem rule_0d63188a0bfd_16 (f : Key → Fact) :
    evaluate check_0d63188a0bfd_16 f = .opposed ↔ Opposed check_0d63188a0bfd_16 f :=
  opposed_iff _ _
example : probes check_0d63188a0bfd_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第十六条（节选）　铁路、公路、水利、电信、航运、城市道路、桥梁、涵洞、管线及其他公共工程设施后于电力设施建设的，不得危及电力设施的安全。
条件禁止
-/
def check_4fd6db380f87_16 : Clause := .ban "铁路、公路、水利、电信、航运、城市道路、桥梁、涵洞、管线及其他公共工程设施后于电力设施建设的" "" "危及电力设施的安全"
theorem rule_4fd6db380f87_16 (f : Key → Fact) :
    evaluate check_4fd6db380f87_16 f = .opposed ↔ Opposed check_4fd6db380f87_16 f :=
  opposed_iff _ _
example : probes check_4fd6db380f87_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十五条（节选）　设区的市人民政府应当将其确定的畜禽定点屠宰厂（场）名单及时向社会公布，并报省人民政府备案。
并列义务
-/
def check_68a00af2e0b4_15 : Clause := .both "设区的市人民政府" "将其确定的畜禽定点屠宰厂（场）名单及时向社会公布" "报省人民政府备案"
theorem rule_68a00af2e0b4_15 (f : Key → Fact) :
    evaluate check_68a00af2e0b4_15 f = .opposed ↔ Opposed check_68a00af2e0b4_15 f :=
  opposed_iff _ _
example : probes check_68a00af2e0b4_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十八条（节选）　发现伪造、变造检疫证明的，应当及时报告畜牧兽医主管部门。
条件义务
-/
def check_68a00af2e0b4_18 : Clause := .duty "发现伪造、变造检疫证明的" "" "及时报告畜牧兽医主管部门"
theorem rule_68a00af2e0b4_18 (f : Key → Fact) :
    evaluate check_68a00af2e0b4_18 f = .opposed ↔ Opposed check_68a00af2e0b4_18 f :=
  opposed_iff _ _
example : probes check_68a00af2e0b4_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三十二条（节选）　畜牧兽医、市场监督管理部门发现畜禽屠宰涉嫌犯罪的，应当按照有关规定及时将案件移送同级公安机关。
条件义务
-/
def check_68a00af2e0b4_32 : Clause := .duty "畜牧兽医、市场监督管理部门发现畜禽屠宰涉嫌犯罪的" "" "按照有关规定及时将案件移送同级公安机关"
theorem rule_68a00af2e0b4_32 (f : Key → Fact) :
    evaluate check_68a00af2e0b4_32 f = .opposed ↔ Opposed check_68a00af2e0b4_32 f :=
  opposed_iff _ _
example : probes check_68a00af2e0b4_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三十三条（节选）　畜禽定点屠宰厂（场）歇业、停业的，应当提前向当地县级畜牧兽医主管部门书面报告。
条件义务
-/
def check_68a00af2e0b4_33 : Clause := .duty "畜禽定点屠宰厂（场）歇业、停业的" "" "提前向当地县级畜牧兽医主管部门书面报告"
theorem rule_68a00af2e0b4_33 (f : Key → Fact) :
    evaluate check_68a00af2e0b4_33 f = .opposed ↔ Opposed check_68a00af2e0b4_33 f :=
  opposed_iff _ _
example : probes check_68a00af2e0b4_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第十二条（节选）　探矿权申请人不具备地质勘查资格的，必须委托有地质勘查资格的单位承担矿产资源勘查工作。
条件义务
-/
def check_eca64a133a9b_12 : Clause := .duty "探矿权申请人不具备地质勘查资格的" "" "委托有地质勘查资格的单位承担矿产资源勘查工作"
theorem rule_eca64a133a9b_12 (f : Key → Fact) :
    evaluate check_eca64a133a9b_12 f = .opposed ↔ Opposed check_eca64a133a9b_12 f :=
  opposed_iff _ _
example : probes check_eca64a133a9b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第十九条（节选）　探矿权人完成勘查工作申请采矿权、因故撤销勘查项目、勘查许可证有效期届满不申请延续或者不申请保留探矿权的，应当在勘查许可证有效期内到原发证机关办理勘查许可证注销登记手续。
条件义务
-/
def check_eca64a133a9b_19 : Clause := .duty "探矿权人完成勘查工作申请采矿权、因故撤销勘查项目、勘查许可证有效期届满不申请延续或者不申请保留探矿权的" "" "在勘查许可证有效期内到原发证机关办理勘查许可证注销登记手续"
theorem rule_eca64a133a9b_19 (f : Key → Fact) :
    evaluate check_eca64a133a9b_19 f = .opposed ↔ Opposed check_eca64a133a9b_19 f :=
  opposed_iff _ _
example : probes check_eca64a133a9b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第三十二条（节选）　采矿权人在采矿许可证有效期内需要变更矿区范围、主要开采矿种、开采方式、矿山企业名称的，应当向原发证机关申请变更登记。
条件义务
-/
def check_eca64a133a9b_32 : Clause := .duty "采矿权人在采矿许可证有效期内需要变更矿区范围、主要开采矿种、开采方式、矿山企业名称的" "" "向原发证机关申请变更登记"
theorem rule_eca64a133a9b_32 (f : Key → Fact) :
    evaluate check_eca64a133a9b_32 f = .opposed ↔ Opposed check_eca64a133a9b_32 f :=
  opposed_iff _ _
example : probes check_eca64a133a9b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第四十五条（节选）　停办、关闭矿山的，应当完成矿山安全、水土保持、土地复垦和环境保护工作。
条件义务
-/
def check_eca64a133a9b_45 : Clause := .duty "停办、关闭矿山的" "" "完成矿山安全、水土保持、土地复垦和环境保护工作"
theorem rule_eca64a133a9b_45 (f : Key → Fact) :
    evaluate check_eca64a133a9b_45 f = .opposed ↔ Opposed check_eca64a133a9b_45 f :=
  opposed_iff _ _
example : probes check_eca64a133a9b_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第四十七条（节选）　因探矿权人、采矿权人自身过错诱发地质灾害给他人造成损失的，应当依法予以赔偿。
条件义务
-/
def check_eca64a133a9b_47 : Clause := .duty "因探矿权人、采矿权人自身过错诱发地质灾害给他人造成损失的" "" "依法予以赔偿"
theorem rule_eca64a133a9b_47 (f : Key → Fact) :
    evaluate check_eca64a133a9b_47 f = .opposed ↔ Opposed check_eca64a133a9b_47 f :=
  opposed_iff _ _
example : probes check_eca64a133a9b_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第三十条（节选）　信用主体被认定有严重失信行为的，应当按照法律、法规和国家有关规定实施失信惩戒措施。
条件义务
-/
def check_4f2315f8572f_30 : Clause := .duty "信用主体被认定有严重失信行为的" "" "按照法律、法规和国家有关规定实施失信惩戒措施"
theorem rule_4f2315f8572f_30 (f : Key → Fact) :
    evaluate check_4f2315f8572f_30 f = .opposed ↔ Opposed check_4f2315f8572f_30 f :=
  opposed_iff _ _
example : probes check_4f2315f8572f_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第三十四条（节选）　县级以上社会信用体系建设主管部门应当定期通报失信惩戒实施情况，并向社会公开。
并列义务
-/
def check_4f2315f8572f_34 : Clause := .both "县级以上社会信用体系建设主管部门" "定期通报失信惩戒实施情况" "向社会公开"
theorem rule_4f2315f8572f_34 (f : Key → Fact) :
    evaluate check_4f2315f8572f_34 f = .opposed ↔ Opposed check_4f2315f8572f_34 f :=
  opposed_iff _ _
example : probes check_4f2315f8572f_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第三十七条（节选）　企业终止的，应当依法办理注销登记。
条件义务
-/
def check_10fc39ce3a38_37 : Clause := .duty "企业终止的" "" "依法办理注销登记"
theorem rule_10fc39ce3a38_37 (f : Key → Fact) :
    evaluate check_10fc39ce3a38_37 f = .opposed ↔ Opposed check_10fc39ce3a38_37 f :=
  opposed_iff _ _
example : probes check_10fc39ce3a38_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第六条（节选）　县级以上人民政府应当每年向上一级人民政府报告节能目标责任的履行情况，并向本级人民代表大会常务委员会报告年度节能工作。
并列义务
-/
def check_4c1341e9c87e_6 : Clause := .both "县级以上人民政府" "每年向上一级人民政府报告节能目标责任的履行情况" "向本级人民代表大会常务委员会报告年度节能工作"
theorem rule_4c1341e9c87e_6 (f : Key → Fact) :
    evaluate check_4c1341e9c87e_6 f = .opposed ↔ Opposed check_4c1341e9c87e_6 f :=
  opposed_iff _ _
example : probes check_4c1341e9c87e_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第十一条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设。
条件禁止
-/
def check_4c1341e9c87e_11 : Clause := .ban "政府投资项目不符合强制性节能标准的" "依法负责项目审批的机关" "批准建设"
theorem rule_4c1341e9c87e_11 (f : Key → Fact) :
    evaluate check_4c1341e9c87e_11 f = .opposed ↔ Opposed check_4c1341e9c87e_11 f :=
  opposed_iff _ _
example : probes check_4c1341e9c87e_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第五十九条（节选）　发展改革行政主管部门依法作出二十万元以上罚款处罚决定的，应当告知当事人有要求听证的权利。
条件义务
-/
def check_4c1341e9c87e_59 : Clause := .duty "发展改革行政主管部门依法作出二十万元以上罚款处罚决定的" "" "告知当事人有要求听证的权利"
theorem rule_4c1341e9c87e_59 (f : Key → Fact) :
    evaluate check_4c1341e9c87e_59 f = .opposed ↔ Opposed check_4c1341e9c87e_59 f :=
  opposed_iff _ _
example : probes check_4c1341e9c87e_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第十五条（节选）　收费项目不宜继续执行的，批准机关应当予以撤销。
条件义务
-/
def check_3a6329e2eed0_15 : Clause := .duty "收费项目不宜继续执行的" "批准机关" "予以撤销"
theorem rule_3a6329e2eed0_15 (f : Key → Fact) :
    evaluate check_3a6329e2eed0_15 f = .opposed ↔ Opposed check_3a6329e2eed0_15 f :=
  opposed_iff _ _
example : probes check_3a6329e2eed0_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第十五条（节选）　协助事项属于被请求机关职权范围内的，应当依法予以协助。
条件义务
-/
def check_7a14496b584e_15 : Clause := .duty "协助事项属于被请求机关职权范围内的" "" "依法予以协助"
theorem rule_7a14496b584e_15 (f : Key → Fact) :
    evaluate check_7a14496b584e_15 f = .opposed ↔ Opposed check_7a14496b584e_15 f :=
  opposed_iff _ _
example : probes check_7a14496b584e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第十八条（节选）　行政执法监督机关之间对同一监督事项意见不一致的，应当协商解决。
条件义务
-/
def check_7a14496b584e_18 : Clause := .duty "行政执法监督机关之间对同一监督事项意见不一致的" "" "协商解决"
theorem rule_7a14496b584e_18 (f : Key → Fact) :
    evaluate check_7a14496b584e_18 f = .opposed ↔ Opposed check_7a14496b584e_18 f :=
  opposed_iff _ _
example : probes check_7a14496b584e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第十七条（节选）　经营商品或者提供服务以量值作为结算依据的，必须配备和使用与其经营或者服务项目相适应并符合国家或者本省有关规定的计量器具。
条件义务
-/
def check_8f2b8b2069c3_17 : Clause := .duty "经营商品或者提供服务以量值作为结算依据的" "" "配备和使用与其经营或者服务项目相适应并符合国家或者本省有关规定的计量器具"
theorem rule_8f2b8b2069c3_17 (f : Key → Fact) :
    evaluate check_8f2b8b2069c3_17 f = .opposed ↔ Opposed check_8f2b8b2069c3_17 f :=
  opposed_iff _ _
example : probes check_8f2b8b2069c3_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第十三条（节选）　质量检验机构适用的检验标准、设施和环境条件等发生实质性变化的，应当就其发生变化的事项申请计量认证。
条件义务
-/
def check_de5a51cdc7f9_13 : Clause := .duty "质量检验机构适用的检验标准、设施和环境条件等发生实质性变化的" "" "就其发生变化的事项申请计量认证"
theorem rule_de5a51cdc7f9_13 (f : Key → Fact) :
    evaluate check_de5a51cdc7f9_13 f = .opposed ↔ Opposed check_de5a51cdc7f9_13 f :=
  opposed_iff _ _
example : probes check_de5a51cdc7f9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十一条（节选）　城市建成区已有的邮政设施不能满足邮政普遍服务要求的，应当扩建或者重建。
条件义务
-/
def check_1dd78c77459d_11 : Clause := .duty "城市建成区已有的邮政设施不能满足邮政普遍服务要求的" "" "扩建或者重建"
theorem rule_1dd78c77459d_11 (f : Key → Fact) :
    evaluate check_1dd78c77459d_11 f = .opposed ↔ Opposed check_1dd78c77459d_11 f :=
  opposed_iff _ _
example : probes check_1dd78c77459d_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第二十七条（节选）　单位以信箱为名址的，邮政企业应当报省邮政管理部门备案。
条件义务
-/
def check_1dd78c77459d_27 : Clause := .duty "单位以信箱为名址的" "邮政企业" "报省邮政管理部门备案"
theorem rule_1dd78c77459d_27 (f : Key → Fact) :
    evaluate check_1dd78c77459d_27 f = .opposed ↔ Opposed check_1dd78c77459d_27 f :=
  opposed_iff _ _
example : probes check_1dd78c77459d_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第十条（节选）　受理举报的单位应当即时查处违法行为，并将处理结果告知举报人。
并列义务
-/
def check_dfa9e110d150_10 : Clause := .both "受理举报的单位" "即时查处违法行为" "将处理结果告知举报人"
theorem rule_dfa9e110d150_10 (f : Key → Fact) :
    evaluate check_dfa9e110d150_10 f = .opposed ↔ Opposed check_dfa9e110d150_10 f :=
  opposed_iff _ _
example : probes check_dfa9e110d150_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第二十六条（节选）　外国人在本省行政区域内对农业农村主管部门管理的重点保护野生植物进行野外考察的，应当经省农业农村主管部门批准。
条件义务
-/
def check_dfa9e110d150_26 : Clause := .duty "外国人在本省行政区域内对农业农村主管部门管理的重点保护野生植物进行野外考察的" "" "经省农业农村主管部门批准"
theorem rule_dfa9e110d150_26 (f : Key → Fact) :
    evaluate check_dfa9e110d150_26 f = .opposed ↔ Opposed check_dfa9e110d150_26 f :=
  opposed_iff _ _
example : probes check_dfa9e110d150_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十四条（节选）　因震情形势变化和经济社会的发展确需修改防震减灾规划的，应当按照原审批程序报送审批。
条件义务
-/
def check_0e4ea36d8450_14 : Clause := .duty "因震情形势变化和经济社会的发展确需修改防震减灾规划的" "" "按照原审批程序报送审批"
theorem rule_0e4ea36d8450_14 (f : Key → Fact) :
    evaluate check_0e4ea36d8450_14 f = .opposed ↔ Opposed check_0e4ea36d8450_14 f :=
  opposed_iff _ _
example : probes check_0e4ea36d8450_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十六条（节选）　建设单位应当将有关建设情况报所在地地震工作主管部门备案，并接受地震工作主管部门的业务指导。
并列义务
-/
def check_0e4ea36d8450_16 : Clause := .both "建设单位" "将有关建设情况报所在地地震工作主管部门备案" "接受地震工作主管部门的业务指导"
theorem rule_0e4ea36d8450_16 (f : Key → Fact) :
    evaluate check_0e4ea36d8450_16 f = .opposed ↔ Opposed check_0e4ea36d8450_16 f :=
  opposed_iff _ _
example : probes check_0e4ea36d8450_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第十八条（节选）　专用地震监测台网确需中止或者终止的，应当报省地震工作主管部门备案。
条件义务
-/
def check_0e4ea36d8450_18 : Clause := .duty "专用地震监测台网确需中止或者终止的" "" "报省地震工作主管部门备案"
theorem rule_0e4ea36d8450_18 (f : Key → Fact) :
    evaluate check_0e4ea36d8450_18 f = .opposed ↔ Opposed check_0e4ea36d8450_18 f :=
  opposed_iff _ _
example : probes check_0e4ea36d8450_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第四十三条（节选）　设计单位应当按照抗震设防要求和工程建设强制性标准进行抗震设计，并对抗震设计的质量以及出具的施工图设计文件的准确性负责。
并列义务
-/
def check_0e4ea36d8450_43 : Clause := .both "设计单位" "按照抗震设防要求和工程建设强制性标准进行抗震设计" "对抗震设计的质量以及出具的施工图设计文件的准确性负责"
theorem rule_0e4ea36d8450_43 (f : Key → Fact) :
    evaluate check_0e4ea36d8450_43 f = .opposed ↔ Opposed check_0e4ea36d8450_43 f :=
  opposed_iff _ _
example : probes check_0e4ea36d8450_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第七十二条（节选）　审计机关应当加强对地震应急救援、地震灾后过渡性安置和恢复重建的资金、物资的筹集、分配、拨付、使用的审计，并及时公布审计结果。
并列义务
-/
def check_0e4ea36d8450_72 : Clause := .both "审计机关" "加强对地震应急救援、地震灾后过渡性安置和恢复重建的资金、物资的筹集、分配、拨付、使用的审计" "及时公布审计结果"
theorem rule_0e4ea36d8450_72 (f : Key → Fact) :
    evaluate check_0e4ea36d8450_72 f = .opposed ↔ Opposed check_0e4ea36d8450_72 f :=
  opposed_iff _ _
example : probes check_0e4ea36d8450_72 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第三十条（节选）　实行区域性整体保护涉及非物质文化遗产集中地村镇或者街区空间规划的，应当由当地城乡规划主管部门依据相关法规制定专项保护规划。
条件义务
-/
def check_cd97ca87bbe7_30 : Clause := .duty "实行区域性整体保护涉及非物质文化遗产集中地村镇或者街区空间规划的" "" "由当地城乡规划主管部门依据相关法规制定专项保护规划"
theorem rule_cd97ca87bbe7_30 (f : Key → Fact) :
    evaluate check_cd97ca87bbe7_30 f = .opposed ↔ Opposed check_cd97ca87bbe7_30 f :=
  opposed_iff _ _
example : probes check_cd97ca87bbe7_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第十四条（节选）　风景名胜区详细规划确需修改的，应当报原审批机关批准。
条件义务
-/
def check_d47ff023e80b_14 : Clause := .duty "风景名胜区详细规划确需修改的" "" "报原审批机关批准"
theorem rule_d47ff023e80b_14 (f : Key → Fact) :
    evaluate check_d47ff023e80b_14 f = .opposed ↔ Opposed check_d47ff023e80b_14 f :=
  opposed_iff _ _
example : probes check_d47ff023e80b_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd22ec57a55
原文节选
第十五条（节选）　风景名胜区规划未经批准的，不得在风景名胜区内进行各类建设活动。
条件禁止
-/
def check_d47ff023e80b_15 : Clause := .ban "风景名胜区规划未经批准的" "" "在风景名胜区内进行各类建设活动"
theorem rule_d47ff023e80b_15 (f : Key → Fact) :
    evaluate check_d47ff023e80b_15 f = .opposed ↔ Opposed check_d47ff023e80b_15 f :=
  opposed_iff _ _
example : probes check_d47ff023e80b_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第十八条（节选）　食品小作坊停业、歇业三个月以上的，应当在恢复生产前十日内向所在地县（市、区）市场监督管理部门报告。
条件义务
-/
def check_24bcf4fbd2f5_18 : Clause := .duty "食品小作坊停业、歇业三个月以上的" "" "在恢复生产前十日内向所在地县（市、区）市场监督管理部门报告"
theorem rule_24bcf4fbd2f5_18 (f : Key → Fact) :
    evaluate check_24bcf4fbd2f5_18 f = .opposed ↔ Opposed check_24bcf4fbd2f5_18 f :=
  opposed_iff _ _
example : probes check_24bcf4fbd2f5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第二十九条（节选）　小餐饮停业或者歇业三个月以上的，应当在恢复营业前十日内向所在地县（市、区）市场监督管理部门报告。
条件义务
-/
def check_24bcf4fbd2f5_29 : Clause := .duty "小餐饮停业或者歇业三个月以上的" "" "在恢复营业前十日内向所在地县（市、区）市场监督管理部门报告"
theorem rule_24bcf4fbd2f5_29 (f : Key → Fact) :
    evaluate check_24bcf4fbd2f5_29 f = .opposed ↔ Opposed check_24bcf4fbd2f5_29 f :=
  opposed_iff _ _
example : probes check_24bcf4fbd2f5_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第三十六条（节选）　县（市、区）人民政府应当将食品小作坊、小餐饮和食品摊贩的监督管理纳入本行政区域食品安全年度监督管理计划，并组织实施。
并列义务
-/
def check_24bcf4fbd2f5_36 : Clause := .both "县（市、区）人民政府" "将食品小作坊、小餐饮和食品摊贩的监督管理纳入本行政区域食品安全年度监督管理计划" "组织实施"
theorem rule_24bcf4fbd2f5_36 (f : Key → Fact) :
    evaluate check_24bcf4fbd2f5_36 f = .opposed ↔ Opposed check_24bcf4fbd2f5_36 f :=
  opposed_iff _ _
example : probes check_24bcf4fbd2f5_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第四十三条（节选）　发生食品安全事故的，县级以上人民政府及其有关部门应当按照法律、法规以及食品安全事故应急预案的规定进行调查、处置。
条件义务
-/
def check_24bcf4fbd2f5_43 : Clause := .duty "发生食品安全事故的" "县级以上人民政府及其有关部门" "按照法律、法规以及食品安全事故应急预案的规定进行调查、处置"
theorem rule_24bcf4fbd2f5_43 (f : Key → Fact) :
    evaluate check_24bcf4fbd2f5_43 f = .opposed ↔ Opposed check_24bcf4fbd2f5_43 f :=
  opposed_iff _ _
example : probes check_24bcf4fbd2f5_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十条（节选）　发生可能影响本行政区域内水碘含量变化等特殊情况的，应当及时开展监测评估。
条件义务
-/
def check_3dbf31db2e1d_20 : Clause := .duty "发生可能影响本行政区域内水碘含量变化等特殊情况的" "" "及时开展监测评估"
theorem rule_3dbf31db2e1d_20 (f : Key → Fact) :
    evaluate check_3dbf31db2e1d_20 f = .opposed ↔ Opposed check_3dbf31db2e1d_20 f :=
  opposed_iff _ _
example : probes check_3dbf31db2e1d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第十八条（节选）　饮用水水源和饮用水水源保护区确需调整的，应当按照饮用水水源确定和饮用水水源保护区划定的程序进行。
条件义务
-/
def check_0d6822fc71dd_18 : Clause := .duty "饮用水水源和饮用水水源保护区确需调整的" "" "按照饮用水水源确定和饮用水水源保护区划定的程序进行"
theorem rule_0d6822fc71dd_18 (f : Key → Fact) :
    evaluate check_0d6822fc71dd_18 f = .opposed ↔ Opposed check_0d6822fc71dd_18 f :=
  opposed_iff _ _
example : probes check_0d6822fc71dd_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第三十五条（节选）　发现生态环境违法行为的，应当及时制止和查处。
条件义务
-/
def check_0d6822fc71dd_35 : Clause := .duty "发现生态环境违法行为的" "" "及时制止和查处"
theorem rule_0d6822fc71dd_35 (f : Key → Fact) :
    evaluate check_0d6822fc71dd_35 f = .opposed ↔ Opposed check_0d6822fc71dd_35 f :=
  opposed_iff _ _
example : probes check_0d6822fc71dd_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十四条（节选）　从事高新技术产业的企业需要在境外设立机构的，各级人民政府以及有关单位应当予以支持和帮助。
条件义务
-/
def check_28b65dc24aef_14 : Clause := .duty "从事高新技术产业的企业需要在境外设立机构的" "各级人民政府以及有关单位" "予以支持和帮助"
theorem rule_28b65dc24aef_14 (f : Key → Fact) :
    evaluate check_28b65dc24aef_14 f = .opposed ↔ Opposed check_28b65dc24aef_14 f :=
  opposed_iff _ _
example : probes check_28b65dc24aef_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十三条（节选）　公安部门对符合政府引进人才条件的，应当予以办理。
条件义务
-/
def check_28b65dc24aef_33 : Clause := .duty "公安部门对符合政府引进人才条件的" "" "予以办理"
theorem rule_28b65dc24aef_33 (f : Key → Fact) :
    evaluate check_28b65dc24aef_33 f = .opposed ↔ Opposed check_28b65dc24aef_33 f :=
  opposed_iff _ _
example : probes check_28b65dc24aef_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
