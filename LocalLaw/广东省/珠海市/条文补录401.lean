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

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第三十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_4bf95396d49a_34 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_4bf95396d49a_34 (f : Key → Fact) :
    evaluate check_4bf95396d49a_34 f = .opposed ↔ Opposed check_4bf95396d49a_34 f :=
  opposed_iff _ _
example : probes check_4bf95396d49a_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第五十二条（节选）　广东省人民代表大会常务委员会批准设区的市法规附修改意见的，市人民代表大会常务委员会应当按照修改意见修改后公布实施。
条件义务
-/
def check_4bf95396d49a_52 : Clause := .duty "广东省人民代表大会常务委员会批准设区的市法规附修改意见的" "市人民代表大会常务委员会" "按照修改意见修改后公布实施"
theorem rule_4bf95396d49a_52 (f : Key → Fact) :
    evaluate check_4bf95396d49a_52 f = .opposed ↔ Opposed check_4bf95396d49a_52 f :=
  opposed_iff _ _
example : probes check_4bf95396d49a_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第六十四条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_4bf95396d49a_64 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_4bf95396d49a_64 (f : Key → Fact) :
    evaluate check_4bf95396d49a_64 f = .opposed ↔ Opposed check_4bf95396d49a_64 f :=
  opposed_iff _ _
example : probes check_4bf95396d49a_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6
原文节选
第二十条（节选）　经营者在市场内固定经营的，应当与市场开办者签订入场经营书面协议。
条件义务
-/
def check_301cf70e3713_20 : Clause := .duty "经营者在市场内固定经营的" "" "与市场开办者签订入场经营书面协议"
theorem rule_301cf70e3713_20 (f : Key → Fact) :
    evaluate check_301cf70e3713_20 f = .opposed ↔ Opposed check_301cf70e3713_20 f :=
  opposed_iff _ _
example : probes check_301cf70e3713_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十二条（节选）　无资料或者资料不符现状的，建设单位应当及时告知市市政主管部门。
条件义务
-/
def check_e5f1db6603dc_12 : Clause := .duty "无资料或者资料不符现状的" "建设单位" "及时告知市市政主管部门"
theorem rule_e5f1db6603dc_12 (f : Key → Fact) :
    evaluate check_e5f1db6603dc_12 f = .opposed ↔ Opposed check_e5f1db6603dc_12 f :=
  opposed_iff _ _
example : probes check_e5f1db6603dc_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十四条（节选）　未经验收或者验收不合格的，不得组织竣工验收。
条件禁止
-/
def check_e5f1db6603dc_14 : Clause := .ban "未经验收或者验收不合格的" "" "组织竣工验收"
theorem rule_e5f1db6603dc_14 (f : Key → Fact) :
    evaluate check_e5f1db6603dc_14 f = .opposed ↔ Opposed check_e5f1db6603dc_14 f :=
  opposed_iff _ _
example : probes check_e5f1db6603dc_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十八条（节选）　因特殊情况需要开挖敷设管线的，应当按有关规定报市人民政府批准。
条件义务
-/
def check_e5f1db6603dc_18 : Clause := .duty "因特殊情况需要开挖敷设管线的" "" "按有关规定报市人民政府批准"
theorem rule_e5f1db6603dc_18 (f : Key → Fact) :
    evaluate check_e5f1db6603dc_18 f = .opposed ↔ Opposed check_e5f1db6603dc_18 f :=
  opposed_iff _ _
example : probes check_e5f1db6603dc_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第二十六条（节选）　可能对其他管线或者市政、绿化、建筑物及构筑物等设施造成影响的，应当采取相应的保护措施并及时通知有关单位派员到场监督。
条件义务
-/
def check_e5f1db6603dc_26 : Clause := .duty "可能对其他管线或者市政、绿化、建筑物及构筑物等设施造成影响的" "" "采取相应的保护措施并及时通知有关单位派员到场监督"
theorem rule_e5f1db6603dc_26 (f : Key → Fact) :
    evaluate check_e5f1db6603dc_26 f = .opposed ↔ Opposed check_e5f1db6603dc_26 f :=
  opposed_iff _ _
example : probes check_e5f1db6603dc_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第三十二条（节选）　地下管线及其附属设施破损、老化、缺失的，应当及时修复。
条件义务
-/
def check_e5f1db6603dc_32 : Clause := .duty "地下管线及其附属设施破损、老化、缺失的" "" "及时修复"
theorem rule_e5f1db6603dc_32 (f : Key → Fact) :
    evaluate check_e5f1db6603dc_32 f = .opposed ↔ Opposed check_e5f1db6603dc_32 f :=
  opposed_iff _ _
example : probes check_e5f1db6603dc_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第三十五条（节选）　确需迁移、变更或者废弃的，必须经规划主管部门批准。
条件义务
-/
def check_e5f1db6603dc_35 : Clause := .duty "确需迁移、变更或者废弃的" "" "经规划主管部门批准"
theorem rule_e5f1db6603dc_35 (f : Key → Fact) :
    evaluate check_e5f1db6603dc_35 f = .opposed ↔ Opposed check_e5f1db6603dc_35 f :=
  opposed_iff _ _
example : probes check_e5f1db6603dc_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第十三条（节选）　申请材料不齐全或者不符合法定形式的，公安机关应当当场或者在五日内一次告知申请人需要补正的全部内容。
条件义务
-/
def check_c0a529df17ad_13 : Clause := .duty "申请材料不齐全或者不符合法定形式的" "公安机关" "当场或者在五日内一次告知申请人需要补正的全部内容"
theorem rule_c0a529df17ad_13 (f : Key → Fact) :
    evaluate check_c0a529df17ad_13 f = .opposed ↔ Opposed check_c0a529df17ad_13 f :=
  opposed_iff _ _
example : probes check_c0a529df17ad_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第十九条（节选）　律师询问刑事案件是否已侦查终结并移送审查起诉或者已决定提起公诉的，侦查机关、公诉机关应当如实告知。
条件义务
-/
def check_13467acd212a_19 : Clause := .duty "律师询问刑事案件是否已侦查终结并移送审查起诉或者已决定提起公诉的" "侦查机关、公诉机关" "如实告知"
theorem rule_13467acd212a_19 (f : Key → Fact) :
    evaluate check_13467acd212a_19 f = .opposed ↔ Opposed check_13467acd212a_19 f :=
  opposed_iff _ _
example : probes check_13467acd212a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第十一条（节选）　拥有两宗以上房地产的，当事人应当分宗申请登记。
条件义务
-/
def check_449cd5692bdf_11 : Clause := .duty "拥有两宗以上房地产的" "当事人" "分宗申请登记"
theorem rule_449cd5692bdf_11 (f : Key → Fact) :
    evaluate check_449cd5692bdf_11 f = .opposed ↔ Opposed check_449cd5692bdf_11 f :=
  opposed_iff _ _
example : probes check_449cd5692bdf_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第十九条（节选）　房地产登记卡需要涂改的，必须加盖登记机构的核对章。
条件义务
-/
def check_449cd5692bdf_19 : Clause := .duty "房地产登记卡需要涂改的" "" "加盖登记机构的核对章"
theorem rule_449cd5692bdf_19 (f : Key → Fact) :
    evaluate check_449cd5692bdf_19 f = .opposed ↔ Opposed check_449cd5692bdf_19 f :=
  opposed_iff _ _
example : probes check_449cd5692bdf_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第七条（节选）　法定执收单位依法委托其他单位征收或者收取的，应当将委托协议书送本级财政部门备案。
条件义务
-/
def check_020f70037f84_7 : Clause := .duty "法定执收单位依法委托其他单位征收或者收取的" "" "将委托协议书送本级财政部门备案"
theorem rule_020f70037f84_7 (f : Key → Fact) :
    evaluate check_020f70037f84_7 f = .opposed ↔ Opposed check_020f70037f84_7 f :=
  opposed_iff _ _
example : probes check_020f70037f84_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市服务业环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa
原文节选
第二十条（节选）　服务项目配套建设的环境保护设施未经验收或者验收不合格的，不得投入正式生产、经营、使用。
条件禁止
-/
def check_6fe909cd165b_20 : Clause := .ban "服务项目配套建设的环境保护设施未经验收或者验收不合格的" "" "投入正式生产、经营、使用"
theorem rule_6fe909cd165b_20 (f : Key → Fact) :
    evaluate check_6fe909cd165b_20 f = .opposed ↔ Opposed check_6fe909cd165b_20 f :=
  opposed_iff _ _
example : probes check_6fe909cd165b_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第二十一条（节选）　产权变动单位应当妥善保管原单位的档案、文件及其检索工具，并在清算结束时按规定做好移交工作。
并列义务
-/
def check_fe9a5c343e04_21 : Clause := .both "产权变动单位" "妥善保管原单位的档案、文件及其检索工具" "在清算结束时按规定做好移交工作"
theorem rule_fe9a5c343e04_21 (f : Key → Fact) :
    evaluate check_fe9a5c343e04_21 f = .opposed ↔ Opposed check_fe9a5c343e04_21 f :=
  opposed_iff _ _
example : probes check_fe9a5c343e04_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91
原文节选
第三十二条（节选）　博物馆、图书馆、纪念馆及其他机构依法管理的文物、图书等具有档案性质的，管理单位应当将目录及其变动情况抄送同级档案馆。
条件义务
-/
def check_fe9a5c343e04_32 : Clause := .duty "博物馆、图书馆、纪念馆及其他机构依法管理的文物、图书等具有档案性质的" "管理单位" "将目录及其变动情况抄送同级档案馆"
theorem rule_fe9a5c343e04_32 (f : Key → Fact) :
    evaluate check_fe9a5c343e04_32 f = .opposed ↔ Opposed check_fe9a5c343e04_32 f :=
  opposed_iff _ _
example : probes check_fe9a5c343e04_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十四条（节选）　在港区水域进行施工活动的，应当经珠海海事部门审核同意。
条件义务
-/
def check_4ad8bd349c7e_14 : Clause := .duty "在港区水域进行施工活动的" "" "经珠海海事部门审核同意"
theorem rule_4ad8bd349c7e_14 (f : Key → Fact) :
    evaluate check_4ad8bd349c7e_14 f = .opposed ↔ Opposed check_4ad8bd349c7e_14 f :=
  opposed_iff _ _
example : probes check_4ad8bd349c7e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第十八条（节选）　在规划港区内进行建设的，应当经港口主管部门及其他有关部门批准。
条件义务
-/
def check_4ad8bd349c7e_18 : Clause := .duty "在规划港区内进行建设的" "" "经港口主管部门及其他有关部门批准"
theorem rule_4ad8bd349c7e_18 (f : Key → Fact) :
    evaluate check_4ad8bd349c7e_18 f = .opposed ↔ Opposed check_4ad8bd349c7e_18 f :=
  opposed_iff _ _
example : probes check_4ad8bd349c7e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第二十条（节选）　到港或者在过驳作业区的船舶需进行清舱或者洗舱作业的，应当在作业前向主管部门报告。
条件义务
-/
def check_0624062ffdf0_20 : Clause := .duty "到港或者在过驳作业区的船舶需进行清舱或者洗舱作业的" "" "在作业前向主管部门报告"
theorem rule_0624062ffdf0_20 (f : Key → Fact) :
    evaluate check_0624062ffdf0_20 f = .opposed ↔ Opposed check_0624062ffdf0_20 f :=
  opposed_iff _ _
example : probes check_0624062ffdf0_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第三十二条（节选）　接收单位应当按照规定处理船舶污染物，并将接收和处理情况定期向港口行政主管部门报告。
并列义务
-/
def check_0624062ffdf0_32 : Clause := .both "接收单位" "按照规定处理船舶污染物" "将接收和处理情况定期向港口行政主管部门报告"
theorem rule_0624062ffdf0_32 (f : Key → Fact) :
    evaluate check_0624062ffdf0_32 f = .opposed ↔ Opposed check_0624062ffdf0_32 f :=
  opposed_iff _ _
example : probes check_0624062ffdf0_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
