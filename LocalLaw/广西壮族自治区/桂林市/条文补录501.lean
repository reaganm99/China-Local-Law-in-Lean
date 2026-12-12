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

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第十四条（节选）　开采结束时，应当及时修复作业区喀斯特景观资源生态功能。
阶段义务
-/
def check_1b515a7a18f3_14 : Clause := .duty "开采结束时" "" "及时修复作业区喀斯特景观资源生态功能"
theorem rule_1b515a7a18f3_14 (f : Key → Fact) :
    evaluate check_1b515a7a18f3_14 f = .opposed ↔ Opposed check_1b515a7a18f3_14 f :=
  opposed_iff _ _
example : probes check_1b515a7a18f3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第三十六条（节选）　有关的专门委员会审议地方性法规案时，应当召开全体会议审议。
阶段义务
-/
def check_fdd75db03942_36 : Clause := .duty "有关的专门委员会审议地方性法规案时" "" "召开全体会议审议"
theorem rule_fdd75db03942_36 (f : Key → Fact) :
    evaluate check_fdd75db03942_36 f = .opposed ↔ Opposed check_fdd75db03942_36 f :=
  opposed_iff _ _
example : probes check_fdd75db03942_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第四十一条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_fdd75db03942_41 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_fdd75db03942_41 (f : Key → Fact) :
    evaluate check_fdd75db03942_41 f = .opposed ↔ Opposed check_fdd75db03942_41 f :=
  opposed_iff _ _
example : probes check_fdd75db03942_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第七条（节选）　责任区和责任人确定后，应当书面告知责任人。
阶段义务
-/
def check_ce749d8b58c7_7 : Clause := .duty "责任区和责任人确定后" "" "书面告知责任人"
theorem rule_ce749d8b58c7_7 (f : Key → Fact) :
    evaluate check_ce749d8b58c7_7 f = .opposed ↔ Opposed check_ce749d8b58c7_7 f :=
  opposed_iff _ _
example : probes check_ce749d8b58c7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第十四条（节选）　建设单位向城乡规划行政主管部门报送建设工程设计方案时，应当同时报送附属绿化工程设计方案。
阶段义务
-/
def check_745aa61d92a0_14 : Clause := .duty "建设单位向城乡规划行政主管部门报送建设工程设计方案时" "" "同时报送附属绿化工程设计方案"
theorem rule_745aa61d92a0_14 (f : Key → Fact) :
    evaluate check_745aa61d92a0_14 f = .opposed ↔ Opposed check_745aa61d92a0_14 f :=
  opposed_iff _ _
example : probes check_745aa61d92a0_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第十六条（节选）　未经市、县（市）人民政府批准，不得在已建成城市绿地下进行地下空间开发利用。
批准或同意等前提
-/
def check_745aa61d92a0_16 : Clause := .ban "未经市、县（市）人民政府批准" "" "在已建成城市绿地下进行地下空间开发利用"
theorem rule_745aa61d92a0_16 (f : Key → Fact) :
    evaluate check_745aa61d92a0_16 f = .opposed ↔ Opposed check_745aa61d92a0_16 f :=
  opposed_iff _ _
example : probes check_745aa61d92a0_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第十条（节选）　自然资源部门在办理土地划拨或者出让时，应当在规划条件、选址意见书中明确海绵城市建设指标和要求。
阶段义务
-/
def check_a67b02c10b18_10 : Clause := .duty "自然资源部门在办理土地划拨或者出让时" "" "在规划条件、选址意见书中明确海绵城市建设指标和要求"
theorem rule_a67b02c10b18_10 (f : Key → Fact) :
    evaluate check_a67b02c10b18_10 f = .opposed ↔ Opposed check_a67b02c10b18_10 f :=
  opposed_iff _ _
example : probes check_a67b02c10b18_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfe391652b76
原文节选
第十三条（节选）　建设项目竣工后，建设单位应当按照有关技术规范、标准组织竣工验收。
阶段义务
-/
def check_a67b02c10b18_13 : Clause := .duty "建设项目竣工后" "建设单位" "按照有关技术规范、标准组织竣工验收"
theorem rule_a67b02c10b18_13 (f : Key → Fact) :
    evaluate check_a67b02c10b18_13 f = .opposed ↔ Opposed check_a67b02c10b18_13 f :=
  opposed_iff _ _
example : probes check_a67b02c10b18_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第九条（节选）　市、县级人民政府依据国土空间规划编制红军长征湘江战役红色资源保护规划时，应当明确规划主题、保护措施、风貌控制、展示利用方式、资金预算等内容。
阶段义务
-/
def check_dc4a1faa0598_9 : Clause := .duty "市、县级人民政府依据国土空间规划编制红军长征湘江战役红色资源保护规划时" "" "明确规划主题、保护措施、风貌控制、展示利用方式、资金预算等内容"
theorem rule_dc4a1faa0598_9 (f : Key → Fact) :
    evaluate check_dc4a1faa0598_9 f = .opposed ↔ Opposed check_dc4a1faa0598_9 f :=
  opposed_iff _ _
example : probes check_dc4a1faa0598_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
