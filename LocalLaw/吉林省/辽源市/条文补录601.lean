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

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第八条（节选）　具备条件的，应当采取户分类、村收集、乡（镇）转运、县（区）集中处理的治理模式；
分句条件义务
-/
def check_b3804afb5945_8 : Branch := ⟨.d, "具备条件的", "", "采取户分类、村收集、乡（镇）转运、县（区）集中处理的治理模式", ""⟩
theorem rule_b3804afb5945_8 (e) :
    evaluate check_b3804afb5945_8 e = .opposed ↔ Violated check_b3804afb5945_8 e :=
  conflict_iff _ _
example : tests check_b3804afb5945_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第二十八条（节选）　市、县（区）人民政府及其部门不得将各自职责范围内的事项转交给居（村）民委员会承担，不得直接给居（村）民委员会安排工作任务。
两项禁止
-/
def check_81363e7a7b78_28 : Branch := ⟨.bb, "", "市、县（区）人民政府及其部门", "将各自职责范围内的事项转交给居（村）民委员会承担", "直接给居（村）民委员会安排工作任务"⟩
theorem rule_81363e7a7b78_28 (e) :
    evaluate check_81363e7a7b78_28 e = .opposed ↔ Violated check_81363e7a7b78_28 e :=
  conflict_iff _ _
example : tests check_81363e7a7b78_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第十五条（节选）　城市供热管线需要穿越单位庭院、厂区或者住宅小区时，相关单位和个人应当提供必要的便利；
分句条件义务
-/
def check_8899824e13c3_15 : Branch := ⟨.d, "城市供热管线需要穿越单位庭院、厂区或者住宅小区时", "相关单位和个人", "提供必要的便利", ""⟩
theorem rule_8899824e13c3_15 (e) :
    evaluate check_8899824e13c3_15 e = .opposed ↔ Violated check_8899824e13c3_15 e :=
  conflict_iff _ _
example : tests check_8899824e13c3_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二十五条（节选）　供热经营企业应当按照城市供热专项规划确定的供热区域和供热方式提供供热服务，不得擅自变更。
义务与禁止
-/
def check_8899824e13c3_25 : Branch := ⟨.db, "", "供热经营企业", "按照城市供热专项规划确定的供热区域和供热方式提供供热服务", "擅自变更"⟩
theorem rule_8899824e13c3_25 (e) :
    evaluate check_8899824e13c3_25 e = .opposed ↔ Violated check_8899824e13c3_25 e :=
  conflict_iff _ _
example : tests check_8899824e13c3_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第二十九条（节选）　发现供热设施存在隐患的，应当及时消除；
分句条件义务
-/
def check_8899824e13c3_29 : Branch := ⟨.d, "发现供热设施存在隐患的", "", "及时消除", ""⟩
theorem rule_8899824e13c3_29 (e) :
    evaluate check_8899824e13c3_29 e = .opposed ↔ Violated check_8899824e13c3_29 e :=
  conflict_iff _ _
example : tests check_8899824e13c3_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第五十二条（节选）　对供热经营企业的供热设施实施应急接管的，应当听取被接管企业的陈述申辩，并在供热范围内公告。
条件下的两项义务
-/
def check_8899824e13c3_52 : Branch := ⟨.dd, "对供热经营企业的供热设施实施应急接管的", "", "听取被接管企业的陈述申辩", "在供热范围内公告"⟩
theorem rule_8899824e13c3_52 (e) :
    evaluate check_8899824e13c3_52 e = .opposed ↔ Violated check_8899824e13c3_52 e :=
  conflict_iff _ _
example : tests check_8899824e13c3_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十三条（节选）　未设置空调室外机位的，应当以安全和有利于建筑外立面美观的方式置放；
分句条件义务
-/
def check_6e7b49deac7d_13 : Branch := ⟨.d, "未设置空调室外机位的", "", "以安全和有利于建筑外立面美观的方式置放", ""⟩
theorem rule_6e7b49deac7d_13 (e) :
    evaluate check_6e7b49deac7d_13 e = .opposed ↔ Violated check_6e7b49deac7d_13 e :=
  conflict_iff _ _
example : tests check_6e7b49deac7d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十四条（节选）　单独布设各类水、电管线的，应当布设于建筑外立面凹槽或者非临街一侧，不得凌空架设。
条件下的义务与禁止
-/
def check_6e7b49deac7d_14 : Branch := ⟨.db, "单独布设各类水、电管线的", "", "布设于建筑外立面凹槽或者非临街一侧", "凌空架设"⟩
theorem rule_6e7b49deac7d_14 (e) :
    evaluate check_6e7b49deac7d_14 e = .opposed ↔ Violated check_6e7b49deac7d_14 e :=
  conflict_iff _ _
example : tests check_6e7b49deac7d_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第十六条（节选）　临街的大门、围墙进行装饰装修、改造的，应当采用通透式设计，并与周边建筑的整体风格相协调。
条件下的两项义务
-/
def check_6e7b49deac7d_16 : Branch := ⟨.dd, "临街的大门、围墙进行装饰装修、改造的", "", "采用通透式设计", "与周边建筑的整体风格相协调"⟩
theorem rule_6e7b49deac7d_16 (e) :
    evaluate check_6e7b49deac7d_16 e = .opposed ↔ Violated check_6e7b49deac7d_16 e :=
  conflict_iff _ _
example : tests check_6e7b49deac7d_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第二十五条（节选）　在城市绿地内开设商业服务摊点的，应当在绿地管理单位指定的地点从事经营活动，并遵守绿地管理单位和市场监督管理部门的规定。
条件下的两项义务
-/
def check_d5bbabc1c327_25 : Branch := ⟨.dd, "在城市绿地内开设商业服务摊点的", "", "在绿地管理单位指定的地点从事经营活动", "遵守绿地管理单位和市场监督管理部门的规定"⟩
theorem rule_d5bbabc1c327_25 (e) :
    evaluate check_d5bbabc1c327_25 e = .opposed ↔ Violated check_d5bbabc1c327_25 e :=
  conflict_iff _ _
example : tests check_d5bbabc1c327_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf6f70171fc8
原文节选
第二十八条（节选）　市政、交通、电力、通讯、供热、供水、供气等工程项目施工影响城市绿化的，施工单位应当按照有关规定采取保护绿地和树木的措施，并在施工前告知绿化管理责任单位。
条件下的两项义务
-/
def check_d5bbabc1c327_28 : Branch := ⟨.dd, "市政、交通、电力、通讯、供热、供水、供气等工程项目施工影响城市绿化的", "施工单位", "按照有关规定采取保护绿地和树木的措施", "在施工前告知绿化管理责任单位"⟩
theorem rule_d5bbabc1c327_28 (e) :
    evaluate check_d5bbabc1c327_28 e = .opposed ↔ Violated check_d5bbabc1c327_28 e :=
  conflict_iff _ _
example : tests check_d5bbabc1c327_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第十七条（节选）　任何单位和个人不得擅自改变室外公共体育设施的功能和用途，不得侵占体育场地、损坏体育器材、设施。
两项禁止
-/
def check_bb748823ec89_17 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变室外公共体育设施的功能和用途", "侵占体育场地、损坏体育器材、设施"⟩
theorem rule_bb748823ec89_17 (e) :
    evaluate check_bb748823ec89_17 e = .opposed ↔ Violated check_bb748823ec89_17 e :=
  conflict_iff _ _
example : tests check_bb748823ec89_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第三十四条（节选）　市、县人民政府生态环境主管部门接到报告后，应当立即报告本级人民政府，并通报有关部门。
条件下的两项义务
-/
def check_84ac870ae1df_34 : Branch := ⟨.dd, "市、县人民政府生态环境主管部门接到报告后", "", "立即报告本级人民政府", "通报有关部门"⟩
theorem rule_84ac870ae1df_34 (e) :
    evaluate check_84ac870ae1df_34 e = .opposed ↔ Violated check_84ac870ae1df_34 e :=
  conflict_iff _ _
example : tests check_84ac870ae1df_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第十九条（节选）　煤矿文化遗产迁移工程竣工后，建设单位应当按照规定申请市人民政府文化主管部门组织专家验收；
分句条件义务
-/
def check_734a06b70d45_19 : Branch := ⟨.d, "煤矿文化遗产迁移工程竣工后", "建设单位", "按照规定申请市人民政府文化主管部门组织专家验收", ""⟩
theorem rule_734a06b70d45_19 (e) :
    evaluate check_734a06b70d45_19 e = .opposed ↔ Violated check_734a06b70d45_19 e :=
  conflict_iff _ _
example : tests check_734a06b70d45_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第二十二条（节选）　经评估确认煤矿文化遗产的保护价值发生明显变化的，应当根据变化后的保护价值，相应提升其保护级别或者撤销其煤矿文化遗产称号。
分句条件义务
-/
def check_734a06b70d45_22 : Branch := ⟨.d, "经评估确认煤矿文化遗产的保护价值发生明显变化的", "", "根据变化后的保护价值，相应提升其保护级别或者撤销其煤矿文化遗产称号", ""⟩
theorem rule_734a06b70d45_22 (e) :
    evaluate check_734a06b70d45_22 e = .opposed ↔ Violated check_734a06b70d45_22 e :=
  conflict_iff _ _
example : tests check_734a06b70d45_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽源市煤矿文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01637201bae94692
原文节选
第三十一条（节选）　煤矿文化遗产发生险情,或者因失火、地面塌陷、人为破坏等原因损坏的，其保护责任人应当立即采取必要的救护、保护和控制措施，并向市人民政府文化主管部门报告；
条件下的两项义务
-/
def check_734a06b70d45_31 : Branch := ⟨.dd, "煤矿文化遗产发生险情,或者因失火、地面塌陷、人为破坏等原因损坏的", "其保护责任人", "立即采取必要的救护、保护和控制措施", "向市人民政府文化主管部门报告"⟩
theorem rule_734a06b70d45_31 (e) :
    evaluate check_734a06b70d45_31 e = .opposed ↔ Violated check_734a06b70d45_31 e :=
  conflict_iff _ _
example : tests check_734a06b70d45_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
