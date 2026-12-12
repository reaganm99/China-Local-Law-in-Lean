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

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第五条（节选）　市、区人民政府应当将历史文化名城保护工作纳入国民经济和社会发展规划，并将保护资金列入本级财政预算。
并列义务
-/
def check_6327cbbf263b_5 : Clause := .both "市、区人民政府" "将历史文化名城保护工作纳入国民经济和社会发展规划" "将保护资金列入本级财政预算"
theorem rule_6327cbbf263b_5 (f : Key → Fact) :
    evaluate check_6327cbbf263b_5 f = .opposed ↔ Opposed check_6327cbbf263b_5 f :=
  opposed_iff _ _
example : probes check_6327cbbf263b_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第三十条（节选）　开发利用非物质文化遗产和优秀传统文化代表性项目的，应当保护属于该项目组成部分的实物和场所。
条件义务
-/
def check_6327cbbf263b_30 : Clause := .duty "开发利用非物质文化遗产和优秀传统文化代表性项目的" "" "保护属于该项目组成部分的实物和场所"
theorem rule_6327cbbf263b_30 (f : Key → Fact) :
    evaluate check_6327cbbf263b_30 f = .opposed ↔ Opposed check_6327cbbf263b_30 f :=
  opposed_iff _ _
example : probes check_6327cbbf263b_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第四条（节选）　市、县（市、区）人民政府应当将保护区的保护、管理所需经费列入本级财政预算，并建立保护区保护和管理资金的投入机制和生态保护补偿机制。
并列义务
-/
def check_6c24c17b7428_4 : Clause := .both "市、县（市、区）人民政府" "将保护区的保护、管理所需经费列入本级财政预算" "建立保护区保护和管理资金的投入机制和生态保护补偿机制"
theorem rule_6c24c17b7428_4 (f : Key → Fact) :
    evaluate check_6c24c17b7428_4 f = .opposed ↔ Opposed check_6c24c17b7428_4 f :=
  opposed_iff _ _
example : probes check_6c24c17b7428_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十八条（节选）　需要进入缓冲区从事科学研究、教学实习和标本采集等活动的，应当事先向保护区管理机构提交申请和活动计划。
条件义务
-/
def check_6c24c17b7428_28 : Clause := .duty "需要进入缓冲区从事科学研究、教学实习和标本采集等活动的" "" "事先向保护区管理机构提交申请和活动计划"
theorem rule_6c24c17b7428_28 (f : Key → Fact) :
    evaluate check_6c24c17b7428_28 f = .opposed ↔ Opposed check_6c24c17b7428_28 f :=
  opposed_iff _ _
example : probes check_6c24c17b7428_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第十九条（节选）　对不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_0cdb35d78054_19 : Clause := .duty "对不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_0cdb35d78054_19 (f : Key → Fact) :
    evaluate check_0cdb35d78054_19 f = .opposed ↔ Opposed check_0cdb35d78054_19 f :=
  opposed_iff _ _
example : probes check_0cdb35d78054_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第二十六条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_0cdb35d78054_26 : Clause := .duty "对有关的专门委员会的审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_0cdb35d78054_26 (f : Key → Fact) :
    evaluate check_0cdb35d78054_26 f = .opposed ↔ Opposed check_0cdb35d78054_26 f :=
  opposed_iff _ _
example : probes check_0cdb35d78054_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第四十九条（节选）　新制定的地方性法规实施满二年的，法规实施机关应当向市人民代表大会常务委员会报告法规实施情况。
条件义务
-/
def check_0cdb35d78054_49 : Clause := .duty "新制定的地方性法规实施满二年的" "法规实施机关" "向市人民代表大会常务委员会报告法规实施情况"
theorem rule_0cdb35d78054_49 (f : Key → Fact) :
    evaluate check_0cdb35d78054_49 f = .opposed ↔ Opposed check_0cdb35d78054_49 f :=
  opposed_iff _ _
example : probes check_0cdb35d78054_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
原文节选
第五十条（节选）　地方性法规明确要求有关国家机关对专门事项作出配套规定的，有关国家机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_0cdb35d78054_50 : Clause := .duty "地方性法规明确要求有关国家机关对专门事项作出配套规定的" "有关国家机关" "自法规施行之日起一年内作出规定"
theorem rule_0cdb35d78054_50 (f : Key → Fact) :
    evaluate check_0cdb35d78054_50 f = .opposed ↔ Opposed check_0cdb35d78054_50 f :=
  opposed_iff _ _
example : probes check_0cdb35d78054_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第七条（节选）　物业服务人应当按照有关法律、法规规定和物业服务合同约定提供质价相符的服务，并定期听取业主的意见和建议。
并列义务
-/
def check_a526aa6d5d14_7 : Clause := .both "物业服务人" "按照有关法律、法规规定和物业服务合同约定提供质价相符的服务" "定期听取业主的意见和建议"
theorem rule_a526aa6d5d14_7 (f : Key → Fact) :
    evaluate check_a526aa6d5d14_7 f = .opposed ↔ Opposed check_a526aa6d5d14_7 f :=
  opposed_iff _ _
example : probes check_a526aa6d5d14_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市住宅物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a4871a6d3b1f
原文节选
第八条（节选）　需要报经批准的，应当依法办理批准手续。
条件义务
-/
def check_a526aa6d5d14_8 : Clause := .duty "需要报经批准的" "" "依法办理批准手续"
theorem rule_a526aa6d5d14_8 (f : Key → Fact) :
    evaluate check_a526aa6d5d14_8 f = .opposed ↔ Opposed check_a526aa6d5d14_8 f :=
  opposed_iff _ _
example : probes check_a526aa6d5d14_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第九条（节选）　确需调整和修改的，应当按原审批程序报送批准。
条件义务
-/
def check_381442d90b91_9 : Clause := .duty "确需调整和修改的" "" "按原审批程序报送批准"
theorem rule_381442d90b91_9 (f : Key → Fact) :
    evaluate check_381442d90b91_9 f = .opposed ↔ Opposed check_381442d90b91_9 f :=
  opposed_iff _ _
example : probes check_381442d90b91_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第二十四条（节选）　乡镇人民政府应当公开村民住房建设申请条件、申请资料目录、申请受理机关、审批机关、审批权限、审批程序、审批时限以及村民住房建设年度用地计划，并公布建房审批结果。
并列义务
-/
def check_381442d90b91_24 : Clause := .both "乡镇人民政府" "公开村民住房建设申请条件、申请资料目录、申请受理机关、审批机关、审批权限、审批程序、审批时限以及村民住房建设年度用地计划" "公布建房审批结果"
theorem rule_381442d90b91_24 (f : Key → Fact) :
    evaluate check_381442d90b91_24 f = .opposed ↔ Opposed check_381442d90b91_24 f :=
  opposed_iff _ _
example : probes check_381442d90b91_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十四条（节选）　既有地下管线资料与现状不符的，建设单位应当按照规定将测量复核资料报送住房和城乡建设部门进行数据更新。
条件义务
-/
def check_3e4fb5724ef6_14 : Clause := .duty "既有地下管线资料与现状不符的" "建设单位" "按照规定将测量复核资料报送住房和城乡建设部门进行数据更新"
theorem rule_3e4fb5724ef6_14 (f : Key → Fact) :
    evaluate check_3e4fb5724ef6_14 f = .opposed ↔ Opposed check_3e4fb5724ef6_14 f :=
  opposed_iff _ _
example : probes check_3e4fb5724ef6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十五条（节选）　施工处于停滞状态超过三十日的，应当采取路面恢复措施。
条件义务
-/
def check_3e4fb5724ef6_15 : Clause := .duty "施工处于停滞状态超过三十日的" "" "采取路面恢复措施"
theorem rule_3e4fb5724ef6_15 (f : Key → Fact) :
    evaluate check_3e4fb5724ef6_15 f = .opposed ↔ Opposed check_3e4fb5724ef6_15 f :=
  opposed_iff _ _
example : probes check_3e4fb5724ef6_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第十八条（节选）　未组织竣工验收或者竣工验收不合格的，不得投入使用。
条件禁止
-/
def check_3e4fb5724ef6_18 : Clause := .ban "未组织竣工验收或者竣工验收不合格的" "" "投入使用"
theorem rule_3e4fb5724ef6_18 (f : Key → Fact) :
    evaluate check_3e4fb5724ef6_18 f = .opposed ↔ Opposed check_3e4fb5724ef6_18 f :=
  opposed_iff _ _
example : probes check_3e4fb5724ef6_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66ed102131dc
原文节选
第二十六条（节选）　因抢修、迁移、改动、废弃等情形造成地下管线的位置、走向、埋深、材质、使用状况等信息发生变化的，地下管线权属单位或者管理维护单位应当按照规定将数据信息及相关资料报送住房和城乡建设部门。
条件义务
-/
def check_3e4fb5724ef6_26 : Clause := .duty "因抢修、迁移、改动、废弃等情形造成地下管线的位置、走向、埋深、材质、使用状况等信息发生变化的" "地下管线权属单位或者管理维护单位" "按照规定将数据信息及相关资料报送住房和城乡建设部门"
theorem rule_3e4fb5724ef6_26 (f : Key → Fact) :
    evaluate check_3e4fb5724ef6_26 f = .opposed ↔ Opposed check_3e4fb5724ef6_26 f :=
  opposed_iff _ _
example : probes check_3e4fb5724ef6_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第十六条（节选）　已设矿业权、水域滩涂养殖等使用权不符合管控要求的，应当依法有序退出。
条件义务
-/
def check_0a46cba3cfdc_16 : Clause := .duty "已设矿业权、水域滩涂养殖等使用权不符合管控要求的" "" "依法有序退出"
theorem rule_0a46cba3cfdc_16 (f : Key → Fact) :
    evaluate check_0a46cba3cfdc_16 f = .opposed ↔ Opposed check_0a46cba3cfdc_16 f :=
  opposed_iff _ _
example : probes check_0a46cba3cfdc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第二十条（节选）　建设单位在许可区域内开发、利用山体水体资源的，应当严格执行经批准的环境保护与修复治理方案、土地复垦方案、水土保持方案、湿地保护与恢复方案、生态环境影响评价报告、防洪影响评价报告等。
条件义务
-/
def check_0a46cba3cfdc_20 : Clause := .duty "建设单位在许可区域内开发、利用山体水体资源的" "" "严格执行经批准的环境保护与修复治理方案、土地复垦方案、水土保持方案、湿地保护与恢复方案、生态环境影响评价报告、防洪影响评价报告等"
theorem rule_0a46cba3cfdc_20 (f : Key → Fact) :
    evaluate check_0a46cba3cfdc_20 f = .opposed ↔ Opposed check_0a46cba3cfdc_20 f :=
  opposed_iff _ _
example : probes check_0a46cba3cfdc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4587a2e6ddd
原文节选
第二十三条（节选）　其他相关行政主管部门应当在职责范围内参与联合执法，并对各自的执法行为承担法律责任。
并列义务
-/
def check_0a46cba3cfdc_23 : Clause := .both "其他相关行政主管部门" "在职责范围内参与联合执法" "对各自的执法行为承担法律责任"
theorem rule_0a46cba3cfdc_23 (f : Key → Fact) :
    evaluate check_0a46cba3cfdc_23 f = .opposed ↔ Opposed check_0a46cba3cfdc_23 f :=
  opposed_iff _ _
example : probes check_0a46cba3cfdc_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第十条（节选）　发展改革部门应当加强对政府投资建设项目实施情况的监督检查，并进行后评价。
并列义务
-/
def check_6c7936260416_10 : Clause := .both "发展改革部门" "加强对政府投资建设项目实施情况的监督检查" "进行后评价"
theorem rule_6c7936260416_10 (f : Key → Fact) :
    evaluate check_6c7936260416_10 f = .opposed ↔ Opposed check_6c7936260416_10 f :=
  opposed_iff _ _
example : probes check_6c7936260416_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第十二条（节选）　建设项目达到交通影响评价启动标准的，公安机关交通管理部门应当在选址阶段进行交通影响评价。
条件义务
-/
def check_32942594e3c1_12 : Clause := .duty "建设项目达到交通影响评价启动标准的" "公安机关交通管理部门" "在选址阶段进行交通影响评价"
theorem rule_32942594e3c1_12 (f : Key → Fact) :
    evaluate check_32942594e3c1_12 f = .opposed ↔ Opposed check_32942594e3c1_12 f :=
  opposed_iff _ _
example : probes check_32942594e3c1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第十五条（节选）　利用地下空间资源单独选址建设公共停车场的，建设单位应当依法申请办理规划和供地手续。
条件义务
-/
def check_32942594e3c1_15 : Clause := .duty "利用地下空间资源单独选址建设公共停车场的" "建设单位" "依法申请办理规划和供地手续"
theorem rule_32942594e3c1_15 (f : Key → Fact) :
    evaluate check_32942594e3c1_15 f = .opposed ↔ Opposed check_32942594e3c1_15 f :=
  opposed_iff _ _
example : probes check_32942594e3c1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第十八条（节选）　公安机关交通管理部门应当在客流集中的公共场所周边道路设置临时停靠上下乘客专用车位，并规定临时停靠时长。
并列义务
-/
def check_32942594e3c1_18 : Clause := .both "公安机关交通管理部门" "在客流集中的公共场所周边道路设置临时停靠上下乘客专用车位" "规定临时停靠时长"
theorem rule_32942594e3c1_18 (f : Key → Fact) :
    evaluate check_32942594e3c1_18 f = .opposed ↔ Opposed check_32942594e3c1_18 f :=
  opposed_iff _ _
example : probes check_32942594e3c1_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第二十一条（节选）　业主要求承租尚未处置的配建停车设施的，建设单位不得以只售不租为由拒绝出租。
条件禁止
-/
def check_32942594e3c1_21 : Clause := .ban "业主要求承租尚未处置的配建停车设施的" "建设单位" "以只售不租为由拒绝出租"
theorem rule_32942594e3c1_21 (f : Key → Fact) :
    evaluate check_32942594e3c1_21 f = .opposed ↔ Opposed check_32942594e3c1_21 f :=
  opposed_iff _ _
example : probes check_32942594e3c1_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
