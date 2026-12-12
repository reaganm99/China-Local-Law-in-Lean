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

/- 《呼和浩特市中心城区环城水带保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
原文节选
第十四条（节选）　未经批准，任何单位和个人不得侵占滨水绿地或者擅自改变用地性质；
分句条件禁止
-/
def check_40258fe1ead0_14 : Branch := ⟨.b, "未经批准", "任何单位和个人", "侵占滨水绿地或者擅自改变用地性质", ""⟩
theorem rule_40258fe1ead0_14 (e) :
    evaluate check_40258fe1ead0_14 e = .opposed ↔ Violated check_40258fe1ead0_14 e :=
  conflict_iff _ _
example : tests check_40258fe1ead0_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十八条（节选）　涉及其他有关方面事项的，应当征求有关机关和部门的意见。
分句条件义务
-/
def check_6d9f1df4566d_18 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和部门的意见", ""⟩
theorem rule_6d9f1df4566d_18 (e) :
    evaluate check_6d9f1df4566d_18 e = .opposed ↔ Violated check_6d9f1df4566d_18 e :=
  conflict_iff _ _
example : tests check_6d9f1df4566d_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第三十条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_1e6d29cf4ee6_30 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_1e6d29cf4ee6_30 (e) :
    evaluate check_1e6d29cf4ee6_30 e = .opposed ↔ Violated check_1e6d29cf4ee6_30 e :=
  conflict_iff _ _
example : tests check_1e6d29cf4ee6_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三十条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_225dcff0277c_30 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_225dcff0277c_30 (e) :
    evaluate check_225dcff0277c_30 e = .opposed ↔ Violated check_225dcff0277c_30 e :=
  conflict_iff _ _
example : tests check_225dcff0277c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第十一条（节选）　突发事件应对期间，物业服务人应当在乡镇人民政府、街道办事处指导下积极配合居民委员会、村民委员会开展工作，依法落实应急预案和各项应急措施。
分句条件义务
-/
def check_09efb66b2d87_11 : Branch := ⟨.d, "突发事件应对期间", "物业服务人", "在乡镇人民政府、街道办事处指导下积极配合居民委员会、村民委员会开展工作，依法落实应急预案和各项应急措施", ""⟩
theorem rule_09efb66b2d87_11 (e) :
    evaluate check_09efb66b2d87_11 e = .opposed ↔ Violated check_09efb66b2d87_11 e :=
  conflict_iff _ _
example : tests check_09efb66b2d87_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第十四条（节选）　在业主、业主大会选聘物业服务人之前，建设单位应当依法通过招投标的方式选聘前期物业服务人，签订书面前期物业服务合同。
分句条件义务
-/
def check_09efb66b2d87_14 : Branch := ⟨.d, "在业主、业主大会选聘物业服务人之前", "建设单位", "依法通过招投标的方式选聘前期物业服务人，签订书面前期物业服务合同", ""⟩
theorem rule_09efb66b2d87_14 (e) :
    evaluate check_09efb66b2d87_14 e = .opposed ↔ Violated check_09efb66b2d87_14 e :=
  conflict_iff _ _
example : tests check_09efb66b2d87_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第十五条（节选）　运载不可解体的超限物品的，应当按照指定的时间、路线、时速行驶，并悬挂明显标志。
条件下的两项义务
-/
def check_36fb88c595ba_15 : Branch := ⟨.dd, "运载不可解体的超限物品的", "", "按照指定的时间、路线、时速行驶", "悬挂明显标志"⟩
theorem rule_36fb88c595ba_15 (e) :
    evaluate check_36fb88c595ba_15 e = .opposed ↔ Violated check_36fb88c595ba_15 e :=
  conflict_iff _ _
example : tests check_36fb88c595ba_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第十六条（节选）　因雨、雪、雾、沙尘等恶劣天气或者突发性事故影响高速公路行车安全时，交通运输主管部门应当会同公安机关交通管理部门采取防范措施；
分句条件义务
-/
def check_36fb88c595ba_16 : Branch := ⟨.d, "因雨、雪、雾、沙尘等恶劣天气或者突发性事故影响高速公路行车安全时", "交通运输主管部门", "会同公安机关交通管理部门采取防范措施", ""⟩
theorem rule_36fb88c595ba_16 (e) :
    evaluate check_36fb88c595ba_16 e = .opposed ↔ Violated check_36fb88c595ba_16 e :=
  conflict_iff _ _
example : tests check_36fb88c595ba_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2
原文节选
第十四条（节选）　无法通知或者未佩带犬牌、未植入电子芯片的，应当发布招领公告；
分句条件义务
-/
def check_56534298c201_14 : Branch := ⟨.d, "无法通知或者未佩带犬牌、未植入电子芯片的", "", "发布招领公告", ""⟩
theorem rule_56534298c201_14 (e) :
    evaluate check_56534298c201_14 e = .opposed ↔ Violated check_56534298c201_14 e :=
  conflict_iff _ _
example : tests check_56534298c201_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2d7212e9264d
原文节选
第十二条（节选）　再生水利用设施周边进行施工作业可能影响再生水设施安全运营的，施工单位应当在施工前通知经营单位，制定再生水设施保护方案。
分句条件义务
-/
def check_f939f8f6d0f4_12 : Branch := ⟨.d, "再生水利用设施周边进行施工作业可能影响再生水设施安全运营的", "施工单位", "在施工前通知经营单位，制定再生水设施保护方案", ""⟩
theorem rule_f939f8f6d0f4_12 (e) :
    evaluate check_f939f8f6d0f4_12 e = .opposed ↔ Violated check_f939f8f6d0f4_12 e :=
  conflict_iff _ _
example : tests check_f939f8f6d0f4_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第七条（节选）　对不属于本部门职责范围的，应当及时移交相关部门依法查处。
分句条件义务
-/
def check_0f193815e908_7 : Branch := ⟨.d, "对不属于本部门职责范围的", "", "及时移交相关部门依法查处", ""⟩
theorem rule_0f193815e908_7 (e) :
    evaluate check_0f193815e908_7 e = .opposed ↔ Violated check_0f193815e908_7 e :=
  conflict_iff _ _
example : tests check_0f193815e908_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第五十四条（节选）　城乡规划主管部门不得在城乡规划确定的建设用地范围以外作出规划许可，不得违法行使职权作出准予行政许可的决定。
两项禁止
-/
def check_24cb41f81f3e_54 : Branch := ⟨.bb, "", "城乡规划主管部门", "在城乡规划确定的建设用地范围以外作出规划许可", "违法行使职权作出准予行政许可的决定"⟩
theorem rule_24cb41f81f3e_54 (e) :
    evaluate check_24cb41f81f3e_54 e = .opposed ↔ Violated check_24cb41f81f3e_54 e :=
  conflict_iff _ _
example : tests check_24cb41f81f3e_54 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第六十条（节选）　因修改给利害关系人合法权益造成损失的，应当依法给予补偿。
分句条件义务
-/
def check_24cb41f81f3e_60 : Branch := ⟨.d, "因修改给利害关系人合法权益造成损失的", "", "依法给予补偿", ""⟩
theorem rule_24cb41f81f3e_60 (e) :
    evaluate check_24cb41f81f3e_60 e = .opposed ↔ Violated check_24cb41f81f3e_60 e :=
  conflict_iff _ _
example : tests check_24cb41f81f3e_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第六十四条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_24cb41f81f3e_64 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_24cb41f81f3e_64 (e) :
    evaluate check_24cb41f81f3e_64 e = .opposed ↔ Violated check_24cb41f81f3e_64 e :=
  conflict_iff _ _
example : tests check_24cb41f81f3e_64 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第九条（节选）　新区建设和旧区改造时，自然资源主管部门应当按照供水专项规划，预留供水设施建设用地。
分句条件义务
-/
def check_b3d531296679_9 : Branch := ⟨.d, "新区建设和旧区改造时", "自然资源主管部门", "按照供水专项规划，预留供水设施建设用地", ""⟩
theorem rule_b3d531296679_9 (e) :
    evaluate check_b3d531296679_9 e = .opposed ↔ Violated check_b3d531296679_9 e :=
  conflict_iff _ _
example : tests check_b3d531296679_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第二十七条（节选）　供水设施建设工程开工前，建设单位应当向供水企业查明地下供水管网情况；
分句条件义务
-/
def check_b3d531296679_27 : Branch := ⟨.d, "供水设施建设工程开工前", "建设单位", "向供水企业查明地下供水管网情况", ""⟩
theorem rule_b3d531296679_27 (e) :
    evaluate check_b3d531296679_27 e = .opposed ↔ Violated check_b3d531296679_27 e :=
  conflict_iff _ _
example : tests check_b3d531296679_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第七条（节选）　确需改变用途的，应当报原审批机关批准。
分句条件义务
-/
def check_56ef24c27cfe_7 : Branch := ⟨.d, "确需改变用途的", "", "报原审批机关批准", ""⟩
theorem rule_56ef24c27cfe_7 (e) :
    evaluate check_56ef24c27cfe_7 e = .opposed ↔ Violated check_56ef24c27cfe_7 e :=
  conflict_iff _ _
example : tests check_56ef24c27cfe_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第四十条（节选）　对供热单位的供热设施实施应急接管的，应当听取被接管单位的陈述申辩，并在供热范围内公告。
条件下的两项义务
-/
def check_56ef24c27cfe_40 : Branch := ⟨.dd, "对供热单位的供热设施实施应急接管的", "", "听取被接管单位的陈述申辩", "在供热范围内公告"⟩
theorem rule_56ef24c27cfe_40 (e) :
    evaluate check_56ef24c27cfe_40 e = .opposed ↔ Violated check_56ef24c27cfe_40 e :=
  conflict_iff _ _
example : tests check_56ef24c27cfe_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第十二条（节选）　城市排水设施建设工程竣工后，建设单位应当依法组织竣工验收，并通知城市排水主管部门参加。
条件下的两项义务
-/
def check_8b736f9ce5ff_12 : Branch := ⟨.dd, "城市排水设施建设工程竣工后", "建设单位", "依法组织竣工验收", "通知城市排水主管部门参加"⟩
theorem rule_8b736f9ce5ff_12 (e) :
    evaluate check_8b736f9ce5ff_12 e = .opposed ↔ Violated check_8b736f9ce5ff_12 e :=
  conflict_iff _ _
example : tests check_8b736f9ce5ff_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第十四条（节选）　城市各类建设项目在施工中可能涉及和影响城市排水设施的，施工单位应当在施工前通知城市排水主管部门，并签订施工保护协议书。
条件下的两项义务
-/
def check_8b736f9ce5ff_14 : Branch := ⟨.dd, "城市各类建设项目在施工中可能涉及和影响城市排水设施的", "施工单位", "在施工前通知城市排水主管部门", "签订施工保护协议书"⟩
theorem rule_8b736f9ce5ff_14 (e) :
    evaluate check_8b736f9ce5ff_14 e = .opposed ↔ Violated check_8b736f9ce5ff_14 e :=
  conflict_iff _ _
example : tests check_8b736f9ce5ff_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第十六条（节选）　建设单位应当组织绿化工程的设计、施工、监理等有关单位对绿化工程是否符合设计方案进行验收，并应当通知市人民政府绿化行政主管部门参加验收；
两项明确义务
-/
def check_e4c762e9c138_16 : Branch := ⟨.dd, "", "建设单位", "组织绿化工程的设计、施工、监理等有关单位对绿化工程是否符合设计方案进行验收", "通知市人民政府绿化行政主管部门参加验收"⟩
theorem rule_e4c762e9c138_16 (e) :
    evaluate check_e4c762e9c138_16 e = .opposed ↔ Violated check_e4c762e9c138_16 e :=
  conflict_iff _ _
example : tests check_e4c762e9c138_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第二十五条（节选）　确需延长期限的，应当办理延期手续。
分句条件义务
-/
def check_096d2dc21377_25 : Branch := ⟨.d, "确需延长期限的", "", "办理延期手续", ""⟩
theorem rule_096d2dc21377_25 (e) :
    evaluate check_096d2dc21377_25 e = .opposed ↔ Violated check_096d2dc21377_25 e :=
  conflict_iff _ _
example : tests check_096d2dc21377_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第二十九条（节选）　履带车、铁轮车和超限车辆及其他对城市道路、桥涵有损害的车辆需要通过城市道路、桥涵的，应当经市城乡建设行政主管部门批准，并按照公安交通管理部门指定的时间、路线、速度行驶。
条件下的两项义务
-/
def check_096d2dc21377_29 : Branch := ⟨.dd, "履带车、铁轮车和超限车辆及其他对城市道路、桥涵有损害的车辆需要通过城市道路、桥涵的", "", "经市城乡建设行政主管部门批准", "按照公安交通管理部门指定的时间、路线、速度行驶"⟩
theorem rule_096d2dc21377_29 (e) :
    evaluate check_096d2dc21377_29 e = .opposed ↔ Violated check_096d2dc21377_29 e :=
  conflict_iff _ _
example : tests check_096d2dc21377_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第三十条（节选）　确需超过原设计标准使用城市道路设施的，有关单位或者部门应当组织论证，并经市城乡建设行政主管部门批准。
条件下的两项义务
-/
def check_096d2dc21377_30 : Branch := ⟨.dd, "确需超过原设计标准使用城市道路设施的", "有关单位或者部门", "组织论证", "经市城乡建设行政主管部门批准"⟩
theorem rule_096d2dc21377_30 (e) :
    evaluate check_096d2dc21377_30 e = .opposed ↔ Violated check_096d2dc21377_30 e :=
  conflict_iff _ _
example : tests check_096d2dc21377_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第十一条（节选）　基本菜田划定后，县级以上人民政府应当与下一级人民政府签订基本菜田保护责任书；
分句条件义务
-/
def check_e87c20c9ba9e_11 : Branch := ⟨.d, "基本菜田划定后", "县级以上人民政府", "与下一级人民政府签订基本菜田保护责任书", ""⟩
theorem rule_e87c20c9ba9e_11 (e) :
    evaluate check_e87c20c9ba9e_11 e = .opposed ↔ Violated check_e87c20c9ba9e_11 e :=
  conflict_iff _ _
example : tests check_e87c20c9ba9e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第十一条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当按照国家和自治区规定设置、使用大气污染物排放口，并确保大气污染防治设施正常运行。
条件下的两项义务
-/
def check_27e40f54ab2c_11 : Branch := ⟨.dd, "企业事业单位和其他生产经营者向大气排放污染物的", "", "按照国家和自治区规定设置、使用大气污染物排放口", "确保大气污染防治设施正常运行"⟩
theorem rule_27e40f54ab2c_11 (e) :
    evaluate check_27e40f54ab2c_11 e = .opposed ↔ Violated check_27e40f54ab2c_11 e :=
  conflict_iff _ _
example : tests check_27e40f54ab2c_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第十二条（节选）　建设其他设施的，应当使用煤气、液化气或者电能等清洁低碳能源。
分句条件义务
-/
def check_27e40f54ab2c_12 : Branch := ⟨.d, "建设其他设施的", "", "使用煤气、液化气或者电能等清洁低碳能源", ""⟩
theorem rule_27e40f54ab2c_12 (e) :
    evaluate check_27e40f54ab2c_12 e = .opposed ↔ Violated check_27e40f54ab2c_12 e :=
  conflict_iff _ _
example : tests check_27e40f54ab2c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第二十三条（节选）　排放不合格的，不得使用。
分句条件禁止
-/
def check_27e40f54ab2c_23 : Branch := ⟨.b, "排放不合格的", "", "使用", ""⟩
theorem rule_27e40f54ab2c_23 (e) :
    evaluate check_27e40f54ab2c_23 e = .opposed ↔ Violated check_27e40f54ab2c_23 e :=
  conflict_iff _ _
example : tests check_27e40f54ab2c_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056bd2ae53327
原文节选
第二十六条（节选）　在场地内堆存的，应当采用密闭式防尘网遮盖。
分句条件义务
-/
def check_27e40f54ab2c_26 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网遮盖", ""⟩
theorem rule_27e40f54ab2c_26 (e) :
    evaluate check_27e40f54ab2c_26 e = .opposed ↔ Violated check_27e40f54ab2c_26 e :=
  conflict_iff _ _
example : tests check_27e40f54ab2c_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第二十五条（节选）　造成破坏的，应当依法予以赔偿。
分句条件义务
-/
def check_e2fa5d33bf04_25 : Branch := ⟨.d, "造成破坏的", "", "依法予以赔偿", ""⟩
theorem rule_e2fa5d33bf04_25 (e) :
    evaluate check_e2fa5d33bf04_25 e = .opposed ↔ Violated check_e2fa5d33bf04_25 e :=
  conflict_iff _ _
example : tests check_e2fa5d33bf04_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十九条（节选）　通过互联网提供人力资源服务的，应当遵守网络招聘服务以及网络安全等相关规定；
分句条件义务
-/
def check_b867e2a67988_29 : Branch := ⟨.d, "通过互联网提供人力资源服务的", "", "遵守网络招聘服务以及网络安全等相关规定", ""⟩
theorem rule_b867e2a67988_29 (e) :
    evaluate check_b867e2a67988_29 e = .opposed ↔ Violated check_b867e2a67988_29 e :=
  conflict_iff _ _
example : tests check_b867e2a67988_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三十四条（节选）　评标委员会在评标过程中发现投标文件中含义不明确、对同类问题表述不一致、有明显文字和计算错误的，应当先请投标人作必要的澄清、说明或者补正，不得直接否决投标。
条件下的义务与禁止
-/
def check_ec59706402f5_34 : Branch := ⟨.db, "评标委员会在评标过程中发现投标文件中含义不明确、对同类问题表述不一致、有明显文字和计算错误的", "", "先请投标人作必要的澄清、说明或者补正", "直接否决投标"⟩
theorem rule_ec59706402f5_34 (e) :
    evaluate check_ec59706402f5_34 e = .opposed ↔ Violated check_ec59706402f5_34 e :=
  conflict_iff _ _
example : tests check_ec59706402f5_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第七条（节选）　房屋在交付使用前，开发建设单位应当向受让人提交房屋质量保证书、房屋使用说明书及其他有关文件，明确告知受让人房屋的基本情况、性能指标、使用与维护保养要求、保修范围和期限等事项。
分句条件义务
-/
def check_c6254c05db57_7 : Branch := ⟨.d, "房屋在交付使用前", "开发建设单位", "向受让人提交房屋质量保证书、房屋使用说明书及其他有关文件，明确告知受让人房屋的基本情况、性能指标、使用与维护保养要求、保修范围和期限等事项", ""⟩
theorem rule_c6254c05db57_7 (e) :
    evaluate check_c6254c05db57_7 e = .opposed ↔ Violated check_c6254c05db57_7 e :=
  conflict_iff _ _
example : tests check_c6254c05db57_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十二条（节选）　经劝阻拒不改正的，应当及时向所在地房屋使用安全管理行政主管部门报告。
分句条件义务
-/
def check_c6254c05db57_12 : Branch := ⟨.d, "经劝阻拒不改正的", "", "及时向所在地房屋使用安全管理行政主管部门报告", ""⟩
theorem rule_c6254c05db57_12 (e) :
    evaluate check_c6254c05db57_12 e = .opposed ↔ Violated check_c6254c05db57_12 e :=
  conflict_iff _ _
example : tests check_c6254c05db57_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第十九条（节选）　房屋建筑危及公共安全的，房屋使用安全责任人或者因施工造成影响的项目建设单位应当委托房屋安全鉴定；
分句条件义务
-/
def check_c6254c05db57_19 : Branch := ⟨.d, "房屋建筑危及公共安全的", "房屋使用安全责任人或者因施工造成影响的项目建设单位", "委托房屋安全鉴定", ""⟩
theorem rule_c6254c05db57_19 (e) :
    evaluate check_c6254c05db57_19 e = .opposed ↔ Violated check_c6254c05db57_19 e :=
  conflict_iff _ _
example : tests check_c6254c05db57_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e99e77004740
原文节选
第二十七条（节选）　危险房屋在治理期间或者恢复正常使用前，房屋使用安全责任人不得居住或者作为生产经营场所，不得出租、出借。
条件下的两项禁止
-/
def check_c6254c05db57_27 : Branch := ⟨.bb, "危险房屋在治理期间或者恢复正常使用前", "房屋使用安全责任人", "居住或者作为生产经营场所", "出租、出借"⟩
theorem rule_c6254c05db57_27 (e) :
    evaluate check_c6254c05db57_27 e = .opposed ↔ Violated check_c6254c05db57_27 e :=
  conflict_iff _ _
example : tests check_c6254c05db57_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第十七条（节选）　不能按期办结反馈的，应当说明理由并报告阶段性工作情况。
分句条件义务
-/
def check_31938b23826a_17 : Branch := ⟨.d, "不能按期办结反馈的", "", "说明理由并报告阶段性工作情况", ""⟩
theorem rule_31938b23826a_17 (e) :
    evaluate check_31938b23826a_17 e = .opposed ↔ Violated check_31938b23826a_17 e :=
  conflict_iff _ _
example : tests check_31938b23826a_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十条（节选）　驾驶机动车行经人行横道时，应当减速行驶；
分句条件义务
-/
def check_693b3424b1c4_10 : Branch := ⟨.d, "驾驶机动车行经人行横道时", "", "减速行驶", ""⟩
theorem rule_693b3424b1c4_10 (e) :
    evaluate check_693b3424b1c4_10 e = .opposed ↔ Violated check_693b3424b1c4_10 e :=
  conflict_iff _ _
example : tests check_693b3424b1c4_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第十二条（节选）　操办婚丧嫁娶活动时，不得妨碍道路交通、占用住宅小区公共区域；
分句条件禁止
-/
def check_693b3424b1c4_12 : Branch := ⟨.b, "操办婚丧嫁娶活动时", "", "妨碍道路交通、占用住宅小区公共区域", ""⟩
theorem rule_693b3424b1c4_12 (e) :
    evaluate check_693b3424b1c4_12 e = .opposed ↔ Violated check_693b3424b1c4_12 e :=
  conflict_iff _ _
example : tests check_693b3424b1c4_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市旅游管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883c5843c1b
原文节选
第二十七条（节选）　发生旅游安全事故时，旅游经营者应当立即采取救护措施，并及时向事故所在地的人民政府及旅游、公安、卫生等有关部门报告。
条件下的两项义务
-/
def check_664afed4335e_27 : Branch := ⟨.dd, "发生旅游安全事故时", "旅游经营者", "立即采取救护措施", "及时向事故所在地的人民政府及旅游、公安、卫生等有关部门报告"⟩
theorem rule_664afed4335e_27 (e) :
    evaluate check_664afed4335e_27 e = .opposed ↔ Violated check_664afed4335e_27 e :=
  conflict_iff _ _
example : tests check_664afed4335e_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第十三条（节选）　确因国家发展战略和国计民生需要建设的，应当进行科学论证，并依法办理审批手续。
条件下的两项义务
-/
def check_15edd20c3e19_13 : Branch := ⟨.dd, "确因国家发展战略和国计民生需要建设的", "", "进行科学论证", "依法办理审批手续"⟩
theorem rule_15edd20c3e19_13 (e) :
    evaluate check_15edd20c3e19_13 e = .opposed ↔ Violated check_15edd20c3e19_13 e :=
  conflict_iff _ _
example : tests check_15edd20c3e19_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第二十四条（节选）　任何单位和个人不得侵占、毁坏或者擅自移动监测设施设备及其标志，不得篡改、伪造监测数据。
两项禁止
-/
def check_254c8a2a0995_24 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁坏或者擅自移动监测设施设备及其标志", "篡改、伪造监测数据"⟩
theorem rule_254c8a2a0995_24 (e) :
    evaluate check_254c8a2a0995_24 e = .opposed ↔ Violated check_254c8a2a0995_24 e :=
  conflict_iff _ _
example : tests check_254c8a2a0995_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第二十六条（节选）　尚未制定先进值的，应当不低于通用用水定额。
分句条件义务
-/
def check_254c8a2a0995_26 : Branch := ⟨.d, "尚未制定先进值的", "", "不低于通用用水定额", ""⟩
theorem rule_254c8a2a0995_26 (e) :
    evaluate check_254c8a2a0995_26 e = .opposed ↔ Violated check_254c8a2a0995_26 e :=
  conflict_iff _ _
example : tests check_254c8a2a0995_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第三十四条（节选）　新建、改建、扩建的建设项目需要取水的，应当进行水资源论证，并提交审批部门进行审查。
条件下的两项义务
-/
def check_254c8a2a0995_34 : Branch := ⟨.dd, "新建、改建、扩建的建设项目需要取水的", "", "进行水资源论证", "提交审批部门进行审查"⟩
theorem rule_254c8a2a0995_34 (e) :
    evaluate check_254c8a2a0995_34 e = .opposed ↔ Violated check_254c8a2a0995_34 e :=
  conflict_iff _ _
example : tests check_254c8a2a0995_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d11474229c
原文节选
第十五条（节选）　涉及其他一般湿地的，应当征求旗县区人民政府林业草原主管部门意见。
分句条件义务
-/
def check_73999f8dd6fe_15 : Branch := ⟨.d, "涉及其他一般湿地的", "", "征求旗县区人民政府林业草原主管部门意见", ""⟩
theorem rule_73999f8dd6fe_15 (e) :
    evaluate check_73999f8dd6fe_15 e = .opposed ↔ Violated check_73999f8dd6fe_15 e :=
  conflict_iff _ _
example : tests check_73999f8dd6fe_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第十八条（节选）　需要延期的，燃气经营者应当在许可证有效期届满前三十日到原发证机关申请办理延期手续。
分句条件义务
-/
def check_88d370355f8e_18 : Branch := ⟨.d, "需要延期的", "燃气经营者", "在许可证有效期届满前三十日到原发证机关申请办理延期手续", ""⟩
theorem rule_88d370355f8e_18 (e) :
    evaluate check_88d370355f8e_18 e = .opposed ↔ Violated check_88d370355f8e_18 e :=
  conflict_iff _ _
example : tests check_88d370355f8e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第二十二条（节选）　燃气经营者受理用气申请时，不得限定燃气用户购买本企业或者其指定单位生产、销售的燃气燃烧器具和相关产品；
分句条件禁止
-/
def check_88d370355f8e_22 : Branch := ⟨.b, "燃气经营者受理用气申请时", "", "限定燃气用户购买本企业或者其指定单位生产、销售的燃气燃烧器具和相关产品", ""⟩
theorem rule_88d370355f8e_22 (e) :
    evaluate check_88d370355f8e_22 e = .opposed ↔ Violated check_88d370355f8e_22 e :=
  conflict_iff _ _
example : tests check_88d370355f8e_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第四十六条（节选）　有关单位和个人应当配合燃气管理部门监督检查，不得拒绝和阻碍燃气行政执法人员依法执行公务。
义务与禁止
-/
def check_88d370355f8e_46 : Branch := ⟨.db, "", "有关单位和个人", "配合燃气管理部门监督检查", "拒绝和阻碍燃气行政执法人员依法执行公务"⟩
theorem rule_88d370355f8e_46 (e) :
    evaluate check_88d370355f8e_46 e = .opposed ↔ Violated check_88d370355f8e_46 e :=
  conflict_iff _ _
example : tests check_88d370355f8e_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第五十一条（节选）　抢险、抢修燃气设施时，有关单位和个人应当积极配合，不得进行阻挠或者干扰。
条件下的义务与禁止
-/
def check_88d370355f8e_51 : Branch := ⟨.db, "抢险、抢修燃气设施时", "有关单位和个人", "积极配合", "进行阻挠或者干扰"⟩
theorem rule_88d370355f8e_51 (e) :
    evaluate check_88d370355f8e_51 e = .opposed ↔ Violated check_88d370355f8e_51 e :=
  conflict_iff _ _
example : tests check_88d370355f8e_51 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第十七条（节选）　任何组织和个人不得利用网络从事危害国家安全、扰乱社会秩序、侵害他人合法权益等活动，不得制造、散布、传播谣言。
两项禁止
-/
def check_926fa9078f70_17 : Branch := ⟨.bb, "", "任何组织和个人", "利用网络从事危害国家安全、扰乱社会秩序、侵害他人合法权益等活动", "制造、散布、传播谣言"⟩
theorem rule_926fa9078f70_17 (e) :
    evaluate check_926fa9078f70_17 e = .opposed ↔ Violated check_926fa9078f70_17 e :=
  conflict_iff _ _
example : tests check_926fa9078f70_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第五十一条（节选）　不能解决的，应当按照管理职责分别报送相关部门依法处理。
分句条件义务
-/
def check_926fa9078f70_51 : Branch := ⟨.d, "不能解决的", "", "按照管理职责分别报送相关部门依法处理", ""⟩
theorem rule_926fa9078f70_51 (e) :
    evaluate check_926fa9078f70_51 e = .opposed ↔ Violated check_926fa9078f70_51 e :=
  conflict_iff _ _
example : tests check_926fa9078f70_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十六条（节选）　申请财政性科学技术资金支持的，申请单位应当按照要求提交申请材料，并对申请材料的真实性负责。
条件下的两项义务
-/
def check_adc4bb2b4d44_26 : Branch := ⟨.dd, "申请财政性科学技术资金支持的", "申请单位", "按照要求提交申请材料", "对申请材料的真实性负责"⟩
theorem rule_adc4bb2b4d44_26 (e) :
    evaluate check_adc4bb2b4d44_26 e = .opposed ↔ Violated check_adc4bb2b4d44_26 e :=
  conflict_iff _ _
example : tests check_adc4bb2b4d44_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第十一条（节选）　用户不提供真实身份信息的，不得为其提供相关服务。
分句条件禁止
-/
def check_fd355c1b82ca_11 : Branch := ⟨.b, "用户不提供真实身份信息的", "", "为其提供相关服务", ""⟩
theorem rule_fd355c1b82ca_11 (e) :
    evaluate check_fd355c1b82ca_11 e = .opposed ↔ Violated check_fd355c1b82ca_11 e :=
  conflict_iff _ _
example : tests check_fd355c1b82ca_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市网络虚假信息治理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c5b1d433e7
原文节选
第十三条（节选）　网络信息内容服务平台发现平台内经营者存在虚假促销、虚构交易数据、发布虚假商品信息等行为时，应当及时采取处置措施、保存记录，并向所在地市场监督管理部门报告。
条件下的两项义务
-/
def check_fd355c1b82ca_13 : Branch := ⟨.dd, "网络信息内容服务平台发现平台内经营者存在虚假促销、虚构交易数据、发布虚假商品信息等行为时", "", "及时采取处置措施、保存记录", "向所在地市场监督管理部门报告"⟩
theorem rule_fd355c1b82ca_13 (e) :
    evaluate check_fd355c1b82ca_13 e = .opposed ↔ Violated check_fd355c1b82ca_13 e :=
  conflict_iff _ _
example : tests check_fd355c1b82ca_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第九条（节选）　确需调整或者变更的，应当按照原审批程序报批。
分句条件义务
-/
def check_81a747b44da5_9 : Branch := ⟨.d, "确需调整或者变更的", "", "按照原审批程序报批", ""⟩
theorem rule_81a747b44da5_9 (e) :
    evaluate check_81a747b44da5_9 e = .opposed ↔ Violated check_81a747b44da5_9 e :=
  conflict_iff _ _
example : tests check_81a747b44da5_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第二十六条（节选）　属于街道办事处职责范围的，应当及时查处；
分句条件义务
-/
def check_f0d140b1bfe4_26 : Branch := ⟨.d, "属于街道办事处职责范围的", "", "及时查处", ""⟩
theorem rule_f0d140b1bfe4_26 (e) :
    evaluate check_f0d140b1bfe4_26 e = .opposed ↔ Violated check_f0d140b1bfe4_26 e :=
  conflict_iff _ _
example : tests check_f0d140b1bfe4_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第十五条（节选）　长城点段已经损毁的，应当实施遗址保护，不得在原址重建。
条件下的义务与禁止
-/
def check_c3a324e72b22_15 : Branch := ⟨.db, "长城点段已经损毁的", "", "实施遗址保护", "在原址重建"⟩
theorem rule_c3a324e72b22_15 (e) :
    evaluate check_c3a324e72b22_15 e = .opposed ↔ Violated check_c3a324e72b22_15 e :=
  conflict_iff _ _
example : tests check_c3a324e72b22_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48cfb225681b
原文节选
第二十条（节选）　患者被送至医疗机构后，院前医疗急救人员应当及时与接诊医生、护士交接患者病情、初步诊疗和用药情况等信息，并按照规定填写、保存病情交接单。
条件下的两项义务
-/
def check_46212efc5109_20 : Branch := ⟨.dd, "患者被送至医疗机构后", "院前医疗急救人员", "及时与接诊医生、护士交接患者病情、初步诊疗和用药情况等信息", "按照规定填写、保存病情交接单"⟩
theorem rule_46212efc5109_20 (e) :
    evaluate check_46212efc5109_20 e = .opposed ↔ Violated check_46212efc5109_20 e :=
  conflict_iff _ _
example : tests check_46212efc5109_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第四十四条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。
条件下的两项义务
-/
def check_0cf026b22bab_44 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体因此受到的损失予以补偿"⟩
theorem rule_0cf026b22bab_44 (e) :
    evaluate check_0cf026b22bab_44 e = .opposed ↔ Violated check_0cf026b22bab_44 e :=
  conflict_iff _ _
example : tests check_0cf026b22bab_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
