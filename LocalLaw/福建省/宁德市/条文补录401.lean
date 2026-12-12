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

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第六条（节选）　市、有关县（市、区）人民政府应当将海洋生态建设、海洋污染防治等海洋环境保护所需经费列入同级财政预算，并建立稳定的财政资金投入机制。
并列义务
-/
def check_a22f20a4fa58_6 : Clause := .both "市、有关县（市、区）人民政府" "将海洋生态建设、海洋污染防治等海洋环境保护所需经费列入同级财政预算" "建立稳定的财政资金投入机制"
theorem rule_a22f20a4fa58_6 (f : Key → Fact) :
    evaluate check_a22f20a4fa58_6 f = .opposed ↔ Opposed check_a22f20a4fa58_6 f :=
  opposed_iff _ _
example : probes check_a22f20a4fa58_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第十三条（节选）　设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的，应当通过论证会、听证会等方式公开听取意见。
条件义务
-/
def check_be098a8d2e5b_13 : Clause := .duty "设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的" "" "通过论证会、听证会等方式公开听取意见"
theorem rule_be098a8d2e5b_13 (f : Key → Fact) :
    evaluate check_be098a8d2e5b_13 f = .opposed ↔ Opposed check_be098a8d2e5b_13 f :=
  opposed_iff _ _
example : probes check_be098a8d2e5b_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_be098a8d2e5b_18 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_be098a8d2e5b_18 (f : Key → Fact) :
    evaluate check_be098a8d2e5b_18 f = .opposed ↔ Opposed check_be098a8d2e5b_18 f :=
  opposed_iff _ _
example : probes check_be098a8d2e5b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第三十二条（节选）　对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的，应当向有关专门委员会、常务委员会有关工作机构反馈。
条件义务
-/
def check_be098a8d2e5b_32 : Clause := .duty "对有关专门委员会、常务委员会有关工作机构的重要意见没有采纳的" "" "向有关专门委员会、常务委员会有关工作机构反馈"
theorem rule_be098a8d2e5b_32 (f : Key → Fact) :
    evaluate check_be098a8d2e5b_32 f = .opposed ↔ Opposed check_be098a8d2e5b_32 f :=
  opposed_iff _ _
example : probes check_be098a8d2e5b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第三十三条（节选）　采取听证会形式的，应当在举行听证会的十五日前将听证会的内容、对象、时间、地点等在宁德人大网、闽东日报等媒体上公告。
条件义务
-/
def check_be098a8d2e5b_33 : Clause := .duty "采取听证会形式的" "" "在举行听证会的十五日前将听证会的内容、对象、时间、地点等在宁德人大网、闽东日报等媒体上公告"
theorem rule_be098a8d2e5b_33 (f : Key → Fact) :
    evaluate check_be098a8d2e5b_33 f = .opposed ↔ Opposed check_be098a8d2e5b_33 f :=
  opposed_iff _ _
example : probes check_be098a8d2e5b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第四十八条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，应当提请市人民代表大会或其常务委员会制定地方性法规。
条件义务
-/
def check_be098a8d2e5b_48 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "" "提请市人民代表大会或其常务委员会制定地方性法规"
theorem rule_be098a8d2e5b_48 (f : Key → Fact) :
    evaluate check_be098a8d2e5b_48 f = .opposed ↔ Opposed check_be098a8d2e5b_48 f :=
  opposed_iff _ _
example : probes check_be098a8d2e5b_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第五十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_be098a8d2e5b_53 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_be098a8d2e5b_53 (f : Key → Fact) :
    evaluate check_be098a8d2e5b_53 f = .opposed ↔ Opposed check_be098a8d2e5b_53 f :=
  opposed_iff _ _
example : probes check_be098a8d2e5b_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第六条（节选）　区域功能发生变化的，应当适时调整。
条件义务
-/
def check_b1ed619d3fc4_6 : Clause := .duty "区域功能发生变化的" "" "适时调整"
theorem rule_b1ed619d3fc4_6 (f : Key → Fact) :
    evaluate check_b1ed619d3fc4_6 f = .opposed ↔ Opposed check_b1ed619d3fc4_6 f :=
  opposed_iff _ _
example : probes check_b1ed619d3fc4_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第十四条（节选）　不符合要求的，房地产管理部门不得同意商品房销售。
条件禁止
-/
def check_9fa9361329b2_14 : Clause := .ban "不符合要求的" "房地产管理部门" "同意商品房销售"
theorem rule_9fa9361329b2_14 (f : Key → Fact) :
    evaluate check_9fa9361329b2_14 f = .opposed ↔ Opposed check_9fa9361329b2_14 f :=
  opposed_iff _ _
example : probes check_9fa9361329b2_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第十九条（节选）　备案内容发生变更的，应当在变更后的十五日内向县级以上公安机关交通管理部门备案。
条件义务
-/
def check_9fa9361329b2_19 : Clause := .duty "备案内容发生变更的" "" "在变更后的十五日内向县级以上公安机关交通管理部门备案"
theorem rule_9fa9361329b2_19 (f : Key → Fact) :
    evaluate check_9fa9361329b2_19 f = .opposed ↔ Opposed check_9fa9361329b2_19 f :=
  opposed_iff _ _
example : probes check_9fa9361329b2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第二十五条（节选）　环境卫生专项规划涉及公共厕所、垃圾中转站等环境卫生设施布局的，应当纳入国土空间规划。
条件义务
-/
def check_1afae8ff2aa6_25 : Clause := .duty "环境卫生专项规划涉及公共厕所、垃圾中转站等环境卫生设施布局的" "" "纳入国土空间规划"
theorem rule_1afae8ff2aa6_25 (f : Key → Fact) :
    evaluate check_1afae8ff2aa6_25 f = .opposed ↔ Opposed check_1afae8ff2aa6_25 f :=
  opposed_iff _ _
example : probes check_1afae8ff2aa6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第三十四条（节选）　权属单位、业主或者管理单位没有能力疏通、清除的，应当委托环境卫生作业单位有偿疏通、清除。
条件义务
-/
def check_1afae8ff2aa6_34 : Clause := .duty "权属单位、业主或者管理单位没有能力疏通、清除的" "" "委托环境卫生作业单位有偿疏通、清除"
theorem rule_1afae8ff2aa6_34 (f : Key → Fact) :
    evaluate check_1afae8ff2aa6_34 f = .opposed ↔ Opposed check_1afae8ff2aa6_34 f :=
  opposed_iff _ _
example : probes check_1afae8ff2aa6_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第二十三条（节选）　毗邻幼儿园新建、改（扩）建建筑物、构筑物及其他设施的，不得妨碍幼儿园的采光和日照。
条件禁止
-/
def check_aa29410bbfca_23 : Clause := .ban "毗邻幼儿园新建、改（扩）建建筑物、构筑物及其他设施的" "" "妨碍幼儿园的采光和日照"
theorem rule_aa29410bbfca_23 (f : Key → Fact) :
    evaluate check_aa29410bbfca_23 f = .opposed ↔ Opposed check_aa29410bbfca_23 f :=
  opposed_iff _ _
example : probes check_aa29410bbfca_23 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第二十一条（节选）　利用公共场地、公共设施等公共载体设置户外广告的，应当通过招标、拍卖等公平竞争的方式取得使用权。
条件义务
-/
def check_8469af3207e6_21 : Clause := .duty "利用公共场地、公共设施等公共载体设置户外广告的" "" "通过招标、拍卖等公平竞争的方式取得使用权"
theorem rule_8469af3207e6_21 (f : Key → Fact) :
    evaluate check_8469af3207e6_21 f = .opposed ↔ Opposed check_8469af3207e6_21 f :=
  opposed_iff _ _
example : probes check_8469af3207e6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第八条（节选）　通过电子商务平台进行销售的，应当在披露的商品信息中包含上述相关信息。
条件义务
-/
def check_1663955cf742_8 : Clause := .duty "通过电子商务平台进行销售的" "" "在披露的商品信息中包含上述相关信息"
theorem rule_1663955cf742_8 (f : Key → Fact) :
    evaluate check_1663955cf742_8 f = .opposed ↔ Opposed check_1663955cf742_8 f :=
  opposed_iff _ _
example : probes check_1663955cf742_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第二十一条（节选）　民族中小学校应当开设畲语校本课程，并配备具有畲语、畲歌特长的专、兼职教师。
并列义务
-/
def check_d8a11a7b0d59_21 : Clause := .both "民族中小学校" "开设畲语校本课程" "配备具有畲语、畲歌特长的专、兼职教师"
theorem rule_d8a11a7b0d59_21 (f : Key → Fact) :
    evaluate check_d8a11a7b0d59_21 f = .opposed ↔ Opposed check_d8a11a7b0d59_21 f :=
  opposed_iff _ _
example : probes check_d8a11a7b0d59_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二十八条（节选）　相关县（区）、乡（镇）人民政府应当建设流域内乡（镇）污水和垃圾处理处置设施，并确保其正常运行。
并列义务
-/
def check_7d4f54d272e5_28 : Clause := .both "相关县（区）、乡（镇）人民政府" "建设流域内乡（镇）污水和垃圾处理处置设施" "确保其正常运行"
theorem rule_7d4f54d272e5_28 (f : Key → Fact) :
    evaluate check_7d4f54d272e5_28 f = .opposed ↔ Opposed check_7d4f54d272e5_28 f :=
  opposed_iff _ _
example : probes check_7d4f54d272e5_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
