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

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第十五条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_f389d2a4726d_15 : Branch := ⟨.d, "不提请常务委员会会议审议的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_f389d2a4726d_15 (e) :
    evaluate check_f389d2a4726d_15 e = .opposed ↔ Violated check_f389d2a4726d_15 e :=
  conflict_iff _ _
example : tests check_f389d2a4726d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三十四条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_f389d2a4726d_34 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_f389d2a4726d_34 (e) :
    evaluate check_f389d2a4726d_34 e = .opposed ↔ Violated check_f389d2a4726d_34 e :=
  conflict_iff _ _
example : tests check_f389d2a4726d_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五十一条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_cad2e06e1f75_51 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_cad2e06e1f75_51 (e) :
    evaluate check_cad2e06e1f75_51 e = .opposed ↔ Violated check_cad2e06e1f75_51 e :=
  conflict_iff _ _
example : tests check_cad2e06e1f75_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十五条（节选）　为业主专有部分提供服务需要收取费用的，应当公示收费标准。
分句条件义务
-/
def check_60b93c32470a_45 : Branch := ⟨.d, "为业主专有部分提供服务需要收取费用的", "", "公示收费标准", ""⟩
theorem rule_60b93c32470a_45 (e) :
    evaluate check_60b93c32470a_45 e = .opposed ↔ Violated check_60b93c32470a_45 e :=
  conflict_iff _ _
example : tests check_60b93c32470a_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第四十七条（节选）　实行酬金制的，物业服务人应当向全体业主公开物业服务资金年度预决算，并每年定期公开物业服务资金的收支情况。
条件下的两项义务
-/
def check_60b93c32470a_47 : Branch := ⟨.dd, "实行酬金制的", "物业服务人", "向全体业主公开物业服务资金年度预决算", "每年定期公开物业服务资金的收支情况"⟩
theorem rule_60b93c32470a_47 (e) :
    evaluate check_60b93c32470a_47 e = .opposed ↔ Violated check_60b93c32470a_47 e :=
  conflict_iff _ _
example : tests check_60b93c32470a_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十四条（节选）　物业服务人确需临时占用、挖掘道路、场地的，应当征得业主委员会（物业管理委员会）的同意。
分句条件义务
-/
def check_60b93c32470a_54 : Branch := ⟨.d, "物业服务人确需临时占用、挖掘道路、场地的", "", "征得业主委员会（物业管理委员会）的同意", ""⟩
theorem rule_60b93c32470a_54 (e) :
    evaluate check_60b93c32470a_54 e = .opposed ↔ Violated check_60b93c32470a_54 e :=
  conflict_iff _ _
example : tests check_60b93c32470a_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第五十五条（节选）　劝阻、制止无效的，应当及时报告相关部门、业主委员会（物业管理委员会）。
分句条件义务
-/
def check_60b93c32470a_55 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时报告相关部门、业主委员会（物业管理委员会）", ""⟩
theorem rule_60b93c32470a_55 (e) :
    evaluate check_60b93c32470a_55 e = .opposed ↔ Violated check_60b93c32470a_55 e :=
  conflict_iff _ _
example : tests check_60b93c32470a_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第三十三条（节选）　可能威胁供水安全的，应当及时通报卫生、供水等相关部门和企业。
分句条件义务
-/
def check_b376b9c9558a_33 : Branch := ⟨.d, "可能威胁供水安全的", "", "及时通报卫生、供水等相关部门和企业", ""⟩
theorem rule_b376b9c9558a_33 (e) :
    evaluate check_b376b9c9558a_33 e = .opposed ↔ Violated check_b376b9c9558a_33 e :=
  conflict_iff _ _
example : tests check_b376b9c9558a_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第十一条（节选）　保障性安居工程建设、旧城区改建征收房屋的，应当纳入市、区国民经济和社会发展年度计划；
分句条件义务
-/
def check_bd5c2bb2fe08_11 : Branch := ⟨.d, "保障性安居工程建设、旧城区改建征收房屋的", "", "纳入市、区国民经济和社会发展年度计划", ""⟩
theorem rule_bd5c2bb2fe08_11 (e) :
    evaluate check_bd5c2bb2fe08_11 e = .opposed ↔ Violated check_bd5c2bb2fe08_11 e :=
  conflict_iff _ _
example : tests check_bd5c2bb2fe08_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十四条（节选）　未经登记建筑经认定为合法建筑的，应当给予补偿；
分句条件义务
-/
def check_bd5c2bb2fe08_44 : Branch := ⟨.d, "未经登记建筑经认定为合法建筑的", "", "给予补偿", ""⟩
theorem rule_bd5c2bb2fe08_44 (e) :
    evaluate check_bd5c2bb2fe08_44 e = .opposed ↔ Violated check_bd5c2bb2fe08_44 e :=
  conflict_iff _ _
example : tests check_bd5c2bb2fe08_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第五十一条（节选）　地方性法规在审议表决前，应当将法规草案修改稿及其合法性说明报送省人民代表大会常务委员会法制工作机构征求意见，并附立法依据对照表等参阅资料。
条件下的两项义务
-/
def check_1eeca84e8c15_51 : Branch := ⟨.dd, "地方性法规在审议表决前", "", "将法规草案修改稿及其合法性说明报送省人民代表大会常务委员会法制工作机构征求意见", "附立法依据对照表等参阅资料"⟩
theorem rule_1eeca84e8c15_51 (e) :
    evaluate check_1eeca84e8c15_51 e = .opposed ↔ Violated check_1eeca84e8c15_51 e :=
  conflict_iff _ _
example : tests check_1eeca84e8c15_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三十一条（节选）　修改城市总体规划、镇总体规划前，组织编制机关应当对原规划的实施情况进行评估，向原审批机关报告；
分句条件义务
-/
def check_b6e1b55a61ba_31 : Branch := ⟨.d, "修改城市总体规划、镇总体规划前", "组织编制机关", "对原规划的实施情况进行评估，向原审批机关报告", ""⟩
theorem rule_b6e1b55a61ba_31 (e) :
    evaluate check_b6e1b55a61ba_31 e = .opposed ↔ Violated check_b6e1b55a61ba_31 e :=
  conflict_iff _ _
example : tests check_b6e1b55a61ba_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014
原文节选
第三十四条（节选）　因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_b6e1b55a61ba_34 : Branch := ⟨.d, "因修改给利害关系人合法权益造成损失的", "", "依法给予补偿", ""⟩
theorem rule_b6e1b55a61ba_34 (e) :
    evaluate check_b6e1b55a61ba_34 e = .opposed ↔ Violated check_b6e1b55a61ba_34 e :=
  conflict_iff _ _
example : tests check_b6e1b55a61ba_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第三十六条（节选）　突发事件预计将造成停热12小时以上的，热经营企业应当在抢修的同时报市城市供热主管部门，并通知用户。
条件下的两项义务
-/
def check_46eb281add11_36 : Branch := ⟨.dd, "突发事件预计将造成停热12小时以上的", "热经营企业", "在抢修的同时报市城市供热主管部门", "通知用户"⟩
theorem rule_46eb281add11_36 (e) :
    evaluate check_46eb281add11_36 e = .opposed ↔ Violated check_46eb281add11_36 e :=
  conflict_iff _ _
example : tests check_46eb281add11_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674
原文节选
第四十一条（节选）　任何单位和个人应当尊重环境卫生工作人员及其劳动，不得妨碍、阻挠其正常工作。
义务与禁止
-/
def check_9af5cc345bba_41 : Branch := ⟨.db, "", "任何单位和个人", "尊重环境卫生工作人员及其劳动", "妨碍、阻挠其正常工作"⟩
theorem rule_9af5cc345bba_41 (e) :
    evaluate check_9af5cc345bba_41 e = .opposed ↔ Violated check_9af5cc345bba_41 e :=
  conflict_iff _ _
example : tests check_9af5cc345bba_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第十八条（节选）　未取得排污许可证的，不得排放水污染物。
分句条件禁止
-/
def check_8f5c0d76b74b_18 : Branch := ⟨.b, "未取得排污许可证的", "", "排放水污染物", ""⟩
theorem rule_8f5c0d76b74b_18 (e) :
    evaluate check_8f5c0d76b74b_18 e = .opposed ↔ Violated check_8f5c0d76b74b_18 e :=
  conflict_iff _ _
example : tests check_8f5c0d76b74b_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《通化市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc
原文节选
第十三条（节选）　用户不提供真实身份信息的，不得为其提供相关服务。
分句条件禁止
-/
def check_c0d975ff62b2_13 : Branch := ⟨.b, "用户不提供真实身份信息的", "", "为其提供相关服务", ""⟩
theorem rule_c0d975ff62b2_13 (e) :
    evaluate check_c0d975ff62b2_13 e = .opposed ↔ Violated check_c0d975ff62b2_13 e :=
  conflict_iff _ _
example : tests check_c0d975ff62b2_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
