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

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第九条（节选）　决定接受辞职的，应当报市人民代表大会下次会议备案。
条件义务
-/
def check_64dc60b689b6_9 : Clause := .duty "决定接受辞职的" "" "报市人民代表大会下次会议备案"
theorem rule_64dc60b689b6_9 (f : Key → Fact) :
    evaluate check_64dc60b689b6_9 f = .opposed ↔ Opposed check_64dc60b689b6_9 f :=
  opposed_iff _ _
example : probes check_64dc60b689b6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第十九条（节选）　因病或者其他特殊原因不能列席会议的，必须向所列席的代表团请假。
条件义务
-/
def check_f5f90def05f0_19 : Clause := .duty "因病或者其他特殊原因不能列席会议的" "" "向所列席的代表团请假"
theorem rule_f5f90def05f0_19 (f : Key → Fact) :
    evaluate check_f5f90def05f0_19 f = .opposed ↔ Opposed check_f5f90def05f0_19 f :=
  opposed_iff _ _
example : probes check_f5f90def05f0_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十一条（节选）　在会议期间提出的，必须在会议规定的议案截止时间以前。
条件义务
-/
def check_f5f90def05f0_21 : Clause := .duty "在会议期间提出的" "" "在会议规定的议案截止时间以前"
theorem rule_f5f90def05f0_21 (f : Key → Fact) :
    evaluate check_f5f90def05f0_21 f = .opposed ↔ Opposed check_f5f90def05f0_21 f :=
  opposed_iff _ _
example : probes check_f5f90def05f0_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第十二条（节选）　凡在本市城区和县（市）人民政府所在地修建民用建筑的，必须按照国家和省相关标准和要求修建战时可用于防空的地下室。
条件义务
-/
def check_905357760079_12 : Clause := .duty "凡在本市城区和县（市）人民政府所在地修建民用建筑的" "" "按照国家和省相关标准和要求修建战时可用于防空的地下室"
theorem rule_905357760079_12 (f : Key → Fact) :
    evaluate check_905357760079_12 f = .opposed ↔ Opposed check_905357760079_12 f :=
  opposed_iff _ _
example : probes check_905357760079_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第八条（节选）　未列入房屋征收专项计划的，不得组织实施房屋征收。
条件禁止
-/
def check_8504fb5c92d5_8 : Clause := .ban "未列入房屋征收专项计划的" "" "组织实施房屋征收"
theorem rule_8504fb5c92d5_8 (f : Key → Fact) :
    evaluate check_8504fb5c92d5_8 f = .opposed ↔ Opposed check_8504fb5c92d5_8 f :=
  opposed_iff _ _
example : probes check_8504fb5c92d5_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第十九条（节选）　与房屋征收当事人有利害关系的，应当回避。
条件义务
-/
def check_8504fb5c92d5_19 : Clause := .duty "与房屋征收当事人有利害关系的" "" "回避"
theorem rule_8504fb5c92d5_19 (f : Key → Fact) :
    evaluate check_8504fb5c92d5_19 f = .opposed ↔ Opposed check_8504fb5c92d5_19 f :=
  opposed_iff _ _
example : probes check_8504fb5c92d5_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十六条（节选）　房屋征收部门与被征收人无法取得联系的，应当按照相关法律的规定公告处理。
条件义务
-/
def check_8504fb5c92d5_56 : Clause := .duty "房屋征收部门与被征收人无法取得联系的" "" "按照相关法律的规定公告处理"
theorem rule_8504fb5c92d5_56 (f : Key → Fact) :
    evaluate check_8504fb5c92d5_56 f = .opposed ↔ Opposed check_8504fb5c92d5_56 f :=
  opposed_iff _ _
example : probes check_8504fb5c92d5_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五十八条（节选）　被征收人凭征收补偿协议或者补偿决定向公安、邮政、电信、公用事业、教育等部门或者单位办理户口迁移、电话迁移、停水、停电、停热、停气以及转学等手续的，相关部门或者单位应当依法按照有关规定办理。
条件义务
-/
def check_8504fb5c92d5_58 : Clause := .duty "被征收人凭征收补偿协议或者补偿决定向公安、邮政、电信、公用事业、教育等部门或者单位办理户口迁移、电话迁移、停水、停电、停热、停气以及转学等手续的" "相关部门或者单位" "依法按照有关规定办理"
theorem rule_8504fb5c92d5_58 (f : Key → Fact) :
    evaluate check_8504fb5c92d5_58 f = .opposed ↔ Opposed check_8504fb5c92d5_58 f :=
  opposed_iff _ _
example : probes check_8504fb5c92d5_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_e18200e5f990_26 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_e18200e5f990_26 (f : Key → Fact) :
    evaluate check_e18200e5f990_26 f = .opposed ↔ Opposed check_e18200e5f990_26 f :=
  opposed_iff _ _
example : probes check_e18200e5f990_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第三十二条（节选）　法规案有关问题存在重大分歧或者涉及利益关系重大调整的，应当召开听证会。
条件义务
-/
def check_e18200e5f990_32 : Clause := .duty "法规案有关问题存在重大分歧或者涉及利益关系重大调整的" "" "召开听证会"
theorem rule_e18200e5f990_32 (f : Key → Fact) :
    evaluate check_e18200e5f990_32 f = .opposed ↔ Opposed check_e18200e5f990_32 f :=
  opposed_iff _ _
example : probes check_e18200e5f990_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十二条（节选）　地方性法规实施满两年的，法规实施机关应当将法规实施情况书面报送有关的专门委员会、常务委员会工作机构。
条件义务
-/
def check_e18200e5f990_62 : Clause := .duty "地方性法规实施满两年的" "法规实施机关" "将法规实施情况书面报送有关的专门委员会、常务委员会工作机构"
theorem rule_e18200e5f990_62 (f : Key → Fact) :
    evaluate check_e18200e5f990_62 f = .opposed ↔ Opposed check_e18200e5f990_62 f :=
  opposed_iff _ _
example : probes check_e18200e5f990_62 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十五条（节选）　地方性法规部分条文被修改的，必须公布新的法规文本。
条件义务
-/
def check_e18200e5f990_65 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的法规文本"
theorem rule_e18200e5f990_65 (f : Key → Fact) :
    evaluate check_e18200e5f990_65 f = .opposed ↔ Opposed check_e18200e5f990_65 f :=
  opposed_iff _ _
example : probes check_e18200e5f990_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十四条（节选）　建设单位应当按照供热方案设计施工，并在工程开工前与供热经营企业签订入网协议。
并列义务
-/
def check_2e87e7ba3a0c_14 : Clause := .both "建设单位" "按照供热方案设计施工" "在工程开工前与供热经营企业签订入网协议"
theorem rule_2e87e7ba3a0c_14 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_14 f = .opposed ↔ Opposed check_2e87e7ba3a0c_14 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十六条（节选）　供热设施未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_2e87e7ba3a0c_16 : Clause := .ban "供热设施未经验收或者验收不合格的" "" "交付使用"
theorem rule_2e87e7ba3a0c_16 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_16 f = .opposed ↔ Opposed check_2e87e7ba3a0c_16 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第二十二条（节选）　供热经营企业发生分立、合并、名称变更、法定代表人变更等情形的，应当到市供热主管部门办理供热经营许可证变更手续。
条件义务
-/
def check_2e87e7ba3a0c_22 : Clause := .duty "供热经营企业发生分立、合并、名称变更、法定代表人变更等情形的" "" "到市供热主管部门办理供热经营许可证变更手续"
theorem rule_2e87e7ba3a0c_22 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_22 f = .opposed ↔ Opposed check_2e87e7ba3a0c_22 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第二十八条（节选）　擅自推迟供热、中途或者提前停热的，应当在供热期结束后2个月内按日向热用户双倍退还热费。
条件义务
-/
def check_2e87e7ba3a0c_28 : Clause := .duty "擅自推迟供热、中途或者提前停热的" "" "在供热期结束后2个月内按日向热用户双倍退还热费"
theorem rule_2e87e7ba3a0c_28 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_28 f = .opposed ↔ Opposed check_2e87e7ba3a0c_28 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第三十五条（节选）　逾期未交纳热费的，供热经营企业应当向热用户进行催缴。
条件义务
-/
def check_2e87e7ba3a0c_35 : Clause := .duty "逾期未交纳热费的" "供热经营企业" "向热用户进行催缴"
theorem rule_2e87e7ba3a0c_35 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_35 f = .opposed ↔ Opposed check_2e87e7ba3a0c_35 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第四十七条（节选）　供热设施抢修造成停止供热八小时以上的，应当通知热用户。
条件义务
-/
def check_2e87e7ba3a0c_47 : Clause := .duty "供热设施抢修造成停止供热八小时以上的" "" "通知热用户"
theorem rule_2e87e7ba3a0c_47 (f : Key → Fact) :
    evaluate check_2e87e7ba3a0c_47 f = .opposed ↔ Opposed check_2e87e7ba3a0c_47 f :=
  opposed_iff _ _
example : probes check_2e87e7ba3a0c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第十四条（节选）　公安机关发现或者接到举报有饲养大型犬或者烈性犬的，应当立即派出警力捕捉或者捕杀。
条件义务
-/
def check_c3481f729050_14 : Clause := .duty "公安机关发现或者接到举报有饲养大型犬或者烈性犬的" "" "立即派出警力捕捉或者捕杀"
theorem rule_c3481f729050_14 (f : Key → Fact) :
    evaluate check_c3481f729050_14 f = .opposed ↔ Opposed check_c3481f729050_14 f :=
  opposed_iff _ _
example : probes check_c3481f729050_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497
原文节选
第二十条（节选）　公安机关在接到举报后依法进入公民住所检查的，应当按照《中华人民共和国治安管理处罚法》第八十七条的规定出示公安行政主管部门依法开具的检查证明文件。
条件义务
-/
def check_c3481f729050_20 : Clause := .duty "公安机关在接到举报后依法进入公民住所检查的" "" "按照《中华人民共和国治安管理处罚法》第八十七条的规定出示公安行政主管部门依法开具的检查证明文件"
theorem rule_c3481f729050_20 (f : Key → Fact) :
    evaluate check_c3481f729050_20 f = .opposed ↔ Opposed check_c3481f729050_20 f :=
  opposed_iff _ _
example : probes check_c3481f729050_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第十五条（节选）　未按规定参加年度审验或者审验不合格的，不得从事客运出租汽车经营活动。
条件禁止
-/
def check_0c7313950453_15 : Clause := .ban "未按规定参加年度审验或者审验不合格的" "" "从事客运出租汽车经营活动"
theorem rule_0c7313950453_15 (f : Key → Fact) :
    evaluate check_0c7313950453_15 f = .opposed ↔ Opposed check_0c7313950453_15 f :=
  opposed_iff _ _
example : probes check_0c7313950453_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第十九条（节选）　凡需要变更、新增拆改部位的，必须到原批准机关重新办理批准手续。
条件义务
-/
def check_2b4bde82e44b_19 : Clause := .duty "凡需要变更、新增拆改部位的" "" "到原批准机关重新办理批准手续"
theorem rule_2b4bde82e44b_19 (f : Key → Fact) :
    evaluate check_2b4bde82e44b_19 f = .opposed ↔ Opposed check_2b4bde82e44b_19 f :=
  opposed_iff _ _
example : probes check_2b4bde82e44b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第二十条（节选）　房屋拆改工程竣工验收不合格的，申请人应当按照验收部门提出的意见进行整改。
条件义务
-/
def check_2b4bde82e44b_20 : Clause := .duty "房屋拆改工程竣工验收不合格的" "申请人" "按照验收部门提出的意见进行整改"
theorem rule_2b4bde82e44b_20 (f : Key → Fact) :
    evaluate check_2b4bde82e44b_20 f = .opposed ↔ Opposed check_2b4bde82e44b_20 f :=
  opposed_iff _ _
example : probes check_2b4bde82e44b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第二十一条（节选）　实施装饰装修施工活动的，必须保证房屋的整体结构安全。
条件义务
-/
def check_2b4bde82e44b_21 : Clause := .duty "实施装饰装修施工活动的" "" "保证房屋的整体结构安全"
theorem rule_2b4bde82e44b_21 (f : Key → Fact) :
    evaluate check_2b4bde82e44b_21 f = .opposed ↔ Opposed check_2b4bde82e44b_21 f :=
  opposed_iff _ _
example : probes check_2b4bde82e44b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第二十四条（节选）　超过设计使用年限的房屋继续使用的，必须进行房屋安全鉴定。
条件义务
-/
def check_2b4bde82e44b_24 : Clause := .duty "超过设计使用年限的房屋继续使用的" "" "进行房屋安全鉴定"
theorem rule_2b4bde82e44b_24 (f : Key → Fact) :
    evaluate check_2b4bde82e44b_24 f = .opposed ↔ Opposed check_2b4bde82e44b_24 f :=
  opposed_iff _ _
example : probes check_2b4bde82e44b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b
原文节选
第二十六条（节选）　承重墙、剪力墙、梁、柱、楼板、基础等结构构件出现危及房屋安全迹象的和发生自然灾害、火灾、爆炸等意外事故影响房屋安全的，必须进行房屋安全鉴定。
条件义务
-/
def check_2b4bde82e44b_26 : Clause := .duty "承重墙、剪力墙、梁、柱、楼板、基础等结构构件出现危及房屋安全迹象的和发生自然灾害、火灾、爆炸等意外事故影响房屋安全的" "" "进行房屋安全鉴定"
theorem rule_2b4bde82e44b_26 (f : Key → Fact) :
    evaluate check_2b4bde82e44b_26 f = .opposed ↔ Opposed check_2b4bde82e44b_26 f :=
  opposed_iff _ _
example : probes check_2b4bde82e44b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第十二条（节选）　工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗地有两个以上意向用地者的，应当以招标、拍卖或者挂牌方式出让。
条件义务
-/
def check_a7efacf4f037_12 : Clause := .duty "工业、商业、旅游、娱乐和商品住宅等经营性用地以及同一宗地有两个以上意向用地者的" "" "以招标、拍卖或者挂牌方式出让"
theorem rule_a7efacf4f037_12 (f : Key → Fact) :
    evaluate check_a7efacf4f037_12 f = .opposed ↔ Opposed check_a7efacf4f037_12 f :=
  opposed_iff _ _
example : probes check_a7efacf4f037_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第十三条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_0ecadfda04d0_13 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_0ecadfda04d0_13 (f : Key → Fact) :
    evaluate check_0ecadfda04d0_13 f = .opposed ↔ Opposed check_0ecadfda04d0_13 f :=
  opposed_iff _ _
example : probes check_0ecadfda04d0_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第三十九条（节选）　自建排水设施的，应当符合城市排水设施专项规划。
条件义务
-/
def check_0ecadfda04d0_39 : Clause := .duty "自建排水设施的" "" "符合城市排水设施专项规划"
theorem rule_0ecadfda04d0_39 (f : Key → Fact) :
    evaluate check_0ecadfda04d0_39 f = .opposed ↔ Opposed check_0ecadfda04d0_39 f :=
  opposed_iff _ _
example : probes check_0ecadfda04d0_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第四十条（节选）　排水户需要向城市排水管网及其附属设施排水的，应当持规划许可证等有关材料向市政设施行政主管部门申请办理城市排水许可证。
条件义务
-/
def check_0ecadfda04d0_40 : Clause := .duty "排水户需要向城市排水管网及其附属设施排水的" "" "持规划许可证等有关材料向市政设施行政主管部门申请办理城市排水许可证"
theorem rule_0ecadfda04d0_40 (f : Key → Fact) :
    evaluate check_0ecadfda04d0_40 f = .opposed ↔ Opposed check_0ecadfda04d0_40 f :=
  opposed_iff _ _
example : probes check_0ecadfda04d0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第四十二条（节选）　需要使用污水处理管线或者雨污合流管线排水的，应当按照规定缴纳污水处理费。
条件义务
-/
def check_0ecadfda04d0_42 : Clause := .duty "需要使用污水处理管线或者雨污合流管线排水的" "" "按照规定缴纳污水处理费"
theorem rule_0ecadfda04d0_42 (f : Key → Fact) :
    evaluate check_0ecadfda04d0_42 f = .opposed ↔ Opposed check_0ecadfda04d0_42 f :=
  opposed_iff _ _
example : probes check_0ecadfda04d0_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第十条（节选）　登记机关认为需要公告的，应当办理公告。
条件义务
-/
def check_eb81c31c59b4_10 : Clause := .duty "登记机关认为需要公告的" "" "办理公告"
theorem rule_eb81c31c59b4_10 (f : Key → Fact) :
    evaluate check_eb81c31c59b4_10 f = .opposed ↔ Opposed check_eb81c31c59b4_10 f :=
  opposed_iff _ _
example : probes check_eb81c31c59b4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第十三条（节选）　委托代理申请房屋权属登记的，受委托人应当提交委托人和受委托人的身份证明。
条件义务
-/
def check_eb81c31c59b4_13 : Clause := .duty "委托代理申请房屋权属登记的" "受委托人" "提交委托人和受委托人的身份证明"
theorem rule_eb81c31c59b4_13 (f : Key → Fact) :
    evaluate check_eb81c31c59b4_13 f = .opposed ↔ Opposed check_eb81c31c59b4_13 f :=
  opposed_iff _ _
example : probes check_eb81c31c59b4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第十五条（节选）　申请房屋权属登记的，应当向登记机关提交房屋权属登记申请书和有关证件资料。
条件义务
-/
def check_eb81c31c59b4_15 : Clause := .duty "申请房屋权属登记的" "" "向登记机关提交房屋权属登记申请书和有关证件资料"
theorem rule_eb81c31c59b4_15 (f : Key → Fact) :
    evaluate check_eb81c31c59b4_15 f = .opposed ↔ Opposed check_eb81c31c59b4_15 f :=
  opposed_iff _ _
example : probes check_eb81c31c59b4_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第二十六条（节选）　因买卖、交换、赠与、继承、划拨、分割、抵债、合并、兼并、入股、破产、裁决等原因发生房屋权属转移的，申请人应当申请房屋权属转移登记。
条件义务
-/
def check_eb81c31c59b4_26 : Clause := .duty "因买卖、交换、赠与、继承、划拨、分割、抵债、合并、兼并、入股、破产、裁决等原因发生房屋权属转移的" "申请人" "申请房屋权属转移登记"
theorem rule_eb81c31c59b4_26 (f : Key → Fact) :
    evaluate check_eb81c31c59b4_26 f = .opposed ↔ Opposed check_eb81c31c59b4_26 f :=
  opposed_iff _ _
example : probes check_eb81c31c59b4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第三十九条（节选）　房屋权属登记事项与房屋合法权利内容不符的，权利人应当持房屋权属证书和有关证明资料申请订正登记。
条件义务
-/
def check_eb81c31c59b4_39 : Clause := .duty "房屋权属登记事项与房屋合法权利内容不符的" "权利人" "持房屋权属证书和有关证明资料申请订正登记"
theorem rule_eb81c31c59b4_39 (f : Key → Fact) :
    evaluate check_eb81c31c59b4_39 f = .opposed ↔ Opposed check_eb81c31c59b4_39 f :=
  opposed_iff _ _
example : probes check_eb81c31c59b4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第四十五条（节选）　登记机关决定中止登记的，应当制作中止登记决定书。
条件义务
-/
def check_eb81c31c59b4_45 : Clause := .duty "登记机关决定中止登记的" "" "制作中止登记决定书"
theorem rule_eb81c31c59b4_45 (f : Key → Fact) :
    evaluate check_eb81c31c59b4_45 f = .opposed ↔ Opposed check_eb81c31c59b4_45 f :=
  opposed_iff _ _
example : probes check_eb81c31c59b4_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第四十八条（节选）　房屋权属证书灭失的，房屋权利人应当向登记机关申请补发证书。
条件义务
-/
def check_eb81c31c59b4_48 : Clause := .duty "房屋权属证书灭失的" "房屋权利人" "向登记机关申请补发证书"
theorem rule_eb81c31c59b4_48 (f : Key → Fact) :
    evaluate check_eb81c31c59b4_48 f = .opposed ↔ Opposed check_eb81c31c59b4_48 f :=
  opposed_iff _ _
example : probes check_eb81c31c59b4_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市文明祭祀管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460
原文节选
第八条（节选）　投诉人或者举报人要求反馈处理结果的，应当反馈处理结果。
条件义务
-/
def check_2c90b9e5672d_8 : Clause := .duty "投诉人或者举报人要求反馈处理结果的" "" "反馈处理结果"
theorem rule_2c90b9e5672d_8 (f : Key → Fact) :
    evaluate check_2c90b9e5672d_8 f = .opposed ↔ Opposed check_2c90b9e5672d_8 f :=
  opposed_iff _ _
example : probes check_2c90b9e5672d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5
原文节选
第三十二条（节选）　安排旅游者购物的，应当在合同中明确购物次数和停留时间。
条件义务
-/
def check_ef06595ad1cd_32 : Clause := .duty "安排旅游者购物的" "" "在合同中明确购物次数和停留时间"
theorem rule_ef06595ad1cd_32 (f : Key → Fact) :
    evaluate check_ef06595ad1cd_32 f = .opposed ↔ Opposed check_ef06595ad1cd_32 f :=
  opposed_iff _ _
example : probes check_ef06595ad1cd_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第十七条（节选）　因依法实施强制免疫造成动物应激死亡的，应当按照国家规定给予补偿。
条件义务
-/
def check_a3aea6a8be44_17 : Clause := .duty "因依法实施强制免疫造成动物应激死亡的" "" "按照国家规定给予补偿"
theorem rule_a3aea6a8be44_17 (f : Key → Fact) :
    evaluate check_a3aea6a8be44_17 f = .opposed ↔ Opposed check_a3aea6a8be44_17 f :=
  opposed_iff _ _
example : probes check_a3aea6a8be44_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第二十一条（节选）　任何单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_a3aea6a8be44_21 : Clause := .duty "任何单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_a3aea6a8be44_21 (f : Key → Fact) :
    evaluate check_a3aea6a8be44_21 f = .opposed ↔ Opposed check_a3aea6a8be44_21 f :=
  opposed_iff _ _
example : probes check_a3aea6a8be44_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第二十九条（节选）　确需从非无疫区引入易感动物及其产品的，必须到输入地省级动物防疫监督机构或者其指定的动物防疫监督机构办理准引手续。
条件义务
-/
def check_a3aea6a8be44_29 : Clause := .duty "确需从非无疫区引入易感动物及其产品的" "" "到输入地省级动物防疫监督机构或者其指定的动物防疫监督机构办理准引手续"
theorem rule_a3aea6a8be44_29 (f : Key → Fact) :
    evaluate check_a3aea6a8be44_29 f = .opposed ↔ Opposed check_a3aea6a8be44_29 f :=
  opposed_iff _ _
example : probes check_a3aea6a8be44_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第十二条（节选）　森林经营单位和个人在所经营的林地范围内修筑直接为林业生产服务的工程设施需要占用林地的，应当报市、县级林业主管部门批准。
条件义务
-/
def check_ccb04b3dc651_12 : Clause := .duty "森林经营单位和个人在所经营的林地范围内修筑直接为林业生产服务的工程设施需要占用林地的" "" "报市、县级林业主管部门批准"
theorem rule_ccb04b3dc651_12 (f : Key → Fact) :
    evaluate check_ccb04b3dc651_12 f = .opposed ↔ Opposed check_ccb04b3dc651_12 f :=
  opposed_iff _ _
example : probes check_ccb04b3dc651_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第二十一条（节选）　集体或者个人申请采伐林木的，应当按照规定的标准交纳更新造林保证金。
条件义务
-/
def check_ccb04b3dc651_21 : Clause := .duty "集体或者个人申请采伐林木的" "" "按照规定的标准交纳更新造林保证金"
theorem rule_ccb04b3dc651_21 (f : Key → Fact) :
    evaluate check_ccb04b3dc651_21 f = .opposed ↔ Opposed check_ccb04b3dc651_21 f :=
  opposed_iff _ _
example : probes check_ccb04b3dc651_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第六条（节选）　实行土葬的，应当在公墓和农村的公益性墓地埋葬。
条件义务
-/
def check_2db5647f2741_6 : Clause := .duty "实行土葬的" "" "在公墓和农村的公益性墓地埋葬"
theorem rule_2db5647f2741_6 (f : Key → Fact) :
    evaluate check_2db5647f2741_6 f = .opposed ↔ Opposed check_2db5647f2741_6 f :=
  opposed_iff _ _
example : probes check_2db5647f2741_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二十六条（节选）　教育行政部门应当依据其办学能力审查核定招生计划，并且监督保证招生计划的执行。
并列义务
-/
def check_a3f4c0a03ef0_26 : Clause := .both "教育行政部门" "依据其办学能力审查核定招生计划" "监督保证招生计划的执行"
theorem rule_a3f4c0a03ef0_26 (f : Key → Fact) :
    evaluate check_a3f4c0a03ef0_26 f = .opposed ↔ Opposed check_a3f4c0a03ef0_26 f :=
  opposed_iff _ _
example : probes check_a3f4c0a03ef0_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二十八条（节选）　民办学校学生入学后提出退学的，学校应当按照有关规定办理退学、退费手续。
条件义务
-/
def check_a3f4c0a03ef0_28 : Clause := .duty "民办学校学生入学后提出退学的" "学校" "按照有关规定办理退学、退费手续"
theorem rule_a3f4c0a03ef0_28 (f : Key → Fact) :
    evaluate check_a3f4c0a03ef0_28 f = .opposed ↔ Opposed check_a3f4c0a03ef0_28 f :=
  opposed_iff _ _
example : probes check_a3f4c0a03ef0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第二十五条（节选）　作业点所属单位应当按照规定为作业人员配备必要的作业保护用品，并且办理作业期间的人身保险。
并列义务
-/
def check_bc61d3ffe012_25 : Clause := .both "作业点所属单位" "按照规定为作业人员配备必要的作业保护用品" "办理作业期间的人身保险"
theorem rule_bc61d3ffe012_25 (f : Key → Fact) :
    evaluate check_bc61d3ffe012_25 f = .opposed ↔ Opposed check_bc61d3ffe012_25 f :=
  opposed_iff _ _
example : probes check_bc61d3ffe012_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三十条（节选）　防雷装置验收不合格的，不得投入使用。
条件禁止
-/
def check_bc61d3ffe012_30 : Clause := .ban "防雷装置验收不合格的" "" "投入使用"
theorem rule_bc61d3ffe012_30 (f : Key → Fact) :
    evaluate check_bc61d3ffe012_30 f = .opposed ↔ Opposed check_bc61d3ffe012_30 f :=
  opposed_iff _ _
example : probes check_bc61d3ffe012_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第十六条（节选）　承包、拍卖给个人使用的，必须按水行政主管部门的治理规划限期治理。
条件义务
-/
def check_68580fe61262_16 : Clause := .duty "承包、拍卖给个人使用的" "" "按水行政主管部门的治理规划限期治理"
theorem rule_68580fe61262_16 (f : Key → Fact) :
    evaluate check_68580fe61262_16 f = .opposed ↔ Opposed check_68580fe61262_16 f :=
  opposed_iff _ _
example : probes check_68580fe61262_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十条（节选）　未经河道主管部门审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_1730cf77969b_10 : Clause := .ban "未经河道主管部门审查同意的" "建设单位" "开工建设"
theorem rule_1730cf77969b_10 (f : Key → Fact) :
    evaluate check_1730cf77969b_10 f = .opposed ↔ Opposed check_1730cf77969b_10 f :=
  opposed_iff _ _
example : probes check_1730cf77969b_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十一条（节选）　因工程施工造成河道淤积和植被破坏的，建设单位必须按规定的时间和要求进行清淤和恢复植被。
条件义务
-/
def check_1730cf77969b_11 : Clause := .duty "因工程施工造成河道淤积和植被破坏的" "建设单位" "按规定的时间和要求进行清淤和恢复植被"
theorem rule_1730cf77969b_11 (f : Key → Fact) :
    evaluate check_1730cf77969b_11 f = .opposed ↔ Opposed check_1730cf77969b_11 f :=
  opposed_iff _ _
example : probes check_1730cf77969b_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第十六条（节选）　在临河界线内修建民房和其他建筑设施的，必须事先征求河道主管部门意见。
条件义务
-/
def check_1730cf77969b_16 : Clause := .duty "在临河界线内修建民房和其他建筑设施的" "" "事先征求河道主管部门意见"
theorem rule_1730cf77969b_16 (f : Key → Fact) :
    evaluate check_1730cf77969b_16 f = .opposed ↔ Opposed check_1730cf77969b_16 f :=
  opposed_iff _ _
example : probes check_1730cf77969b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十五条（节选）　国家机关、企事业单位、社会团体和其他组织应当开展全民健身活动，并对其工作人员进行健康教育和健康培训。
并列义务
-/
def check_331f7a43daa4_15 : Clause := .both "国家机关、企事业单位、社会团体和其他组织" "开展全民健身活动" "对其工作人员进行健康教育和健康培训"
theorem rule_331f7a43daa4_15 (f : Key → Fact) :
    evaluate check_331f7a43daa4_15 f = .opposed ↔ Opposed check_331f7a43daa4_15 f :=
  opposed_iff _ _
example : probes check_331f7a43daa4_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1
原文节选
第十八条（节选）　医疗卫生机构应当对公众、患者宣传传染病、慢性非传染性疾病、意外伤害等防治知识，并对其工作人员开展技术培训。
并列义务
-/
def check_331f7a43daa4_18 : Clause := .both "医疗卫生机构" "对公众、患者宣传传染病、慢性非传染性疾病、意外伤害等防治知识" "对其工作人员开展技术培训"
theorem rule_331f7a43daa4_18 (f : Key → Fact) :
    evaluate check_331f7a43daa4_18 f = .opposed ↔ Opposed check_331f7a43daa4_18 f :=
  opposed_iff _ _
example : probes check_331f7a43daa4_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第三十七条（节选）　物业行政主管部门发现招标行为有违反法律、法规规定的，应当及时责令招标人改正。
条件义务
-/
def check_eb7a7c354e0f_37 : Clause := .duty "物业行政主管部门发现招标行为有违反法律、法规规定的" "" "及时责令招标人改正"
theorem rule_eb7a7c354e0f_37 (f : Key → Fact) :
    evaluate check_eb7a7c354e0f_37 f = .opposed ↔ Opposed check_eb7a7c354e0f_37 f :=
  opposed_iff _ _
example : probes check_eb7a7c354e0f_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十三条（节选）　业主或者业主大会同意进行物业承接的，应当与物业服务企业签订物业服务合同。
条件义务
-/
def check_eb7a7c354e0f_53 : Clause := .duty "业主或者业主大会同意进行物业承接的" "" "与物业服务企业签订物业服务合同"
theorem rule_eb7a7c354e0f_53 (f : Key → Fact) :
    evaluate check_eb7a7c354e0f_53 f = .opposed ↔ Opposed check_eb7a7c354e0f_53 f :=
  opposed_iff _ _
example : probes check_eb7a7c354e0f_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e
原文节选
第五十四条（节选）　业主或者业主委员会不同意进行物业承接的，售房单位应当委托房屋安全鉴定机构或者其他专业鉴定机构进行鉴定。
条件义务
-/
def check_eb7a7c354e0f_54 : Clause := .duty "业主或者业主委员会不同意进行物业承接的" "售房单位" "委托房屋安全鉴定机构或者其他专业鉴定机构进行鉴定"
theorem rule_eb7a7c354e0f_54 (f : Key → Fact) :
    evaluate check_eb7a7c354e0f_54 f = .opposed ↔ Opposed check_eb7a7c354e0f_54 f :=
  opposed_iff _ _
example : probes check_eb7a7c354e0f_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第九条（节选）　车站、机场、客运码头等公共交通场所配置自动扶梯和自动人行道的，应当选用符合相关标准要求的公共交通型自动扶梯（自动人行道）。
条件义务
-/
def check_757531087719_9 : Clause := .duty "车站、机场、客运码头等公共交通场所配置自动扶梯和自动人行道的" "" "选用符合相关标准要求的公共交通型自动扶梯（自动人行道）"
theorem rule_757531087719_9 (f : Key → Fact) :
    evaluate check_757531087719_9 f = .opposed ↔ Opposed check_757531087719_9 f :=
  opposed_iff _ _
example : probes check_757531087719_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2
原文节选
第二十九条（节选）　电梯检验检测机构、维护保养单位、社区以及群众发现无物业管理、无维护保养、无维修资金电梯的，应当及时报告县（市、区）人民政府市场监督管理部门。
条件义务
-/
def check_757531087719_29 : Clause := .duty "电梯检验检测机构、维护保养单位、社区以及群众发现无物业管理、无维护保养、无维修资金电梯的" "" "及时报告县（市、区）人民政府市场监督管理部门"
theorem rule_757531087719_29 (f : Key → Fact) :
    evaluate check_757531087719_29 f = .opposed ↔ Opposed check_757531087719_29 f :=
  opposed_iff _ _
example : probes check_757531087719_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3
原文节选
第五条（节选）　各级人民政府应当将科学技术馆等科学技术普及设施建设纳入国民经济和社会发展总体规划，并保障其发挥作用。
并列义务
-/
def check_5f03ad9ae78d_5 : Clause := .both "各级人民政府" "将科学技术馆等科学技术普及设施建设纳入国民经济和社会发展总体规划" "保障其发挥作用"
theorem rule_5f03ad9ae78d_5 (f : Key → Fact) :
    evaluate check_5f03ad9ae78d_5 f = .opposed ↔ Opposed check_5f03ad9ae78d_5 f :=
  opposed_iff _ _
example : probes check_5f03ad9ae78d_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第三条（节选）　市、县级人民政府应当制定科学技术工作指标和考核办法，并将其纳入目标责任制管理。
并列义务
-/
def check_86bf61c1e355_3 : Clause := .both "市、县级人民政府" "制定科学技术工作指标和考核办法" "将其纳入目标责任制管理"
theorem rule_86bf61c1e355_3 (f : Key → Fact) :
    evaluate check_86bf61c1e355_3 f = .opposed ↔ Opposed check_86bf61c1e355_3 f :=
  opposed_iff _ _
example : probes check_86bf61c1e355_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第三十四条（节选）　科学技术人员以其拥有的知识产权或者以其提供的技术服务等无形资产作为出资投资的，应当按法律规定或者合同约定取得合法收益。
条件义务
-/
def check_86bf61c1e355_34 : Clause := .duty "科学技术人员以其拥有的知识产权或者以其提供的技术服务等无形资产作为出资投资的" "" "按法律规定或者合同约定取得合法收益"
theorem rule_86bf61c1e355_34 (f : Key → Fact) :
    evaluate check_86bf61c1e355_34 f = .opposed ↔ Opposed check_86bf61c1e355_34 f :=
  opposed_iff _ _
example : probes check_86bf61c1e355_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
