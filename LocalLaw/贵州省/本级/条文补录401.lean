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

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第十一条（节选）　依法拆迁归侨、侨眷私有房屋的，应当按照房屋拆迁的有关规定给予货币补偿或者实行房屋产权调换。
条件义务
-/
def check_a0ab15c35129_11 : Clause := .duty "依法拆迁归侨、侨眷私有房屋的" "" "按照房屋拆迁的有关规定给予货币补偿或者实行房屋产权调换"
theorem rule_a0ab15c35129_11 (f : Key → Fact) :
    evaluate check_a0ab15c35129_11 f = .opposed ↔ Opposed check_a0ab15c35129_11 f :=
  opposed_iff _ _
example : probes check_a0ab15c35129_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十三条（节选）　县级以上人民政府对归侨、侨眷为本省引进资金、技术、人才和设备作出贡献的，应当按照有关规定给予表彰和奖励。
条件义务
-/
def check_a0ab15c35129_23 : Clause := .duty "县级以上人民政府对归侨、侨眷为本省引进资金、技术、人才和设备作出贡献的" "" "按照有关规定给予表彰和奖励"
theorem rule_a0ab15c35129_23 (f : Key → Fact) :
    evaluate check_a0ab15c35129_23 f = .opposed ↔ Opposed check_a0ab15c35129_23 f :=
  opposed_iff _ _
example : probes check_a0ab15c35129_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第六十三条（节选）　涉及民族医药的，应当有民族医药专家参与组织开展。
条件义务
-/
def check_4702428dd60a_63 : Clause := .duty "涉及民族医药的" "" "有民族医药专家参与组织开展"
theorem rule_4702428dd60a_63 (f : Key → Fact) :
    evaluate check_4702428dd60a_63 f = .opposed ↔ Opposed check_4702428dd60a_63 f :=
  opposed_iff _ _
example : probes check_4702428dd60a_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第四十二条（节选）　机关、事业单位和大型企业迟延支付中小企业款项的，应当支付逾期利息。
条件义务
-/
def check_65b7053ef4fc_42 : Clause := .duty "机关、事业单位和大型企业迟延支付中小企业款项的" "" "支付逾期利息"
theorem rule_65b7053ef4fc_42 (f : Key → Fact) :
    evaluate check_65b7053ef4fc_42 f = .opposed ↔ Opposed check_65b7053ef4fc_42 f :=
  opposed_iff _ _
example : probes check_65b7053ef4fc_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第二十一条（节选）　本省适龄儿童、少年在非户籍所在地入学的，其父母或者其他法定监护人应当告知户籍所在地乡镇人民政府、街道办事处。
条件义务
-/
def check_a3325c4dc336_21 : Clause := .duty "本省适龄儿童、少年在非户籍所在地入学的" "其父母或者其他法定监护人" "告知户籍所在地乡镇人民政府、街道办事处"
theorem rule_a3325c4dc336_21 (f : Key → Fact) :
    evaluate check_a3325c4dc336_21 f = .opposed ↔ Opposed check_a3325c4dc336_21 f :=
  opposed_iff _ _
example : probes check_a3325c4dc336_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第二十八条（节选）　新建、改建、扩建居民区需要设置学校的，当地县级人民政府应当按照规划要求建设学校。
条件义务
-/
def check_a3325c4dc336_28 : Clause := .duty "新建、改建、扩建居民区需要设置学校的" "当地县级人民政府" "按照规划要求建设学校"
theorem rule_a3325c4dc336_28 (f : Key → Fact) :
    evaluate check_a3325c4dc336_28 f = .opposed ↔ Opposed check_a3325c4dc336_28 f :=
  opposed_iff _ _
example : probes check_a3325c4dc336_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第四十二条（节选）　畜禽养殖废弃物未经处理的，不得直接排放。
条件禁止
-/
def check_560d0390d2af_42 : Clause := .ban "畜禽养殖废弃物未经处理的" "" "直接排放"
theorem rule_560d0390d2af_42 (f : Key → Fact) :
    evaluate check_560d0390d2af_42 f = .opposed ↔ Opposed check_560d0390d2af_42 f :=
  opposed_iff _ _
example : probes check_560d0390d2af_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第六十条（节选）　乌江流域县级以上人民政府应当制定港口岸电设施和船舶受电设施建设和改造计划，并组织实施。
并列义务
-/
def check_560d0390d2af_60 : Clause := .both "乌江流域县级以上人民政府" "制定港口岸电设施和船舶受电设施建设和改造计划" "组织实施"
theorem rule_560d0390d2af_60 (f : Key → Fact) :
    evaluate check_560d0390d2af_60 f = .opposed ↔ Opposed check_560d0390d2af_60 f :=
  opposed_iff _ _
example : probes check_560d0390d2af_60 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第十四条（节选）　乡、民族乡、镇人民代表大会主席团、人民政府和其他机关、组织应当派员到会听取意见，并认真研究办理。
并列义务
-/
def check_4e7888ee4e7a_14 : Clause := .both "乡、民族乡、镇人民代表大会主席团、人民政府和其他机关、组织" "派员到会听取意见" "认真研究办理"
theorem rule_4e7888ee4e7a_14 (f : Key → Fact) :
    evaluate check_4e7888ee4e7a_14 f = .opposed ↔ Opposed check_4e7888ee4e7a_14 f :=
  opposed_iff _ _
example : probes check_4e7888ee4e7a_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十九条（节选）　承担初步设计的单位应当按照有关规定对公路桥梁、隧道、高边坡防治等工程进行安全风险评估，并对评估结果负责。
并列义务
-/
def check_847767d81c15_19 : Clause := .both "承担初步设计的单位" "按照有关规定对公路桥梁、隧道、高边坡防治等工程进行安全风险评估" "对评估结果负责"
theorem rule_847767d81c15_19 (f : Key → Fact) :
    evaluate check_847767d81c15_19 f = .opposed ↔ Opposed check_847767d81c15_19 f :=
  opposed_iff _ _
example : probes check_847767d81c15_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第四十二条（节选）　施工单位发现施工图设计文件有差错的，应当按照有关规定及时提出意见和建议。
条件义务
-/
def check_847767d81c15_42 : Clause := .duty "施工单位发现施工图设计文件有差错的" "" "按照有关规定及时提出意见和建议"
theorem rule_847767d81c15_42 (f : Key → Fact) :
    evaluate check_847767d81c15_42 f = .opposed ↔ Opposed check_847767d81c15_42 f :=
  opposed_iff _ _
example : probes check_847767d81c15_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第九条（节选）　交通运输主管部门及其综合行政执法机构在执法活动中发现其查处的案件不属于本部门管辖的，应当及时将案件及相关财物等移送有管辖权的其他部门。
条件义务
-/
def check_b9bc408a4d77_9 : Clause := .duty "交通运输主管部门及其综合行政执法机构在执法活动中发现其查处的案件不属于本部门管辖的" "" "及时将案件及相关财物等移送有管辖权的其他部门"
theorem rule_b9bc408a4d77_9 (f : Key → Fact) :
    evaluate check_b9bc408a4d77_9 f = .opposed ↔ Opposed check_b9bc408a4d77_9 f :=
  opposed_iff _ _
example : probes check_b9bc408a4d77_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第十六条（节选）　联合举办的，联办单位应当共同签订联办合作协议书。
条件义务
-/
def check_2b19ec6605ac_16 : Clause := .duty "联合举办的" "联办单位" "共同签订联办合作协议书"
theorem rule_2b19ec6605ac_16 (f : Key → Fact) :
    evaluate check_2b19ec6605ac_16 f = .opposed ↔ Opposed check_2b19ec6605ac_16 f :=
  opposed_iff _ _
example : probes check_2b19ec6605ac_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第十六条（节选）　出席会议的常务委员会组成人员应当履行参加表决的法定职责，并服从依法表决的结果。
并列义务
-/
def check_b80d1f16d747_16 : Clause := .both "出席会议的常务委员会组成人员" "履行参加表决的法定职责" "服从依法表决的结果"
theorem rule_b80d1f16d747_16 (f : Key → Fact) :
    evaluate check_b80d1f16d747_16 f = .opposed ↔ Opposed check_b80d1f16d747_16 f :=
  opposed_iff _ _
example : probes check_b80d1f16d747_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193bf17a6aa1251
原文节选
第二十三条（节选）　常务委员会组成人员严重违反本守则的，应当向主任会议作出书面检查。
条件义务
-/
def check_b80d1f16d747_23 : Clause := .duty "常务委员会组成人员严重违反本守则的" "" "向主任会议作出书面检查"
theorem rule_b80d1f16d747_23 (f : Key → Fact) :
    evaluate check_b80d1f16d747_23 f = .opposed ↔ Opposed check_b80d1f16d747_23 f :=
  opposed_iff _ _
example : probes check_b80d1f16d747_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第十三条（节选）　列席会议的省人民政府、省监察委员会、省高级人民法院、省人民检察院负责人因病或者其他特殊情况不能列席会议的，应当及时更换其他负责人列席会议并提前通知常务委员会办事机构。
条件义务
-/
def check_8e9648ee3ad4_13 : Clause := .duty "列席会议的省人民政府、省监察委员会、省高级人民法院、省人民检察院负责人因病或者其他特殊情况不能列席会议的" "" "及时更换其他负责人列席会议并提前通知常务委员会办事机构"
theorem rule_8e9648ee3ad4_13 (f : Key → Fact) :
    evaluate check_8e9648ee3ad4_13 f = .opposed ↔ Opposed check_8e9648ee3ad4_13 f :=
  opposed_iff _ _
example : probes check_8e9648ee3ad4_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第四十五条（节选）　采用按表决器表决的，常务委员会组成人员应当按表决器。
条件义务
-/
def check_8e9648ee3ad4_45 : Clause := .duty "采用按表决器表决的" "常务委员会组成人员" "按表决器"
theorem rule_8e9648ee3ad4_45 (f : Key → Fact) :
    evaluate check_8e9648ee3ad4_45 f = .opposed ↔ Opposed check_8e9648ee3ad4_45 f :=
  opposed_iff _ _
example : probes check_8e9648ee3ad4_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十一条（节选）　省人民政府有关部门应当根据初步审查意见修改完善相关报告，并按照规定时限送交大会秘书处。
并列义务
-/
def check_98c09cfc92aa_41 : Clause := .both "省人民政府有关部门" "根据初步审查意见修改完善相关报告" "按照规定时限送交大会秘书处"
theorem rule_98c09cfc92aa_41 (f : Key → Fact) :
    evaluate check_98c09cfc92aa_41 f = .opposed ↔ Opposed check_98c09cfc92aa_41 f :=
  opposed_iff _ _
example : probes check_98c09cfc92aa_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第六十七条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_98c09cfc92aa_67 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_98c09cfc92aa_67 (f : Key → Fact) :
    evaluate check_98c09cfc92aa_67 f = .opposed ↔ Opposed check_98c09cfc92aa_67 f :=
  opposed_iff _ _
example : probes check_98c09cfc92aa_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第三十条（节选）　当事人一方明确拒绝调解的，人民调解委员会不得调解。
条件禁止
-/
def check_b073536c1d8f_30 : Clause := .ban "当事人一方明确拒绝调解的" "人民调解委员会" "调解"
theorem rule_b073536c1d8f_30 (f : Key → Fact) :
    evaluate check_b073536c1d8f_30 f = .opposed ↔ Opposed check_b073536c1d8f_30 f :=
  opposed_iff _ _
example : probes check_b073536c1d8f_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第三十一条（节选）　基层人民法院、人民检察院、公安机关、信访机构或者其他国家机关移送或者委托人民调解委员会调解纠纷的，应当给予接受移送或者委托的人民调解委员会必要的指导和支持。
条件义务
-/
def check_b073536c1d8f_31 : Clause := .duty "基层人民法院、人民检察院、公安机关、信访机构或者其他国家机关移送或者委托人民调解委员会调解纠纷的" "" "给予接受移送或者委托的人民调解委员会必要的指导和支持"
theorem rule_b073536c1d8f_31 (f : Key → Fact) :
    evaluate check_b073536c1d8f_31 f = .opposed ↔ Opposed check_b073536c1d8f_31 f :=
  opposed_iff _ _
example : probes check_b073536c1d8f_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第四十二条（节选）　人民调解委员会开展调解调查的，应当制作人民调解调查记录。
条件义务
-/
def check_b073536c1d8f_42 : Clause := .duty "人民调解委员会开展调解调查的" "" "制作人民调解调查记录"
theorem rule_b073536c1d8f_42 (f : Key → Fact) :
    evaluate check_b073536c1d8f_42 f = .opposed ↔ Opposed check_b073536c1d8f_42 f :=
  opposed_iff _ _
example : probes check_b073536c1d8f_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第四十五条（节选）　人民调解委员会应当适时对调解协议的履行情况进行回访，并就履行情况做出记录。
并列义务
-/
def check_b073536c1d8f_45 : Clause := .both "人民调解委员会" "适时对调解协议的履行情况进行回访" "就履行情况做出记录"
theorem rule_b073536c1d8f_45 (f : Key → Fact) :
    evaluate check_b073536c1d8f_45 f = .opposed ↔ Opposed check_b073536c1d8f_45 f :=
  opposed_iff _ _
example : probes check_b073536c1d8f_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第三十条（节选）　公用企业事业单位同步申请多种市政接入的，有关部门应当并联办理。
条件义务
-/
def check_dfdc5c01499e_30 : Clause := .duty "公用企业事业单位同步申请多种市政接入的" "有关部门" "并联办理"
theorem rule_dfdc5c01499e_30 (f : Key → Fact) :
    evaluate check_dfdc5c01499e_30 f = .opposed ↔ Opposed check_dfdc5c01499e_30 f :=
  opposed_iff _ _
example : probes check_dfdc5c01499e_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第四十七条（节选）　经批准拆除公共体育场地设施或者改变其功能、用途的，应当依照国家有关法律、行政法规的规定先行择地重建。
条件义务
-/
def check_c455b91e5b79_47 : Clause := .duty "经批准拆除公共体育场地设施或者改变其功能、用途的" "" "依照国家有关法律、行政法规的规定先行择地重建"
theorem rule_c455b91e5b79_47 (f : Key → Fact) :
    evaluate check_c455b91e5b79_47 f = .opposed ↔ Opposed check_c455b91e5b79_47 f :=
  opposed_iff _ _
example : probes check_c455b91e5b79_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第二十二条（节选）　县级以上人民政府文化、民族宗教事务等部门应当加强对民族文化资料、数据、音像、实物等的搜集、研究和整理，并建立档案。
并列义务
-/
def check_35fdb7b54d77_22 : Clause := .both "县级以上人民政府文化、民族宗教事务等部门" "加强对民族文化资料、数据、音像、实物等的搜集、研究和整理" "建立档案"
theorem rule_35fdb7b54d77_22 (f : Key → Fact) :
    evaluate check_35fdb7b54d77_22 f = .opposed ↔ Opposed check_35fdb7b54d77_22 f :=
  opposed_iff _ _
example : probes check_35fdb7b54d77_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第十八条（节选）　高等院校学生在本省创办科技型企业转化科技成果的，应当按照有关规定保留其学籍。
条件义务
-/
def check_cbe903034ad2_18 : Clause := .duty "高等院校学生在本省创办科技型企业转化科技成果的" "" "按照有关规定保留其学籍"
theorem rule_cbe903034ad2_18 (f : Key → Fact) :
    evaluate check_cbe903034ad2_18 f = .opposed ↔ Opposed check_cbe903034ad2_18 f :=
  opposed_iff _ _
example : probes check_cbe903034ad2_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第十九条（节选）　在财政资金设立的研究开发机构、高等院校担任领导职务的科技人员取得科技成果转化收益的，所在单位应当公示其取得的收益。
条件义务
-/
def check_cbe903034ad2_19 : Clause := .duty "在财政资金设立的研究开发机构、高等院校担任领导职务的科技人员取得科技成果转化收益的" "所在单位" "公示其取得的收益"
theorem rule_cbe903034ad2_19 (f : Key → Fact) :
    evaluate check_cbe903034ad2_19 f = .opposed ↔ Opposed check_cbe903034ad2_19 f :=
  opposed_iff _ _
example : probes check_cbe903034ad2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第五十条（节选）　职务科技成果的完成人不向本单位提交职务科技成果及其资料、数据的，应当承担相应的民事责任。
条件义务
-/
def check_cbe903034ad2_50 : Clause := .duty "职务科技成果的完成人不向本单位提交职务科技成果及其资料、数据的" "" "承担相应的民事责任"
theorem rule_cbe903034ad2_50 (f : Key → Fact) :
    evaluate check_cbe903034ad2_50 f = .opposed ↔ Opposed check_cbe903034ad2_50 f :=
  opposed_iff _ _
example : probes check_cbe903034ad2_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第三十九条（节选）　对因土地征收、房屋征收、城乡建设等造成信息基础设施迁移或者损毁的，应当按照有关规定给予补偿或者赔偿。
条件义务
-/
def check_ab2b47c563df_39 : Clause := .duty "对因土地征收、房屋征收、城乡建设等造成信息基础设施迁移或者损毁的" "" "按照有关规定给予补偿或者赔偿"
theorem rule_ab2b47c563df_39 (f : Key → Fact) :
    evaluate check_ab2b47c563df_39 f = .opposed ↔ Opposed check_ab2b47c563df_39 f :=
  opposed_iff _ _
example : probes check_ab2b47c563df_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第十二条（节选）　图书馆（室）与其他文化设施合建的，应当按照图书馆（室）的功能和环境要求独立分区。
条件义务
-/
def check_3b1abaed1961_12 : Clause := .duty "图书馆（室）与其他文化设施合建的" "" "按照图书馆（室）的功能和环境要求独立分区"
theorem rule_3b1abaed1961_12 (f : Key → Fact) :
    evaluate check_3b1abaed1961_12 f = .opposed ↔ Opposed check_3b1abaed1961_12 f :=
  opposed_iff _ _
example : probes check_3b1abaed1961_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第十七条（节选）　县级以上人民政府应当逐步完善配套公共交通、市政设施，并按照国家有关标准改善公共图书馆周边的环境、安全等。
并列义务
-/
def check_3b1abaed1961_17 : Clause := .both "县级以上人民政府" "逐步完善配套公共交通、市政设施" "按照国家有关标准改善公共图书馆周边的环境、安全等"
theorem rule_3b1abaed1961_17 (f : Key → Fact) :
    evaluate check_3b1abaed1961_17 f = .opposed ↔ Opposed check_3b1abaed1961_17 f :=
  opposed_iff _ _
example : probes check_3b1abaed1961_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第六条（节选）　村（居）民委员会应当根据村（居）民的需求开展群众性文化体育活动，并协助当地人民政府有关部门开展公共文化服务相关工作。
并列义务
-/
def check_9e8339ab0789_6 : Clause := .both "村（居）民委员会" "根据村（居）民的需求开展群众性文化体育活动" "协助当地人民政府有关部门开展公共文化服务相关工作"
theorem rule_9e8339ab0789_6 (f : Key → Fact) :
    evaluate check_9e8339ab0789_6 f = .opposed ↔ Opposed check_9e8339ab0789_6 f :=
  opposed_iff _ _
example : probes check_9e8339ab0789_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第二十七条（节选）　公证机构发现出具的公证书不真实、不合法的，应当作出撤销该公证书的决定。
条件义务
-/
def check_a9b8c7ab3dbf_27 : Clause := .duty "公证机构发现出具的公证书不真实、不合法的" "" "作出撤销该公证书的决定"
theorem rule_a9b8c7ab3dbf_27 (f : Key → Fact) :
    evaluate check_a9b8c7ab3dbf_27 f = .opposed ↔ Opposed check_a9b8c7ab3dbf_27 f :=
  opposed_iff _ _
example : probes check_a9b8c7ab3dbf_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十七条（节选）　情节严重造成危害后果的，应当赔偿造成的经济损失并承担相应的法律责任。
条件义务
-/
def check_a9b8c7ab3dbf_37 : Clause := .duty "情节严重造成危害后果的" "" "赔偿造成的经济损失并承担相应的法律责任"
theorem rule_a9b8c7ab3dbf_37 (f : Key → Fact) :
    evaluate check_a9b8c7ab3dbf_37 f = .opposed ↔ Opposed check_a9b8c7ab3dbf_37 f :=
  opposed_iff _ _
example : probes check_a9b8c7ab3dbf_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第二十三条（节选）　公路管理机构、公路经营者应当依照国家和省相关规定对公路进行巡查，并制作巡查记录。
并列义务
-/
def check_fe13ece2359a_23 : Clause := .both "公路管理机构、公路经营者" "依照国家和省相关规定对公路进行巡查" "制作巡查记录"
theorem rule_fe13ece2359a_23 (f : Key → Fact) :
    evaluate check_fe13ece2359a_23 f = .opposed ↔ Opposed check_fe13ece2359a_23 f :=
  opposed_iff _ _
example : probes check_fe13ece2359a_23 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十一条（节选）　交通标志、标线缺失、损毁、不易识别或者容易发生辨认错误确需调整的，设置单位应当及时增设、调换或者更新。
条件义务
-/
def check_fe13ece2359a_31 : Clause := .duty "交通标志、标线缺失、损毁、不易识别或者容易发生辨认错误确需调整的" "设置单位" "及时增设、调换或者更新"
theorem rule_fe13ece2359a_31 (f : Key → Fact) :
    evaluate check_fe13ece2359a_31 f = .opposed ↔ Opposed check_fe13ece2359a_31 f :=
  opposed_iff _ _
example : probes check_fe13ece2359a_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十三条（节选）　公路部分路段调整为城市道路的，应当按照国家和省有关规定办理交接手续。
条件义务
-/
def check_fe13ece2359a_33 : Clause := .duty "公路部分路段调整为城市道路的" "" "按照国家和省有关规定办理交接手续"
theorem rule_fe13ece2359a_33 (f : Key → Fact) :
    evaluate check_fe13ece2359a_33 f = .opposed ↔ Opposed check_fe13ece2359a_33 f :=
  opposed_iff _ _
example : probes check_fe13ece2359a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第十六条（节选）　采取公建民营方式提供养老服务的，应当采用招投标等竞争性方式确定运营方。
条件义务
-/
def check_452161a4cf5b_16 : Clause := .duty "采取公建民营方式提供养老服务的" "" "采用招投标等竞争性方式确定运营方"
theorem rule_452161a4cf5b_16 (f : Key → Fact) :
    evaluate check_452161a4cf5b_16 f = .opposed ↔ Opposed check_452161a4cf5b_16 f :=
  opposed_iff _ _
example : probes check_452161a4cf5b_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第四十六条（节选）　老年人需要安置的，养老机构应当根据服务协议约定与老年人或者其代理人协商安置事宜。
条件义务
-/
def check_452161a4cf5b_46 : Clause := .duty "老年人需要安置的" "养老机构" "根据服务协议约定与老年人或者其代理人协商安置事宜"
theorem rule_452161a4cf5b_46 (f : Key → Fact) :
    evaluate check_452161a4cf5b_46 f = .opposed ↔ Opposed check_452161a4cf5b_46 f :=
  opposed_iff _ _
example : probes check_452161a4cf5b_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十二条（节选）　因修理质量造成经济损失的，应当赔偿。
条件义务
-/
def check_ab3ae86e2ad9_22 : Clause := .duty "因修理质量造成经济损失的" "" "赔偿"
theorem rule_ab3ae86e2ad9_22 (f : Key → Fact) :
    evaluate check_ab3ae86e2ad9_22 f = .opposed ↔ Opposed check_ab3ae86e2ad9_22 f :=
  opposed_iff _ _
example : probes check_ab3ae86e2ad9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第八条（节选）　因科研等特殊情况需要采集或者采伐的，应当经省人民政府农业农村主管部门批准。
条件义务
-/
def check_b2202d0dd9e2_8 : Clause := .duty "因科研等特殊情况需要采集或者采伐的" "" "经省人民政府农业农村主管部门批准"
theorem rule_b2202d0dd9e2_8 (f : Key → Fact) :
    evaluate check_b2202d0dd9e2_8 f = .opposed ↔ Opposed check_b2202d0dd9e2_8 f :=
  opposed_iff _ _
example : probes check_b2202d0dd9e2_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第三十二条（节选）　通过电子商务平台交易农作物种子的，应当按照《中华人民共和国电子商务法》的有关规定办理。
条件义务
-/
def check_b2202d0dd9e2_32 : Clause := .duty "通过电子商务平台交易农作物种子的" "" "按照《中华人民共和国电子商务法》的有关规定办理"
theorem rule_b2202d0dd9e2_32 (f : Key → Fact) :
    evaluate check_b2202d0dd9e2_32 f = .opposed ↔ Opposed check_b2202d0dd9e2_32 f :=
  opposed_iff _ _
example : probes check_b2202d0dd9e2_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第十六条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_3d1bfafba0a0_16 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_3d1bfafba0a0_16 (f : Key → Fact) :
    evaluate check_3d1bfafba0a0_16 f = .opposed ↔ Opposed check_3d1bfafba0a0_16 f :=
  opposed_iff _ _
example : probes check_3d1bfafba0a0_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第二十八条（节选）　造成其他损失的，工程建设单位应当依法承担赔偿责任。
条件义务
-/
def check_3d1bfafba0a0_28 : Clause := .duty "造成其他损失的" "工程建设单位" "依法承担赔偿责任"
theorem rule_3d1bfafba0a0_28 (f : Key → Fact) :
    evaluate check_3d1bfafba0a0_28 f = .opposed ↔ Opposed check_3d1bfafba0a0_28 f :=
  opposed_iff _ _
example : probes check_3d1bfafba0a0_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第三十五条（节选）　县级人民政府对农村供水工程供水价格低于工程运行成本的，应当给予供水单位适当补贴。
条件义务
-/
def check_3d1bfafba0a0_35 : Clause := .duty "县级人民政府对农村供水工程供水价格低于工程运行成本的" "" "给予供水单位适当补贴"
theorem rule_3d1bfafba0a0_35 (f : Key → Fact) :
    evaluate check_3d1bfafba0a0_35 f = .opposed ↔ Opposed check_3d1bfafba0a0_35 f :=
  opposed_iff _ _
example : probes check_3d1bfafba0a0_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第十三条（节选）　经监测或者检测的种用、乳用动物不合格的，应当按照国家有关规定予以处理。
条件义务
-/
def check_77cfc6987009_13 : Clause := .duty "经监测或者检测的种用、乳用动物不合格的" "" "按照国家有关规定予以处理"
theorem rule_77cfc6987009_13 (f : Key → Fact) :
    evaluate check_77cfc6987009_13 f = .opposed ↔ Opposed check_77cfc6987009_13 f :=
  opposed_iff _ _
example : probes check_77cfc6987009_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第十六条（节选）　捐赠人捐赠财产需要办理有关入境手续的，县级以上人民政府侨务行政主管部门应当为捐赠人提供帮助。
条件义务
-/
def check_003ff34e21d9_16 : Clause := .duty "捐赠人捐赠财产需要办理有关入境手续的" "县级以上人民政府侨务行政主管部门" "为捐赠人提供帮助"
theorem rule_003ff34e21d9_16 (f : Key → Fact) :
    evaluate check_003ff34e21d9_16 f = .opposed ↔ Opposed check_003ff34e21d9_16 f :=
  opposed_iff _ _
example : probes check_003ff34e21d9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十七条（节选）　未签订补偿安置协议或者未经法定程序的，不得非法侵占、拆除。
条件禁止
-/
def check_4e438a91b81e_17 : Clause := .ban "未签订补偿安置协议或者未经法定程序的" "" "非法侵占、拆除"
theorem rule_4e438a91b81e_17 (f : Key → Fact) :
    evaluate check_4e438a91b81e_17 f = .opposed ↔ Opposed check_4e438a91b81e_17 f :=
  opposed_iff _ _
example : probes check_4e438a91b81e_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
原文节选
第二十一条（节选）　对实名举报并提供相关事实和证据的，监督检查部门应当将处理结果及时告知举报人。
条件义务
-/
def check_023d3308a771_21 : Clause := .duty "对实名举报并提供相关事实和证据的" "监督检查部门" "将处理结果及时告知举报人"
theorem rule_023d3308a771_21 (f : Key → Fact) :
    evaluate check_023d3308a771_21 f = .opposed ↔ Opposed check_023d3308a771_21 f :=
  opposed_iff _ _
example : probes check_023d3308a771_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第五条（节选）　未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的，应当给予特殊保护。
条件义务
-/
def check_3bca8d2c5830_5 : Clause := .duty "未成年人、老年人、残疾人、孕期和哺乳期的妇女、重病患者遭受家庭暴力的" "" "给予特殊保护"
theorem rule_3bca8d2c5830_5 (f : Key → Fact) :
    evaluate check_3bca8d2c5830_5 f = .opposed ↔ Opposed check_3bca8d2c5830_5 f :=
  opposed_iff _ _
example : probes check_3bca8d2c5830_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第三十三条（节选）　工会、共青团、妇联、残联以及村（居）民委员会发现被申请人存在违反人身安全保护令行为的，应当及时向人民法院报告或者向公安机关报案。
条件义务
-/
def check_3bca8d2c5830_33 : Clause := .duty "工会、共青团、妇联、残联以及村（居）民委员会发现被申请人存在违反人身安全保护令行为的" "" "及时向人民法院报告或者向公安机关报案"
theorem rule_3bca8d2c5830_33 (f : Key → Fact) :
    evaluate check_3bca8d2c5830_33 f = .opposed ↔ Opposed check_3bca8d2c5830_33 f :=
  opposed_iff _ _
example : probes check_3bca8d2c5830_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
原文节选
第二十一条（节选）　供电企业错误中止供电给用户造成经济损失的，应当依法承担赔偿责任。
条件义务
-/
def check_2774958a63df_21 : Clause := .duty "供电企业错误中止供电给用户造成经济损失的" "" "依法承担赔偿责任"
theorem rule_2774958a63df_21 (f : Key → Fact) :
    evaluate check_2774958a63df_21 f = .opposed ↔ Opposed check_2774958a63df_21 f :=
  opposed_iff _ _
example : probes check_2774958a63df_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第十六条（节选）　有效期届满需要延续的，应当在有效期届满三十日前提出延续申请。
条件义务
-/
def check_7c4598d5db53_16 : Clause := .duty "有效期届满需要延续的" "" "在有效期届满三十日前提出延续申请"
theorem rule_7c4598d5db53_16 (f : Key → Fact) :
    evaluate check_7c4598d5db53_16 f = .opposed ↔ Opposed check_7c4598d5db53_16 f :=
  opposed_iff _ _
example : probes check_7c4598d5db53_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第二十五条（节选）　当事人对鉴定材料有异议的，应当向委托人提出。
条件义务
-/
def check_7c4598d5db53_25 : Clause := .duty "当事人对鉴定材料有异议的" "" "向委托人提出"
theorem rule_7c4598d5db53_25 (f : Key → Fact) :
    evaluate check_7c4598d5db53_25 f = .opposed ↔ Opposed check_7c4598d5db53_25 f :=
  opposed_iff _ _
example : probes check_7c4598d5db53_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十九条（节选）　县级人民代表大会常务委员会应当及时进行调查核实，并将罢免要求、调查材料和被提出罢免的代表的书面申辩意见印发原选区全体选民。
并列义务
-/
def check_e5d95655f0a8_49 : Clause := .both "县级人民代表大会常务委员会" "及时进行调查核实" "将罢免要求、调查材料和被提出罢免的代表的书面申辩意见印发原选区全体选民"
theorem rule_e5d95655f0a8_49 (f : Key → Fact) :
    evaluate check_e5d95655f0a8_49 f = .opposed ↔ Opposed check_e5d95655f0a8_49 f :=
  opposed_iff _ _
example : probes check_e5d95655f0a8_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五十二条（节选）　接受辞职的，应当予以公告。
条件义务
-/
def check_e5d95655f0a8_52 : Clause := .duty "接受辞职的" "" "予以公告"
theorem rule_e5d95655f0a8_52 (f : Key → Fact) :
    evaluate check_e5d95655f0a8_52 f = .opposed ↔ Opposed check_e5d95655f0a8_52 f :=
  opposed_iff _ _
example : probes check_e5d95655f0a8_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十八条（节选）　本级人大常委会接受检察长辞职的，应当报上一级人民检察院提请该级人大常委会批准。
条件义务
-/
def check_9cd7689d1c35_18 : Clause := .duty "本级人大常委会接受检察长辞职的" "" "报上一级人民检察院提请该级人大常委会批准"
theorem rule_9cd7689d1c35_18 (f : Key → Fact) :
    evaluate check_9cd7689d1c35_18 f = .opposed ↔ Opposed check_9cd7689d1c35_18 f :=
  opposed_iff _ _
example : probes check_9cd7689d1c35_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十九条（节选）　各级人大常委会主任、副主任、秘书长、委员如果担任国家行政机关、监察机关、审判机关、检察机关职务的，应当向本级人大常委会辞去人大常委会的职务。
条件义务
-/
def check_9cd7689d1c35_19 : Clause := .duty "各级人大常委会主任、副主任、秘书长、委员如果担任国家行政机关、监察机关、审判机关、检察机关职务的" "" "向本级人大常委会辞去人大常委会的职务"
theorem rule_9cd7689d1c35_19 (f : Key → Fact) :
    evaluate check_9cd7689d1c35_19 f = .opposed ↔ Opposed check_9cd7689d1c35_19 f :=
  opposed_iff _ _
example : probes check_9cd7689d1c35_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第二十二条（节选）　规划纲要经中期评估需要调整的，人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_dd21c7ed0347_22 : Clause := .duty "规划纲要经中期评估需要调整的" "人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_dd21c7ed0347_22 (f : Key → Fact) :
    evaluate check_dd21c7ed0347_22 f = .opposed ↔ Opposed check_dd21c7ed0347_22 f :=
  opposed_iff _ _
example : probes check_dd21c7ed0347_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第四十九条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_dd21c7ed0347_49 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_dd21c7ed0347_49 (f : Key → Fact) :
    evaluate check_dd21c7ed0347_49 f = .opposed ↔ Opposed check_dd21c7ed0347_49 f :=
  opposed_iff _ _
example : probes check_dd21c7ed0347_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第十二条（节选）　对于不予立案的，应当予以告知并说明理由。
条件义务
-/
def check_a9fce0a19e17_12 : Clause := .duty "对于不予立案的" "" "予以告知并说明理由"
theorem rule_a9fce0a19e17_12 (f : Key → Fact) :
    evaluate check_a9fce0a19e17_12 f = .opposed ↔ Opposed check_a9fce0a19e17_12 f :=
  opposed_iff _ _
example : probes check_a9fce0a19e17_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第十五条（节选）　建设项目的生态环境影响报告书、生态环境影响报告表未经审查批准的，建设单位不得开工建设。
条件禁止
-/
def check_b581e6e7ef0b_15 : Clause := .ban "建设项目的生态环境影响报告书、生态环境影响报告表未经审查批准的" "建设单位" "开工建设"
theorem rule_b581e6e7ef0b_15 (f : Key → Fact) :
    evaluate check_b581e6e7ef0b_15 f = .opposed ↔ Opposed check_b581e6e7ef0b_15 f :=
  opposed_iff _ _
example : probes check_b581e6e7ef0b_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第三十四条（节选）　公安机关交通管理部门应当划定重、中型载货汽车、低速农用车以及运输建筑废弃物、建筑材料等的机动车辆通行的时间和路线，并向社会公布。
并列义务
-/
def check_b581e6e7ef0b_34 : Clause := .both "公安机关交通管理部门" "划定重、中型载货汽车、低速农用车以及运输建筑废弃物、建筑材料等的机动车辆通行的时间和路线" "向社会公布"
theorem rule_b581e6e7ef0b_34 (f : Key → Fact) :
    evaluate check_b581e6e7ef0b_34 f = .opposed ↔ Opposed check_b581e6e7ef0b_34 f :=
  opposed_iff _ _
example : probes check_b581e6e7ef0b_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第四十条（节选）　在工业生产过程中向周围环境排放噪声的，应当符合国家或者省规定的工业企业厂界噪声排放标准。
条件义务
-/
def check_b581e6e7ef0b_40 : Clause := .duty "在工业生产过程中向周围环境排放噪声的" "" "符合国家或者省规定的工业企业厂界噪声排放标准"
theorem rule_b581e6e7ef0b_40 (f : Key → Fact) :
    evaluate check_b581e6e7ef0b_40 f = .opposed ↔ Opposed check_b581e6e7ef0b_40 f :=
  opposed_iff _ _
example : probes check_b581e6e7ef0b_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四十七条（节选）　污水处理单位不具备污泥资源化利用和无害化处置能力的，应当委托具备相应能力的企业进行利用和处置。
条件义务
-/
def check_8be41f09ca4b_47 : Clause := .duty "污水处理单位不具备污泥资源化利用和无害化处置能力的" "" "委托具备相应能力的企业进行利用和处置"
theorem rule_8be41f09ca4b_47 (f : Key → Fact) :
    evaluate check_8be41f09ca4b_47 f = .opposed ↔ Opposed check_8be41f09ca4b_47 f :=
  opposed_iff _ _
example : probes check_8be41f09ca4b_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第五十条（节选）　企业事业单位从事收集、贮存、利用、处置危险废物经营活动的，应当按照国家有关规定申请领取许可证。
条件义务
-/
def check_8be41f09ca4b_50 : Clause := .duty "企业事业单位从事收集、贮存、利用、处置危险废物经营活动的" "" "按照国家有关规定申请领取许可证"
theorem rule_8be41f09ca4b_50 (f : Key → Fact) :
    evaluate check_8be41f09ca4b_50 f = .opposed ↔ Opposed check_8be41f09ca4b_50 f :=
  opposed_iff _ _
example : probes check_8be41f09ca4b_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第八条（节选）　确需变更的，应当按照原编制和批准程序办理。
条件义务
-/
def check_d2f6205bd09d_8 : Clause := .duty "确需变更的" "" "按照原编制和批准程序办理"
theorem rule_d2f6205bd09d_8 (f : Key → Fact) :
    evaluate check_d2f6205bd09d_8 f = .opposed ↔ Opposed check_d2f6205bd09d_8 f :=
  opposed_iff _ _
example : probes check_d2f6205bd09d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第十八条（节选）　经批准在国有林场内设立森林公园、湿地公园、自然保护区、风景名胜区、地质公园等的，不得改变国有林场内的森林、林木、林地权属。
条件禁止
-/
def check_d2f6205bd09d_18 : Clause := .ban "经批准在国有林场内设立森林公园、湿地公园、自然保护区、风景名胜区、地质公园等的" "" "改变国有林场内的森林、林木、林地权属"
theorem rule_d2f6205bd09d_18 (f : Key → Fact) :
    evaluate check_d2f6205bd09d_18 f = .opposed ↔ Opposed check_d2f6205bd09d_18 f :=
  opposed_iff _ _
example : probes check_d2f6205bd09d_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第十九条（节选）　因工程建设需要临时占用林地的，应当经县级以上人民政府林业主管部门批准。
条件义务
-/
def check_d2f6205bd09d_19 : Clause := .duty "因工程建设需要临时占用林地的" "" "经县级以上人民政府林业主管部门批准"
theorem rule_d2f6205bd09d_19 (f : Key → Fact) :
    evaluate check_d2f6205bd09d_19 f = .opposed ↔ Opposed check_d2f6205bd09d_19 f :=
  opposed_iff _ _
example : probes check_d2f6205bd09d_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第二十一条（节选）　依法需要审批的，应当履行审批手续。
条件义务
-/
def check_d2f6205bd09d_21 : Clause := .duty "依法需要审批的" "" "履行审批手续"
theorem rule_d2f6205bd09d_21 (f : Key → Fact) :
    evaluate check_d2f6205bd09d_21 f = .opposed ↔ Opposed check_d2f6205bd09d_21 f :=
  opposed_iff _ _
example : probes check_d2f6205bd09d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二十八条（节选）　土地整治项目涉及土地权属调整和土地承包经营权调整的，应当按照有关法律、法规的规定执行。
条件义务
-/
def check_02ae5f3ccc9d_28 : Clause := .duty "土地整治项目涉及土地权属调整和土地承包经营权调整的" "" "按照有关法律、法规的规定执行"
theorem rule_02ae5f3ccc9d_28 (f : Key → Fact) :
    evaluate check_02ae5f3ccc9d_28 f = .opposed ↔ Opposed check_02ae5f3ccc9d_28 f :=
  opposed_iff _ _
example : probes check_02ae5f3ccc9d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第十二条（节选）　未取得规划许可或者不符合用途管制要求的，不得实施新建、改建、扩建工程。
条件禁止
-/
def check_8fb18be3bb51_12 : Clause := .ban "未取得规划许可或者不符合用途管制要求的" "" "实施新建、改建、扩建工程"
theorem rule_8fb18be3bb51_12 (f : Key → Fact) :
    evaluate check_8fb18be3bb51_12 f = .opposed ↔ Opposed check_8fb18be3bb51_12 f :=
  opposed_iff _ _
example : probes check_8fb18be3bb51_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第三十条（节选）　个别确实难以达成征地补偿安置协议的，县级以上人民政府应当在申请征收土地时如实说明。
条件义务
-/
def check_8fb18be3bb51_30 : Clause := .duty "个别确实难以达成征地补偿安置协议的" "县级以上人民政府" "在申请征收土地时如实说明"
theorem rule_8fb18be3bb51_30 (f : Key → Fact) :
    evaluate check_8fb18be3bb51_30 f = .opposed ↔ Opposed check_8fb18be3bb51_30 f :=
  opposed_iff _ _
example : probes check_8fb18be3bb51_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第三十九条（节选）　以划拨方式取得的国有土地使用权需要转让的，应当经依法批准。
条件义务
-/
def check_8fb18be3bb51_39 : Clause := .duty "以划拨方式取得的国有土地使用权需要转让的" "" "经依法批准"
theorem rule_8fb18be3bb51_39 (f : Key → Fact) :
    evaluate check_8fb18be3bb51_39 f = .opposed ↔ Opposed check_8fb18be3bb51_39 f :=
  opposed_iff _ _
example : probes check_8fb18be3bb51_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四十六条（节选）　采矿用地涉及农用地转为建设用地的，应当依法办理农用地转用审批手续。
条件义务
-/
def check_8fb18be3bb51_46 : Clause := .duty "采矿用地涉及农用地转为建设用地的" "" "依法办理农用地转用审批手续"
theorem rule_8fb18be3bb51_46 (f : Key → Fact) :
    evaluate check_8fb18be3bb51_46 f = .opposed ↔ Opposed check_8fb18be3bb51_46 f :=
  opposed_iff _ _
example : probes check_8fb18be3bb51_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第七条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_3f94a88eb82f_7 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_3f94a88eb82f_7 (f : Key → Fact) :
    evaluate check_3f94a88eb82f_7 f = .opposed ↔ Opposed check_3f94a88eb82f_7 f :=
  opposed_iff _ _
example : probes check_3f94a88eb82f_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3f94a88eb82f_20 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_3f94a88eb82f_20 (f : Key → Fact) :
    evaluate check_3f94a88eb82f_20 f = .opposed ↔ Opposed check_3f94a88eb82f_20 f :=
  opposed_iff _ _
example : probes check_3f94a88eb82f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第三十二条（节选）　专门委员会之间对法规草案的重要问题意见不一致的，应当提请主任会议决定。
条件义务
-/
def check_3f94a88eb82f_32 : Clause := .duty "专门委员会之间对法规草案的重要问题意见不一致的" "" "提请主任会议决定"
theorem rule_3f94a88eb82f_32 (f : Key → Fact) :
    evaluate check_3f94a88eb82f_32 f = .opposed ↔ Opposed check_3f94a88eb82f_32 f :=
  opposed_iff _ _
example : probes check_3f94a88eb82f_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四十三条（节选）　市、州地方性法规与省人民政府规章相抵触的，省人民代表大会常务委员会应当作出处理决定。
条件义务
-/
def check_3f94a88eb82f_43 : Clause := .duty "市、州地方性法规与省人民政府规章相抵触的" "省人民代表大会常务委员会" "作出处理决定"
theorem rule_3f94a88eb82f_43 (f : Key → Fact) :
    evaluate check_3f94a88eb82f_43 f = .opposed ↔ Opposed check_3f94a88eb82f_43 f :=
  opposed_iff _ _
example : probes check_3f94a88eb82f_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十九条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向省人民代表大会常务委员会说明情况。
条件义务
-/
def check_3f94a88eb82f_59 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向省人民代表大会常务委员会说明情况"
theorem rule_3f94a88eb82f_59 (f : Key → Fact) :
    evaluate check_3f94a88eb82f_59 f = .opposed ↔ Opposed check_3f94a88eb82f_59 f :=
  opposed_iff _ _
example : probes check_3f94a88eb82f_59 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第三十四条（节选）　因科研、教学、科普、展览等需要将重要古生物化石运送出省的，应当报省人民政府国土资源行政主管部门备案。
条件义务
-/
def check_fcf593e694bf_34 : Clause := .duty "因科研、教学、科普、展览等需要将重要古生物化石运送出省的" "" "报省人民政府国土资源行政主管部门备案"
theorem rule_fcf593e694bf_34 (f : Key → Fact) :
    evaluate check_fcf593e694bf_34 f = .opposed ↔ Opposed check_fcf593e694bf_34 f :=
  opposed_iff _ _
example : probes check_fcf593e694bf_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十一条（节选）　确需修改的，应当按照《中华人民共和国城乡规划法》和有关法律、法规规定的程序、权限进行。
条件义务
-/
def check_92bb440979f4_21 : Clause := .duty "确需修改的" "" "按照《中华人民共和国城乡规划法》和有关法律、法规规定的程序、权限进行"
theorem rule_92bb440979f4_21 (f : Key → Fact) :
    evaluate check_92bb440979f4_21 f = .opposed ↔ Opposed check_92bb440979f4_21 f :=
  opposed_iff _ _
example : probes check_92bb440979f4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十七条（节选）　在城市、镇规划区内以出让方式提供国有土地使用权的，应当依法将城市、县人民政府城乡规划主管部门提出的出让地块的规划条件作为国有土地使用权出让合同的组成部分。
条件义务
-/
def check_92bb440979f4_27 : Clause := .duty "在城市、镇规划区内以出让方式提供国有土地使用权的" "" "依法将城市、县人民政府城乡规划主管部门提出的出让地块的规划条件作为国有土地使用权出让合同的组成部分"
theorem rule_92bb440979f4_27 (f : Key → Fact) :
    evaluate check_92bb440979f4_27 f = .opposed ↔ Opposed check_92bb440979f4_27 f :=
  opposed_iff _ _
example : probes check_92bb440979f4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第三十一条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当向城市、县人民政府城乡规划主管部门申请办理建设工程规划许可证。
条件义务
-/
def check_92bb440979f4_31 : Clause := .duty "在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的" "建设单位或者个人" "向城市、县人民政府城乡规划主管部门申请办理建设工程规划许可证"
theorem rule_92bb440979f4_31 (f : Key → Fact) :
    evaluate check_92bb440979f4_31 f = .opposed ↔ Opposed check_92bb440979f4_31 f :=
  opposed_iff _ _
example : probes check_92bb440979f4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第四十一条（节选）　确需变更房屋用途的，应当依法向城乡规划主管部门和土地主管部门申请办理变更手续。
条件义务
-/
def check_92bb440979f4_41 : Clause := .duty "确需变更房屋用途的" "" "依法向城乡规划主管部门和土地主管部门申请办理变更手续"
theorem rule_92bb440979f4_41 (f : Key → Fact) :
    evaluate check_92bb440979f4_41 f = .opposed ↔ Opposed check_92bb440979f4_41 f :=
  opposed_iff _ _
example : probes check_92bb440979f4_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第四十六条（节选）　派驻地人民政府应当根据规划督察意见书进行整改，并及时报告整改情况。
并列义务
-/
def check_92bb440979f4_46 : Clause := .both "派驻地人民政府" "根据规划督察意见书进行整改" "及时报告整改情况"
theorem rule_92bb440979f4_46 (f : Key → Fact) :
    evaluate check_92bb440979f4_46 f = .opposed ↔ Opposed check_92bb440979f4_46 f :=
  opposed_iff _ _
example : probes check_92bb440979f4_46 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第五十条（节选）　因撤销行政许可给当事人合法权益造成损失的，应当依法给予赔偿。
条件义务
-/
def check_92bb440979f4_50 : Clause := .duty "因撤销行政许可给当事人合法权益造成损失的" "" "依法给予赔偿"
theorem rule_92bb440979f4_50 (f : Key → Fact) :
    evaluate check_92bb440979f4_50 f = .opposed ↔ Opposed check_92bb440979f4_50 f :=
  opposed_iff _ _
example : probes check_92bb440979f4_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第二十四条（节选）　城市公共交通经营者停业、终止经营的，应当向各市州、县（市、区）客运管理机构提出申请并办理相关手续。
条件义务
-/
def check_92abd2f60118_24 : Clause := .duty "城市公共交通经营者停业、终止经营的" "" "向各市州、县（市、区）客运管理机构提出申请并办理相关手续"
theorem rule_92abd2f60118_24 (f : Key → Fact) :
    evaluate check_92abd2f60118_24 f = .opposed ↔ Opposed check_92abd2f60118_24 f :=
  opposed_iff _ _
example : probes check_92abd2f60118_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第二十六条（节选）　城市公共交通经营权期限届满经营者需要延续经营的，应当在期限届满60日前向各市州、县（市、区）客运管理机构提出申请。
条件义务
-/
def check_92abd2f60118_26 : Clause := .duty "城市公共交通经营权期限届满经营者需要延续经营的" "" "在期限届满60日前向各市州、县（市、区）客运管理机构提出申请"
theorem rule_92abd2f60118_26 (f : Key → Fact) :
    evaluate check_92abd2f60118_26 f = .opposed ↔ Opposed check_92abd2f60118_26 f :=
  opposed_iff _ _
example : probes check_92abd2f60118_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第三十条（节选）　公共汽车客运经营者需要调整线路、站点、班次、运营首末班发车时间或者运营车辆数量的，应当向各市州、县（市、区）客运管理机构提出书面申请。
条件义务
-/
def check_92abd2f60118_30 : Clause := .duty "公共汽车客运经营者需要调整线路、站点、班次、运营首末班发车时间或者运营车辆数量的" "" "向各市州、县（市、区）客运管理机构提出书面申请"
theorem rule_92abd2f60118_30 (f : Key → Fact) :
    evaluate check_92abd2f60118_30 f = .opposed ↔ Opposed check_92abd2f60118_30 f :=
  opposed_iff _ _
example : probes check_92abd2f60118_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第七条（节选）　因特殊情况需延期或者提前换届选举的，应当按程序报请批准。
条件义务
-/
def check_4b702b7d787b_7 : Clause := .duty "因特殊情况需延期或者提前换届选举的" "" "按程序报请批准"
theorem rule_4b702b7d787b_7 (f : Key → Fact) :
    evaluate check_4b702b7d787b_7 f = .opposed ↔ Opposed check_4b702b7d787b_7 f :=
  opposed_iff _ _
example : probes check_4b702b7d787b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef231704b7134
原文节选
第十二条（节选）　居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的，应当退出居民选举委员会。
条件义务
-/
def check_4b702b7d787b_12 : Clause := .duty "居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的" "" "退出居民选举委员会"
theorem rule_4b702b7d787b_12 (f : Key → Fact) :
    evaluate check_4b702b7d787b_12 f = .opposed ↔ Opposed check_4b702b7d787b_12 f :=
  opposed_iff _ _
example : probes check_4b702b7d787b_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第二十五条（节选）　不履行城市环境卫生责任或者不进行业务指导的，应当承担相应责任。
条件义务
-/
def check_6e072db017af_25 : Clause := .duty "不履行城市环境卫生责任或者不进行业务指导的" "" "承担相应责任"
theorem rule_6e072db017af_25 (f : Key → Fact) :
    evaluate check_6e072db017af_25 f = .opposed ↔ Opposed check_6e072db017af_25 f :=
  opposed_iff _ _
example : probes check_6e072db017af_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第三十七条（节选）　城市环境卫生责任区的责任人应当按照规定在城市道路两侧和公共场所设置密闭式垃圾容器、果皮箱等环卫设施，并负责保洁和消毒。
并列义务
-/
def check_6e072db017af_37 : Clause := .both "城市环境卫生责任区的责任人" "按照规定在城市道路两侧和公共场所设置密闭式垃圾容器、果皮箱等环卫设施" "负责保洁和消毒"
theorem rule_6e072db017af_37 (f : Key → Fact) :
    evaluate check_6e072db017af_37 f = .opposed ↔ Opposed check_6e072db017af_37 f :=
  opposed_iff _ _
example : probes check_6e072db017af_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第十六条（节选）　房地产开发企业破产或者因其他原因不再从事房地产开发的，应当到省人民政府住房和城乡建设行政主管部门注销资质证书。
条件义务
-/
def check_ccc6e08697fc_16 : Clause := .duty "房地产开发企业破产或者因其他原因不再从事房地产开发的" "" "到省人民政府住房和城乡建设行政主管部门注销资质证书"
theorem rule_ccc6e08697fc_16 (f : Key → Fact) :
    evaluate check_ccc6e08697fc_16 f = .opposed ↔ Opposed check_ccc6e08697fc_16 f :=
  opposed_iff _ _
example : probes check_ccc6e08697fc_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第二十三条（节选）　预售商品房的，应当依法取得商品房预售许可证。
条件义务
-/
def check_ccc6e08697fc_23 : Clause := .duty "预售商品房的" "" "依法取得商品房预售许可证"
theorem rule_ccc6e08697fc_23 (f : Key → Fact) :
    evaluate check_ccc6e08697fc_23 f = .opposed ↔ Opposed check_ccc6e08697fc_23 f :=
  opposed_iff _ _
example : probes check_ccc6e08697fc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第二十五条（节选）　未取得商品房预售许可证的，房地产开发企业和房地产经纪机构不得向买受人收取任何形式的预订费用。
条件禁止
-/
def check_ccc6e08697fc_25 : Clause := .ban "未取得商品房预售许可证的" "房地产开发企业和房地产经纪机构" "向买受人收取任何形式的预订费用"
theorem rule_ccc6e08697fc_25 (f : Key → Fact) :
    evaluate check_ccc6e08697fc_25 f = .opposed ↔ Opposed check_ccc6e08697fc_25 f :=
  opposed_iff _ _
example : probes check_ccc6e08697fc_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第五十条（节选）　委托人委托房地产经纪机构出售、出租房地产的，应当向房地产经纪机构出示真实有效的房地产权属证明、权利人身份证明文件。
条件义务
-/
def check_ccc6e08697fc_50 : Clause := .duty "委托人委托房地产经纪机构出售、出租房地产的" "" "向房地产经纪机构出示真实有效的房地产权属证明、权利人身份证明文件"
theorem rule_ccc6e08697fc_50 (f : Key → Fact) :
    evaluate check_ccc6e08697fc_50 f = .opposed ↔ Opposed check_ccc6e08697fc_50 f :=
  opposed_iff _ _
example : probes check_ccc6e08697fc_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第五十一条（节选）　房地产经纪机构对外发布委托人房源、客源信息的，应当经委托人书面同意。
条件义务
-/
def check_ccc6e08697fc_51 : Clause := .duty "房地产经纪机构对外发布委托人房源、客源信息的" "" "经委托人书面同意"
theorem rule_ccc6e08697fc_51 (f : Key → Fact) :
    evaluate check_ccc6e08697fc_51 f = .opposed ↔ Opposed check_ccc6e08697fc_51 f :=
  opposed_iff _ _
example : probes check_ccc6e08697fc_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第十条（节选）　城镇燃气发展规划区域内新建、扩建、改建建设工程需要配套建设燃气设施的，应当与建设项目主体工程同步规划、同步设计、同步施工、同步验收并同步移交建设资料档案。
条件义务
-/
def check_fd9490a6d090_10 : Clause := .duty "城镇燃气发展规划区域内新建、扩建、改建建设工程需要配套建设燃气设施的" "" "与建设项目主体工程同步规划、同步设计、同步施工、同步验收并同步移交建设资料档案"
theorem rule_fd9490a6d090_10 (f : Key → Fact) :
    evaluate check_fd9490a6d090_10 f = .opposed ↔ Opposed check_fd9490a6d090_10 f :=
  opposed_iff _ _
example : probes check_fd9490a6d090_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第十三条（节选）　个人新申请经营瓶装燃气的，应当设立企业。
条件义务
-/
def check_fd9490a6d090_13 : Clause := .duty "个人新申请经营瓶装燃气的" "" "设立企业"
theorem rule_fd9490a6d090_13 (f : Key → Fact) :
    evaluate check_fd9490a6d090_13 f = .opposed ↔ Opposed check_fd9490a6d090_13 f :=
  opposed_iff _ _
example : probes check_fd9490a6d090_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第二十六条（节选）　燃气计量表达到国家规定使用期限的，应当及时更换。
条件义务
-/
def check_fd9490a6d090_26 : Clause := .duty "燃气计量表达到国家规定使用期限的" "" "及时更换"
theorem rule_fd9490a6d090_26 (f : Key → Fact) :
    evaluate check_fd9490a6d090_26 f = .opposed ↔ Opposed check_fd9490a6d090_26 f :=
  opposed_iff _ _
example : probes check_fd9490a6d090_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十二条（节选）　有关单位应当及时进行调查核实，并依法、依规予以处理。
并列义务
-/
def check_fbfe4831ebdb_82 : Clause := .both "有关单位" "及时进行调查核实" "依法、依规予以处理"
theorem rule_fbfe4831ebdb_82 (f : Key → Fact) :
    evaluate check_fbfe4831ebdb_82 f = .opposed ↔ Opposed check_fbfe4831ebdb_82 f :=
  opposed_iff _ _
example : probes check_fbfe4831ebdb_82 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第七条（节选）　县级以上人民政府有关部门编制本部门、本行业大数据相关规划的，应当与大数据发展应用规划相衔接。
条件义务
-/
def check_825fbb2010b8_7 : Clause := .duty "县级以上人民政府有关部门编制本部门、本行业大数据相关规划的" "" "与大数据发展应用规划相衔接"
theorem rule_825fbb2010b8_7 (f : Key → Fact) :
    evaluate check_825fbb2010b8_7 f = .opposed ↔ Opposed check_825fbb2010b8_7 f :=
  opposed_iff _ _
example : probes check_825fbb2010b8_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十三条（节选）　销毁公共数据、涉及商业秘密和个人信息等重要数据的，应当进行安全风险评估。
条件义务
-/
def check_a29264758ec6_23 : Clause := .duty "销毁公共数据、涉及商业秘密和个人信息等重要数据的" "" "进行安全风险评估"
theorem rule_a29264758ec6_23 (f : Key → Fact) :
    evaluate check_a29264758ec6_23 f = .opposed ↔ Opposed check_a29264758ec6_23 f :=
  opposed_iff _ _
example : probes check_a29264758ec6_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十五条（节选）　涉及互联网数据中心业务和互联网接入服务业务的，应当遵守有关法律、法规的规定。
条件义务
-/
def check_a29264758ec6_25 : Clause := .duty "涉及互联网数据中心业务和互联网接入服务业务的" "" "遵守有关法律、法规的规定"
theorem rule_a29264758ec6_25 (f : Key → Fact) :
    evaluate check_a29264758ec6_25 f = .opposed ↔ Opposed check_a29264758ec6_25 f :=
  opposed_iff _ _
example : probes check_a29264758ec6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四十九条（节选）　县级以上人民政府交通运输、住房城乡建设、农业、水务等有关行政主管部门应当加强非道路移动机械的管理，并配合生态环境主管部门进行大气污染物排放状况监督抽查。
并列义务
-/
def check_af8aece8f9ad_49 : Clause := .both "县级以上人民政府交通运输、住房城乡建设、农业、水务等有关行政主管部门" "加强非道路移动机械的管理" "配合生态环境主管部门进行大气污染物排放状况监督抽查"
theorem rule_af8aece8f9ad_49 (f : Key → Fact) :
    evaluate check_af8aece8f9ad_49 f = .opposed ↔ Opposed check_af8aece8f9ad_49 f :=
  opposed_iff _ _
example : probes check_af8aece8f9ad_49 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第六十条（节选）　其他建设工程在施工现场设置砂浆搅拌机的，应当配备降尘防尘装置。
条件义务
-/
def check_af8aece8f9ad_60 : Clause := .duty "其他建设工程在施工现场设置砂浆搅拌机的" "" "配备降尘防尘装置"
theorem rule_af8aece8f9ad_60 (f : Key → Fact) :
    evaluate check_af8aece8f9ad_60 f = .opposed ↔ Opposed check_af8aece8f9ad_60 f :=
  opposed_iff _ _
example : probes check_af8aece8f9ad_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第九条（节选）　现有普惠性幼儿园不能满足本区域内适龄儿童入园需求的，县级人民政府应当通过新建、扩建以及利用公共设施改建等方式统筹解决。
条件义务
-/
def check_6a8eee119388_9 : Clause := .duty "现有普惠性幼儿园不能满足本区域内适龄儿童入园需求的" "县级人民政府" "通过新建、扩建以及利用公共设施改建等方式统筹解决"
theorem rule_6a8eee119388_9 (f : Key → Fact) :
    evaluate check_6a8eee119388_9 f = .opposed ↔ Opposed check_6a8eee119388_9 f :=
  opposed_iff _ _
example : probes check_6a8eee119388_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第十五条（节选）　在岗期间患有不适宜从事学前教育工作疾病的，应当按照有关规定离岗治疗。
条件义务
-/
def check_6a8eee119388_15 : Clause := .duty "在岗期间患有不适宜从事学前教育工作疾病的" "" "按照有关规定离岗治疗"
theorem rule_6a8eee119388_15 (f : Key → Fact) :
    evaluate check_6a8eee119388_15 f = .opposed ↔ Opposed check_6a8eee119388_15 f :=
  opposed_iff _ _
example : probes check_6a8eee119388_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第二十四条（节选）　幼儿园使用校车的，应当符合校车管理相关规定。
条件义务
-/
def check_6a8eee119388_24 : Clause := .duty "幼儿园使用校车的" "" "符合校车管理相关规定"
theorem rule_6a8eee119388_24 (f : Key → Fact) :
    evaluate check_6a8eee119388_24 f = .opposed ↔ Opposed check_6a8eee119388_24 f :=
  opposed_iff _ _
example : probes check_6a8eee119388_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第十六条（节选）　在教育教学活动中发现学生生理、心理有异常的，应当及时处理。
条件义务
-/
def check_df810be7c986_16 : Clause := .duty "在教育教学活动中发现学生生理、心理有异常的" "" "及时处理"
theorem rule_df810be7c986_16 (f : Key → Fact) :
    evaluate check_df810be7c986_16 f = .opposed ↔ Opposed check_df810be7c986_16 f :=
  opposed_iff _ _
example : probes check_df810be7c986_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第十九条（节选）　单位或者个人为学校建设校舍以及为学校提供设施、设备、产品、服务的，应当符合国家、行业和省的相关标准。
条件义务
-/
def check_df810be7c986_19 : Clause := .duty "单位或者个人为学校建设校舍以及为学校提供设施、设备、产品、服务的" "" "符合国家、行业和省的相关标准"
theorem rule_df810be7c986_19 (f : Key → Fact) :
    evaluate check_df810be7c986_19 f = .opposed ↔ Opposed check_df810be7c986_19 f :=
  opposed_iff _ _
example : probes check_df810be7c986_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第二十二条（节选）　属于重大人身伤害事故的，学校应当立即报告教育行政部门及有关部门。
条件义务
-/
def check_df810be7c986_22 : Clause := .duty "属于重大人身伤害事故的" "学校" "立即报告教育行政部门及有关部门"
theorem rule_df810be7c986_22 (f : Key → Fact) :
    evaluate check_df810be7c986_22 f = .opposed ↔ Opposed check_df810be7c986_22 f :=
  opposed_iff _ _
example : probes check_df810be7c986_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第二十一条（节选）　有关人民政府应急管理部门和有关部门应当通过相关信息系统实现信息共享，并进行监管检查。
并列义务
-/
def check_440172a91365_21 : Clause := .both "有关人民政府应急管理部门和有关部门" "通过相关信息系统实现信息共享" "进行监管检查"
theorem rule_440172a91365_21 (f : Key → Fact) :
    evaluate check_440172a91365_21 f = .opposed ↔ Opposed check_440172a91365_21 f :=
  opposed_iff _ _
example : probes check_440172a91365_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第二十九条（节选）　生产经营单位发生合并、分立、解散、破产、搬迁等情形的，应当采取有效措施处置有关危险物品及相关设施、设备。
条件义务
-/
def check_440172a91365_29 : Clause := .duty "生产经营单位发生合并、分立、解散、破产、搬迁等情形的" "" "采取有效措施处置有关危险物品及相关设施、设备"
theorem rule_440172a91365_29 (f : Key → Fact) :
    evaluate check_440172a91365_29 f = .opposed ↔ Opposed check_440172a91365_29 f :=
  opposed_iff _ _
example : probes check_440172a91365_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三十四条（节选）　对存在重大事故隐患的，应当及时报告所在地乡、镇人民政府或者街道办事处和负有安全监督管理职责的部门。
条件义务
-/
def check_440172a91365_34 : Clause := .duty "对存在重大事故隐患的" "" "及时报告所在地乡、镇人民政府或者街道办事处和负有安全监督管理职责的部门"
theorem rule_440172a91365_34 (f : Key → Fact) :
    evaluate check_440172a91365_34 f = .opposed ↔ Opposed check_440172a91365_34 f :=
  opposed_iff _ _
example : probes check_440172a91365_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第五十八条（节选）　因特殊情况不能及时垫付的，医疗机构不得拒绝救护。
条件禁止
-/
def check_440172a91365_58 : Clause := .ban "因特殊情况不能及时垫付的" "医疗机构" "拒绝救护"
theorem rule_440172a91365_58 (f : Key → Fact) :
    evaluate check_440172a91365_58 f = .opposed ↔ Opposed check_440172a91365_58 f :=
  opposed_iff _ _
example : probes check_440172a91365_58 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第六十一条（节选）　事故造成损害的，事故责任单位应当依法履行赔偿责任。
条件义务
-/
def check_440172a91365_61 : Clause := .duty "事故造成损害的" "事故责任单位" "依法履行赔偿责任"
theorem rule_440172a91365_61 (f : Key → Fact) :
    evaluate check_440172a91365_61 f = .opposed ↔ Opposed check_440172a91365_61 f :=
  opposed_iff _ _
example : probes check_440172a91365_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第二十一条（节选）　对符合市级、省级、国家级非物质文化遗产代表性项目名录申报条件的，安顺屯堡所在地县级人民政府文化行政部门应当积极组织申报。
条件义务
-/
def check_f0a9db752601_21 : Clause := .duty "对符合市级、省级、国家级非物质文化遗产代表性项目名录申报条件的" "安顺屯堡所在地县级人民政府文化行政部门" "积极组织申报"
theorem rule_f0a9db752601_21 (f : Key → Fact) :
    evaluate check_f0a9db752601_21 f = .opposed ↔ Opposed check_f0a9db752601_21 f :=
  opposed_iff _ _
example : probes check_f0a9db752601_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省安顺屯堡文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c18c54cb9
原文节选
第三十四条（节选）　未经批准的，任何单位和个人不得利用安顺屯堡村寨内的建(构)筑物开辟参观游览场所或者向游人收费营利。
条件禁止
-/
def check_f0a9db752601_34 : Clause := .ban "未经批准的" "任何单位和个人" "利用安顺屯堡村寨内的建(构)筑物开辟参观游览场所或者向游人收费营利"
theorem rule_f0a9db752601_34 (f : Key → Fact) :
    evaluate check_f0a9db752601_34 f = .opposed ↔ Opposed check_f0a9db752601_34 f :=
  opposed_iff _ _
example : probes check_f0a9db752601_34 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第二十条（节选）　宗教活动场所终止或者变更名称、地址、负责人等登记内容的，应当向原登记管理机关申请注销或者变更登记。
条件义务
-/
def check_5ca8e990f689_20 : Clause := .duty "宗教活动场所终止或者变更名称、地址、负责人等登记内容的" "" "向原登记管理机关申请注销或者变更登记"
theorem rule_5ca8e990f689_20 (f : Key → Fact) :
    evaluate check_5ca8e990f689_20 f = .opposed ↔ Opposed check_5ca8e990f689_20 f :=
  opposed_iff _ _
example : probes check_5ca8e990f689_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第三十一条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
条件禁止
-/
def check_5ca8e990f689_31 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事活动"
theorem rule_5ca8e990f689_31 (f : Key → Fact) :
    evaluate check_5ca8e990f689_31 f = .opposed ↔ Opposed check_5ca8e990f689_31 f :=
  opposed_iff _ _
example : probes check_5ca8e990f689_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十二条（节选）　因健康等特殊原因不能出席会议的，应当按照规定请假。
条件义务
-/
def check_e614d2d8eabb_12 : Clause := .duty "因健康等特殊原因不能出席会议的" "" "按照规定请假"
theorem rule_e614d2d8eabb_12 (f : Key → Fact) :
    evaluate check_e614d2d8eabb_12 f = .opposed ↔ Opposed check_e614d2d8eabb_12 f :=
  opposed_iff _ _
example : probes check_e614d2d8eabb_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第十七条（节选）　对身份不明或者拒绝身份查验的，不得提供住宿服务。
条件禁止
-/
def check_c6be35123998_17 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供住宿服务"
theorem rule_c6be35123998_17 (f : Key → Fact) :
    evaluate check_c6be35123998_17 f = .opposed ↔ Opposed check_c6be35123998_17 f :=
  opposed_iff _ _
example : probes check_c6be35123998_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第十八条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_c6be35123998_18 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_c6be35123998_18 (f : Key → Fact) :
    evaluate check_c6be35123998_18 f = .opposed ↔ Opposed check_c6be35123998_18 f :=
  opposed_iff _ _
example : probes check_c6be35123998_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第十九条（节选）　二手机动车交易经营者、服务提供者、散装汽油销售业务经营者对身份不明或者拒绝身份查验的，不得进行交易。
条件禁止
-/
def check_c6be35123998_19 : Clause := .ban "二手机动车交易经营者、服务提供者、散装汽油销售业务经营者对身份不明或者拒绝身份查验的" "" "进行交易"
theorem rule_c6be35123998_19 (f : Key → Fact) :
    evaluate check_c6be35123998_19 f = .opposed ↔ Opposed check_c6be35123998_19 f :=
  opposed_iff _ _
example : probes check_c6be35123998_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11bc98210177
原文节选
第二十条（节选）　对身份不明或者拒绝身份查验的，不得提供服务。
条件禁止
-/
def check_c6be35123998_20 : Clause := .ban "对身份不明或者拒绝身份查验的" "" "提供服务"
theorem rule_c6be35123998_20 (f : Key → Fact) :
    evaluate check_c6be35123998_20 f = .opposed ↔ Opposed check_c6be35123998_20 f :=
  opposed_iff _ _
example : probes check_c6be35123998_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第十三条（节选）　居民小组组长因故出缺的，应当及时推选产生。
条件义务
-/
def check_39e9a4982da2_13 : Clause := .duty "居民小组组长因故出缺的" "" "及时推选产生"
theorem rule_39e9a4982da2_13 (f : Key → Fact) :
    evaluate check_39e9a4982da2_13 f = .opposed ↔ Opposed check_39e9a4982da2_13 f :=
  opposed_iff _ _
example : probes check_39e9a4982da2_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第十九条（节选）　接到投诉的有关单位和国家机关应当及时处理，并书面告知处理结果。
并列义务
-/
def check_8c87335f528a_19 : Clause := .both "接到投诉的有关单位和国家机关" "及时处理" "书面告知处理结果"
theorem rule_8c87335f528a_19 (f : Key → Fact) :
    evaluate check_8c87335f528a_19 f = .opposed ↔ Opposed check_8c87335f528a_19 f :=
  opposed_iff _ _
example : probes check_8c87335f528a_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四十六条（节选）　被救助妇女养育未成年子女的，应当一并开展司法救助工作。
条件义务
-/
def check_8c87335f528a_46 : Clause := .duty "被救助妇女养育未成年子女的" "" "一并开展司法救助工作"
theorem rule_8c87335f528a_46 (f : Key → Fact) :
    evaluate check_8c87335f528a_46 f = .opposed ↔ Opposed check_8c87335f528a_46 f :=
  opposed_iff _ _
example : probes check_8c87335f528a_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第二十四条（节选）　在履行职责过程中发现有侵害群众利益等违纪违法行为的，应当向乡、民族乡、镇的人民政府或者县级人民政府和监察机关反映。
条件义务
-/
def check_9c33de8baf07_24 : Clause := .duty "在履行职责过程中发现有侵害群众利益等违纪违法行为的" "" "向乡、民族乡、镇的人民政府或者县级人民政府和监察机关反映"
theorem rule_9c33de8baf07_24 (f : Key → Fact) :
    evaluate check_9c33de8baf07_24 f = .opposed ↔ Opposed check_9c33de8baf07_24 f :=
  opposed_iff _ _
example : probes check_9c33de8baf07_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第十三条（节选）　在水功能区从事工程建设以及养殖、旅游、水上运动、餐饮等活动的，应当符合水功能区划。
条件义务
-/
def check_76fa98a93921_13 : Clause := .duty "在水功能区从事工程建设以及养殖、旅游、水上运动、餐饮等活动的" "" "符合水功能区划"
theorem rule_76fa98a93921_13 (f : Key → Fact) :
    evaluate check_76fa98a93921_13 f = .opposed ↔ Opposed check_76fa98a93921_13 f :=
  opposed_iff _ _
example : probes check_76fa98a93921_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第二十一条（节选）　单位和个人直接从江河、湖泊、水库或者地下取用水资源的，应当按照国家有关规定向县级以上人民政府水行政主管部门申领取水许可证并缴纳水资源费。
条件义务
-/
def check_76fa98a93921_21 : Clause := .duty "单位和个人直接从江河、湖泊、水库或者地下取用水资源的" "" "按照国家有关规定向县级以上人民政府水行政主管部门申领取水许可证并缴纳水资源费"
theorem rule_76fa98a93921_21 (f : Key → Fact) :
    evaluate check_76fa98a93921_21 f = .opposed ↔ Opposed check_76fa98a93921_21 f :=
  opposed_iff _ _
example : probes check_76fa98a93921_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第二十八条（节选）　使用水工程供应水的，应当向水工程管理单位缴纳水费。
条件义务
-/
def check_76fa98a93921_28 : Clause := .duty "使用水工程供应水的" "" "向水工程管理单位缴纳水费"
theorem rule_76fa98a93921_28 (f : Key → Fact) :
    evaluate check_76fa98a93921_28 f = .opposed ↔ Opposed check_76fa98a93921_28 f :=
  opposed_iff _ _
example : probes check_76fa98a93921_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第八条（节选）　擅自占用、损毁、拆除、迁移烟叶生产基础设施的，应当依法赔偿、修复或者异地新建。
条件义务
-/
def check_ed63417f03ac_8 : Clause := .duty "擅自占用、损毁、拆除、迁移烟叶生产基础设施的" "" "依法赔偿、修复或者异地新建"
theorem rule_ed63417f03ac_8 (f : Key → Fact) :
    evaluate check_ed63417f03ac_8 f = .opposed ↔ Opposed check_ed63417f03ac_8 f :=
  opposed_iff _ _
example : probes check_ed63417f03ac_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第九条（节选）　不许可的，应当说明理由。
条件义务
-/
def check_e270f298d61e_9 : Clause := .duty "不许可的" "" "说明理由"
theorem rule_e270f298d61e_9 (f : Key → Fact) :
    evaluate check_e270f298d61e_9 f = .opposed ↔ Opposed check_e270f298d61e_9 f :=
  opposed_iff _ _
example : probes check_e270f298d61e_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十一条（节选）　各级工会委员会任期届满的，应当依法依规进行换届。
条件义务
-/
def check_43176c0f8570_11 : Clause := .duty "各级工会委员会任期届满的" "" "依法依规进行换届"
theorem rule_43176c0f8570_11 (f : Key → Fact) :
    evaluate check_43176c0f8570_11 f = .opposed ↔ Opposed check_43176c0f8570_11 f :=
  opposed_iff _ _
example : probes check_43176c0f8570_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第十四条（节选）　工会主席、副主席和经费审查委员会主任空缺的，应当及时补选。
条件义务
-/
def check_43176c0f8570_14 : Clause := .duty "工会主席、副主席和经费审查委员会主任空缺的" "" "及时补选"
theorem rule_43176c0f8570_14 (f : Key → Fact) :
    evaluate check_43176c0f8570_14 f = .opposed ↔ Opposed check_43176c0f8570_14 f :=
  opposed_iff _ _
example : probes check_43176c0f8570_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
