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

/- 《青海省人大常委会关于预算审查前听取省人大代表和社会各界意见建议的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801801142fb
原文节选
第三条（节选）　省人民政府及其财政部门举行关于预算编制的会议、集中编制和调整预算方案时，应当邀请省人大财经委参加。
阶段义务
-/
def check_534bc7be58d3_3 : Clause := .duty "省人民政府及其财政部门举行关于预算编制的会议、集中编制和调整预算方案时" "" "邀请省人大财经委参加"
theorem rule_534bc7be58d3_3 (f : Key → Fact) :
    evaluate check_534bc7be58d3_3 f = .opposed ↔ Opposed check_534bc7be58d3_3 f :=
  opposed_iff _ _
example : probes check_534bc7be58d3_3 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第十条（节选）　本省进行专业技术职称评聘时，应当将发明人、设计人已经实施并取得经济或者社会效益的相关专利作为评审的重要因素。
阶段义务
-/
def check_aeb4c8f906f4_10 : Clause := .duty "本省进行专业技术职称评聘时" "" "将发明人、设计人已经实施并取得经济或者社会效益的相关专利作为评审的重要因素"
theorem rule_aeb4c8f906f4_10 (f : Key → Fact) :
    evaluate check_aeb4c8f906f4_10 f = .opposed ↔ Opposed check_aeb4c8f906f4_10 f :=
  opposed_iff _ _
example : probes check_aeb4c8f906f4_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第二十三条（节选）　省人大代表如有变动时，应当及时报告原选举单位转报省人大常委会备案。
阶段义务
-/
def check_aab7dead4818_23 : Clause := .duty "省人大代表如有变动时" "" "及时报告原选举单位转报省人大常委会备案"
theorem rule_aab7dead4818_23 (f : Key → Fact) :
    evaluate check_aab7dead4818_23 f = .opposed ↔ Opposed check_aab7dead4818_23 f :=
  opposed_iff _ _
example : probes check_aab7dead4818_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十四条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的省人民代表大会代表列席会议。
阶段义务
-/
def check_e847b4816944_34 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的省人民代表大会代表列席会议"
theorem rule_e847b4816944_34 (f : Key → Fact) :
    evaluate check_e847b4816944_34 f = .opposed ↔ Opposed check_e847b4816944_34 f :=
  opposed_iff _ _
example : probes check_e847b4816944_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第三十五条（节选）　辅警离职时，应当交回配发的工作证件、服装、标识和装备。
阶段义务
-/
def check_8259e09b21f0_35 : Clause := .duty "辅警离职时" "" "交回配发的工作证件、服装、标识和装备"
theorem rule_8259e09b21f0_35 (f : Key → Fact) :
    evaluate check_8259e09b21f0_35 f = .opposed ↔ Opposed check_8259e09b21f0_35 f :=
  opposed_iff _ _
example : probes check_8259e09b21f0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二十九条（节选）　交通运输综合行政执法人员依法进行超限运输检查时，应当确保公路安全和畅通。
阶段义务
-/
def check_15f3f914075c_29 : Clause := .duty "交通运输综合行政执法人员依法进行超限运输检查时" "" "确保公路安全和畅通"
theorem rule_15f3f914075c_29 (f : Key → Fact) :
    evaluate check_15f3f914075c_29 f = .opposed ↔ Opposed check_15f3f914075c_29 f :=
  opposed_iff _ _
example : probes check_15f3f914075c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第三十三条（节选）　交通运输主管部门接到超限运输申请后，应当根据实际情况组织人员勘测通行路线。
阶段义务
-/
def check_15f3f914075c_33 : Clause := .duty "交通运输主管部门接到超限运输申请后" "" "根据实际情况组织人员勘测通行路线"
theorem rule_15f3f914075c_33 (f : Key → Fact) :
    evaluate check_15f3f914075c_33 f = .opposed ↔ Opposed check_15f3f914075c_33 f :=
  opposed_iff _ _
example : probes check_15f3f914075c_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第八条（节选）　代表议案在报请主席团审议之前，大会秘书处、专门委员会或者议案审查委员会应当审查提出议案的代表人数、内容、时间等是否符合法律、法规规定。
阶段义务
-/
def check_19b73bc83fbb_8 : Clause := .duty "代表议案在报请主席团审议之前" "大会秘书处、专门委员会或者议案审查委员会" "审查提出议案的代表人数、内容、时间等是否符合法律、法规规定"
theorem rule_19b73bc83fbb_8 (f : Key → Fact) :
    evaluate check_19b73bc83fbb_8 f = .opposed ↔ Opposed check_19b73bc83fbb_8 f :=
  opposed_iff _ _
example : probes check_19b73bc83fbb_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第三十三条（节选）　司法鉴定机构受理鉴定委托后，应当指定本机构两名以上具有委托鉴定事项执业资格的司法鉴定人进行鉴定。
阶段义务
-/
def check_10e746c3e530_33 : Clause := .duty "司法鉴定机构受理鉴定委托后" "" "指定本机构两名以上具有委托鉴定事项执业资格的司法鉴定人进行鉴定"
theorem rule_10e746c3e530_33 (f : Key → Fact) :
    evaluate check_10e746c3e530_33 f = .opposed ↔ Opposed check_10e746c3e530_33 f :=
  opposed_iff _ _
example : probes check_10e746c3e530_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第四十一条（节选）　根据审查要求、审查建议进行的规范性文件审查工作结束后，备案审查工作机构应当将审查结果书面或者口头反馈审查要求、审查建议提起人。
阶段义务
-/
def check_b29b9a103b77_41 : Clause := .duty "根据审查要求、审查建议进行的规范性文件审查工作结束后" "备案审查工作机构" "将审查结果书面或者口头反馈审查要求、审查建议提起人"
theorem rule_b29b9a103b77_41 (f : Key → Fact) :
    evaluate check_b29b9a103b77_41 f = .opposed ↔ Opposed check_b29b9a103b77_41 f :=
  opposed_iff _ _
example : probes check_b29b9a103b77_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c019071327f8d2570
原文节选
第三十一条（节选）　省人民政府制定国民经济和社会发展五年规划时，应当提出生物多样性保护目标和主要任务。
阶段义务
-/
def check_725980c6b219_31 : Clause := .duty "省人民政府制定国民经济和社会发展五年规划时" "" "提出生物多样性保护目标和主要任务"
theorem rule_725980c6b219_31 (f : Key → Fact) :
    evaluate check_725980c6b219_31 f = .opposed ↔ Opposed check_725980c6b219_31 f :=
  opposed_iff _ _
example : probes check_725980c6b219_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第二十二条（节选）　房屋征收范围确定后，房屋征收部门应当公开发布征收评估报名公告。
阶段义务
-/
def check_4379b9a28128_22 : Clause := .duty "房屋征收范围确定后" "房屋征收部门" "公开发布征收评估报名公告"
theorem rule_4379b9a28128_22 (f : Key → Fact) :
    evaluate check_4379b9a28128_22 f = .opposed ↔ Opposed check_4379b9a28128_22 f :=
  opposed_iff _ _
example : probes check_4379b9a28128_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第三十条（节选）　在安排地方病防治资金时，应当优先考虑地方病重病区。
阶段义务
-/
def check_1a5f89e11c3b_30 : Clause := .duty "在安排地方病防治资金时" "" "优先考虑地方病重病区"
theorem rule_1a5f89e11c3b_30 (f : Key → Fact) :
    evaluate check_1a5f89e11c3b_30 f = .opposed ↔ Opposed check_1a5f89e11c3b_30 f :=
  opposed_iff _ _
example : probes check_1a5f89e11c3b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第二十六条（节选）　宗教事务部门批准后，应当依法办理规划、建设等手续。
阶段义务
-/
def check_f3c20823b84a_26 : Clause := .duty "宗教事务部门批准后" "" "依法办理规划、建设等手续"
theorem rule_f3c20823b84a_26 (f : Key → Fact) :
    evaluate check_f3c20823b84a_26 f = .opposed ↔ Opposed check_f3c20823b84a_26 f :=
  opposed_iff _ _
example : probes check_f3c20823b84a_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943af66f9e3e19
原文节选
第二十三条（节选）　专业队伍的人员参加训练期间，所在单位应当给予和在岗人员同等的待遇。
阶段义务
-/
def check_68c14068fbf3_23 : Clause := .duty "专业队伍的人员参加训练期间" "所在单位" "给予和在岗人员同等的待遇"
theorem rule_68c14068fbf3_23 (f : Key → Fact) :
    evaluate check_68c14068fbf3_23 f = .opposed ↔ Opposed check_68c14068fbf3_23 f :=
  opposed_iff _ _
example : probes check_68c14068fbf3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第四十九条（节选）　少数民族代表执行代表职务时，有关部门应当在语言文字、生活习惯等方面给予必要的帮助和照顾。
阶段义务
-/
def check_934efe060df5_49 : Clause := .duty "少数民族代表执行代表职务时" "有关部门" "在语言文字、生活习惯等方面给予必要的帮助和照顾"
theorem rule_934efe060df5_49 (f : Key → Fact) :
    evaluate check_934efe060df5_49 f = .opposed ↔ Opposed check_934efe060df5_49 f :=
  opposed_iff _ _
example : probes check_934efe060df5_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第五十条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_934efe060df5_50 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_934efe060df5_50 (f : Key → Fact) :
    evaluate check_934efe060df5_50 f = .opposed ↔ Opposed check_934efe060df5_50 f :=
  opposed_iff _ _
example : probes check_934efe060df5_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第十六条（节选）　上述规划在报送审批时，应当将本级人民代表大会常务委员会组成人员或者人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送。
阶段义务
-/
def check_06da40a84176_16 : Clause := .duty "上述规划在报送审批时" "" "将本级人民代表大会常务委员会组成人员或者人民代表大会代表的审议意见和根据审议意见修改规划的情况一并报送"
theorem rule_06da40a84176_16 (f : Key → Fact) :
    evaluate check_06da40a84176_16 f = .opposed ↔ Opposed check_06da40a84176_16 f :=
  opposed_iff _ _
example : probes check_06da40a84176_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三十四条（节选）　建设工程开工后，建设单位应当在施工现场公示规划许可内容和建设工程设计方案。
阶段义务
-/
def check_06da40a84176_34 : Clause := .duty "建设工程开工后" "建设单位" "在施工现场公示规划许可内容和建设工程设计方案"
theorem rule_06da40a84176_34 (f : Key → Fact) :
    evaluate check_06da40a84176_34 f = .opposed ↔ Opposed check_06da40a84176_34 f :=
  opposed_iff _ _
example : probes check_06da40a84176_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十一条（节选）　地方国家机关检查涉及职工切身利益的法律、法规和规章的实施情况时，应当有工会代表参加。
阶段义务
-/
def check_caa763980188_31 : Clause := .duty "地方国家机关检查涉及职工切身利益的法律、法规和规章的实施情况时" "" "有工会代表参加"
theorem rule_caa763980188_31 (f : Key → Fact) :
    evaluate check_caa763980188_31 f = .opposed ↔ Opposed check_caa763980188_31 f :=
  opposed_iff _ _
example : probes check_caa763980188_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第二十四条（节选）　评标委员会在完成评标后，应当向招标人提交书面评标报告和推荐中标候选人。
阶段义务
-/
def check_d9776e78a871_24 : Clause := .duty "评标委员会在完成评标后" "" "向招标人提交书面评标报告和推荐中标候选人"
theorem rule_d9776e78a871_24 (f : Key → Fact) :
    evaluate check_d9776e78a871_24 f = .opposed ↔ Opposed check_d9776e78a871_24 f :=
  opposed_iff _ _
example : probes check_d9776e78a871_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第十八条（节选）　历史文化名城批准公布后，所在地县级以上人民政府应当组织编制历史文化名城保护规划。
阶段义务
-/
def check_b050fcd417b2_18 : Clause := .duty "历史文化名城批准公布后" "所在地县级以上人民政府" "组织编制历史文化名城保护规划"
theorem rule_b050fcd417b2_18 (f : Key → Fact) :
    evaluate check_b050fcd417b2_18 f = .opposed ↔ Opposed check_b050fcd417b2_18 f :=
  opposed_iff _ _
example : probes check_b050fcd417b2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第二十四条（节选）　考古工作单位在进行考古调查、勘探前，应当向考古工作所在地文物行政部门交验省人民政府文物行政部门的批准文件。
阶段义务
-/
def check_b050fcd417b2_24 : Clause := .duty "考古工作单位在进行考古调查、勘探前" "" "向考古工作所在地文物行政部门交验省人民政府文物行政部门的批准文件"
theorem rule_b050fcd417b2_24 (f : Key → Fact) :
    evaluate check_b050fcd417b2_24 f = .opposed ↔ Opposed check_b050fcd417b2_24 f :=
  opposed_iff _ _
example : probes check_b050fcd417b2_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第四十四条（节选）　未经文物行政部门批准，文物收藏单位不得向文物复制单位或者个人提供文物资料。
批准或同意等前提
-/
def check_b050fcd417b2_44 : Clause := .ban "未经文物行政部门批准" "文物收藏单位" "向文物复制单位或者个人提供文物资料"
theorem rule_b050fcd417b2_44 (f : Key → Fact) :
    evaluate check_b050fcd417b2_44 f = .opposed ↔ Opposed check_b050fcd417b2_44 f :=
  opposed_iff _ _
example : probes check_b050fcd417b2_44 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第七条（节选）　渔政检查人员执行公务时，必须出示省渔业行政主管部门统一核发的检查证件。
阶段义务
-/
def check_a0f29f0a6fec_7 : Clause := .duty "渔政检查人员执行公务时" "" "出示省渔业行政主管部门统一核发的检查证件"
theorem rule_a0f29f0a6fec_7 (f : Key → Fact) :
    evaluate check_a0f29f0a6fec_7 f = .opposed ↔ Opposed check_a0f29f0a6fec_7 f :=
  opposed_iff _ _
example : probes check_a0f29f0a6fec_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第二十六条（节选）　矿山安全监督人员执行公务时，应当出示《国家矿山安全监察员证》和监察标志。
阶段义务
-/
def check_92ee84967417_26 : Clause := .duty "矿山安全监督人员执行公务时" "" "出示《国家矿山安全监察员证》和监察标志"
theorem rule_92ee84967417_26 (f : Key → Fact) :
    evaluate check_92ee84967417_26 f = .opposed ↔ Opposed check_92ee84967417_26 f :=
  opposed_iff _ _
example : probes check_92ee84967417_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741031b0475a86
原文节选
第二十九条（节选）　施工图审查机构在对施工图设计文件进行审查时，应当对建筑节能进行专项审查。
阶段义务
-/
def check_c7cf16e358ea_29 : Clause := .duty "施工图审查机构在对施工图设计文件进行审查时" "" "对建筑节能进行专项审查"
theorem rule_c7cf16e358ea_29 (f : Key → Fact) :
    evaluate check_c7cf16e358ea_29 f = .opposed ↔ Opposed check_c7cf16e358ea_29 f :=
  opposed_iff _ _
example : probes check_c7cf16e358ea_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十五条（节选）　未经批准，不得在禁猎期内猎捕和进行其他妨害野生动物生存繁衍的活动。
批准或同意等前提
-/
def check_af9bf155eacf_15 : Clause := .ban "未经批准" "" "在禁猎期内猎捕和进行其他妨害野生动物生存繁衍的活动"
theorem rule_af9bf155eacf_15 (f : Key → Fact) :
    evaluate check_af9bf155eacf_15 f = .opposed ↔ Opposed check_af9bf155eacf_15 f :=
  opposed_iff _ _
example : probes check_af9bf155eacf_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第十六条（节选）　未经西宁市人民政府批准，不得在西宁火车站广场举行集会、游行、示威。
批准或同意等前提
-/
def check_50a0708a700a_16 : Clause := .ban "未经西宁市人民政府批准" "" "在西宁火车站广场举行集会、游行、示威"
theorem rule_50a0708a700a_16 (f : Key → Fact) :
    evaluate check_50a0708a700a_16 f = .opposed ↔ Opposed check_50a0708a700a_16 f :=
  opposed_iff _ _
example : probes check_50a0708a700a_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十八条（节选）　医疗卫生机构和医疗保健机构在开展婚前保健、孕产期保健、儿童保健、预防接种等服务时，应当对有关人员开展科学养育知识和婴幼儿早期发展的宣传和指导。
阶段义务
-/
def check_640598eb8fb8_38 : Clause := .duty "医疗卫生机构和医疗保健机构在开展婚前保健、孕产期保健、儿童保健、预防接种等服务时" "" "对有关人员开展科学养育知识和婴幼儿早期发展的宣传和指导"
theorem rule_640598eb8fb8_38 (f : Key → Fact) :
    evaluate check_640598eb8fb8_38 f = .opposed ↔ Opposed check_640598eb8fb8_38 f :=
  opposed_iff _ _
example : probes check_640598eb8fb8_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第九条（节选）　省外勘察、设计、施工、工程总承包和中介服务等单位在本省行政区域内从事建设工程活动之前，应当持有关证照向省人民政府建设行政管理部门备案。
阶段义务
-/
def check_37664d9b87a1_9 : Clause := .duty "省外勘察、设计、施工、工程总承包和中介服务等单位在本省行政区域内从事建设工程活动之前" "" "持有关证照向省人民政府建设行政管理部门备案"
theorem rule_37664d9b87a1_9 (f : Key → Fact) :
    evaluate check_37664d9b87a1_9 f = .opposed ↔ Opposed check_37664d9b87a1_9 f :=
  opposed_iff _ _
example : probes check_37664d9b87a1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第二十九条（节选）　建设单位在领取施工许可证或者开工报告前，应当按照国家和省有关规定办理质量监督手续。
阶段义务
-/
def check_37664d9b87a1_29 : Clause := .duty "建设单位在领取施工许可证或者开工报告前" "" "按照国家和省有关规定办理质量监督手续"
theorem rule_37664d9b87a1_29 (f : Key → Fact) :
    evaluate check_37664d9b87a1_29 f = .opposed ↔ Opposed check_37664d9b87a1_29 f :=
  opposed_iff _ _
example : probes check_37664d9b87a1_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门在制定和实施投资计划时，应当将节能、节水、节地、节材和资源综合利用等项目作为重点投资领域。
阶段义务
-/
def check_a8790f13aa39_39 : Clause := .duty "县级以上人民政府及其有关部门在制定和实施投资计划时" "" "将节能、节水、节地、节材和资源综合利用等项目作为重点投资领域"
theorem rule_a8790f13aa39_39 (f : Key → Fact) :
    evaluate check_a8790f13aa39_39 f = .opposed ↔ Opposed check_a8790f13aa39_39 f :=
  opposed_iff _ _
example : probes check_a8790f13aa39_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第八条（节选）　广告经营者和广告发布者设置、发布户外广告时，应当发布不低于其发布广告总数百分之三的公益广告。
阶段义务
-/
def check_0466b24a3275_8 : Clause := .duty "广告经营者和广告发布者设置、发布户外广告时" "" "发布不低于其发布广告总数百分之三的公益广告"
theorem rule_0466b24a3275_8 (f : Key → Fact) :
    evaluate check_0466b24a3275_8 f = .opposed ↔ Opposed check_0466b24a3275_8 f :=
  opposed_iff _ _
example : probes check_0466b24a3275_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三十一条（节选）　组团旅行社与其他旅行社转接待时，应当订立委托合同。
阶段义务
-/
def check_6b7d01b36648_31 : Clause := .duty "组团旅行社与其他旅行社转接待时" "" "订立委托合同"
theorem rule_6b7d01b36648_31 (f : Key → Fact) :
    evaluate check_6b7d01b36648_31 f = .opposed ↔ Opposed check_6b7d01b36648_31 f :=
  opposed_iff _ _
example : probes check_6b7d01b36648_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第十四条（节选）　移交档案时，应当将大事记、组织沿革、资料汇编等档案开发利用成果一并移交国家档案馆保管。
阶段义务
-/
def check_fe9300b3a859_14 : Clause := .duty "移交档案时" "" "将大事记、组织沿革、资料汇编等档案开发利用成果一并移交国家档案馆保管"
theorem rule_fe9300b3a859_14 (f : Key → Fact) :
    evaluate check_fe9300b3a859_14 f = .opposed ↔ Opposed check_fe9300b3a859_14 f :=
  opposed_iff _ _
example : probes check_fe9300b3a859_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第二十六条（节选）　合同期满时，应当优先与残疾职工续签合同。
阶段义务
-/
def check_73df013f4bfe_26 : Clause := .duty "合同期满时" "" "优先与残疾职工续签合同"
theorem rule_73df013f4bfe_26 (f : Key → Fact) :
    evaluate check_73df013f4bfe_26 f = .opposed ↔ Opposed check_73df013f4bfe_26 f :=
  opposed_iff _ _
example : probes check_73df013f4bfe_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十七条（节选）　气象预报超出本服务区时，应当使用跨区的适时气象预报。
阶段义务
-/
def check_88d50fc3e043_17 : Clause := .duty "气象预报超出本服务区时" "" "使用跨区的适时气象预报"
theorem rule_88d50fc3e043_17 (f : Key → Fact) :
    evaluate check_88d50fc3e043_17 f = .opposed ↔ Opposed check_88d50fc3e043_17 f :=
  opposed_iff _ _
example : probes check_88d50fc3e043_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第二十二条（节选）　气象灾害发生后，当地人民政府有关部门应当及时将灾害情况通报当地气象主管机构。
阶段义务
-/
def check_88d50fc3e043_22 : Clause := .duty "气象灾害发生后" "当地人民政府有关部门" "及时将灾害情况通报当地气象主管机构"
theorem rule_88d50fc3e043_22 (f : Key → Fact) :
    evaluate check_88d50fc3e043_22 f = .opposed ↔ Opposed check_88d50fc3e043_22 f :=
  opposed_iff _ _
example : probes check_88d50fc3e043_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017410b0c5cd5fb2
原文节选
第十六条（节选）　县级以上人民政府有关部门在编制城乡规划和进行国家重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目建设前，应当进行气候可行性论证或者气象灾害风险评估。
阶段义务
-/
def check_6da46b3c6fbf_16 : Clause := .duty "县级以上人民政府有关部门在编制城乡规划和进行国家重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目建设前" "" "进行气候可行性论证或者气象灾害风险评估"
theorem rule_6da46b3c6fbf_16 (f : Key → Fact) :
    evaluate check_6da46b3c6fbf_16 f = .opposed ↔ Opposed check_6da46b3c6fbf_16 f :=
  opposed_iff _ _
example : probes check_6da46b3c6fbf_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa23013ae8
原文节选
第二十二条（节选）　公务员录用和晋升职务、事业单位招聘工作人员时，应当将相关法律知识列入考试、考核内容。
阶段义务
-/
def check_f407cb3cd8e6_22 : Clause := .duty "公务员录用和晋升职务、事业单位招聘工作人员时" "" "将相关法律知识列入考试、考核内容"
theorem rule_f407cb3cd8e6_22 (f : Key → Fact) :
    evaluate check_f407cb3cd8e6_22 f = .opposed ↔ Opposed check_f407cb3cd8e6_22 f :=
  opposed_iff _ _
example : probes check_f407cb3cd8e6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第二十七条（节选）　特殊建设工程竣工验收后，建设单位应当向住房和城乡建设主管部门申请消防验收。
阶段义务
-/
def check_355d2b53d59e_27 : Clause := .duty "特殊建设工程竣工验收后" "建设单位" "向住房和城乡建设主管部门申请消防验收"
theorem rule_355d2b53d59e_27 (f : Key → Fact) :
    evaluate check_355d2b53d59e_27 f = .opposed ↔ Opposed check_355d2b53d59e_27 f :=
  opposed_iff _ _
example : probes check_355d2b53d59e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第十三条（节选）　城乡规划行政主管部门在规划许可、验收过程中，应当对物业服务用房建筑面积、位置等作为规划设计指标进行审查。
阶段义务
-/
def check_e5747f0801cf_13 : Clause := .duty "城乡规划行政主管部门在规划许可、验收过程中" "" "对物业服务用房建筑面积、位置等作为规划设计指标进行审查"
theorem rule_e5747f0801cf_13 (f : Key → Fact) :
    evaluate check_e5747f0801cf_13 f = .opposed ↔ Opposed check_e5747f0801cf_13 f :=
  opposed_iff _ _
example : probes check_e5747f0801cf_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第三十四条（节选）　电梯检测工作完成后，检测机构应当及时向电梯使用单位出具检测情况告知书。
阶段义务
-/
def check_f59bb485620d_34 : Clause := .duty "电梯检测工作完成后" "检测机构" "及时向电梯使用单位出具检测情况告知书"
theorem rule_f59bb485620d_34 (f : Key → Fact) :
    evaluate check_f59bb485620d_34 f = .opposed ↔ Opposed check_f59bb485620d_34 f :=
  opposed_iff _ _
example : probes check_f59bb485620d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第八条（节选）　省人民政府地质矿产主管部门在负责组织制订全省矿产资源勘查、开发规划时，应当优先安排民族自治地区矿产资源的勘查、开采。
阶段义务
-/
def check_06a1ef19c08b_8 : Clause := .duty "省人民政府地质矿产主管部门在负责组织制订全省矿产资源勘查、开发规划时" "" "优先安排民族自治地区矿产资源的勘查、开采"
theorem rule_06a1ef19c08b_8 (f : Key → Fact) :
    evaluate check_06a1ef19c08b_8 f = .opposed ↔ Opposed check_06a1ef19c08b_8 f :=
  opposed_iff _ _
example : probes check_06a1ef19c08b_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第四十七条（节选）　未经批准，矿山企业不得核减矿产储量。
批准或同意等前提
-/
def check_06a1ef19c08b_47 : Clause := .ban "未经批准" "矿山企业" "核减矿产储量"
theorem rule_06a1ef19c08b_47 (f : Key → Fact) :
    evaluate check_06a1ef19c08b_47 f = .opposed ↔ Opposed check_06a1ef19c08b_47 f :=
  opposed_iff _ _
example : probes check_06a1ef19c08b_47 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十七条（节选）　企业召开涉及科学技术工作者切身利益的会议或者调解因技术承包、技术改造、技术咨询和服务以及成果转化等引起的争议时，应当邀请科协参加并听取其意见。
阶段义务
-/
def check_9bed4676d564_17 : Clause := .duty "企业召开涉及科学技术工作者切身利益的会议或者调解因技术承包、技术改造、技术咨询和服务以及成果转化等引起的争议时" "" "邀请科协参加并听取其意见"
theorem rule_9bed4676d564_17 (f : Key → Fact) :
    evaluate check_9bed4676d564_17 f = .opposed ↔ Opposed check_9bed4676d564_17 f :=
  opposed_iff _ _
example : probes check_9bed4676d564_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第六条（节选）　制定科学技术发展规划和重大决策、确定科学技术的重大项目以及与科学技术密切联系的重大项目时，应当进行科学论证。
阶段义务
-/
def check_522700cae99f_6 : Clause := .duty "制定科学技术发展规划和重大决策、确定科学技术的重大项目以及与科学技术密切联系的重大项目时" "" "进行科学论证"
theorem rule_522700cae99f_6 (f : Key → Fact) :
    evaluate check_522700cae99f_6 f = .opposed ↔ Opposed check_522700cae99f_6 f :=
  opposed_iff _ _
example : probes check_522700cae99f_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第十三条（节选）　老年人患病住院治疗期间，子女所在单位应当依据医疗机构的住院证明给予其陪护假。
阶段义务
-/
def check_c62b7ada4f1a_13 : Clause := .duty "老年人患病住院治疗期间" "子女所在单位" "依据医疗机构的住院证明给予其陪护假"
theorem rule_c62b7ada4f1a_13 (f : Key → Fact) :
    evaluate check_c62b7ada4f1a_13 f = .opposed ↔ Opposed check_c62b7ada4f1a_13 f :=
  opposed_iff _ _
example : probes check_c62b7ada4f1a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第二十条（节选）　各级人民政府在实施公共租赁住房等住房保障制度或者进行危旧房屋改造时，应当优先照顾符合条件的老年人。
阶段义务
-/
def check_c62b7ada4f1a_20 : Clause := .duty "各级人民政府在实施公共租赁住房等住房保障制度或者进行危旧房屋改造时" "" "优先照顾符合条件的老年人"
theorem rule_c62b7ada4f1a_20 (f : Key → Fact) :
    evaluate check_c62b7ada4f1a_20 f = .opposed ↔ Opposed check_c62b7ada4f1a_20 f :=
  opposed_iff _ _
example : probes check_c62b7ada4f1a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffadc140e9
原文节选
第十二条（节选）　行政机构设立、撤销、合并方案呈报前，应当征求同级人民代表大会常务委员会的意见。
阶段义务
-/
def check_889904a46535_12 : Clause := .duty "行政机构设立、撤销、合并方案呈报前" "" "征求同级人民代表大会常务委员会的意见"
theorem rule_889904a46535_12 (f : Key → Fact) :
    evaluate check_889904a46535_12 f = .opposed ↔ Opposed check_889904a46535_12 f :=
  opposed_iff _ _
example : probes check_889904a46535_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第十二条（节选）　建设单位组织住宅建筑工程竣工验收时，应当通知邮政管理部门或者邮政管理部门委托的单位参加。
阶段义务
-/
def check_66dc5d6ff3a0_12 : Clause := .duty "建设单位组织住宅建筑工程竣工验收时" "" "通知邮政管理部门或者邮政管理部门委托的单位参加"
theorem rule_66dc5d6ff3a0_12 (f : Key → Fact) :
    evaluate check_66dc5d6ff3a0_12 f = .opposed ↔ Opposed check_66dc5d6ff3a0_12 f :=
  opposed_iff _ _
example : probes check_66dc5d6ff3a0_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第四十八条（节选）　未经邮政管理部门依法许可，任何单位和个人不得开办集邮票品集中交易市场。
批准或同意等前提
-/
def check_66dc5d6ff3a0_48 : Clause := .ban "未经邮政管理部门依法许可" "任何单位和个人" "开办集邮票品集中交易市场"
theorem rule_66dc5d6ff3a0_48 (f : Key → Fact) :
    evaluate check_66dc5d6ff3a0_48 f = .opposed ↔ Opposed check_66dc5d6ff3a0_48 f :=
  opposed_iff _ _
example : probes check_66dc5d6ff3a0_48 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第十二条（节选）　野生动物保护主管部门及其收容救护机构接到野生动物受伤、受困、迷途等需要救护的报告时，应当按照国家有关规定及时处理。
阶段义务
-/
def check_3080f840915f_12 : Clause := .duty "野生动物保护主管部门及其收容救护机构接到野生动物受伤、受困、迷途等需要救护的报告时" "" "按照国家有关规定及时处理"
theorem rule_3080f840915f_12 (f : Key → Fact) :
    evaluate check_3080f840915f_12 f = .opposed ↔ Opposed check_3080f840915f_12 f :=
  opposed_iff _ _
example : probes check_3080f840915f_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b266cb995298c
原文节选
第十七条（节选）　卫生健康主管部门或者野生动物保护主管部门接到野生动物不明原因死亡或者其他异常现象的报告时，应当立即采取措施进行处置。
阶段义务
-/
def check_3080f840915f_17 : Clause := .duty "卫生健康主管部门或者野生动物保护主管部门接到野生动物不明原因死亡或者其他异常现象的报告时" "" "立即采取措施进行处置"
theorem rule_3080f840915f_17 (f : Key → Fact) :
    evaluate check_3080f840915f_17 f = .opposed ↔ Opposed check_3080f840915f_17 f :=
  opposed_iff _ _
example : probes check_3080f840915f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第九条（节选）　县级以上人民代表大会及其常务委员会会议期间，应当保障必要的时间对预算、决算、预算执行、预算调整、审计工作及审计查出问题整改情况等进行审议。
阶段义务
-/
def check_0da8de37db15_9 : Clause := .duty "县级以上人民代表大会及其常务委员会会议期间" "" "保障必要的时间对预算、决算、预算执行、预算调整、审计工作及审计查出问题整改情况等进行审议"
theorem rule_0da8de37db15_9 (f : Key → Fact) :
    evaluate check_0da8de37db15_9 f = .opposed ↔ Opposed check_0da8de37db15_9 f :=
  opposed_iff _ _
example : probes check_0da8de37db15_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第四十三条（节选）　县级以上人民代表大会审议本级预算草案时，本级人民政府财政部门应当提供预算绩效目标文本。
阶段义务
-/
def check_0da8de37db15_43 : Clause := .duty "县级以上人民代表大会审议本级预算草案时" "本级人民政府财政部门" "提供预算绩效目标文本"
theorem rule_0da8de37db15_43 (f : Key → Fact) :
    evaluate check_0da8de37db15_43 f = .opposed ↔ Opposed check_0da8de37db15_43 f :=
  opposed_iff _ _
example : probes check_0da8de37db15_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第十二条（节选）　开展事前绩效评估或者审核事前绩效评估结果时，应当与预算评审、项目审批、财政可承受能力评估等工作相衔接。
阶段义务
-/
def check_90d2ae39de53_12 : Clause := .duty "开展事前绩效评估或者审核事前绩效评估结果时" "" "与预算评审、项目审批、财政可承受能力评估等工作相衔接"
theorem rule_90d2ae39de53_12 (f : Key → Fact) :
    evaluate check_90d2ae39de53_12 f = .opposed ↔ Opposed check_90d2ae39de53_12 f :=
  opposed_iff _ _
example : probes check_90d2ae39de53_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第十三条（节选）　各部门、各单位在储备项目和编制预算时，应当按照要求合理设置整体绩效目标、政策及项目绩效目标。
阶段义务
-/
def check_90d2ae39de53_13 : Clause := .duty "各部门、各单位在储备项目和编制预算时" "" "按照要求合理设置整体绩效目标、政策及项目绩效目标"
theorem rule_90d2ae39de53_13 (f : Key → Fact) :
    evaluate check_90d2ae39de53_13 f = .opposed ↔ Opposed check_90d2ae39de53_13 f :=
  opposed_iff _ _
example : probes check_90d2ae39de53_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第十五条（节选）　县级以上人民政府财政部门在预算批复、资金下达、预算调整调剂时，应当同步批复下达绩效目标。
阶段义务
-/
def check_90d2ae39de53_15 : Clause := .duty "县级以上人民政府财政部门在预算批复、资金下达、预算调整调剂时" "" "同步批复下达绩效目标"
theorem rule_90d2ae39de53_15 (f : Key → Fact) :
    evaluate check_90d2ae39de53_15 f = .opposed ↔ Opposed check_90d2ae39de53_15 f :=
  opposed_iff _ _
example : probes check_90d2ae39de53_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青海省鼠疫防控条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f3af1d8f3b55
原文节选
第十八条（节选）　疾病预防控制机构在判定动物鼠疫、人间鼠疫或者疑似人间鼠疫疫情后，应当在二小时内报告当地卫生健康主管部门和上级疾病预防控制机构。
阶段义务
-/
def check_58cc30052bb3_18 : Clause := .duty "疾病预防控制机构在判定动物鼠疫、人间鼠疫或者疑似人间鼠疫疫情后" "" "在二小时内报告当地卫生健康主管部门和上级疾病预防控制机构"
theorem rule_58cc30052bb3_18 (f : Key → Fact) :
    evaluate check_58cc30052bb3_18 f = .opposed ↔ Opposed check_58cc30052bb3_18 f :=
  opposed_iff _ _
example : probes check_58cc30052bb3_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
