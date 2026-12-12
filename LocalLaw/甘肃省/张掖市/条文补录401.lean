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

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第十条（节选）　因公共利益确需调整或者修改专项规划的，应当按原审批程序办理批准手续。
条件义务
-/
def check_b7e42252e9a9_10 : Clause := .duty "因公共利益确需调整或者修改专项规划的" "" "按原审批程序办理批准手续"
theorem rule_b7e42252e9a9_10 (f : Key → Fact) :
    evaluate check_b7e42252e9a9_10 f = .opposed ↔ Opposed check_b7e42252e9a9_10 f :=
  opposed_iff _ _
example : probes check_b7e42252e9a9_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第十三条（节选）　需要办理审批手续的，应当报有关部门批准。
条件义务
-/
def check_b7e42252e9a9_13 : Clause := .duty "需要办理审批手续的" "" "报有关部门批准"
theorem rule_b7e42252e9a9_13 (f : Key → Fact) :
    evaluate check_b7e42252e9a9_13 f = .opposed ↔ Opposed check_b7e42252e9a9_13 f :=
  opposed_iff _ _
example : probes check_b7e42252e9a9_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第十六条（节选）　农田防护林灌溉系统缺失的，应当恢复渠系或者增设节水管网等灌溉配套设施。
条件义务
-/
def check_2f7c55b5111f_16 : Clause := .duty "农田防护林灌溉系统缺失的" "" "恢复渠系或者增设节水管网等灌溉配套设施"
theorem rule_2f7c55b5111f_16 (f : Key → Fact) :
    evaluate check_2f7c55b5111f_16 f = .opposed ↔ Opposed check_2f7c55b5111f_16 f :=
  opposed_iff _ _
example : probes check_2f7c55b5111f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第五条（节选）　市、县（区）人民政府应当将城市管理工作纳入国民经济和社会发展规划、所需经费列入同级财政预算，并与城市发展速度和规模相适应。
并列义务
-/
def check_bdbdb847ecdf_5 : Clause := .both "市、县（区）人民政府" "将城市管理工作纳入国民经济和社会发展规划、所需经费列入同级财政预算" "与城市发展速度和规模相适应"
theorem rule_bdbdb847ecdf_5 (f : Key → Fact) :
    evaluate check_bdbdb847ecdf_5 f = .opposed ↔ Opposed check_bdbdb847ecdf_5 f :=
  opposed_iff _ _
example : probes check_bdbdb847ecdf_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第十条（节选）　经批准设置的宣传品陈旧破损、色彩剥蚀、有安全隐患的，设置单位应当及时更换或者拆除。
条件义务
-/
def check_bdbdb847ecdf_10 : Clause := .duty "经批准设置的宣传品陈旧破损、色彩剥蚀、有安全隐患的" "设置单位" "及时更换或者拆除"
theorem rule_bdbdb847ecdf_10 (f : Key → Fact) :
    evaluate check_bdbdb847ecdf_10 f = .opposed ↔ Opposed check_bdbdb847ecdf_10 f :=
  opposed_iff _ _
example : probes check_bdbdb847ecdf_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第九条（节选）　确需修改的，应当按照原批准程序重新审批。
条件义务
-/
def check_5a6c76bd6ca1_9 : Clause := .duty "确需修改的" "" "按照原批准程序重新审批"
theorem rule_5a6c76bd6ca1_9 (f : Key → Fact) :
    evaluate check_5a6c76bd6ca1_9 f = .opposed ↔ Opposed check_5a6c76bd6ca1_9 f :=
  opposed_iff _ _
example : probes check_5a6c76bd6ca1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第十三条（节选）　城市公园内新设经营性配套服务设施的，应当符合已批准的城市公园建设项目设计方案及有关技术标准。
条件义务
-/
def check_5a6c76bd6ca1_13 : Clause := .duty "城市公园内新设经营性配套服务设施的" "" "符合已批准的城市公园建设项目设计方案及有关技术标准"
theorem rule_5a6c76bd6ca1_13 (f : Key → Fact) :
    evaluate check_5a6c76bd6ca1_13 f = .opposed ↔ Opposed check_5a6c76bd6ca1_13 f :=
  opposed_iff _ _
example : probes check_5a6c76bd6ca1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第十四条（节选）　达不到规定标准的，不得投入使用。
条件禁止
-/
def check_5a6c76bd6ca1_14 : Clause := .ban "达不到规定标准的" "" "投入使用"
theorem rule_5a6c76bd6ca1_14 (f : Key → Fact) :
    evaluate check_5a6c76bd6ca1_14 f = .opposed ↔ Opposed check_5a6c76bd6ca1_14 f :=
  opposed_iff _ _
example : probes check_5a6c76bd6ca1_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第十三条（节选）　使用城市道路临时停车泊位停放车辆的，应当交纳车位使用费。
条件义务
-/
def check_36941edfa4e5_13 : Clause := .duty "使用城市道路临时停车泊位停放车辆的" "" "交纳车位使用费"
theorem rule_36941edfa4e5_13 (f : Key → Fact) :
    evaluate check_36941edfa4e5_13 f = .opposed ↔ Opposed check_36941edfa4e5_13 f :=
  opposed_iff _ _
example : probes check_36941edfa4e5_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第二十五条（节选）　市、县区交通运输部门应当编制城市公共交通发展专项规划和年度实施计划，并组织实施。
并列义务
-/
def check_36941edfa4e5_25 : Clause := .both "市、县区交通运输部门" "编制城市公共交通发展专项规划和年度实施计划" "组织实施"
theorem rule_36941edfa4e5_25 (f : Key → Fact) :
    evaluate check_36941edfa4e5_25 f = .opposed ↔ Opposed check_36941edfa4e5_25 f :=
  opposed_iff _ _
example : probes check_36941edfa4e5_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第二十九条（节选）　借用公交车道的，不得影响公交车正常通行。
条件禁止
-/
def check_36941edfa4e5_29 : Clause := .ban "借用公交车道的" "" "影响公交车正常通行"
theorem rule_36941edfa4e5_29 (f : Key → Fact) :
    evaluate check_36941edfa4e5_29 f = .opposed ↔ Opposed check_36941edfa4e5_29 f :=
  opposed_iff _ _
example : probes check_36941edfa4e5_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第十六条（节选）　市、县（区）工业和信息化部门应当严格执行国家和甘肃省有关淘汰严重污染大气环境的技术、工艺、设备、材料、产品及期限的规定，并加强对能源节约、清洁生产的监督检查。
并列义务
-/
def check_6f8457095d3f_16 : Clause := .both "市、县（区）工业和信息化部门" "严格执行国家和甘肃省有关淘汰严重污染大气环境的技术、工艺、设备、材料、产品及期限的规定" "加强对能源节约、清洁生产的监督检查"
theorem rule_6f8457095d3f_16 (f : Key → Fact) :
    evaluate check_6f8457095d3f_16 f = .opposed ↔ Opposed check_6f8457095d3f_16 f :=
  opposed_iff _ _
example : probes check_6f8457095d3f_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三十一条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
条件禁止
-/
def check_6f8457095d3f_31 : Clause := .ban "未经检验合格的" "公安机关交通管理部门" "核发安全技术检验合格标志"
theorem rule_6f8457095d3f_31 (f : Key → Fact) :
    evaluate check_6f8457095d3f_31 f = .opposed ↔ Opposed check_6f8457095d3f_31 f :=
  opposed_iff _ _
example : probes check_6f8457095d3f_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第四十八条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当依照法律法规和国务院生态环境主管部门的规定设置、使用大气污染物排放口。
条件义务
-/
def check_6f8457095d3f_48 : Clause := .duty "企业事业单位和其他生产经营者向大气排放污染物的" "" "依照法律法规和国务院生态环境主管部门的规定设置、使用大气污染物排放口"
theorem rule_6f8457095d3f_48 (f : Key → Fact) :
    evaluate check_6f8457095d3f_48 f = .opposed ↔ Opposed check_6f8457095d3f_48 f :=
  opposed_iff _ _
example : probes check_6f8457095d3f_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第五十二条（节选）　举报人举报所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
条件禁止
-/
def check_6f8457095d3f_52 : Clause := .ban "举报人举报所在单位的" "该单位" "以解除、变更劳动合同或者其他方式对举报人进行打击报复"
theorem rule_6f8457095d3f_52 (f : Key → Fact) :
    evaluate check_6f8457095d3f_52 f = .opposed ↔ Opposed check_6f8457095d3f_52 f :=
  opposed_iff _ _
example : probes check_6f8457095d3f_52 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十五条（节选）　受理单位应当按照国家有关规定进行处理，并将处理结果及时告知申请人。
并列义务
-/
def check_409d5a319aa2_45 : Clause := .both "受理单位" "按照国家有关规定进行处理" "将处理结果及时告知申请人"
theorem rule_409d5a319aa2_45 (f : Key → Fact) :
    evaluate check_409d5a319aa2_45 f = .opposed ↔ Opposed check_409d5a319aa2_45 f :=
  opposed_iff _ _
example : probes check_409d5a319aa2_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第三十条（节选）　决定不列入会议议程的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_0c81645cd16c_30 : Clause := .duty "决定不列入会议议程的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_0c81645cd16c_30 (f : Key → Fact) :
    evaluate check_0c81645cd16c_30 f = .opposed ↔ Opposed check_0c81645cd16c_30 f :=
  opposed_iff _ _
example : probes check_0c81645cd16c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第四十七条（节选）　法规被修改的，应当公布新的法规文本。
条件义务
-/
def check_0c81645cd16c_47 : Clause := .duty "法规被修改的" "" "公布新的法规文本"
theorem rule_0c81645cd16c_47 (f : Key → Fact) :
    evaluate check_0c81645cd16c_47 f = .opposed ↔ Opposed check_0c81645cd16c_47 f :=
  opposed_iff _ _
example : probes check_0c81645cd16c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定的法规明确要求市人民政府及其部门和其他国家机关对专门事项作出配套规定的，市人民政府及其部门和其他有关国家机关应当自法规施行之日起一年内作出。
条件义务
-/
def check_0c81645cd16c_61 : Clause := .duty "市人民代表大会及其常务委员会制定的法规明确要求市人民政府及其部门和其他国家机关对专门事项作出配套规定的" "市人民政府及其部门和其他有关国家机关" "自法规施行之日起一年内作出"
theorem rule_0c81645cd16c_61 (f : Key → Fact) :
    evaluate check_0c81645cd16c_61 f = .opposed ↔ Opposed check_0c81645cd16c_61 f :=
  opposed_iff _ _
example : probes check_0c81645cd16c_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第六十四条（节选）　设定法律责任的，应当符合民事法律和行政法律规范。
条件义务
-/
def check_0c81645cd16c_64 : Clause := .duty "设定法律责任的" "" "符合民事法律和行政法律规范"
theorem rule_0c81645cd16c_64 (f : Key → Fact) :
    evaluate check_0c81645cd16c_64 f = .opposed ↔ Opposed check_0c81645cd16c_64 f :=
  opposed_iff _ _
example : probes check_0c81645cd16c_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
