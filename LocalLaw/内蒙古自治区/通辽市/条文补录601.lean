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

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第十五条（节选）　涉及其他有关方面事项的，应当征求有关机关和组织的意见。
分句条件义务
-/
def check_a8ecf7dec67f_15 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和组织的意见", ""⟩
theorem rule_a8ecf7dec67f_15 (e) :
    evaluate check_a8ecf7dec67f_15 e = .opposed ↔ Violated check_a8ecf7dec67f_15 e :=
  conflict_iff _ _
example : tests check_a8ecf7dec67f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第二十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告并向提案人说明。
分句条件义务
-/
def check_a8ecf7dec67f_26 : Branch := ⟨.d, "不列入常务委员会会议议程的", "", "向常务委员会会议报告并向提案人说明", ""⟩
theorem rule_a8ecf7dec67f_26 (e) :
    evaluate check_a8ecf7dec67f_26 e = .opposed ↔ Violated check_a8ecf7dec67f_26 e :=
  conflict_iff _ _
example : tests check_a8ecf7dec67f_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第十条（节选）　物业服务人退出物业服务项目的，应当按照规定和合同约定办理移交手续，同时完整移交用电设施安全管理相关资料。
分句条件义务
-/
def check_e446fce4b36b_10 : Branch := ⟨.d, "物业服务人退出物业服务项目的", "", "按照规定和合同约定办理移交手续，同时完整移交用电设施安全管理相关资料", ""⟩
theorem rule_e446fce4b36b_10 (e) :
    evaluate check_e446fce4b36b_10 e = .opposed ↔ Violated check_e446fce4b36b_10 e :=
  conflict_iff _ _
example : tests check_e446fce4b36b_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第十三条（节选）　不属于本部门管辖的，应当及时移送有管辖权的部门处理，并建立健全执法移送台账和管理制度。
条件下的两项义务
-/
def check_e446fce4b36b_13 : Branch := ⟨.dd, "不属于本部门管辖的", "", "及时移送有管辖权的部门处理", "建立健全执法移送台账和管理制度"⟩
theorem rule_e446fce4b36b_13 (e) :
    evaluate check_e446fce4b36b_13 e = .opposed ↔ Violated check_e446fce4b36b_13 e :=
  conflict_iff _ _
example : tests check_e446fce4b36b_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市住宅小区公共休闲场地用电安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52
原文节选
第十五条（节选）　造成损失的，应当赔偿损失。
分句条件义务
-/
def check_e446fce4b36b_15 : Branch := ⟨.d, "造成损失的", "", "赔偿损失", ""⟩
theorem rule_e446fce4b36b_15 (e) :
    evaluate check_e446fce4b36b_15 e = .opposed ↔ Violated check_e446fce4b36b_15 e :=
  conflict_iff _ _
example : tests check_e446fce4b36b_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
原文节选
第十七条（节选）　需要调整居民生活用水价格的，价格主管部门应当依法审核、组织听证，并向社会公布水价调整方案。
条件下的两项义务
-/
def check_4b196dc35cd1_17 : Branch := ⟨.dd, "需要调整居民生活用水价格的", "价格主管部门", "依法审核、组织听证", "向社会公布水价调整方案"⟩
theorem rule_4b196dc35cd1_17 (e) :
    evaluate check_4b196dc35cd1_17 e = .opposed ↔ Violated check_4b196dc35cd1_17 e :=
  conflict_iff _ _
example : tests check_4b196dc35cd1_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第十九条（节选）　发布商业广告时，应当办理审批手续。
分句条件义务
-/
def check_a49dbf7bc2f6_19 : Branch := ⟨.d, "发布商业广告时", "", "办理审批手续", ""⟩
theorem rule_a49dbf7bc2f6_19 (e) :
    evaluate check_a49dbf7bc2f6_19 e = .opposed ↔ Violated check_a49dbf7bc2f6_19 e :=
  conflict_iff _ _
example : tests check_a49dbf7bc2f6_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十条（节选）　在公共场所组织娱乐、集会等活动使用音响器材时，应当控制音量，不得超过国家规定的标准。
条件下的义务与禁止
-/
def check_a49dbf7bc2f6_20 : Branch := ⟨.db, "在公共场所组织娱乐、集会等活动使用音响器材时", "", "控制音量", "超过国家规定的标准"⟩
theorem rule_a49dbf7bc2f6_20 (e) :
    evaluate check_a49dbf7bc2f6_20 e = .opposed ↔ Violated check_a49dbf7bc2f6_20 e :=
  conflict_iff _ _
example : tests check_a49dbf7bc2f6_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十七条（节选）　新区开发、旧城改建、住宅小区建设、道路拓建以及其他大型公用建筑建设时，应当按照标准配套建设公共厕所、生活垃圾转运站等环境卫生设施，与主体工程同时设计、同时施工、同时验收。
分句条件义务
-/
def check_a49dbf7bc2f6_27 : Branch := ⟨.d, "新区开发、旧城改建、住宅小区建设、道路拓建以及其他大型公用建筑建设时", "", "按照标准配套建设公共厕所、生活垃圾转运站等环境卫生设施，与主体工程同时设计、同时施工、同时验收", ""⟩
theorem rule_a49dbf7bc2f6_27 (e) :
    evaluate check_a49dbf7bc2f6_27 e = .opposed ↔ Violated check_a49dbf7bc2f6_27 e :=
  conflict_iff _ _
example : tests check_a49dbf7bc2f6_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第三十三条（节选）　携带犬只出户的，应当按照规定佩戴犬牌、系犬绳和携带犬只粪便清理工具，防止犬只伤人、疫病传播和影响环境卫生。
分句条件义务
-/
def check_a49dbf7bc2f6_33 : Branch := ⟨.d, "携带犬只出户的", "", "按照规定佩戴犬牌、系犬绳和携带犬只粪便清理工具，防止犬只伤人、疫病传播和影响环境卫生", ""⟩
theorem rule_a49dbf7bc2f6_33 (e) :
    evaluate check_a49dbf7bc2f6_33 e = .opposed ↔ Violated check_a49dbf7bc2f6_33 e :=
  conflict_iff _ _
example : tests check_a49dbf7bc2f6_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第二十条（节选）　施工降水需要排入雨水管网的，建设单位应当征得排水主管部门同意，并按照要求采取预处理措施后排放。
条件下的两项义务
-/
def check_b81ffa0b4bf9_20 : Branch := ⟨.dd, "施工降水需要排入雨水管网的", "建设单位", "征得排水主管部门同意", "按照要求采取预处理措施后排放"⟩
theorem rule_b81ffa0b4bf9_20 (e) :
    evaluate check_b81ffa0b4bf9_20 e = .opposed ↔ Violated check_b81ffa0b4bf9_20 e :=
  conflict_iff _ _
example : tests check_b81ffa0b4bf9_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市城市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830
原文节选
第三十五条（节选）　排水设施维护和抢修抢险作业时，有关单位和个人应当予以配合，不得阻挠。
条件下的义务与禁止
-/
def check_b81ffa0b4bf9_35 : Branch := ⟨.db, "排水设施维护和抢修抢险作业时", "有关单位和个人", "予以配合", "阻挠"⟩
theorem rule_b81ffa0b4bf9_35 (e) :
    evaluate check_b81ffa0b4bf9_35 e = .opposed ↔ Violated check_b81ffa0b4bf9_35 e :=
  conflict_iff _ _
example : tests check_b81ffa0b4bf9_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815
原文节选
第十九条（节选）　已建成的，应当在市人民政府规定的期限内改用天然气、页岩气、液化石油气、电或者其他清洁低碳能源；
分句条件义务
-/
def check_85a8039595e2_19 : Branch := ⟨.d, "已建成的", "", "在市人民政府规定的期限内改用天然气、页岩气、液化石油气、电或者其他清洁低碳能源", ""⟩
theorem rule_85a8039595e2_19 (e) :
    evaluate check_85a8039595e2_19 e = .opposed ↔ Violated check_85a8039595e2_19 e :=
  conflict_iff _ _
example : tests check_85a8039595e2_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第十五条（节选）　不能在线答复的，应当制作诉求工单派单至承办单位办理。
分句条件义务
-/
def check_fab52d7cb7af_15 : Branch := ⟨.d, "不能在线答复的", "", "制作诉求工单派单至承办单位办理", ""⟩
theorem rule_fab52d7cb7af_15 (e) :
    evaluate check_fab52d7cb7af_15 e = .opposed ↔ Violated check_fab52d7cb7af_15 e :=
  conflict_iff _ _
example : tests check_fab52d7cb7af_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第十条（节选）　有突出贡献的，应当给予重奖。
分句条件义务
-/
def check_9fc27101db85_10 : Branch := ⟨.d, "有突出贡献的", "", "给予重奖", ""⟩
theorem rule_9fc27101db85_10 (e) :
    evaluate check_9fc27101db85_10 e = .opposed ↔ Violated check_9fc27101db85_10 e :=
  conflict_iff _ _
example : tests check_9fc27101db85_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
