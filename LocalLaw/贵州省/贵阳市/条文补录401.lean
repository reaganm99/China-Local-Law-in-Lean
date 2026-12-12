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

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第十五条（节选）　产业工人参加区域性、行业性职业技能竞赛和劳动竞赛的，企业应当提供便利条件。
条件义务
-/
def check_4877aba88b40_15 : Clause := .duty "产业工人参加区域性、行业性职业技能竞赛和劳动竞赛的" "企业" "提供便利条件"
theorem rule_4877aba88b40_15 (f : Key → Fact) :
    evaluate check_4877aba88b40_15 f = .opposed ↔ Opposed check_4877aba88b40_15 f :=
  opposed_iff _ _
example : probes check_4877aba88b40_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第五条（节选）　需要提请同级或者上一级领导机关审定后作出重大行政决策的，应当在提请审定前先向常务委员会报告。
条件义务
-/
def check_632d27a5ca05_5 : Clause := .duty "需要提请同级或者上一级领导机关审定后作出重大行政决策的" "" "在提请审定前先向常务委员会报告"
theorem rule_632d27a5ca05_5 (f : Key → Fact) :
    evaluate check_632d27a5ca05_5 f = .opposed ↔ Opposed check_632d27a5ca05_5 f :=
  opposed_iff _ _
example : probes check_632d27a5ca05_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十九条（节选）　当事人对人民调解员提出回避要求的，人民调解委员会应当予以调换。
条件义务
-/
def check_619a5241e8c3_19 : Clause := .duty "当事人对人民调解员提出回避要求的" "人民调解委员会" "予以调换"
theorem rule_619a5241e8c3_19 (f : Key → Fact) :
    evaluate check_619a5241e8c3_19 f = .opposed ↔ Opposed check_619a5241e8c3_19 f :=
  opposed_iff _ _
example : probes check_619a5241e8c3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第二十二条（节选）　人防工程用作公共娱乐场所及营业性场所的，应当符合国家规定的防火、通风技术要求。
条件义务
-/
def check_c198bf5948d9_22 : Clause := .duty "人防工程用作公共娱乐场所及营业性场所的" "" "符合国家规定的防火、通风技术要求"
theorem rule_c198bf5948d9_22 (f : Key → Fact) :
    evaluate check_c198bf5948d9_22 f = .opposed ↔ Opposed check_c198bf5948d9_22 f :=
  opposed_iff _ _
example : probes check_c198bf5948d9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第十条（节选）　开发建设单位应当按照规划和设计方案配套建设中学、小学，并与住宅建设首期项目同步规划、同步建设、同步交付使用。
并列义务
-/
def check_787828abf0e3_10 : Clause := .both "开发建设单位" "按照规划和设计方案配套建设中学、小学" "与住宅建设首期项目同步规划、同步建设、同步交付使用"
theorem rule_787828abf0e3_10 (f : Key → Fact) :
    evaluate check_787828abf0e3_10 f = .opposed ↔ Opposed check_787828abf0e3_10 f :=
  opposed_iff _ _
example : probes check_787828abf0e3_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第二十二条（节选）　影响交通运行的，应当及时调整或者取消。
条件义务
-/
def check_c803c10c221d_22 : Clause := .duty "影响交通运行的" "" "及时调整或者取消"
theorem rule_c803c10c221d_22 (f : Key → Fact) :
    evaluate check_c803c10c221d_22 f = .opposed ↔ Opposed check_c803c10c221d_22 f :=
  opposed_iff _ _
example : probes check_c803c10c221d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320
原文节选
第二十八条（节选）　医疗急救志愿服务组织等社会组织和医疗急救志愿者参与医疗急救活动的，应当服从卫生健康主管部门的统一组织管理。
条件义务
-/
def check_6f5108229b78_28 : Clause := .duty "医疗急救志愿服务组织等社会组织和医疗急救志愿者参与医疗急救活动的" "" "服从卫生健康主管部门的统一组织管理"
theorem rule_6f5108229b78_28 (f : Key → Fact) :
    evaluate check_6f5108229b78_28 f = .opposed ↔ Opposed check_6f5108229b78_28 f :=
  opposed_iff _ _
example : probes check_6f5108229b78_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第十九条（节选）　自建排水设施未实行雨水、污水分流的，排水单位应当按照规定进行分流改造。
条件义务
-/
def check_2ff558437581_19 : Clause := .duty "自建排水设施未实行雨水、污水分流的" "排水单位" "按照规定进行分流改造"
theorem rule_2ff558437581_19 (f : Key → Fact) :
    evaluate check_2ff558437581_19 f = .opposed ↔ Opposed check_2ff558437581_19 f :=
  opposed_iff _ _
example : probes check_2ff558437581_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第十条（节选）　因国家重大战略调整、重大项目建设或者行政区划调整等确需修改规划的，应当按照法定程序办理。
条件义务
-/
def check_6af9e89ced0c_10 : Clause := .duty "因国家重大战略调整、重大项目建设或者行政区划调整等确需修改规划的" "" "按照法定程序办理"
theorem rule_6af9e89ced0c_10 (f : Key → Fact) :
    evaluate check_6af9e89ced0c_10 f = .opposed ↔ Opposed check_6af9e89ced0c_10 f :=
  opposed_iff _ _
example : probes check_6af9e89ced0c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第三十四条（节选）　因地下空间开发利用造成他人损害的，应当依法承担责任。
条件义务
-/
def check_6af9e89ced0c_34 : Clause := .duty "因地下空间开发利用造成他人损害的" "" "依法承担责任"
theorem rule_6af9e89ced0c_34 (f : Key → Fact) :
    evaluate check_6af9e89ced0c_34 f = .opposed ↔ Opposed check_6af9e89ced0c_34 f :=
  opposed_iff _ _
example : probes check_6af9e89ced0c_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十条（节选）　提出废止法规项目的，应当说明废止理由和废止后相关的社会关系调整的替代处理措施。
条件义务
-/
def check_01f462d4213f_10 : Clause := .duty "提出废止法规项目的" "" "说明废止理由和废止后相关的社会关系调整的替代处理措施"
theorem rule_01f462d4213f_10 (f : Key → Fact) :
    evaluate check_01f462d4213f_10 f = .opposed ↔ Opposed check_01f462d4213f_10 f :=
  opposed_iff _ _
example : probes check_01f462d4213f_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十六条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_01f462d4213f_16 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_01f462d4213f_16 (f : Key → Fact) :
    evaluate check_01f462d4213f_16 f = .opposed ↔ Opposed check_01f462d4213f_16 f :=
  opposed_iff _ _
example : probes check_01f462d4213f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二十四条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_01f462d4213f_24 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_01f462d4213f_24 (f : Key → Fact) :
    evaluate check_01f462d4213f_24 f = .opposed ↔ Opposed check_01f462d4213f_24 f :=
  opposed_iff _ _
example : probes check_01f462d4213f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第三十二条（节选）　专门委员会之间对法规案的重要问题意见不一致的，应当提请主任会议决定。
条件义务
-/
def check_01f462d4213f_32 : Clause := .duty "专门委员会之间对法规案的重要问题意见不一致的" "" "提请主任会议决定"
theorem rule_01f462d4213f_32 (f : Key → Fact) :
    evaluate check_01f462d4213f_32 f = .opposed ↔ Opposed check_01f462d4213f_32 f :=
  opposed_iff _ _
example : probes check_01f462d4213f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第四十一条（节选）　修改法规的，应当提交修改前后的对照文本或者对照表。
条件义务
-/
def check_01f462d4213f_41 : Clause := .duty "修改法规的" "" "提交修改前后的对照文本或者对照表"
theorem rule_01f462d4213f_41 (f : Key → Fact) :
    evaluate check_01f462d4213f_41 f = .opposed ↔ Opposed check_01f462d4213f_41 f :=
  opposed_iff _ _
example : probes check_01f462d4213f_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第四十八条（节选）　未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_01f462d4213f_48 : Clause := .duty "未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_01f462d4213f_48 (f : Key → Fact) :
    evaluate check_01f462d4213f_48 f = .opposed ↔ Opposed check_01f462d4213f_48 f :=
  opposed_iff _ _
example : probes check_01f462d4213f_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十四条（节选）　编制单位使用基础资料涉及国家秘密的，应当依法予以保密。
条件义务
-/
def check_134f0ac6503e_14 : Clause := .duty "编制单位使用基础资料涉及国家秘密的" "" "依法予以保密"
theorem rule_134f0ac6503e_14 (f : Key → Fact) :
    evaluate check_134f0ac6503e_14 f = .opposed ↔ Opposed check_134f0ac6503e_14 f :=
  opposed_iff _ _
example : probes check_134f0ac6503e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第十五条（节选）　确需修改的，应当严格按照《中华人民共和国城乡规划法》等相关法律法规规定的程序、权限进行。
条件义务
-/
def check_134f0ac6503e_15 : Clause := .duty "确需修改的" "" "严格按照《中华人民共和国城乡规划法》等相关法律法规规定的程序、权限进行"
theorem rule_134f0ac6503e_15 (f : Key → Fact) :
    evaluate check_134f0ac6503e_15 f = .opposed ↔ Opposed check_134f0ac6503e_15 f :=
  opposed_iff _ _
example : probes check_134f0ac6503e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三十一条（节选）　因抢险、救灾、施工等原因确需进行临时建设的，建设单位应当依法取得临时用地规划许可证、临时建设工程规划许可证。
条件义务
-/
def check_134f0ac6503e_31 : Clause := .duty "因抢险、救灾、施工等原因确需进行临时建设的" "建设单位" "依法取得临时用地规划许可证、临时建设工程规划许可证"
theorem rule_134f0ac6503e_31 (f : Key → Fact) :
    evaluate check_134f0ac6503e_31 f = .opposed ↔ Opposed check_134f0ac6503e_31 f :=
  opposed_iff _ _
example : probes check_134f0ac6503e_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三十三条（节选）　确需变更原房屋规划使用性质的，应当向城乡规划、土地主管部门办理变更手续。
条件义务
-/
def check_134f0ac6503e_33 : Clause := .duty "确需变更原房屋规划使用性质的" "" "向城乡规划、土地主管部门办理变更手续"
theorem rule_134f0ac6503e_33 (f : Key → Fact) :
    evaluate check_134f0ac6503e_33 f = .opposed ↔ Opposed check_134f0ac6503e_33 f :=
  opposed_iff _ _
example : probes check_134f0ac6503e_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第三十六条（节选）　城乡规划督察员发现派驻地人民政府规划管理行政行为不当的，应当提出督察建议。
条件义务
-/
def check_134f0ac6503e_36 : Clause := .duty "城乡规划督察员发现派驻地人民政府规划管理行政行为不当的" "" "提出督察建议"
theorem rule_134f0ac6503e_36 (f : Key → Fact) :
    evaluate check_134f0ac6503e_36 f = .opposed ↔ Opposed check_134f0ac6503e_36 f :=
  opposed_iff _ _
example : probes check_134f0ac6503e_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城市供水用水规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166
原文节选
第九条（节选）　城市供水企业采用格式条款与用户订立合同的，应当依法将该格式条款报市场监管主管部门备案。
条件义务
-/
def check_22bbf3183a68_9 : Clause := .duty "城市供水企业采用格式条款与用户订立合同的" "" "依法将该格式条款报市场监管主管部门备案"
theorem rule_22bbf3183a68_9 (f : Key → Fact) :
    evaluate check_22bbf3183a68_9 f = .opposed ↔ Opposed check_22bbf3183a68_9 f :=
  opposed_iff _ _
example : probes check_22bbf3183a68_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2
原文节选
第二十六条（节选）　确需先拆后建的，拆除单位应当修建过渡性环境卫生设施。
条件义务
-/
def check_6b2af3438952_26 : Clause := .duty "确需先拆后建的" "拆除单位" "修建过渡性环境卫生设施"
theorem rule_6b2af3438952_26 (f : Key → Fact) :
    evaluate check_6b2af3438952_26 f = .opposed ↔ Opposed check_6b2af3438952_26 f :=
  opposed_iff _ _
example : probes check_6b2af3438952_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第十一条（节选）　用水单位需增加城市公共供水量的，应当到城市节水主管部门申请用水计划指标。
条件义务
-/
def check_09ed195d39de_11 : Clause := .duty "用水单位需增加城市公共供水量的" "" "到城市节水主管部门申请用水计划指标"
theorem rule_09ed195d39de_11 (f : Key → Fact) :
    evaluate check_09ed195d39de_11 f = .opposed ↔ Opposed check_09ed195d39de_11 f :=
  opposed_iff _ _
example : probes check_09ed195d39de_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十二条（节选）　发生泄漏的，有关部门应当及时修理。
条件义务
-/
def check_09ed195d39de_22 : Clause := .duty "发生泄漏的" "有关部门" "及时修理"
theorem rule_09ed195d39de_22 (f : Key → Fact) :
    evaluate check_09ed195d39de_22 f = .opposed ↔ Opposed check_09ed195d39de_22 f :=
  opposed_iff _ _
example : probes check_09ed195d39de_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三十四条（节选）　乘客超程超时乘车的，应当补交超过部分的票款。
条件义务
-/
def check_eb030e4753ed_34 : Clause := .duty "乘客超程超时乘车的" "" "补交超过部分的票款"
theorem rule_eb030e4753ed_34 (f : Key → Fact) :
    evaluate check_eb030e4753ed_34 f = .opposed ↔ Opposed check_eb030e4753ed_34 f :=
  opposed_iff _ _
example : probes check_eb030e4753ed_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文节选
第七条（节选）　确因客观原因无法安排在首期建设的，应当在住宅总规模完成50%之前同步建设完成。
条件义务
-/
def check_f8a46b64dcfa_7 : Clause := .duty "确因客观原因无法安排在首期建设的" "" "在住宅总规模完成50%之前同步建设完成"
theorem rule_f8a46b64dcfa_7 (f : Key → Fact) :
    evaluate check_f8a46b64dcfa_7 f = .opposed ↔ Opposed check_f8a46b64dcfa_7 f :=
  opposed_iff _ _
example : probes check_f8a46b64dcfa_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文节选
第十条（节选）　新建居住区配套养老服务设施未按照建设工程规划许可证要求及其附图和国家、省、市有关标准规范进行建设的，自然资源和规划、住房城乡建设等部门应当按照职责督促建设单位整改。
条件义务
-/
def check_f8a46b64dcfa_10 : Clause := .duty "新建居住区配套养老服务设施未按照建设工程规划许可证要求及其附图和国家、省、市有关标准规范进行建设的" "自然资源和规划、住房城乡建设等部门" "按照职责督促建设单位整改"
theorem rule_f8a46b64dcfa_10 (f : Key → Fact) :
    evaluate check_f8a46b64dcfa_10 f = .opposed ↔ Opposed check_f8a46b64dcfa_10 f :=
  opposed_iff _ _
example : probes check_f8a46b64dcfa_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇居住区配套养老服务设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75
原文节选
第十二条（节选）　因特殊情况确需改变用途或者拆除的，所在地县级人民政府应当统筹配置不少于原面积和不低于原标准规范的配套养老服务设施。
条件义务
-/
def check_f8a46b64dcfa_12 : Clause := .duty "因特殊情况确需改变用途或者拆除的" "所在地县级人民政府" "统筹配置不少于原面积和不低于原标准规范的配套养老服务设施"
theorem rule_f8a46b64dcfa_12 (f : Key → Fact) :
    evaluate check_f8a46b64dcfa_12 f = .opposed ↔ Opposed check_f8a46b64dcfa_12 f :=
  opposed_iff _ _
example : probes check_f8a46b64dcfa_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第四条（节选）　卫生健康主管部门应当监督医疗卫生机构开展生活垃圾分类管理工作，并督促医疗卫生机构实现生活垃圾中可回收物的可追溯。
并列义务
-/
def check_2e9920133357_4 : Clause := .both "卫生健康主管部门" "监督医疗卫生机构开展生活垃圾分类管理工作" "督促医疗卫生机构实现生活垃圾中可回收物的可追溯"
theorem rule_2e9920133357_4 (f : Key → Fact) :
    evaluate check_2e9920133357_4 f = .opposed ↔ Opposed check_2e9920133357_4 f :=
  opposed_iff _ _
example : probes check_2e9920133357_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第九条（节选）　因特殊情况确需修改的，应当按照原程序办理。
条件义务
-/
def check_2e9920133357_9 : Clause := .duty "因特殊情况确需修改的" "" "按照原程序办理"
theorem rule_2e9920133357_9 (f : Key → Fact) :
    evaluate check_2e9920133357_9 f = .opposed ↔ Opposed check_2e9920133357_9 f :=
  opposed_iff _ _
example : probes check_2e9920133357_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十一条（节选）　已经建成的住宅区增设或者改造生活垃圾分类收集设施的，所在地县级人民政府应当适当给予建设单位资金补助。
条件义务
-/
def check_2e9920133357_11 : Clause := .duty "已经建成的住宅区增设或者改造生活垃圾分类收集设施的" "所在地县级人民政府" "适当给予建设单位资金补助"
theorem rule_2e9920133357_11 (f : Key → Fact) :
    evaluate check_2e9920133357_11 f = .opposed ↔ Opposed check_2e9920133357_11 f :=
  opposed_iff _ _
example : probes check_2e9920133357_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第二十九条（节选）　生活垃圾分类收集容器集中设置或者转运场所位于住宅区内的，乡镇人民政府、街道办事处或者物业服务企业应当保障生活垃圾收集、运输车辆作业道路通畅。
条件义务
-/
def check_2e9920133357_29 : Clause := .duty "生活垃圾分类收集容器集中设置或者转运场所位于住宅区内的" "乡镇人民政府、街道办事处或者物业服务企业" "保障生活垃圾收集、运输车辆作业道路通畅"
theorem rule_2e9920133357_29 (f : Key → Fact) :
    evaluate check_2e9920133357_29 f = .opposed ↔ Opposed check_2e9920133357_29 f :=
  opposed_iff _ _
example : probes check_2e9920133357_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第三十一条（节选）　不能资源化利用的，应当进行无害化处理。
条件义务
-/
def check_2e9920133357_31 : Clause := .duty "不能资源化利用的" "" "进行无害化处理"
theorem rule_2e9920133357_31 (f : Key → Fact) :
    evaluate check_2e9920133357_31 f = .opposed ↔ Opposed check_2e9920133357_31 f :=
  opposed_iff _ _
example : probes check_2e9920133357_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第三十四条（节选）　生活垃圾跨县级行政区域进行处理的，运出地县级人民政府应当向处理地县级人民政府支付生活垃圾处理补偿费用。
条件义务
-/
def check_2e9920133357_34 : Clause := .duty "生活垃圾跨县级行政区域进行处理的" "运出地县级人民政府" "向处理地县级人民政府支付生活垃圾处理补偿费用"
theorem rule_2e9920133357_34 (f : Key → Fact) :
    evaluate check_2e9920133357_34 f = .opposed ↔ Opposed check_2e9920133357_34 f :=
  opposed_iff _ _
example : probes check_2e9920133357_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第三十七条（节选）　市容环境卫生、商务等主管部门应当对收集、运输、处理服务企业和单位的作业水平、服务质量、环境卫生、安全生产等情况进行评价，并将评价情况向社会公布。
并列义务
-/
def check_2e9920133357_37 : Clause := .both "市容环境卫生、商务等主管部门" "对收集、运输、处理服务企业和单位的作业水平、服务质量、环境卫生、安全生产等情况进行评价" "将评价情况向社会公布"
theorem rule_2e9920133357_37 (f : Key → Fact) :
    evaluate check_2e9920133357_37 f = .opposed ↔ Opposed check_2e9920133357_37 f :=
  opposed_iff _ _
example : probes check_2e9920133357_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第三十二条（节选）　安全责任单位应当根据有关主管部门的整改意见进行整改，并且反馈整改情况。
并列义务
-/
def check_ff4c707c008f_32 : Clause := .both "安全责任单位" "根据有关主管部门的整改意见进行整改" "反馈整改情况"
theorem rule_ff4c707c008f_32 (f : Key → Fact) :
    evaluate check_ff4c707c008f_32 f = .opposed ↔ Opposed check_ff4c707c008f_32 f :=
  opposed_iff _ _
example : probes check_ff4c707c008f_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第十三条（节选）　经批准改动、拆除、迁移市政设施的，改动、拆迁单位应当承担改动、拆除、迁移的费用。
条件义务
-/
def check_4af20b95db40_13 : Clause := .duty "经批准改动、拆除、迁移市政设施的" "改动、拆迁单位" "承担改动、拆除、迁移的费用"
theorem rule_4af20b95db40_13 (f : Key → Fact) :
    evaluate check_4af20b95db40_13 f = .opposed ↔ Opposed check_4af20b95db40_13 f :=
  opposed_iff _ _
example : probes check_4af20b95db40_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第十二条（节选）　未经培训考核合格的，不得上岗。
条件禁止
-/
def check_922c6e07c633_12 : Clause := .ban "未经培训考核合格的" "" "上岗"
theorem rule_922c6e07c633_12 (f : Key → Fact) :
    evaluate check_922c6e07c633_12 f = .opposed ↔ Opposed check_922c6e07c633_12 f :=
  opposed_iff _ _
example : probes check_922c6e07c633_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第二十二条（节选）　施工单位拒不整改或者不停止施工的，工程监理单位应当及时向建设工程所在地建设工程安全生产监督管理机构报告。
条件义务
-/
def check_922c6e07c633_22 : Clause := .duty "施工单位拒不整改或者不停止施工的" "工程监理单位" "及时向建设工程所在地建设工程安全生产监督管理机构报告"
theorem rule_922c6e07c633_22 (f : Key → Fact) :
    evaluate check_922c6e07c633_22 f = .opposed ↔ Opposed check_922c6e07c633_22 f :=
  opposed_iff _ _
example : probes check_922c6e07c633_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第八条（节选）　因震情形势变化和经济社会发展需要确需改变的，应当按照原程序报送审批。
条件义务
-/
def check_d8e6ea65a6e3_8 : Clause := .duty "因震情形势变化和经济社会发展需要确需改变的" "" "按照原程序报送审批"
theorem rule_d8e6ea65a6e3_8 (f : Key → Fact) :
    evaluate check_d8e6ea65a6e3_8 f = .opposed ↔ Opposed check_d8e6ea65a6e3_8 f :=
  opposed_iff _ _
example : probes check_d8e6ea65a6e3_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第十八条（节选）　县级以上人民政府及其有关部门应当按照国家规定推进抗震新技术、新工艺、新材料、新设备的应用，并且按照规定给予财力支持。
并列义务
-/
def check_d8e6ea65a6e3_18 : Clause := .both "县级以上人民政府及其有关部门" "按照国家规定推进抗震新技术、新工艺、新材料、新设备的应用" "按照规定给予财力支持"
theorem rule_d8e6ea65a6e3_18 (f : Key → Fact) :
    evaluate check_d8e6ea65a6e3_18 f = .opposed ↔ Opposed check_d8e6ea65a6e3_18 f :=
  opposed_iff _ _
example : probes check_d8e6ea65a6e3_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第二十三条（节选）　住房城乡建设等有关主管部门应当及时处理，并将处理结果告知举报人、投诉人。
并列义务
-/
def check_d8e6ea65a6e3_23 : Clause := .both "住房城乡建设等有关主管部门" "及时处理" "将处理结果告知举报人、投诉人"
theorem rule_d8e6ea65a6e3_23 (f : Key → Fact) :
    evaluate check_d8e6ea65a6e3_23 f = .opposed ↔ Opposed check_d8e6ea65a6e3_23 f :=
  opposed_iff _ _
example : probes check_d8e6ea65a6e3_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第十七条（节选）　履行工作职务或者有偿服务等不属于志愿服务行为的，不得使用志愿者标识。
条件禁止
-/
def check_ef55b5288561_17 : Clause := .ban "履行工作职务或者有偿服务等不属于志愿服务行为的" "" "使用志愿者标识"
theorem rule_ef55b5288561_17 (f : Key → Fact) :
    evaluate check_ef55b5288561_17 f = .opposed ↔ Opposed check_ef55b5288561_17 f :=
  opposed_iff _ _
example : probes check_ef55b5288561_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第八条（节选）　业主分户账面维修资金余额不足首期应交额30%的，维修资金代管机构或者业主委员会应当告知业主及时续交。
条件义务
-/
def check_cc57744a5e67_8 : Clause := .duty "业主分户账面维修资金余额不足首期应交额30%的" "维修资金代管机构或者业主委员会" "告知业主及时续交"
theorem rule_cc57744a5e67_8 (f : Key → Fact) :
    evaluate check_cc57744a5e67_8 f = .opposed ↔ Opposed check_cc57744a5e67_8 f :=
  opposed_iff _ _
example : probes check_cc57744a5e67_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第二十条（节选）　业主分户账维修资金余额不足支付分摊工程费用的，应当由该业主直接补足分摊工程费用的差额部分。
条件义务
-/
def check_cc57744a5e67_20 : Clause := .duty "业主分户账维修资金余额不足支付分摊工程费用的" "" "由该业主直接补足分摊工程费用的差额部分"
theorem rule_cc57744a5e67_20 (f : Key → Fact) :
    evaluate check_cc57744a5e67_20 f = .opposed ↔ Opposed check_cc57744a5e67_20 f :=
  opposed_iff _ _
example : probes check_cc57744a5e67_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第三十三条（节选）　业主大会自管维修资金的，业主委员会应当按年度将维修资金使用情况向全体业主公示。
条件义务
-/
def check_cc57744a5e67_33 : Clause := .duty "业主大会自管维修资金的" "业主委员会" "按年度将维修资金使用情况向全体业主公示"
theorem rule_cc57744a5e67_33 (f : Key → Fact) :
    evaluate check_cc57744a5e67_33 f = .opposed ↔ Opposed check_cc57744a5e67_33 f :=
  opposed_iff _ _
example : probes check_cc57744a5e67_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文节选
第六条（节选）　县级以上人民政府应当对向社会开放体育设施的学校给予经费支持，并为其办理相关责任保险。
并列义务
-/
def check_1ff56ce39906_6 : Clause := .both "县级以上人民政府" "对向社会开放体育设施的学校给予经费支持" "为其办理相关责任保险"
theorem rule_1ff56ce39906_6 (f : Key → Fact) :
    evaluate check_1ff56ce39906_6 f = .opposed ↔ Opposed check_1ff56ce39906_6 f :=
  opposed_iff _ _
example : probes check_1ff56ce39906_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第九条（节选）　概算超过可行性研究报告审定估算总投资10%的，应当重新报批。
条件义务
-/
def check_de214a59729b_9 : Clause := .duty "概算超过可行性研究报告审定估算总投资10%的" "" "重新报批"
theorem rule_de214a59729b_9 (f : Key → Fact) :
    evaluate check_de214a59729b_9 f = .opposed ↔ Opposed check_de214a59729b_9 f :=
  opposed_iff _ _
example : probes check_de214a59729b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第十五条（节选）　县级人民政府投资单个项目工程直接费用增加投资500万元以上、市人民政府投资单个项目工程直接费用增加投资1000万元以上的，应当向同级人民代表大会常务委员会报告。
条件义务
-/
def check_de214a59729b_15 : Clause := .duty "县级人民政府投资单个项目工程直接费用增加投资500万元以上、市人民政府投资单个项目工程直接费用增加投资1000万元以上的" "" "向同级人民代表大会常务委员会报告"
theorem rule_de214a59729b_15 (f : Key → Fact) :
    evaluate check_de214a59729b_15 f = .opposed ↔ Opposed check_de214a59729b_15 f :=
  opposed_iff _ _
example : probes check_de214a59729b_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第二十九条（节选）　收到投诉举报的机关应当及时调查处理，并且将处理结果反馈投诉举报人。
并列义务
-/
def check_d1a988b059d1_29 : Clause := .both "收到投诉举报的机关" "及时调查处理" "将处理结果反馈投诉举报人"
theorem rule_d1a988b059d1_29 (f : Key → Fact) :
    evaluate check_d1a988b059d1_29 f = .opposed ↔ Opposed check_d1a988b059d1_29 f :=
  opposed_iff _ _
example : probes check_d1a988b059d1_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第九条（节选）　县级以上人民政府人力资源社会保障主管部门应当对辖区内用人单位安排残疾人就业的情况进行年度统计，并且将情况通报同级残疾人联合会。
并列义务
-/
def check_064d3b7bbd89_9 : Clause := .both "县级以上人民政府人力资源社会保障主管部门" "对辖区内用人单位安排残疾人就业的情况进行年度统计" "将情况通报同级残疾人联合会"
theorem rule_064d3b7bbd89_9 (f : Key → Fact) :
    evaluate check_064d3b7bbd89_9 f = .opposed ↔ Opposed check_064d3b7bbd89_9 f :=
  opposed_iff _ _
example : probes check_064d3b7bbd89_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第十八条（节选）　残疾人需要法律援助且符合条件的，法律援助机构应当提供法律援助。
条件义务
-/
def check_064d3b7bbd89_18 : Clause := .duty "残疾人需要法律援助且符合条件的" "法律援助机构" "提供法律援助"
theorem rule_064d3b7bbd89_18 (f : Key → Fact) :
    evaluate check_064d3b7bbd89_18 f = .opposed ↔ Opposed check_064d3b7bbd89_18 f :=
  opposed_iff _ _
example : probes check_064d3b7bbd89_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第十八条（节选）　在医疗卫生机构死亡的，医疗卫生机构应当协助丧事承办人及时通知火葬场或者具有遗体火化功能的殡仪馆接运遗体。
条件义务
-/
def check_db227fe0cec8_18 : Clause := .duty "在医疗卫生机构死亡的" "医疗卫生机构" "协助丧事承办人及时通知火葬场或者具有遗体火化功能的殡仪馆接运遗体"
theorem rule_db227fe0cec8_18 (f : Key → Fact) :
    evaluate check_db227fe0cec8_18 f = .opposed ↔ Opposed check_db227fe0cec8_18 f :=
  opposed_iff _ _
example : probes check_db227fe0cec8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第九条（节选）　政府投资和以政府投资为主的新建民用建筑、既有民用建筑节能改造具备可再生能源利用条件的，应当选择适合的可再生能源用于集中采暖制冷等。
条件义务
-/
def check_83ead596ad44_9 : Clause := .duty "政府投资和以政府投资为主的新建民用建筑、既有民用建筑节能改造具备可再生能源利用条件的" "" "选择适合的可再生能源用于集中采暖制冷等"
theorem rule_83ead596ad44_9 (f : Key → Fact) :
    evaluate check_83ead596ad44_9 f = .opposed ↔ Opposed check_83ead596ad44_9 f :=
  opposed_iff _ _
example : probes check_83ead596ad44_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十七条（节选）　民用建筑项目利用可再生能源集中采暖制冷的，建设单位应当在立项报告中编写专项内容。
条件义务
-/
def check_83ead596ad44_17 : Clause := .duty "民用建筑项目利用可再生能源集中采暖制冷的" "建设单位" "在立项报告中编写专项内容"
theorem rule_83ead596ad44_17 (f : Key → Fact) :
    evaluate check_83ead596ad44_17 f = .opposed ↔ Opposed check_83ead596ad44_17 f :=
  opposed_iff _ _
example : probes check_83ead596ad44_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第二十七条（节选）　未经节能查验或者节能查验不合格的，不得出具竣工验收合格报告。
条件禁止
-/
def check_83ead596ad44_27 : Clause := .ban "未经节能查验或者节能查验不合格的" "" "出具竣工验收合格报告"
theorem rule_83ead596ad44_27 (f : Key → Fact) :
    evaluate check_83ead596ad44_27 f = .opposed ↔ Opposed check_83ead596ad44_27 f :=
  opposed_iff _ _
example : probes check_83ead596ad44_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第八条（节选）　蓄水安全鉴定不符合标准的，不得进行蓄水验收。
条件禁止
-/
def check_b13b2f2ff1ec_8 : Clause := .ban "蓄水安全鉴定不符合标准的" "" "进行蓄水验收"
theorem rule_b13b2f2ff1ec_8 (f : Key → Fact) :
    evaluate check_b13b2f2ff1ec_8 f = .opposed ↔ Opposed check_b13b2f2ff1ec_8 f :=
  opposed_iff _ _
example : probes check_b13b2f2ff1ec_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市水库管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273
原文节选
第十六条（节选）　实行承包经营的，应当签订承包合同。
条件义务
-/
def check_b13b2f2ff1ec_16 : Clause := .duty "实行承包经营的" "" "签订承包合同"
theorem rule_b13b2f2ff1ec_16 (f : Key → Fact) :
    evaluate check_b13b2f2ff1ec_16 f = .opposed ↔ Opposed check_b13b2f2ff1ec_16 f :=
  opposed_iff _ _
example : probes check_b13b2f2ff1ec_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第六条（节选）　举报违法生产、运输、销售、储存和燃放烟花爆竹行为经查证属实的，县级以上人民政府应当予以奖励。
条件义务
-/
def check_a840bd639631_6 : Clause := .duty "举报违法生产、运输、销售、储存和燃放烟花爆竹行为经查证属实的" "县级以上人民政府" "予以奖励"
theorem rule_a840bd639631_6 (f : Key → Fact) :
    evaluate check_a840bd639631_6 f = .opposed ↔ Opposed check_a840bd639631_6 f :=
  opposed_iff _ _
example : probes check_a840bd639631_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第十二条（节选）　经由道路运输烟花爆竹的，应当经公安机关许可。
条件义务
-/
def check_a840bd639631_12 : Clause := .duty "经由道路运输烟花爆竹的" "" "经公安机关许可"
theorem rule_a840bd639631_12 (f : Key → Fact) :
    evaluate check_a840bd639631_12 f = .opposed ↔ Opposed check_a840bd639631_12 f :=
  opposed_iff _ _
example : probes check_a840bd639631_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市烟花爆竹安全管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1
原文节选
第二十五条（节选）　燃放烟花爆竹给国家、集体财产造成损失或者造成他人人身伤害、财产损失的，应当依法赔偿。
条件义务
-/
def check_a840bd639631_25 : Clause := .duty "燃放烟花爆竹给国家、集体财产造成损失或者造成他人人身伤害、财产损失的" "" "依法赔偿"
theorem rule_a840bd639631_25 (f : Key → Fact) :
    evaluate check_a840bd639631_25 f = .opposed ↔ Opposed check_a840bd639631_25 f :=
  opposed_iff _ _
example : probes check_a840bd639631_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第十六条（节选）　燃气器具安装、维修企业应当依法办理有关手续，并配备符合国家规定的燃气器具安装、维修人员负责安装、维修服务。
并列义务
-/
def check_2daf069caf0e_16 : Clause := .both "燃气器具安装、维修企业" "依法办理有关手续" "配备符合国家规定的燃气器具安装、维修人员负责安装、维修服务"
theorem rule_2daf069caf0e_16 (f : Key → Fact) :
    evaluate check_2daf069caf0e_16 f = .opposed ↔ Opposed check_2daf069caf0e_16 f :=
  opposed_iff _ _
example : probes check_2daf069caf0e_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第二十条（节选）　燃气企业、燃气供（加）气站（点）变更法定代表人、经营场所以及名称的，应当向原经营许可证颁证单位办理变更登记手续。
条件义务
-/
def check_2daf069caf0e_20 : Clause := .duty "燃气企业、燃气供（加）气站（点）变更法定代表人、经营场所以及名称的" "" "向原经营许可证颁证单位办理变更登记手续"
theorem rule_2daf069caf0e_20 (f : Key → Fact) :
    evaluate check_2daf069caf0e_20 f = .opposed ↔ Opposed check_2daf069caf0e_20 f :=
  opposed_iff _ _
example : probes check_2daf069caf0e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第二十八条（节选）　在公共场所、地下或者半地下建筑物内使用燃气的，应当安装使用燃气泄漏安全保护装置。
条件义务
-/
def check_2daf069caf0e_28 : Clause := .duty "在公共场所、地下或者半地下建筑物内使用燃气的" "" "安装使用燃气泄漏安全保护装置"
theorem rule_2daf069caf0e_28 (f : Key → Fact) :
    evaluate check_2daf069caf0e_28 f = .opposed ↔ Opposed check_2daf069caf0e_28 f :=
  opposed_iff _ _
example : probes check_2daf069caf0e_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第七条（节选）　确需变更的，应当报市人民政府批准。
条件义务
-/
def check_3fda07564dcd_7 : Clause := .duty "确需变更的" "" "报市人民政府批准"
theorem rule_3fda07564dcd_7 (f : Key → Fact) :
    evaluate check_3fda07564dcd_7 f = .opposed ↔ Opposed check_3fda07564dcd_7 f :=
  opposed_iff _ _
example : probes check_3fda07564dcd_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第五条（节选）　禁毒委员会成员单位应当将社区戒毒康复工作列入本部门年度工作计划，并且按照各自职责做好社区戒毒康复工作。
并列义务
-/
def check_454554ce01c4_5 : Clause := .both "禁毒委员会成员单位" "将社区戒毒康复工作列入本部门年度工作计划" "按照各自职责做好社区戒毒康复工作"
theorem rule_454554ce01c4_5 (f : Key → Fact) :
    evaluate check_454554ce01c4_5 f = .opposed ↔ Opposed check_454554ce01c4_5 f :=
  opposed_iff _ _
example : probes check_454554ce01c4_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第二十条（节选）　城市高架桥、立交桥、人行天桥、河道堤岸等市政公用设施和堡坎、护坡等适宜绿化的，应当实施立体绿化。
条件义务
-/
def check_43158a6b936e_20 : Clause := .duty "城市高架桥、立交桥、人行天桥、河道堤岸等市政公用设施和堡坎、护坡等适宜绿化的" "" "实施立体绿化"
theorem rule_43158a6b936e_20 (f : Key → Fact) :
    evaluate check_43158a6b936e_20 f = .opposed ↔ Opposed check_43158a6b936e_20 f :=
  opposed_iff _ _
example : probes check_43158a6b936e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十条（节选）　需要申请人补正有关材料的，应当一次性告知。
条件义务
-/
def check_84d00649208b_10 : Clause := .duty "需要申请人补正有关材料的" "" "一次性告知"
theorem rule_84d00649208b_10 (f : Key → Fact) :
    evaluate check_84d00649208b_10 f = .opposed ↔ Opposed check_84d00649208b_10 f :=
  opposed_iff _ _
example : probes check_84d00649208b_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第三十六条（节选）　居民委员会依法协助街道办事处和有关职能部门开展工作的，街道办事处和有关职能部门应当保障必要的经费及工作条件。
条件义务
-/
def check_84d00649208b_36 : Clause := .duty "居民委员会依法协助街道办事处和有关职能部门开展工作的" "街道办事处和有关职能部门" "保障必要的经费及工作条件"
theorem rule_84d00649208b_36 (f : Key → Fact) :
    evaluate check_84d00649208b_36 f = .opposed ↔ Opposed check_84d00649208b_36 f :=
  opposed_iff _ _
example : probes check_84d00649208b_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第四十七条（节选）　服务企业存在问题的，应当及时整改。
条件义务
-/
def check_84d00649208b_47 : Clause := .duty "服务企业存在问题的" "" "及时整改"
theorem rule_84d00649208b_47 (f : Key → Fact) :
    evaluate check_84d00649208b_47 f = .opposed ↔ Opposed check_84d00649208b_47 f :=
  opposed_iff _ _
example : probes check_84d00649208b_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第十二条（节选）　已建城市主干道能够满足设置非机动车道条件的，应当设置非机动车道。
条件义务
-/
def check_ff29260a9f8b_12 : Clause := .duty "已建城市主干道能够满足设置非机动车道条件的" "" "设置非机动车道"
theorem rule_ff29260a9f8b_12 (f : Key → Fact) :
    evaluate check_ff29260a9f8b_12 f = .opposed ↔ Opposed check_ff29260a9f8b_12 f :=
  opposed_iff _ _
example : probes check_ff29260a9f8b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第二十三条（节选）　依法登记的非机动车号牌变形、残缺、褪色、字迹模糊、灭失、丢失和损毁的，所有人应当持本人有效身份证件到原登记的公安交通主管部门免费补换。
条件义务
-/
def check_ff29260a9f8b_23 : Clause := .duty "依法登记的非机动车号牌变形、残缺、褪色、字迹模糊、灭失、丢失和损毁的" "所有人" "持本人有效身份证件到原登记的公安交通主管部门免费补换"
theorem rule_ff29260a9f8b_23 (f : Key → Fact) :
    evaluate check_ff29260a9f8b_23 f = .opposed ↔ Opposed check_ff29260a9f8b_23 f :=
  opposed_iff _ _
example : probes check_ff29260a9f8b_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第四十八条（节选）　物业服务企业对其管理范围内的道路交通、停车等纠纷无法处理的，应当及时报告所在地街道办事处或者乡（镇）人民政府协调处理。
条件义务
-/
def check_ff29260a9f8b_48 : Clause := .duty "物业服务企业对其管理范围内的道路交通、停车等纠纷无法处理的" "" "及时报告所在地街道办事处或者乡（镇）人民政府协调处理"
theorem rule_ff29260a9f8b_48 (f : Key → Fact) :
    evaluate check_ff29260a9f8b_48 f = .opposed ↔ Opposed check_ff29260a9f8b_48 f :=
  opposed_iff _ _
example : probes check_ff29260a9f8b_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第六十条（节选）　电动自行车驾驶人被处以警告后再次违反规定的，应当依法给予罚款处罚。
条件义务
-/
def check_ff29260a9f8b_60 : Clause := .duty "电动自行车驾驶人被处以警告后再次违反规定的" "" "依法给予罚款处罚"
theorem rule_ff29260a9f8b_60 (f : Key → Fact) :
    evaluate check_ff29260a9f8b_60 f = .opposed ↔ Opposed check_ff29260a9f8b_60 f :=
  opposed_iff _ _
example : probes check_ff29260a9f8b_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第五条（节选）　花溪区人民政府应当将青岩古镇保护纳入国民经济和社会发展规划，并组织实施。
并列义务
-/
def check_d95d3177fdf7_5 : Clause := .both "花溪区人民政府" "将青岩古镇保护纳入国民经济和社会发展规划" "组织实施"
theorem rule_d95d3177fdf7_5 (f : Key → Fact) :
    evaluate check_d95d3177fdf7_5 f = .opposed ↔ Opposed check_d95d3177fdf7_5 f :=
  opposed_iff _ _
example : probes check_d95d3177fdf7_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第十八条（节选）　维护修缮活动依照有关法律法规的规定需要办理相关手续的，保护责任人应当按照规定办理相关手续。
条件义务
-/
def check_d95d3177fdf7_18 : Clause := .duty "维护修缮活动依照有关法律法规的规定需要办理相关手续的" "保护责任人" "按照规定办理相关手续"
theorem rule_d95d3177fdf7_18 (f : Key → Fact) :
    evaluate check_d95d3177fdf7_18 f = .opposed ↔ Opposed check_d95d3177fdf7_18 f :=
  opposed_iff _ _
example : probes check_d95d3177fdf7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第二十六条（节选）　条件成熟的，应当提出推广实施等意见建议。
条件义务
-/
def check_61a23c41406f_26 : Clause := .duty "条件成熟的" "" "提出推广实施等意见建议"
theorem rule_61a23c41406f_26 (f : Key → Fact) :
    evaluate check_61a23c41406f_26 f = .opposed ↔ Opposed check_61a23c41406f_26 f :=
  opposed_iff _ _
example : probes check_61a23c41406f_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
