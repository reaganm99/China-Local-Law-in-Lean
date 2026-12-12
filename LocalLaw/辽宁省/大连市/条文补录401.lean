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

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十五条（节选）　规章实施满两年需要继续实施规章规定的行政措施的，应当提请市人民代表大会或者常务委员会制定地方性法规。
条件义务
-/
def check_36c6976a8d08_15 : Clause := .duty "规章实施满两年需要继续实施规章规定的行政措施的" "" "提请市人民代表大会或者常务委员会制定地方性法规"
theorem rule_36c6976a8d08_15 (f : Key → Fact) :
    evaluate check_36c6976a8d08_15 f = .opposed ↔ Opposed check_36c6976a8d08_15 f :=
  opposed_iff _ _
example : probes check_36c6976a8d08_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十六条（节选）　有关单位未能在规定期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_36c6976a8d08_16 : Clause := .duty "有关单位未能在规定期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_36c6976a8d08_16 (f : Key → Fact) :
    evaluate check_36c6976a8d08_16 f = .opposed ↔ Opposed check_36c6976a8d08_16 f :=
  opposed_iff _ _
example : probes check_36c6976a8d08_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第四十一条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_36c6976a8d08_41 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_36c6976a8d08_41 (f : Key → Fact) :
    evaluate check_36c6976a8d08_41 f = .opposed ↔ Opposed check_36c6976a8d08_41 f :=
  opposed_iff _ _
example : probes check_36c6976a8d08_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第四十九条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向其反馈。
条件义务
-/
def check_36c6976a8d08_49 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向其反馈"
theorem rule_36c6976a8d08_49 (f : Key → Fact) :
    evaluate check_36c6976a8d08_49 f = .opposed ↔ Opposed check_36c6976a8d08_49 f :=
  opposed_iff _ _
example : probes check_36c6976a8d08_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十六条（节选）　通过论证评估、听证方式听取意见的，市人民代表大会有关专门委员会或者市人大常委会有关工作机构应当根据论证评估或者听证情况制作论证评估报告或者听证报告。
条件义务
-/
def check_99d4e1d7223e_16 : Clause := .duty "通过论证评估、听证方式听取意见的" "市人民代表大会有关专门委员会或者市人大常委会有关工作机构" "根据论证评估或者听证情况制作论证评估报告或者听证报告"
theorem rule_99d4e1d7223e_16 (f : Key → Fact) :
    evaluate check_99d4e1d7223e_16 f = .opposed ↔ Opposed check_99d4e1d7223e_16 f :=
  opposed_iff _ _
example : probes check_99d4e1d7223e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十六条（节选）　在专门委员会会议上答复的，该专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_212099df0f53_56 : Clause := .duty "在专门委员会会议上答复的" "该专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_212099df0f53_56 (f : Key → Fact) :
    evaluate check_212099df0f53_56 f = .opposed ↔ Opposed check_212099df0f53_56 f :=
  opposed_iff _ _
example : probes check_212099df0f53_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第五十九条（节选）　提供材料者要求对材料的来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_212099df0f53_59 : Clause := .duty "提供材料者要求对材料的来源保密的" "调查委员会" "予以保密"
theorem rule_212099df0f53_59 (f : Key → Fact) :
    evaluate check_212099df0f53_59 f = .opposed ↔ Opposed check_212099df0f53_59 f :=
  opposed_iff _ _
example : probes check_212099df0f53_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市住房公积金管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802180543aa
原文节选
第十二条（节选）　单位合并、分立、改制的，应当为职工补缴未缴存或者少缴存的住房公积金。
条件义务
-/
def check_13fe8609b061_12 : Clause := .duty "单位合并、分立、改制的" "" "为职工补缴未缴存或者少缴存的住房公积金"
theorem rule_13fe8609b061_12 (f : Key → Fact) :
    evaluate check_13fe8609b061_12 f = .opposed ↔ Opposed check_13fe8609b061_12 f :=
  opposed_iff _ _
example : probes check_13fe8609b061_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2df293017b2e90988d0197
原文节选
第十二条（节选）　利用上述标志从事体育经营活动的，应当征得权利人同意。
条件义务
-/
def check_94c101192deb_12 : Clause := .duty "利用上述标志从事体育经营活动的" "" "征得权利人同意"
theorem rule_94c101192deb_12 (f : Key → Fact) :
    evaluate check_94c101192deb_12 f = .opposed ↔ Opposed check_94c101192deb_12 f :=
  opposed_iff _ _
example : probes check_94c101192deb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第十二条（节选）　居民建筑二次供水系统具备移交条件的，应当移交给供水企业管理。
条件义务
-/
def check_eebe28fada6e_12 : Clause := .duty "居民建筑二次供水系统具备移交条件的" "" "移交给供水企业管理"
theorem rule_eebe28fada6e_12 (f : Key → Fact) :
    evaluate check_eebe28fada6e_12 f = .opposed ↔ Opposed check_eebe28fada6e_12 f :=
  opposed_iff _ _
example : probes check_eebe28fada6e_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文节选
第三十条（节选）　单位和个人因装饰装修妨碍供水企业正常维修供水设施的，应当承担相应责任。
条件义务
-/
def check_eebe28fada6e_30 : Clause := .duty "单位和个人因装饰装修妨碍供水企业正常维修供水设施的" "" "承担相应责任"
theorem rule_eebe28fada6e_30 (f : Key → Fact) :
    evaluate check_eebe28fada6e_30 f = .opposed ↔ Opposed check_eebe28fada6e_30 f :=
  opposed_iff _ _
example : probes check_eebe28fada6e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第三十一条（节选）　已办理暂停用热的用户需要恢复用热的，应当在交纳用热费用日期截止前交纳用热费用。
条件义务
-/
def check_374104cb7bb5_31 : Clause := .duty "已办理暂停用热的用户需要恢复用热的" "" "在交纳用热费用日期截止前交纳用热费用"
theorem rule_374104cb7bb5_31 (f : Key → Fact) :
    evaluate check_374104cb7bb5_31 f = .opposed ↔ Opposed check_374104cb7bb5_31 f :=
  opposed_iff _ _
example : probes check_374104cb7bb5_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第十二条（节选）　监察人员与案件有直接利害关系的，应当回避。
条件义务
-/
def check_2b221d147d5a_12 : Clause := .duty "监察人员与案件有直接利害关系的" "" "回避"
theorem rule_2b221d147d5a_12 (f : Key → Fact) :
    evaluate check_2b221d147d5a_12 f = .opposed ↔ Opposed check_2b221d147d5a_12 f :=
  opposed_iff _ _
example : probes check_2b221d147d5a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文节选
第十七条（节选）　因城市基础设施建设等公共利益需要调整医疗卫生设施规划用地的，国土房屋、城乡规划等主管部门应当书面征求卫生计生主管部门意见。
条件义务
-/
def check_4aac768808f1_17 : Clause := .duty "因城市基础设施建设等公共利益需要调整医疗卫生设施规划用地的" "国土房屋、城乡规划等主管部门" "书面征求卫生计生主管部门意见"
theorem rule_4aac768808f1_17 (f : Key → Fact) :
    evaluate check_4aac768808f1_17 f = .opposed ↔ Opposed check_4aac768808f1_17 f :=
  opposed_iff _ _
example : probes check_4aac768808f1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第二十三条（节选）　场内经营者终止场内经营活动的，应当到工商行政管理部门办理变更或者注销登记。
条件义务
-/
def check_ba7d9dd75abb_23 : Clause := .duty "场内经营者终止场内经营活动的" "" "到工商行政管理部门办理变更或者注销登记"
theorem rule_ba7d9dd75abb_23 (f : Key → Fact) :
    evaluate check_ba7d9dd75abb_23 f = .opposed ↔ Opposed check_ba7d9dd75abb_23 f :=
  opposed_iff _ _
example : probes check_ba7d9dd75abb_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文节选
第二十五条（节选）　经营涉及国务院生产许可证目录商品的，应当向供货方索取生产许可证等相关证明。
条件义务
-/
def check_ba7d9dd75abb_25 : Clause := .duty "经营涉及国务院生产许可证目录商品的" "" "向供货方索取生产许可证等相关证明"
theorem rule_ba7d9dd75abb_25 (f : Key → Fact) :
    evaluate check_ba7d9dd75abb_25 f = .opposed ↔ Opposed check_ba7d9dd75abb_25 f :=
  opposed_iff _ _
example : probes check_ba7d9dd75abb_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五十五条（节选）　决定不予出具的，应当书面说明理由。
条件义务
-/
def check_a10de80f26eb_55 : Clause := .duty "决定不予出具的" "" "书面说明理由"
theorem rule_a10de80f26eb_55 (f : Key → Fact) :
    evaluate check_a10de80f26eb_55 f = .opposed ↔ Opposed check_a10de80f26eb_55 f :=
  opposed_iff _ _
example : probes check_a10de80f26eb_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第五十六条（节选）　不符合村庄规划要求、未依法取得乡村建设规划许可证的，不得办理房屋产权证。
条件禁止
-/
def check_a10de80f26eb_56 : Clause := .ban "不符合村庄规划要求、未依法取得乡村建设规划许可证的" "" "办理房屋产权证"
theorem rule_a10de80f26eb_56 (f : Key → Fact) :
    evaluate check_a10de80f26eb_56 f = .opposed ↔ Opposed check_a10de80f26eb_56 f :=
  opposed_iff _ _
example : probes check_a10de80f26eb_56 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第六十三条（节选）　因公共利益、公共安全等需要临时建设的，建设单位或者个人应当向市、县（市）人民政府自然资源主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_a10de80f26eb_63 : Clause := .duty "因公共利益、公共安全等需要临时建设的" "建设单位或者个人" "向市、县（市）人民政府自然资源主管部门申请办理建设工程规划许可证"
theorem rule_a10de80f26eb_63 (f : Key → Fact) :
    evaluate check_a10de80f26eb_63 f = .opposed ↔ Opposed check_a10de80f26eb_63 f :=
  opposed_iff _ _
example : probes check_a10de80f26eb_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第四条（节选）　确需变更的，应当按原审批程序报批。
条件义务
-/
def check_fbce7f0e6a3a_4 : Clause := .duty "确需变更的" "" "按原审批程序报批"
theorem rule_fbce7f0e6a3a_4 (f : Key → Fact) :
    evaluate check_fbce7f0e6a3a_4 f = .opposed ↔ Opposed check_fbce7f0e6a3a_4 f :=
  opposed_iff _ _
example : probes check_fbce7f0e6a3a_4 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第十三条（节选）　经批准临时占用城市道路的，应当保持道路容貌整洁。
条件义务
-/
def check_9298c057eda6_13 : Clause := .duty "经批准临时占用城市道路的" "" "保持道路容貌整洁"
theorem rule_9298c057eda6_13 (f : Key → Fact) :
    evaluate check_9298c057eda6_13 f = .opposed ↔ Opposed check_9298c057eda6_13 f :=
  opposed_iff _ _
example : probes check_9298c057eda6_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二十一条（节选）　外立面破损、污秽影响市容的，其所有人、管理人应当及时整修、清洁。
条件义务
-/
def check_9298c057eda6_21 : Clause := .duty "外立面破损、污秽影响市容的" "其所有人、管理人" "及时整修、清洁"
theorem rule_9298c057eda6_21 (f : Key → Fact) :
    evaluate check_9298c057eda6_21 f = .opposed ↔ Opposed check_9298c057eda6_21 f :=
  opposed_iff _ _
example : probes check_9298c057eda6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二十八条（节选）　在建工地设置售楼展示区、办公区、休息区等临时设施的，应当符合相关规定。
条件义务
-/
def check_9298c057eda6_28 : Clause := .duty "在建工地设置售楼展示区、办公区、休息区等临时设施的" "" "符合相关规定"
theorem rule_9298c057eda6_28 (f : Key → Fact) :
    evaluate check_9298c057eda6_28 f = .opposed ↔ Opposed check_9298c057eda6_28 f :=
  opposed_iff _ _
example : probes check_9298c057eda6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第四十条（节选）　广告设施临时空置的，应当及时装饰或者以公益广告填充。
条件义务
-/
def check_9298c057eda6_40 : Clause := .duty "广告设施临时空置的" "" "及时装饰或者以公益广告填充"
theorem rule_9298c057eda6_40 (f : Key → Fact) :
    evaluate check_9298c057eda6_40 f = .opposed ↔ Opposed check_9298c057eda6_40 f :=
  opposed_iff _ _
example : probes check_9298c057eda6_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十三条（节选）　确需临时占用城市道路的，应当到城市市政设施行政主管部门办理道路占用许可证。
条件义务
-/
def check_ab2ca66d99b5_23 : Clause := .duty "确需临时占用城市道路的" "" "到城市市政设施行政主管部门办理道路占用许可证"
theorem rule_ab2ca66d99b5_23 (f : Key → Fact) :
    evaluate check_ab2ca66d99b5_23 f = .opposed ↔ Opposed check_ab2ca66d99b5_23 f :=
  opposed_iff _ _
example : probes check_ab2ca66d99b5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十五条（节选）　单位和个人需要延续道路占用许可有效期的，应当依法办理延期手续。
条件义务
-/
def check_ab2ca66d99b5_25 : Clause := .duty "单位和个人需要延续道路占用许可有效期的" "" "依法办理延期手续"
theorem rule_ab2ca66d99b5_25 (f : Key → Fact) :
    evaluate check_ab2ca66d99b5_25 f = .opposed ↔ Opposed check_ab2ca66d99b5_25 f :=
  opposed_iff _ _
example : probes check_ab2ca66d99b5_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第二十六条（节选）　经批准不在规定挖掘道路的时限内挖掘道路的，应当缴纳二至三倍的挖掘修复费用。
条件义务
-/
def check_ab2ca66d99b5_26 : Clause := .duty "经批准不在规定挖掘道路的时限内挖掘道路的" "" "缴纳二至三倍的挖掘修复费用"
theorem rule_ab2ca66d99b5_26 (f : Key → Fact) :
    evaluate check_ab2ca66d99b5_26 f = .opposed ↔ Opposed check_ab2ca66d99b5_26 f :=
  opposed_iff _ _
example : probes check_ab2ca66d99b5_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第三十九条（节选）　城市建筑物延伸的户线排水管同城市排水管线相联接的，应当经城市市政设施管理机构批准和验收。
条件义务
-/
def check_ab2ca66d99b5_39 : Clause := .duty "城市建筑物延伸的户线排水管同城市排水管线相联接的" "" "经城市市政设施管理机构批准和验收"
theorem rule_ab2ca66d99b5_39 (f : Key → Fact) :
    evaluate check_ab2ca66d99b5_39 f = .opposed ↔ Opposed check_ab2ca66d99b5_39 f :=
  opposed_iff _ _
example : probes check_ab2ca66d99b5_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第四十三条（节选）　因超过排放标准而损坏城市排水管道的，应当赔偿经济损失。
条件义务
-/
def check_ab2ca66d99b5_43 : Clause := .duty "因超过排放标准而损坏城市排水管道的" "" "赔偿经济损失"
theorem rule_ab2ca66d99b5_43 (f : Key → Fact) :
    evaluate check_ab2ca66d99b5_43 f = .opposed ↔ Opposed check_ab2ca66d99b5_43 f :=
  opposed_iff _ _
example : probes check_ab2ca66d99b5_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十四条（节选）　需要作出行政处罚的，相关行政机关应当按照《中华人民共和国行政处罚法》的规定作出行政处罚。
条件义务
-/
def check_ab2ca66d99b5_54 : Clause := .duty "需要作出行政处罚的" "相关行政机关" "按照《中华人民共和国行政处罚法》的规定作出行政处罚"
theorem rule_ab2ca66d99b5_54 (f : Key → Fact) :
    evaluate check_ab2ca66d99b5_54 f = .opposed ↔ Opposed check_ab2ca66d99b5_54 f :=
  opposed_iff _ _
example : probes check_ab2ca66d99b5_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第十四条（节选）　进行建筑物、构筑物拆除和道路挖掘施工的，应当采取设置围挡、降尘等措施。
条件义务
-/
def check_48e1b85af5a7_14 : Clause := .duty "进行建筑物、构筑物拆除和道路挖掘施工的" "" "采取设置围挡、降尘等措施"
theorem rule_48e1b85af5a7_14 (f : Key → Fact) :
    evaluate check_48e1b85af5a7_14 f = .opposed ↔ Opposed check_48e1b85af5a7_14 f :=
  opposed_iff _ _
example : probes check_48e1b85af5a7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第十五条（节选）　从事各类工程施工和室外作业的，应当及时清理产生的垃圾。
条件义务
-/
def check_48e1b85af5a7_15 : Clause := .duty "从事各类工程施工和室外作业的" "" "及时清理产生的垃圾"
theorem rule_48e1b85af5a7_15 (f : Key → Fact) :
    evaluate check_48e1b85af5a7_15 f = .opposed ↔ Opposed check_48e1b85af5a7_15 f :=
  opposed_iff _ _
example : probes check_48e1b85af5a7_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十二条（节选）　产权人或者管理者无力进行疏通、掏挖、消毒和运输的，应当委托环境卫生作业单位进行。
条件义务
-/
def check_48e1b85af5a7_32 : Clause := .duty "产权人或者管理者无力进行疏通、掏挖、消毒和运输的" "" "委托环境卫生作业单位进行"
theorem rule_48e1b85af5a7_32 (f : Key → Fact) :
    evaluate check_48e1b85af5a7_32 f = .opposed ↔ Opposed check_48e1b85af5a7_32 f :=
  opposed_iff _ _
example : probes check_48e1b85af5a7_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第三十五条（节选）　未经竣工验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_48e1b85af5a7_35 : Clause := .ban "未经竣工验收或者验收不合格的" "" "投入使用"
theorem rule_48e1b85af5a7_35 (f : Key → Fact) :
    evaluate check_48e1b85af5a7_35 f = .opposed ↔ Opposed check_48e1b85af5a7_35 f :=
  opposed_iff _ _
example : probes check_48e1b85af5a7_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第十一条（节选）　确因季节原因不能完成的，应当在下一个绿化季节内完成。
条件义务
-/
def check_a3e1d093d421_11 : Clause := .duty "确因季节原因不能完成的" "" "在下一个绿化季节内完成"
theorem rule_a3e1d093d421_11 (f : Key → Fact) :
    evaluate check_a3e1d093d421_11 f = .opposed ↔ Opposed check_a3e1d093d421_11 f :=
  opposed_iff _ _
example : probes check_a3e1d093d421_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第十九条（节选）　临时占用绿地因故不能按期退还的，应当重新履行审批手续。
条件义务
-/
def check_a3e1d093d421_19 : Clause := .duty "临时占用绿地因故不能按期退还的" "" "重新履行审批手续"
theorem rule_a3e1d093d421_19 (f : Key → Fact) :
    evaluate check_a3e1d093d421_19 f = .opposed ↔ Opposed check_a3e1d093d421_19 f :=
  opposed_iff _ _
example : probes check_a3e1d093d421_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第十三条（节选）　建设单位未与管道燃气经营者制定燃气设施保护方案、签订安全监护协议的，管道燃气经营者应当进行劝阻。
条件义务
-/
def check_5f04f24adbbb_13 : Clause := .duty "建设单位未与管道燃气经营者制定燃气设施保护方案、签订安全监护协议的" "管道燃气经营者" "进行劝阻"
theorem rule_5f04f24adbbb_13 (f : Key → Fact) :
    evaluate check_5f04f24adbbb_13 f = .opposed ↔ Opposed check_5f04f24adbbb_13 f :=
  opposed_iff _ _
example : probes check_5f04f24adbbb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第二十二条（节选）　燃气用户拒绝首次安全检查或者经首次安全检查不符合安全用气条件的，管道和瓶装燃气经营者不得供气。
条件禁止
-/
def check_5f04f24adbbb_22 : Clause := .ban "燃气用户拒绝首次安全检查或者经首次安全检查不符合安全用气条件的" "管道和瓶装燃气经营者" "供气"
theorem rule_5f04f24adbbb_22 (f : Key → Fact) :
    evaluate check_5f04f24adbbb_22 f = .opposed ↔ Opposed check_5f04f24adbbb_22 f :=
  opposed_iff _ _
example : probes check_5f04f24adbbb_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa57932ee34b2
原文节选
第十五条（节选）　已建成居住区未建设或者建设的城乡社区综合服务设施未达到国家标准的，所在地区（市）县人民政府应当通过调剂、置换、租赁等方式满足需求。
条件义务
-/
def check_39094a5725f9_15 : Clause := .duty "已建成居住区未建设或者建设的城乡社区综合服务设施未达到国家标准的" "所在地区（市）县人民政府" "通过调剂、置换、租赁等方式满足需求"
theorem rule_39094a5725f9_15 (f : Key → Fact) :
    evaluate check_39094a5725f9_15 f = .opposed ↔ Opposed check_39094a5725f9_15 f :=
  opposed_iff _ _
example : probes check_39094a5725f9_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第二十八条（节选）　市、区（市）县人民政府及其有关部门因超出法定权限导致承诺、合同无效或者无法履行的，应当依法承担法律责任。
条件义务
-/
def check_f976b1814a85_28 : Clause := .duty "市、区（市）县人民政府及其有关部门因超出法定权限导致承诺、合同无效或者无法履行的" "" "依法承担法律责任"
theorem rule_f976b1814a85_28 (f : Key → Fact) :
    evaluate check_f976b1814a85_28 f = .opposed ↔ Opposed check_f976b1814a85_28 f :=
  opposed_iff _ _
example : probes check_f976b1814a85_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第二十九条（节选）　投诉工作机构应当明确投诉工作规则、投诉方式、投诉处理时限等事项，并向社会公布。
并列义务
-/
def check_f976b1814a85_29 : Clause := .both "投诉工作机构" "明确投诉工作规则、投诉方式、投诉处理时限等事项" "向社会公布"
theorem rule_f976b1814a85_29 (f : Key → Fact) :
    evaluate check_f976b1814a85_29 f = .opposed ↔ Opposed check_f976b1814a85_29 f :=
  opposed_iff _ _
example : probes check_f976b1814a85_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第五十六条（节选）　发生重大、特别重大生产安全事故的，市人民政府应当将生产安全事故应对处置情况向市人大常委会报告。
条件义务
-/
def check_a35407d43299_56 : Clause := .duty "发生重大、特别重大生产安全事故的" "市人民政府" "将生产安全事故应对处置情况向市人大常委会报告"
theorem rule_a35407d43299_56 (f : Key → Fact) :
    evaluate check_a35407d43299_56 f = .opposed ↔ Opposed check_a35407d43299_56 f :=
  opposed_iff _ _
example : probes check_a35407d43299_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第十四条（节选）　客运出租汽车经营者需要延续客运出租汽车营运号牌和经营资格证有效期的，应当在营运号牌和经营资格证有效期届满三十日前向市客运出租汽车管理机构提出申请。
条件义务
-/
def check_968474dd1085_14 : Clause := .duty "客运出租汽车经营者需要延续客运出租汽车营运号牌和经营资格证有效期的" "" "在营运号牌和经营资格证有效期届满三十日前向市客运出租汽车管理机构提出申请"
theorem rule_968474dd1085_14 (f : Key → Fact) :
    evaluate check_968474dd1085_14 f = .opposed ↔ Opposed check_968474dd1085_14 f :=
  opposed_iff _ _
example : probes check_968474dd1085_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第十六条（节选）　客运出租汽车经营者停业或者歇业的，应当到市客运出租汽车管理机构办理相关手续。
条件义务
-/
def check_968474dd1085_16 : Clause := .duty "客运出租汽车经营者停业或者歇业的" "" "到市客运出租汽车管理机构办理相关手续"
theorem rule_968474dd1085_16 (f : Key → Fact) :
    evaluate check_968474dd1085_16 f = .opposed ↔ Opposed check_968474dd1085_16 f :=
  opposed_iff _ _
example : probes check_968474dd1085_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第十三条（节选）　从事生产、建设、经营活动对生态造成破坏或者影响的，应当根据其对生态的破坏或者影响程度进行补偿。
条件义务
-/
def check_97356cbeecd9_13 : Clause := .duty "从事生产、建设、经营活动对生态造成破坏或者影响的" "" "根据其对生态的破坏或者影响程度进行补偿"
theorem rule_97356cbeecd9_13 (f : Key → Fact) :
    evaluate check_97356cbeecd9_13 f = .opposed ↔ Opposed check_97356cbeecd9_13 f :=
  opposed_iff _ _
example : probes check_97356cbeecd9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第二十八条（节选）　邻海或者近海产业聚集区内企业循环冷却用水或者锅炉用水总量达到一定规模的，应当建设海水直接利用系统或者海水淡化系统。
条件义务
-/
def check_97356cbeecd9_28 : Clause := .duty "邻海或者近海产业聚集区内企业循环冷却用水或者锅炉用水总量达到一定规模的" "" "建设海水直接利用系统或者海水淡化系统"
theorem rule_97356cbeecd9_28 (f : Key → Fact) :
    evaluate check_97356cbeecd9_28 f = .opposed ↔ Opposed check_97356cbeecd9_28 f :=
  opposed_iff _ _
example : probes check_97356cbeecd9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第十五条（节选）　督学与被督导单位有利害关系或者其他关系可能影响教育督导工作公正进行的，应当回避。
条件义务
-/
def check_d7e5847b1a5c_15 : Clause := .duty "督学与被督导单位有利害关系或者其他关系可能影响教育督导工作公正进行的" "" "回避"
theorem rule_d7e5847b1a5c_15 (f : Key → Fact) :
    evaluate check_d7e5847b1a5c_15 f = .opposed ↔ Opposed check_d7e5847b1a5c_15 f :=
  opposed_iff _ _
example : probes check_d7e5847b1a5c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第二十七条（节选）　旅行社临时聘用导游为旅游者提供服务的，应当及时足额支付导游服务费用。
条件义务
-/
def check_fbac4d2b03b2_27 : Clause := .duty "旅行社临时聘用导游为旅游者提供服务的" "" "及时足额支付导游服务费用"
theorem rule_fbac4d2b03b2_27 (f : Key → Fact) :
    evaluate check_fbac4d2b03b2_27 f = .opposed ↔ Opposed check_fbac4d2b03b2_27 f :=
  opposed_iff _ _
example : probes check_fbac4d2b03b2_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第四十四条（节选）　高风险旅游项目经营者应当依法投保责任险，并在签订旅游合同时提示旅游者投保包含该项目保障的旅游意外险产品。
并列义务
-/
def check_fbac4d2b03b2_44 : Clause := .both "高风险旅游项目经营者" "依法投保责任险" "在签订旅游合同时提示旅游者投保包含该项目保障的旅游意外险产品"
theorem rule_fbac4d2b03b2_44 (f : Key → Fact) :
    evaluate check_fbac4d2b03b2_44 f = .opposed ↔ Opposed check_fbac4d2b03b2_44 f :=
  opposed_iff _ _
example : probes check_fbac4d2b03b2_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第十四条（节选）　未达到规定比例的，应当按其差额人数和该地区上一年度职工平均工资缴纳残疾人就业保障金。
条件义务
-/
def check_074fdcd7c4ad_14 : Clause := .duty "未达到规定比例的" "" "按其差额人数和该地区上一年度职工平均工资缴纳残疾人就业保障金"
theorem rule_074fdcd7c4ad_14 (f : Key → Fact) :
    evaluate check_074fdcd7c4ad_14 f = .opposed ↔ Opposed check_074fdcd7c4ad_14 f :=
  opposed_iff _ _
example : probes check_074fdcd7c4ad_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第二十七条（节选）　盲人携带导盲犬出入公共场所和乘坐公共交通工具的，相关单位和个人应当给予便利。
条件义务
-/
def check_074fdcd7c4ad_27 : Clause := .duty "盲人携带导盲犬出入公共场所和乘坐公共交通工具的" "相关单位和个人" "给予便利"
theorem rule_074fdcd7c4ad_27 (f : Key → Fact) :
    evaluate check_074fdcd7c4ad_27 f = .opposed ↔ Opposed check_074fdcd7c4ad_27 f :=
  opposed_iff _ _
example : probes check_074fdcd7c4ad_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第三十条（节选）　有关部门对侵害残疾人合法权益的行为未依法处理的，市及区（市）县人民政府负责残疾人工作的机构应当督促其依法处理。
条件义务
-/
def check_074fdcd7c4ad_30 : Clause := .duty "有关部门对侵害残疾人合法权益的行为未依法处理的" "市及区（市）县人民政府负责残疾人工作的机构" "督促其依法处理"
theorem rule_074fdcd7c4ad_30 (f : Key → Fact) :
    evaluate check_074fdcd7c4ad_30 f = .opposed ↔ Opposed check_074fdcd7c4ad_30 f :=
  opposed_iff _ _
example : probes check_074fdcd7c4ad_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第二十条（节选）　遗体因特殊原因需要运出本市的，应当经市民政部门批准。
条件义务
-/
def check_e2dbbb55ca39_20 : Clause := .duty "遗体因特殊原因需要运出本市的" "" "经市民政部门批准"
theorem rule_e2dbbb55ca39_20 (f : Key → Fact) :
    evaluate check_e2dbbb55ca39_20 f = .opposed ↔ Opposed check_e2dbbb55ca39_20 f :=
  opposed_iff _ _
example : probes check_e2dbbb55ca39_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第十五条（节选）　确需修改和变更的，应当按照规划编制程序报原批准机关批准。
条件义务
-/
def check_fe93f5db987d_15 : Clause := .duty "确需修改和变更的" "" "按照规划编制程序报原批准机关批准"
theorem rule_fe93f5db987d_15 (f : Key → Fact) :
    evaluate check_fe93f5db987d_15 f = .opposed ↔ Opposed check_fe93f5db987d_15 f :=
  opposed_iff _ _
example : probes check_fe93f5db987d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第十九条（节选）　种植林木的，应当采取等高条垦、鱼鳞坑等种植方式和有利于水土保持的拦水、排水等措施。
条件义务
-/
def check_fe93f5db987d_19 : Clause := .duty "种植林木的" "" "采取等高条垦、鱼鳞坑等种植方式和有利于水土保持的拦水、排水等措施"
theorem rule_fe93f5db987d_19 (f : Key → Fact) :
    evaluate check_fe93f5db987d_19 f = .opposed ↔ Opposed check_fe93f5db987d_19 f :=
  opposed_iff _ _
example : probes check_fe93f5db987d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第四十二条（节选）　市及有关区（市）县人民政府水行政主管部门发现已报备的生产建设项目中可能存在较严重水土保持问题的，应当进行水土保持设施验收核查。
条件义务
-/
def check_fe93f5db987d_42 : Clause := .duty "市及有关区（市）县人民政府水行政主管部门发现已报备的生产建设项目中可能存在较严重水土保持问题的" "" "进行水土保持设施验收核查"
theorem rule_fe93f5db987d_42 (f : Key → Fact) :
    evaluate check_fe93f5db987d_42 f = .opposed ↔ Opposed check_fe93f5db987d_42 f :=
  opposed_iff _ _
example : probes check_fe93f5db987d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第十三条（节选）　根据经济社会发展水平、水资源承载能力和水环境承载能力等情况的变化确需修改的，应当按原规划编制、报批、备案程序执行。
条件义务
-/
def check_0e48293ea89e_13 : Clause := .duty "根据经济社会发展水平、水资源承载能力和水环境承载能力等情况的变化确需修改的" "" "按原规划编制、报批、备案程序执行"
theorem rule_0e48293ea89e_13 (f : Key → Fact) :
    evaluate check_0e48293ea89e_13 f = .opposed ↔ Opposed check_0e48293ea89e_13 f :=
  opposed_iff _ _
example : probes check_0e48293ea89e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第二十五条（节选）　建设单位未取得取水许可审批文件的，不得开工建设凿井工程。
条件禁止
-/
def check_0e48293ea89e_25 : Clause := .ban "建设单位未取得取水许可审批文件的" "" "开工建设凿井工程"
theorem rule_0e48293ea89e_25 (f : Key → Fact) :
    evaluate check_0e48293ea89e_25 f = .opposed ↔ Opposed check_0e48293ea89e_25 f :=
  opposed_iff _ _
example : probes check_0e48293ea89e_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第二十七条（节选）　依法建成的，应当逐步调整至建筑退缩线以外。
条件义务
-/
def check_5dad91f0e2d5_27 : Clause := .duty "依法建成的" "" "逐步调整至建筑退缩线以外"
theorem rule_5dad91f0e2d5_27 (f : Key → Fact) :
    evaluate check_5dad91f0e2d5_27 f = .opposed ↔ Opposed check_5dad91f0e2d5_27 f :=
  opposed_iff _ _
example : probes check_5dad91f0e2d5_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第三十七条（节选）　市、区（市）县及乡（镇）人民政府应当统筹规划建设农村污水、垃圾处理设施，并保障其正常运行。
并列义务
-/
def check_5dad91f0e2d5_37 : Clause := .both "市、区（市）县及乡（镇）人民政府" "统筹规划建设农村污水、垃圾处理设施" "保障其正常运行"
theorem rule_5dad91f0e2d5_37 (f : Key → Fact) :
    evaluate check_5dad91f0e2d5_37 f = .opposed ↔ Opposed check_5dad91f0e2d5_37 f :=
  opposed_iff _ _
example : probes check_5dad91f0e2d5_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第四十五条（节选）　进行船舶污染物转运、处置的，接收单位与转运单位、转运单位与处置单位应当分别在联单的转运、处置项签字盖章。
条件义务
-/
def check_5dad91f0e2d5_45 : Clause := .duty "进行船舶污染物转运、处置的" "接收单位与转运单位、转运单位与处置单位" "分别在联单的转运、处置项签字盖章"
theorem rule_5dad91f0e2d5_45 (f : Key → Fact) :
    evaluate check_5dad91f0e2d5_45 f = .opposed ↔ Opposed check_5dad91f0e2d5_45 f :=
  opposed_iff _ _
example : probes check_5dad91f0e2d5_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第四十六条（节选）　接收转运处理含有有毒有害物质或者其他危险成分的船舶污染物的，应当符合国家有关危险废物的管理规定。
条件义务
-/
def check_5dad91f0e2d5_46 : Clause := .duty "接收转运处理含有有毒有害物质或者其他危险成分的船舶污染物的" "" "符合国家有关危险废物的管理规定"
theorem rule_5dad91f0e2d5_46 (f : Key → Fact) :
    evaluate check_5dad91f0e2d5_46 f = .opposed ↔ Opposed check_5dad91f0e2d5_46 f :=
  opposed_iff _ _
example : probes check_5dad91f0e2d5_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第十条（节选）　确需调整的，应当按照法定程序审批。
条件义务
-/
def check_f8dcfaf8042b_10 : Clause := .duty "确需调整的" "" "按照法定程序审批"
theorem rule_f8dcfaf8042b_10 (f : Key → Fact) :
    evaluate check_f8dcfaf8042b_10 f = .opposed ↔ Opposed check_f8dcfaf8042b_10 f :=
  opposed_iff _ _
example : probes check_f8dcfaf8042b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文节选
第十七条（节选）　确需在采用外保温材料的墙面和屋顶进行焊接、钻孔等施工作业的，应当采取必要的防火保护措施。
条件义务
-/
def check_f8dcfaf8042b_17 : Clause := .duty "确需在采用外保温材料的墙面和屋顶进行焊接、钻孔等施工作业的" "" "采取必要的防火保护措施"
theorem rule_f8dcfaf8042b_17 (f : Key → Fact) :
    evaluate check_f8dcfaf8042b_17 f = .opposed ↔ Opposed check_f8dcfaf8042b_17 f :=
  opposed_iff _ _
example : probes check_f8dcfaf8042b_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第十九条（节选）　市及区（市）县人民政府自然资源、海洋主管部门应当会同其他有关部门加强对湿地范围内野生动植物资源保护，并依法对西太平洋斑海豹、黑脸琵鹭、黄嘴白鹭及其他珍稀濒危野生动物的繁殖和栖息地、候鸟迁徙通道予以重点保护。
并列义务
-/
def check_417873be954a_19 : Clause := .both "市及区（市）县人民政府自然资源、海洋主管部门" "会同其他有关部门加强对湿地范围内野生动植物资源保护" "依法对西太平洋斑海豹、黑脸琵鹭、黄嘴白鹭及其他珍稀濒危野生动物的繁殖和栖息地、候鸟迁徙通道予以重点保护"
theorem rule_417873be954a_19 (f : Key → Fact) :
    evaluate check_417873be954a_19 f = .opposed ↔ Opposed check_417873be954a_19 f :=
  opposed_iff _ _
example : probes check_417873be954a_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第十九条（节选）　具备成立首次业主大会会议筹备组、召开首次业主大会会议条件的，应当依照《辽宁省物业管理条例》有关规定申请、组建。
条件义务
-/
def check_588eaf6617b7_19 : Clause := .duty "具备成立首次业主大会会议筹备组、召开首次业主大会会议条件的" "" "依照《辽宁省物业管理条例》有关规定申请、组建"
theorem rule_588eaf6617b7_19 (f : Key → Fact) :
    evaluate check_588eaf6617b7_19 f = .opposed ↔ Opposed check_588eaf6617b7_19 f :=
  opposed_iff _ _
example : probes check_588eaf6617b7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第三十六条（节选）　业主要求出具书面答复意见的，业主委员会应当出具。
条件义务
-/
def check_588eaf6617b7_36 : Clause := .duty "业主要求出具书面答复意见的" "业主委员会" "出具"
theorem rule_588eaf6617b7_36 (f : Key → Fact) :
    evaluate check_588eaf6617b7_36 f = .opposed ↔ Opposed check_588eaf6617b7_36 f :=
  opposed_iff _ _
example : probes check_588eaf6617b7_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第五十一条（节选）　设立公共收益账户的，物业服务人应当于公共收益账户设立十五日内将属于业主共有的资金转入公共收益账户。
条件义务
-/
def check_588eaf6617b7_51 : Clause := .duty "设立公共收益账户的" "物业服务人" "于公共收益账户设立十五日内将属于业主共有的资金转入公共收益账户"
theorem rule_588eaf6617b7_51 (f : Key → Fact) :
    evaluate check_588eaf6617b7_51 f = .opposed ↔ Opposed check_588eaf6617b7_51 f :=
  opposed_iff _ _
example : probes check_588eaf6617b7_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第五十六条（节选）　承租人使用物业影响其他业主正常生活的，出租物业的业主应当及时制止。
条件义务
-/
def check_588eaf6617b7_56 : Clause := .duty "承租人使用物业影响其他业主正常生活的" "出租物业的业主" "及时制止"
theorem rule_588eaf6617b7_56 (f : Key → Fact) :
    evaluate check_588eaf6617b7_56 f = .opposed ↔ Opposed check_588eaf6617b7_56 f :=
  opposed_iff _ _
example : probes check_588eaf6617b7_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第十条（节选）　设施开放单位应当按照国家规定开展开放工作，并向社会公示开放时间。
并列义务
-/
def check_320925f3caed_10 : Clause := .both "设施开放单位" "按照国家规定开展开放工作" "向社会公示开放时间"
theorem rule_320925f3caed_10 (f : Key → Fact) :
    evaluate check_320925f3caed_10 f = .opposed ↔ Opposed check_320925f3caed_10 f :=
  opposed_iff _ _
example : probes check_320925f3caed_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第十三条（节选）　产业园区的定位、范围、布局、结构、规模等发生重大调整或者修订的，应当及时重新开展规划环境影响评价工作。
条件义务
-/
def check_320925f3caed_13 : Clause := .duty "产业园区的定位、范围、布局、结构、规模等发生重大调整或者修订的" "" "及时重新开展规划环境影响评价工作"
theorem rule_320925f3caed_13 (f : Key → Fact) :
    evaluate check_320925f3caed_13 f = .opposed ↔ Opposed check_320925f3caed_13 f :=
  opposed_iff _ _
example : probes check_320925f3caed_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第三十四条（节选）　港口、码头以及船舶制造、维修、拆卸等用海单位应当防止污染物、废弃物进入海域，并负责清除本单位用海范围内的生活垃圾和其他废弃物。
并列义务
-/
def check_320925f3caed_34 : Clause := .both "港口、码头以及船舶制造、维修、拆卸等用海单位" "防止污染物、废弃物进入海域" "负责清除本单位用海范围内的生活垃圾和其他废弃物"
theorem rule_320925f3caed_34 (f : Key → Fact) :
    evaluate check_320925f3caed_34 f = .opposed ↔ Opposed check_320925f3caed_34 f :=
  opposed_iff _ _
example : probes check_320925f3caed_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第五十六条（节选）　建筑物外墙采用反光材料的，应当符合国家有关标准。
条件义务
-/
def check_320925f3caed_56 : Clause := .duty "建筑物外墙采用反光材料的" "" "符合国家有关标准"
theorem rule_320925f3caed_56 (f : Key → Fact) :
    evaluate check_320925f3caed_56 f = .opposed ↔ Opposed check_320925f3caed_56 f :=
  opposed_iff _ _
example : probes check_320925f3caed_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第十六条（节选）　已建成的生活垃圾分类收集设施不符合生活垃圾分类投放标准的，应当予以改造。
条件义务
-/
def check_4f9a76a581cd_16 : Clause := .duty "已建成的生活垃圾分类收集设施不符合生活垃圾分类投放标准的" "" "予以改造"
theorem rule_4f9a76a581cd_16 (f : Key → Fact) :
    evaluate check_4f9a76a581cd_16 f = .opposed ↔ Opposed check_4f9a76a581cd_16 f :=
  opposed_iff _ _
example : probes check_4f9a76a581cd_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第十七条（节选）　配置厨余垃圾就地处理设施的，市及区（市）县人民政府应当给予必要的政策支持和技术指导。
条件义务
-/
def check_4f9a76a581cd_17 : Clause := .duty "配置厨余垃圾就地处理设施的" "市及区（市）县人民政府" "给予必要的政策支持和技术指导"
theorem rule_4f9a76a581cd_17 (f : Key → Fact) :
    evaluate check_4f9a76a581cd_17 f = .opposed ↔ Opposed check_4f9a76a581cd_17 f :=
  opposed_iff _ _
example : probes check_4f9a76a581cd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第三十五条（节选）　管理责任人按照上述规定履行管理职责的，有关单位和个人应当予以配合。
条件义务
-/
def check_4f9a76a581cd_35 : Clause := .duty "管理责任人按照上述规定履行管理职责的" "有关单位和个人" "予以配合"
theorem rule_4f9a76a581cd_35 (f : Key → Fact) :
    evaluate check_4f9a76a581cd_35 f = .opposed ↔ Opposed check_4f9a76a581cd_35 f :=
  opposed_iff _ _
example : probes check_4f9a76a581cd_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第三十八条（节选）　因突发事由暂停或者在许可期限内需要终止收集、运输经营服务的，应当按照签订的经营协议办理。
条件义务
-/
def check_4f9a76a581cd_38 : Clause := .duty "因突发事由暂停或者在许可期限内需要终止收集、运输经营服务的" "" "按照签订的经营协议办理"
theorem rule_4f9a76a581cd_38 (f : Key → Fact) :
    evaluate check_4f9a76a581cd_38 f = .opposed ↔ Opposed check_4f9a76a581cd_38 f :=
  opposed_iff _ _
example : probes check_4f9a76a581cd_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第四十七条（节选）　对厨余垃圾实行就地就近无害化处理或者资源化利用的，应当符合环境污染防治相关规定。
条件义务
-/
def check_4f9a76a581cd_47 : Clause := .duty "对厨余垃圾实行就地就近无害化处理或者资源化利用的" "" "符合环境污染防治相关规定"
theorem rule_4f9a76a581cd_47 (f : Key → Fact) :
    evaluate check_4f9a76a581cd_47 f = .opposed ↔ Opposed check_4f9a76a581cd_47 f :=
  opposed_iff _ _
example : probes check_4f9a76a581cd_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第二十条（节选）　社会信用主体查询自身非公开公共信用信息的，应当出具有效身份证明。
条件义务
-/
def check_d15e3820234d_20 : Clause := .duty "社会信用主体查询自身非公开公共信用信息的" "" "出具有效身份证明"
theorem rule_d15e3820234d_20 (f : Key → Fact) :
    evaluate check_d15e3820234d_20 f = .opposed ↔ Opposed check_d15e3820234d_20 f :=
  opposed_iff _ _
example : probes check_d15e3820234d_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第三十三条（节选）　认定单位将社会信用主体列入严重失信主体名单的，应当制作相应的决定文书。
条件义务
-/
def check_d15e3820234d_33 : Clause := .duty "认定单位将社会信用主体列入严重失信主体名单的" "" "制作相应的决定文书"
theorem rule_d15e3820234d_33 (f : Key → Fact) :
    evaluate check_d15e3820234d_33 f = .opposed ↔ Opposed check_d15e3820234d_33 f :=
  opposed_iff _ _
example : probes check_d15e3820234d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第七条（节选）　主要农作物和林木商品种子的生产、经营者必须建立种子生产、经营档案，并保存三年以上。
并列义务
-/
def check_11720c215635_7 : Clause := .both "主要农作物和林木商品种子的生产、经营者" "建立种子生产、经营档案" "保存三年以上"
theorem rule_11720c215635_7 (f : Key → Fact) :
    evaluate check_11720c215635_7 f = .opposed ↔ Opposed check_11720c215635_7 f :=
  opposed_iff _ _
example : probes check_11720c215635_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第十六条（节选）　经营主体歇业期间能够通过法律文书送达地址与其取得联系的，市及区（市）县人民政府市场监督管理主管部门不得以无法联系为由将其列入经营异常名录。
条件禁止
-/
def check_7ac28435bc4a_16 : Clause := .ban "经营主体歇业期间能够通过法律文书送达地址与其取得联系的" "市及区（市）县人民政府市场监督管理主管部门" "以无法联系为由将其列入经营异常名录"
theorem rule_7ac28435bc4a_16 (f : Key → Fact) :
    evaluate check_7ac28435bc4a_16 f = .opposed ↔ Opposed check_7ac28435bc4a_16 f :=
  opposed_iff _ _
example : probes check_7ac28435bc4a_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第十条（节选）　确需变更的，应当按照审批程序报批。
条件义务
-/
def check_146540e08c10_10 : Clause := .duty "确需变更的" "" "按照审批程序报批"
theorem rule_146540e08c10_10 (f : Key → Fact) :
    evaluate check_146540e08c10_10 f = .opposed ↔ Opposed check_146540e08c10_10 f :=
  opposed_iff _ _
example : probes check_146540e08c10_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第三十条（节选）　乘客越站乘车的，应当补交超过部分的票款。
条件义务
-/
def check_146540e08c10_30 : Clause := .duty "乘客越站乘车的" "" "补交超过部分的票款"
theorem rule_146540e08c10_30 (f : Key → Fact) :
    evaluate check_146540e08c10_30 f = .opposed ↔ Opposed check_146540e08c10_30 f :=
  opposed_iff _ _
example : probes check_146540e08c10_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十一条（节选）　建设项目需要配建通信基础设施的，应当按照国家或者行业建设规范和标准配建。
条件义务
-/
def check_b27b22a96bca_11 : Clause := .duty "建设项目需要配建通信基础设施的" "" "按照国家或者行业建设规范和标准配建"
theorem rule_b27b22a96bca_11 (f : Key → Fact) :
    evaluate check_b27b22a96bca_11 f = .opposed ↔ Opposed check_b27b22a96bca_11 f :=
  opposed_iff _ _
example : probes check_b27b22a96bca_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十六条（节选）　不具备共享条件的，应当采用技术改造、扩建等方式实现共享。
条件义务
-/
def check_b27b22a96bca_16 : Clause := .duty "不具备共享条件的" "" "采用技术改造、扩建等方式实现共享"
theorem rule_b27b22a96bca_16 (f : Key → Fact) :
    evaluate check_b27b22a96bca_16 f = .opposed ↔ Opposed check_b27b22a96bca_16 f :=
  opposed_iff _ _
example : probes check_b27b22a96bca_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第十八条（节选）　通信管线需要与燃气、热力、电力、输油等其他管线设施交叉穿越或者平行建设的，应当符合国家规定的间隔距离。
条件义务
-/
def check_b27b22a96bca_18 : Clause := .duty "通信管线需要与燃气、热力、电力、输油等其他管线设施交叉穿越或者平行建设的" "" "符合国家规定的间隔距离"
theorem rule_b27b22a96bca_18 (f : Key → Fact) :
    evaluate check_b27b22a96bca_18 f = .opposed ↔ Opposed check_b27b22a96bca_18 f :=
  opposed_iff _ _
example : probes check_b27b22a96bca_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第二十条（节选）　通信基础设施更新改造涉及其他公共设施的，相关主管部门应当予以协调。
条件义务
-/
def check_b27b22a96bca_20 : Clause := .duty "通信基础设施更新改造涉及其他公共设施的" "相关主管部门" "予以协调"
theorem rule_b27b22a96bca_20 (f : Key → Fact) :
    evaluate check_b27b22a96bca_20 f = .opposed ↔ Opposed check_b27b22a96bca_20 f :=
  opposed_iff _ _
example : probes check_b27b22a96bca_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第三十六条（节选）　邮政企业、快递企业应当为接入市邮政管理部门的信息管理系统预留相应的数据接口，并按规定与市邮政管理部门的信息管理系统联网。
并列义务
-/
def check_282d85aeb833_36 : Clause := .both "邮政企业、快递企业" "为接入市邮政管理部门的信息管理系统预留相应的数据接口" "按规定与市邮政管理部门的信息管理系统联网"
theorem rule_282d85aeb833_36 (f : Key → Fact) :
    evaluate check_282d85aeb833_36 f = .opposed ↔ Opposed check_282d85aeb833_36 f :=
  opposed_iff _ _
example : probes check_282d85aeb833_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第十一条（节选）　因建设需要征用、占用已经依法确权给有关单位和个人使用的土地、沿海滩涂、浅海水域的，应当按国家规定办理有关手续和给予补偿。
条件义务
-/
def check_5dda7c4c56ac_11 : Clause := .duty "因建设需要征用、占用已经依法确权给有关单位和个人使用的土地、沿海滩涂、浅海水域的" "" "按国家规定办理有关手续和给予补偿"
theorem rule_5dda7c4c56ac_11 (f : Key → Fact) :
    evaluate check_5dda7c4c56ac_11 f = .opposed ↔ Opposed check_5dda7c4c56ac_11 f :=
  opposed_iff _ _
example : probes check_5dda7c4c56ac_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第十六条（节选）　港口主管部门应当按照国家有关规定将港口经营人报送的统计资料及时上报，并为港口经营人保守商业秘密。
并列义务
-/
def check_073d63c669fb_16 : Clause := .both "港口主管部门" "按照国家有关规定将港口经营人报送的统计资料及时上报" "为港口经营人保守商业秘密"
theorem rule_073d63c669fb_16 (f : Key → Fact) :
    evaluate check_073d63c669fb_16 f = .opposed ↔ Opposed check_073d63c669fb_16 f :=
  opposed_iff _ _
example : probes check_073d63c669fb_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
