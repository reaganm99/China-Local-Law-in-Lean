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

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第十八条（节选）　出现破损、污损的，管理单位应当及时修复、更换或者清洗；
分句条件义务
-/
def check_7431e7d7edf4_18 : Branch := ⟨.d, "出现破损、污损的", "管理单位", "及时修复、更换或者清洗", ""⟩
theorem rule_7431e7d7edf4_18 (e) :
    evaluate check_7431e7d7edf4_18 e = .opposed ↔ Violated check_7431e7d7edf4_18 e :=
  conflict_iff _ _
example : tests check_7431e7d7edf4_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第六条（节选）　举报事项经调查核实后，应当依法及时处理。
分句条件义务
-/
def check_31bcd5be220a_6 : Branch := ⟨.d, "举报事项经调查核实后", "", "依法及时处理", ""⟩
theorem rule_31bcd5be220a_6 (e) :
    evaluate check_31bcd5be220a_6 e = .opposed ↔ Violated check_31bcd5be220a_6 e :=
  conflict_iff _ _
example : tests check_31bcd5be220a_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第十一条（节选）　城镇绿化工程竣工后，建设单位应当组织勘察、设计、施工、监理等有关单位对绿化工程进行验收，并将验收结果载入建设工程竣工验收报告。
条件下的两项义务
-/
def check_31bcd5be220a_11 : Branch := ⟨.dd, "城镇绿化工程竣工后", "建设单位", "组织勘察、设计、施工、监理等有关单位对绿化工程进行验收", "将验收结果载入建设工程竣工验收报告"⟩
theorem rule_31bcd5be220a_11 (e) :
    evaluate check_31bcd5be220a_11 e = .opposed ↔ Violated check_31bcd5be220a_11 e :=
  conflict_iff _ _
example : tests check_31bcd5be220a_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十二条（节选）　以上单位未取得排污许可证的，不得排放大气污染物。
分句条件禁止
-/
def check_cd7a6bbd4b11_12 : Branch := ⟨.b, "以上单位未取得排污许可证的", "", "排放大气污染物", ""⟩
theorem rule_cd7a6bbd4b11_12 (e) :
    evaluate check_cd7a6bbd4b11_12 e = .opposed ↔ Violated check_cd7a6bbd4b11_12 e :=
  conflict_iff _ _
example : tests check_cd7a6bbd4b11_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第三十条（节选）　在用机动车排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_cd7a6bbd4b11_30 : Branch := ⟨.d, "在用机动车排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_cd7a6bbd4b11_30 (e) :
    evaluate check_cd7a6bbd4b11_30 e = .opposed ↔ Violated check_cd7a6bbd4b11_30 e :=
  conflict_iff _ _
example : tests check_cd7a6bbd4b11_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第六条（节选）　工程竣工验收合格后，建设单位应当在建筑物明显部位设置永久性标牌，载明建设、勘察、设计、施工和监理单位五方工程质量责任主体的名称和项目负责人姓名。
分句条件义务
-/
def check_8dc7d9afe504_6 : Branch := ⟨.d, "工程竣工验收合格后", "建设单位", "在建筑物明显部位设置永久性标牌，载明建设、勘察、设计、施工和监理单位五方工程质量责任主体的名称和项目负责人姓名", ""⟩
theorem rule_8dc7d9afe504_6 (e) :
    evaluate check_8dc7d9afe504_6 e = .opposed ↔ Violated check_8dc7d9afe504_6 e :=
  conflict_iff _ _
example : tests check_8dc7d9afe504_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第二十二条（节选）　工程在保修范围和保修期限内发生质量问题的，施工单位应当履行保修义务，并对造成的损失承担赔偿责任。
条件下的两项义务
-/
def check_8dc7d9afe504_22 : Branch := ⟨.dd, "工程在保修范围和保修期限内发生质量问题的", "施工单位", "履行保修义务", "对造成的损失承担赔偿责任"⟩
theorem rule_8dc7d9afe504_22 (e) :
    evaluate check_8dc7d9afe504_22 e = .opposed ↔ Violated check_8dc7d9afe504_22 e :=
  conflict_iff _ _
example : tests check_8dc7d9afe504_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第二十条（节选）　不服从劝阻、制止的，应当报告有关行政执法部门并协助取证。
分句条件义务
-/
def check_94ed7415319b_20 : Branch := ⟨.d, "不服从劝阻、制止的", "", "报告有关行政执法部门并协助取证", ""⟩
theorem rule_94ed7415319b_20 (e) :
    evaluate check_94ed7415319b_20 e = .opposed ↔ Violated check_94ed7415319b_20 e :=
  conflict_iff _ _
example : tests check_94ed7415319b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第七条（节选）　停车泊位不足的，应当及时改建或者扩建；
分句条件义务
-/
def check_0fe9c2265cb7_7 : Branch := ⟨.d, "停车泊位不足的", "", "及时改建或者扩建", ""⟩
theorem rule_0fe9c2265cb7_7 (e) :
    evaluate check_0fe9c2265cb7_7 e = .opposed ↔ Violated check_0fe9c2265cb7_7 e :=
  conflict_iff _ _
example : tests check_0fe9c2265cb7_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第十七条（节选）　机动车驾驶人在道路停车泊位停放机动车时，应当在停车泊位线内停放，并遵守停放方向、停放时段要求。
条件下的两项义务
-/
def check_0fe9c2265cb7_17 : Branch := ⟨.dd, "机动车驾驶人在道路停车泊位停放机动车时", "", "在停车泊位线内停放", "遵守停放方向、停放时段要求"⟩
theorem rule_0fe9c2265cb7_17 (e) :
    evaluate check_0fe9c2265cb7_17 e = .opposed ↔ Violated check_0fe9c2265cb7_17 e :=
  conflict_iff _ _
example : tests check_0fe9c2265cb7_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十六条（节选）　气象灾害发生地的单位和个人应当向调查人员如实提供有关情况，不得瞒报、谎报、虚报气象灾害情况。
义务与禁止
-/
def check_5f91d40d7d95_26 : Branch := ⟨.db, "", "气象灾害发生地的单位和个人", "向调查人员如实提供有关情况", "瞒报、谎报、虚报气象灾害情况"⟩
theorem rule_5f91d40d7d95_26 (e) :
    evaluate check_5f91d40d7d95_26 e = .opposed ↔ Violated check_5f91d40d7d95_26 e :=
  conflict_iff _ _
example : tests check_5f91d40d7d95_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《盘锦市烟花爆竹燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19
原文节选
第十条（节选）　接到举报后，公安机关应当及时处理并向举报人反馈；
分句条件义务
-/
def check_6a568b347129_10 : Branch := ⟨.d, "接到举报后", "公安机关", "及时处理并向举报人反馈", ""⟩
theorem rule_6a568b347129_10 (e) :
    evaluate check_6a568b347129_10 e = .opposed ↔ Violated check_6a568b347129_10 e :=
  conflict_iff _ _
example : tests check_6a568b347129_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc
原文节选
第二十八条（节选）　物业管理区域内依法配建的人民防空工程平时用作停车位的，应当按照设计文件在实地标注，并向全体业主开放。
条件下的两项义务
-/
def check_7ec2117abf3f_28 : Branch := ⟨.dd, "物业管理区域内依法配建的人民防空工程平时用作停车位的", "", "按照设计文件在实地标注", "向全体业主开放"⟩
theorem rule_7ec2117abf3f_28 (e) :
    evaluate check_7ec2117abf3f_28 e = .opposed ↔ Violated check_7ec2117abf3f_28 e :=
  conflict_iff _ _
example : tests check_7ec2117abf3f_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第二十四条（节选）　对不听劝阻的，应当向相关行政执法部门报告；
分句条件义务
-/
def check_89320eefb500_24 : Branch := ⟨.d, "对不听劝阻的", "", "向相关行政执法部门报告", ""⟩
theorem rule_89320eefb500_24 (e) :
    evaluate check_89320eefb500_24 e = .opposed ↔ Violated check_89320eefb500_24 e :=
  conflict_iff _ _
example : tests check_89320eefb500_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第十条（节选）　计划用水户需要调整年度用水计划的，应当重新提出用水计划，并经原下达计划部门同意。
条件下的两项义务
-/
def check_53638b5fc022_10 : Branch := ⟨.dd, "计划用水户需要调整年度用水计划的", "", "重新提出用水计划", "经原下达计划部门同意"⟩
theorem rule_53638b5fc022_10 (e) :
    evaluate check_53638b5fc022_10 e = .opposed ↔ Violated check_53638b5fc022_10 e :=
  conflict_iff _ _
example : tests check_53638b5fc022_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
