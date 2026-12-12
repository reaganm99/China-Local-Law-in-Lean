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

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第二十八条（节选）　传统村落规划范围内的历史建筑有损毁危险的，所有者、使用者和管理者应当按照历史建筑的原貌在原址上及时维护和修缮。
条件义务
-/
def check_654e8fc2e62e_28 : Clause := .duty "传统村落规划范围内的历史建筑有损毁危险的" "所有者、使用者和管理者" "按照历史建筑的原貌在原址上及时维护和修缮"
theorem rule_654e8fc2e62e_28 (f : Key → Fact) :
    evaluate check_654e8fc2e62e_28 f = .opposed ↔ Opposed check_654e8fc2e62e_28 f :=
  opposed_iff _ _
example : probes check_654e8fc2e62e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第三十三条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当会同文化主管部门每年对传统村落保护和利用工作进行监督检查，并将检查情况向同级人民政府报告。
并列义务
-/
def check_654e8fc2e62e_33 : Clause := .both "县（市、区）人民政府住房和城乡建设主管部门" "会同文化主管部门每年对传统村落保护和利用工作进行监督检查" "将检查情况向同级人民政府报告"
theorem rule_654e8fc2e62e_33 (f : Key → Fact) :
    evaluate check_654e8fc2e62e_33 f = .opposed ↔ Opposed check_654e8fc2e62e_33 f :=
  opposed_iff _ _
example : probes check_654e8fc2e62e_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第三十一条（节选）　企业事业单位和其他生产经营者在城镇污水管网尚未覆盖区域内排放水污染物的，应当按照规定自行建设配套的污水处理设施。
条件义务
-/
def check_1a77aa2fed82_31 : Clause := .duty "企业事业单位和其他生产经营者在城镇污水管网尚未覆盖区域内排放水污染物的" "" "按照规定自行建设配套的污水处理设施"
theorem rule_1a77aa2fed82_31 (f : Key → Fact) :
    evaluate check_1a77aa2fed82_31 f = .opposed ↔ Opposed check_1a77aa2fed82_31 f :=
  opposed_iff _ _
example : probes check_1a77aa2fed82_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第二十二条（节选）　因技术原因或者地下管位限制等其他特殊原因无法埋地敷设的，应当隐蔽设置。
条件义务
-/
def check_cd9587d1fa35_22 : Clause := .duty "因技术原因或者地下管位限制等其他特殊原因无法埋地敷设的" "" "隐蔽设置"
theorem rule_cd9587d1fa35_22 (f : Key → Fact) :
    evaluate check_cd9587d1fa35_22 f = .opposed ↔ Opposed check_cd9587d1fa35_22 f :=
  opposed_iff _ _
example : probes check_cd9587d1fa35_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第十条（节选）　市规划行政主管部门未采纳审查意见的，应当书面说明理由。
条件义务
-/
def check_0b0dd09056fd_10 : Clause := .duty "市规划行政主管部门未采纳审查意见的" "" "书面说明理由"
theorem rule_0b0dd09056fd_10 (f : Key → Fact) :
    evaluate check_0b0dd09056fd_10 f = .opposed ↔ Opposed check_0b0dd09056fd_10 f :=
  opposed_iff _ _
example : probes check_0b0dd09056fd_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6
原文节选
第十六条（节选）　因建设项目施工造成城市绿化以及绿化设施损坏的，建设单位应当依法承担赔偿责任。
条件义务
-/
def check_0b0dd09056fd_16 : Clause := .duty "因建设项目施工造成城市绿化以及绿化设施损坏的" "建设单位" "依法承担赔偿责任"
theorem rule_0b0dd09056fd_16 (f : Key → Fact) :
    evaluate check_0b0dd09056fd_16 f = .opposed ↔ Opposed check_0b0dd09056fd_16 f :=
  opposed_iff _ _
example : probes check_0b0dd09056fd_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市禁止生产销售使用含磷洗涤用品条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8
原文节选
第九条（节选）　市、县（市、区）市场监督管理部门应当对生产、销售和使用的洗涤用品进行抽查检验，并将抽查检验情况以及处理结果及时向社会公布。
并列义务
-/
def check_52205bd049f5_9 : Clause := .both "市、县（市、区）市场监督管理部门" "对生产、销售和使用的洗涤用品进行抽查检验" "将抽查检验情况以及处理结果及时向社会公布"
theorem rule_52205bd049f5_9 (f : Key → Fact) :
    evaluate check_52205bd049f5_9 f = .opposed ↔ Opposed check_52205bd049f5_9 f :=
  opposed_iff _ _
example : probes check_52205bd049f5_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第十八条（节选）　报送的相关材料不符合前三款规定的，应当补充完善。
条件义务
-/
def check_ff8c0b74d175_18 : Clause := .duty "报送的相关材料不符合前三款规定的" "" "补充完善"
theorem rule_ff8c0b74d175_18 (f : Key → Fact) :
    evaluate check_ff8c0b74d175_18 f = .opposed ↔ Opposed check_ff8c0b74d175_18 f :=
  opposed_iff _ _
example : probes check_ff8c0b74d175_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_ff8c0b74d175_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_ff8c0b74d175_37 (f : Key → Fact) :
    evaluate check_ff8c0b74d175_37 f = .opposed ↔ Opposed check_ff8c0b74d175_37 f :=
  opposed_iff _ _
example : probes check_ff8c0b74d175_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十八条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_ff8c0b74d175_48 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_ff8c0b74d175_48 (f : Key → Fact) :
    evaluate check_ff8c0b74d175_48 f = .opposed ↔ Opposed check_ff8c0b74d175_48 f :=
  opposed_iff _ _
example : probes check_ff8c0b74d175_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第四十九条（节选）　市人民代表大会监察法制和司法委员会与有关的专门委员会之间对法规草案的重要问题不能取得一致意见的，应当向常务委员会主任会议报告。
条件义务
-/
def check_ff8c0b74d175_49 : Clause := .duty "市人民代表大会监察法制和司法委员会与有关的专门委员会之间对法规草案的重要问题不能取得一致意见的" "" "向常务委员会主任会议报告"
theorem rule_ff8c0b74d175_49 (f : Key → Fact) :
    evaluate check_ff8c0b74d175_49 f = .opposed ↔ Opposed check_ff8c0b74d175_49 f :=
  opposed_iff _ _
example : probes check_ff8c0b74d175_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第五十九条（节选）　决定对市人民代表大会通过的地方性法规不再报请批准的，应当向下一次市人民代表大会会议报告。
条件义务
-/
def check_ff8c0b74d175_59 : Clause := .duty "决定对市人民代表大会通过的地方性法规不再报请批准的" "" "向下一次市人民代表大会会议报告"
theorem rule_ff8c0b74d175_59 (f : Key → Fact) :
    evaluate check_ff8c0b74d175_59 f = .opposed ↔ Opposed check_ff8c0b74d175_59 f :=
  opposed_iff _ _
example : probes check_ff8c0b74d175_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第七十四条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
条件义务
-/
def check_ff8c0b74d175_74 : Clause := .duty "地方性法规部分条文被修改的" "" "公布新的地方性法规文本"
theorem rule_ff8c0b74d175_74 (f : Key → Fact) :
    evaluate check_ff8c0b74d175_74 f = .opposed ↔ Opposed check_ff8c0b74d175_74 f :=
  opposed_iff _ _
example : probes check_ff8c0b74d175_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第七十六条（节选）　有关国家机关不能在期限内作出配套的具体规定的，应当向常务委员会报告并说明情况。
条件义务
-/
def check_ff8c0b74d175_76 : Clause := .duty "有关国家机关不能在期限内作出配套的具体规定的" "" "向常务委员会报告并说明情况"
theorem rule_ff8c0b74d175_76 (f : Key → Fact) :
    evaluate check_ff8c0b74d175_76 f = .opposed ↔ Opposed check_ff8c0b74d175_76 f :=
  opposed_iff _ _
example : probes check_ff8c0b74d175_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第二十一条（节选）　绩效管理工作机构应当对绩效责任单位提出的复核申请进行复核，并形成复核意见。
并列义务
-/
def check_9e157b928472_21 : Clause := .both "绩效管理工作机构" "对绩效责任单位提出的复核申请进行复核" "形成复核意见"
theorem rule_9e157b928472_21 (f : Key → Fact) :
    evaluate check_9e157b928472_21 f = .opposed ↔ Opposed check_9e157b928472_21 f :=
  opposed_iff _ _
example : probes check_9e157b928472_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《玉林市苏烟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2
原文节选
第十一条（节选）　市人民政府和北流市、玉州区人民政府应当在苏烟水库饮用水水源保护区边界设立明确的地理界标和宣传牌，并在显著位置设立警示标志。
并列义务
-/
def check_f9cf6eaa915d_11 : Clause := .both "市人民政府和北流市、玉州区人民政府" "在苏烟水库饮用水水源保护区边界设立明确的地理界标和宣传牌" "在显著位置设立警示标志"
theorem rule_f9cf6eaa915d_11 (f : Key → Fact) :
    evaluate check_f9cf6eaa915d_11 f = .opposed ↔ Opposed check_f9cf6eaa915d_11 f :=
  opposed_iff _ _
example : probes check_f9cf6eaa915d_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
