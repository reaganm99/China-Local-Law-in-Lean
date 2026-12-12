import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第三十二条（节选）　市人民政府有关部门在起草地方性法规草案过程中，市人民代表大会有关的专门委员会、常务委员会法制工作机构应当了解地方性法规草案起草情况，并参与调查研究和论证工作。
条件下的两项义务
-/
def check_11d725c005da_32 : Branch := ⟨.dd, "市人民政府有关部门在起草地方性法规草案过程中", "市人民代表大会有关的专门委员会、常务委员会法制工作机构", "了解地方性法规草案起草情况", "参与调查研究和论证工作"⟩
theorem rule_11d725c005da_32 (e) :
    evaluate check_11d725c005da_32 e = .opposed ↔ Violated check_11d725c005da_32 e :=
  conflict_iff _ _
example : tests check_11d725c005da_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第十七条（节选）　发现他人借道排污等情况的，应当立即向生态环境主管部门报告，并留存证据。
条件下的两项义务
-/
def check_f29a83a2fd30_17 : Branch := ⟨.dd, "发现他人借道排污等情况的", "", "立即向生态环境主管部门报告", "留存证据"⟩
theorem rule_f29a83a2fd30_17 (e) :
    evaluate check_f29a83a2fd30_17 e = .opposed ↔ Violated check_f29a83a2fd30_17 e :=
  conflict_iff _ _
example : tests check_f29a83a2fd30_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第三十一条（节选）　没有明确责任主体的，应当由市、县（区）人民政府负责限期治理。
分句条件义务
-/
def check_f29a83a2fd30_31 : Branch := ⟨.d, "没有明确责任主体的", "", "由市、县（区）人民政府负责限期治理", ""⟩
theorem rule_f29a83a2fd30_31 (e) :
    evaluate check_f29a83a2fd30_31 e = .opposed ↔ Violated check_f29a83a2fd30_31 e :=
  conflict_iff _ _
example : tests check_f29a83a2fd30_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca
原文节选
第十二条（节选）　市、县（区）数据行政主管部门对公共管理和服务机构确定的公共数据资源共享、开放属性有异议的，应当与公共管理和服务机构协商解决；
分句条件义务
-/
def check_b7eb3b047e78_12 : Branch := ⟨.d, "市、县（区）数据行政主管部门对公共管理和服务机构确定的公共数据资源共享、开放属性有异议的", "", "与公共管理和服务机构协商解决", ""⟩
theorem rule_b7eb3b047e78_12 (e) :
    evaluate check_b7eb3b047e78_12 e = .opposed ↔ Violated check_b7eb3b047e78_12 e :=
  conflict_iff _ _
example : tests check_b7eb3b047e78_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第十条（节选）　确需修改的，应当按照原审批程序报批。
分句条件义务
-/
def check_ca3aba27e2bb_10 : Branch := ⟨.d, "确需修改的", "", "按照原审批程序报批", ""⟩
theorem rule_ca3aba27e2bb_10 (e) :
    evaluate check_ca3aba27e2bb_10 e = .opposed ↔ Violated check_ca3aba27e2bb_10 e :=
  conflict_iff _ _
example : tests check_ca3aba27e2bb_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第十六条（节选）　机动车停车场建设工程竣工后，建设单位应当依法组织竣工验收；
分句条件义务
-/
def check_ca3aba27e2bb_16 : Branch := ⟨.d, "机动车停车场建设工程竣工后", "建设单位", "依法组织竣工验收", ""⟩
theorem rule_ca3aba27e2bb_16 (e) :
    evaluate check_ca3aba27e2bb_16 e = .opposed ↔ Violated check_ca3aba27e2bb_16 e :=
  conflict_iff _ _
example : tests check_ca3aba27e2bb_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第三十二条（节选）　停车场经营者收取停车服务费时，应当依法提供收费票据；
分句条件义务
-/
def check_ca3aba27e2bb_32 : Branch := ⟨.d, "停车场经营者收取停车服务费时", "", "依法提供收费票据", ""⟩
theorem rule_ca3aba27e2bb_32 (e) :
    evaluate check_ca3aba27e2bb_32 e = .opposed ↔ Violated check_ca3aba27e2bb_32 e :=
  conflict_iff _ _
example : tests check_ca3aba27e2bb_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市查处道路非法客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322
原文节选
第九条（节选）　交通运输主管部门的工作人员应当严格按照职责权限和程序进行监督检查，不得乱设卡、乱收费、乱罚款。
义务与禁止
-/
def check_5c099da75f33_9 : Branch := ⟨.db, "", "交通运输主管部门的工作人员", "严格按照职责权限和程序进行监督检查", "乱设卡、乱收费、乱罚款"⟩
theorem rule_5c099da75f33_9 (e) :
    evaluate check_5c099da75f33_9 e = .opposed ↔ Violated check_5c099da75f33_9 e :=
  conflict_iff _ _
example : tests check_5c099da75f33_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《大庆市残疾人社会保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b
原文节选
第二十五条（节选）　残疾人携带随身必备的辅助器具以及有识别标识和相关证件的导盲犬、导听犬、辅助犬等服务犬出入公共场所、乘坐市内公共交通工具以及出租汽车的，有关单位和个人应当提供便利，不得另行收费。
条件下的义务与禁止
-/
def check_4df25df5a7c3_25 : Branch := ⟨.db, "残疾人携带随身必备的辅助器具以及有识别标识和相关证件的导盲犬、导听犬、辅助犬等服务犬出入公共场所、乘坐市内公共交通工具以及出租汽车的", "有关单位和个人", "提供便利", "另行收费"⟩
theorem rule_4df25df5a7c3_25 (e) :
    evaluate check_4df25df5a7c3_25 e = .opposed ↔ Violated check_4df25df5a7c3_25 e :=
  conflict_iff _ _
example : tests check_4df25df5a7c3_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第二十二条（节选）　海绵城市设施竣工验收合格后，应当及时移交运行维护责任主体；
分句条件义务
-/
def check_bf5663d9e07e_22 : Branch := ⟨.d, "海绵城市设施竣工验收合格后", "", "及时移交运行维护责任主体", ""⟩
theorem rule_bf5663d9e07e_22 (e) :
    evaluate check_bf5663d9e07e_22 e = .opposed ↔ Violated check_bf5663d9e07e_22 e :=
  conflict_iff _ _
example : tests check_bf5663d9e07e_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第二十六条（节选）　不能恢复的，应当改建效果不低于原有同类功能的海绵城市设施，并承担包括恢复、改建、采取临时措施在内的全部费用；
条件下的两项义务
-/
def check_bf5663d9e07e_26 : Branch := ⟨.dd, "不能恢复的", "", "改建效果不低于原有同类功能的海绵城市设施", "承担包括恢复、改建、采取临时措施在内的全部费用"⟩
theorem rule_bf5663d9e07e_26 (e) :
    evaluate check_bf5663d9e07e_26 e = .opposed ↔ Violated check_bf5663d9e07e_26 e :=
  conflict_iff _ _
example : tests check_bf5663d9e07e_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4
原文节选
第三十一条（节选）　接到举报、投诉后，应当依法及时处理，并将结果告知举报人、投诉人。
条件下的两项义务
-/
def check_bf5663d9e07e_31 : Branch := ⟨.dd, "接到举报、投诉后", "", "依法及时处理", "将结果告知举报人、投诉人"⟩
theorem rule_bf5663d9e07e_31 (e) :
    evaluate check_bf5663d9e07e_31 e = .opposed ↔ Violated check_bf5663d9e07e_31 e :=
  conflict_iff _ _
example : tests check_bf5663d9e07e_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第八条（节选）　物业服务用房、供水、供气、供热、供电、消防、人防等配套设施设备和相关共用场地不能分割的，应当划分为一个物业管理区域；
分句条件义务
-/
def check_cbae8a51b995_8 : Branch := ⟨.d, "物业服务用房、供水、供气、供热、供电、消防、人防等配套设施设备和相关共用场地不能分割的", "", "划分为一个物业管理区域", ""⟩
theorem rule_cbae8a51b995_8 (e) :
    evaluate check_cbae8a51b995_8 e = .opposed ↔ Violated check_cbae8a51b995_8 e :=
  conflict_iff _ _
example : tests check_cbae8a51b995_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第三十四条（节选）　业主委员会在规定期限内不组织换届选举的，物业所在地的街道办事处或者乡镇人民政府应当责令其限期组织换届选举；
分句条件义务
-/
def check_cbae8a51b995_34 : Branch := ⟨.d, "业主委员会在规定期限内不组织换届选举的", "物业所在地的街道办事处或者乡镇人民政府", "责令其限期组织换届选举", ""⟩
theorem rule_cbae8a51b995_34 (e) :
    evaluate check_cbae8a51b995_34 e = .opposed ↔ Violated check_cbae8a51b995_34 e :=
  conflict_iff _ _
example : tests check_cbae8a51b995_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第三十九条（节选）　更换项目负责人的，应当及时告知全体业主。
分句条件义务
-/
def check_cbae8a51b995_39 : Branch := ⟨.d, "更换项目负责人的", "", "及时告知全体业主", ""⟩
theorem rule_cbae8a51b995_39 (e) :
    evaluate check_cbae8a51b995_39 e = .opposed ↔ Violated check_cbae8a51b995_39 e :=
  conflict_iff _ _
example : tests check_cbae8a51b995_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《大庆市物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
原文节选
第五十四条（节选）　业主在自有停车位安装充电设施设备的，物业所在地街道办事处或者乡镇人民政府以及县（区）物业行政主管部门应当予以指导和协调；
分句条件义务
-/
def check_cbae8a51b995_54 : Branch := ⟨.d, "业主在自有停车位安装充电设施设备的", "物业所在地街道办事处或者乡镇人民政府以及县（区）物业行政主管部门", "予以指导和协调", ""⟩
theorem rule_cbae8a51b995_54 (e) :
    evaluate check_cbae8a51b995_54 e = .opposed ↔ Violated check_cbae8a51b995_54 e :=
  conflict_iff _ _
example : tests check_cbae8a51b995_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
