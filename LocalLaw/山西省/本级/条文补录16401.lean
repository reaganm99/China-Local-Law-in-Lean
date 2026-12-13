import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第二十五条（节选）　县级以上人民政府应当对本级人民政府有关部门和下级人民政府一枚印章管审批工作进行监督检查;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_674456536423_25 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "对本级人民政府有关部门和下级人民政府一枚印章管审批工作进行监督检查", .duty⟩
theorem rule_674456536423_25 (e : Evidence) :
    review check_674456536423_25 e = outcome check_674456536423_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_674456536423_25.context = .yes ∧ e.party check_674456536423_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_674456536423_25.action = .yes ∧ qualification check_674456536423_25 e = .yes :=
  review_iff check_674456536423_25 e
example : tests check_674456536423_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
原文节选
第三十二条（节选）　禁止任何组织和个人在城市道路、道路两侧以及其他未经有关部门批准的公共场所从事人才招聘活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e0cc60f4ad96_32 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何组织和个人在城市道路、道路两侧以及其他未经有关部门批准的公共场所从事人才招聘活动", .ban⟩
theorem rule_e0cc60f4ad96_32 (e : Evidence) :
    review check_e0cc60f4ad96_32 e = outcome check_e0cc60f4ad96_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0cc60f4ad96_32.context = .yes ∧ e.party check_e0cc60f4ad96_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0cc60f4ad96_32.action = .yes ∧ qualification check_e0cc60f4ad96_32 e = .yes :=
  review_iff check_e0cc60f4ad96_32 e
example : tests check_e0cc60f4ad96_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第十七条（节选）　有关机关或单位应当将处理情况及时反馈该常务委员会组成人员。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_091aa65d4696_17 : Rule :=
  ⟨"本条适用范围与共同条件", "有关机关或单位", "", "将处理情况及时反馈该常务委员会组成人员", .duty⟩
theorem rule_091aa65d4696_17 (e : Evidence) :
    review check_091aa65d4696_17 e = outcome check_091aa65d4696_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_091aa65d4696_17.context = .yes ∧ e.party check_091aa65d4696_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_091aa65d4696_17.action = .yes ∧ qualification check_091aa65d4696_17 e = .yes :=
  review_iff check_091aa65d4696_17 e
example : tests check_091aa65d4696_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c
原文节选
第二十三条（节选）　常务委员会举行会议时，常务委员会组成人员应当按时出席;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_091aa65d4696_23 : Rule :=
  ⟨"常务委员会举行会议时", "常务委员会组成人员", "", "按时出席", .duty⟩
theorem rule_091aa65d4696_23 (e : Evidence) :
    review check_091aa65d4696_23 e = outcome check_091aa65d4696_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_091aa65d4696_23.context = .yes ∧ e.party check_091aa65d4696_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_091aa65d4696_23.action = .yes ∧ qualification check_091aa65d4696_23 e = .yes :=
  review_iff check_091aa65d4696_23 e
example : tests check_091aa65d4696_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第二十条（节选）　职工（代表）大会一般每届3年，每年应当至少召开1次会议;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eae9ad3893a9_20 : Rule :=
  ⟨"职工（代表）大会一般每届3年，每年", "本分句依上下文确定的适用主体", "", "至少召开1次会议", .duty⟩
theorem rule_eae9ad3893a9_20 (e : Evidence) :
    review check_eae9ad3893a9_20 e = outcome check_eae9ad3893a9_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_eae9ad3893a9_20.context = .yes ∧ e.party check_eae9ad3893a9_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eae9ad3893a9_20.action = .yes ∧ qualification check_eae9ad3893a9_20 e = .yes :=
  review_iff check_eae9ad3893a9_20 e
example : tests check_eae9ad3893a9_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第十五条（节选）　农民专业合作社与其成员之间发生纠纷时，应当依照章程和有关约定协商解决;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ea300d78147b_15 : Rule :=
  ⟨"农民专业合作社与其成员之间发生纠纷时，", "本分句依上下文确定的适用主体", "", "依照章程和有关约定协商解决", .duty⟩
theorem rule_ea300d78147b_15 (e : Evidence) :
    review check_ea300d78147b_15 e = outcome check_ea300d78147b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea300d78147b_15.context = .yes ∧ e.party check_ea300d78147b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea300d78147b_15.action = .yes ∧ qualification check_ea300d78147b_15 e = .yes :=
  review_iff check_ea300d78147b_15 e
example : tests check_ea300d78147b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第十五条（节选）　用人单位应当依法建立和完善有关农民工的劳动用工、工资发放、考核奖惩等内容的规章制度;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18d161dd8ce5_15 : Rule :=
  ⟨"本条适用范围与共同条件", "用人单位", "", "依法建立和完善有关农民工的劳动用工、工资发放、考核奖惩等内容的规章制度", .duty⟩
theorem rule_18d161dd8ce5_15 (e : Evidence) :
    review check_18d161dd8ce5_15 e = outcome check_18d161dd8ce5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_18d161dd8ce5_15.context = .yes ∧ e.party check_18d161dd8ce5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18d161dd8ce5_15.action = .yes ∧ qualification check_18d161dd8ce5_15 e = .yes :=
  review_iff check_18d161dd8ce5_15 e
example : tests check_18d161dd8ce5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第八条（节选）　建立劳动关系应当订立书面劳动合同;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7eb5d47f2ead_8 : Rule :=
  ⟨"建立劳动关系", "本分句依上下文确定的适用主体", "", "订立书面劳动合同", .duty⟩
theorem rule_7eb5d47f2ead_8 (e : Evidence) :
    review check_7eb5d47f2ead_8 e = outcome check_7eb5d47f2ead_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eb5d47f2ead_8.context = .yes ∧ e.party check_7eb5d47f2ead_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eb5d47f2ead_8.action = .yes ∧ qualification check_7eb5d47f2ead_8 e = .yes :=
  review_iff check_7eb5d47f2ead_8 e
example : tests check_7eb5d47f2ead_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第二十九条（节选）　劳动者患病或者非因工负伤，在规定的医疗期满后，用人单位应当根据设区的市以上劳动能力鉴定委员会的鉴定结果安排劳动者工作;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7eb5d47f2ead_29 : Rule :=
  ⟨"劳动者患病或者非因工负伤，在规定的医疗期满后", "用人单位", "", "根据设区的市以上劳动能力鉴定委员会的鉴定结果安排劳动者工作", .duty⟩
theorem rule_7eb5d47f2ead_29 (e : Evidence) :
    review check_7eb5d47f2ead_29 e = outcome check_7eb5d47f2ead_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7eb5d47f2ead_29.context = .yes ∧ e.party check_7eb5d47f2ead_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7eb5d47f2ead_29.action = .yes ∧ qualification check_7eb5d47f2ead_29 e = .yes :=
  review_iff check_7eb5d47f2ead_29 e
example : tests check_7eb5d47f2ead_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c
原文节选
第十一条（节选）　修志工作完成后，应当移交国家档案馆或者方志馆管理保存。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9b2b97be4d2e_11 : Rule :=
  ⟨"修志工作完成后，", "本分句依上下文确定的适用主体", "", "移交国家档案馆或者方志馆管理保存", .duty⟩
theorem rule_9b2b97be4d2e_11 (e : Evidence) :
    review check_9b2b97be4d2e_11 e = outcome check_9b2b97be4d2e_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b2b97be4d2e_11.context = .yes ∧ e.party check_9b2b97be4d2e_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b2b97be4d2e_11.action = .yes ∧ qualification check_9b2b97be4d2e_11 e = .yes :=
  review_iff check_9b2b97be4d2e_11 e
example : tests check_9b2b97be4d2e_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第六条（节选）　房地产抵押、房屋租赁期间，双方当事人未经县级以上人民政府城市规划行政主管部门同意，不得擅自对房屋进行改建、扩建;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f9c337ff9d6b_6 : Rule :=
  ⟨"房地产抵押、房屋租赁期间，双方当事人未经县级以上人民政府城市规划行政主管部门同意，", "本分句依上下文确定的适用主体", "", "擅自对房屋进行改建、扩建", .ban⟩
theorem rule_f9c337ff9d6b_6 (e : Evidence) :
    review check_f9c337ff9d6b_6 e = outcome check_f9c337ff9d6b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c337ff9d6b_6.context = .yes ∧ e.party check_f9c337ff9d6b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c337ff9d6b_6.action = .yes ∧ qualification check_f9c337ff9d6b_6 e = .yes :=
  review_iff check_f9c337ff9d6b_6 e
example : tests check_f9c337ff9d6b_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第三十三条（节选）　不缴纳的，不得处分房地产拍卖所得价款。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f9c337ff9d6b_33 : Rule :=
  ⟨"不缴纳的，", "本分句依上下文确定的适用主体", "", "处分房地产拍卖所得价款", .ban⟩
theorem rule_f9c337ff9d6b_33 (e : Evidence) :
    review check_f9c337ff9d6b_33 e = outcome check_f9c337ff9d6b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c337ff9d6b_33.context = .yes ∧ e.party check_f9c337ff9d6b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c337ff9d6b_33.action = .yes ∧ qualification check_f9c337ff9d6b_33 e = .yes :=
  review_iff check_f9c337ff9d6b_33 e
example : tests check_f9c337ff9d6b_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十三条（节选）　由于房地产中介服务机构的过错，致使房地产交易合同不能履行的，中介机构应当向委托人退还已收取的费用;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f9c337ff9d6b_43 : Rule :=
  ⟨"由于房地产中介服务机构的过错，致使房地产交易合同不能履行的", "中介机构", "", "向委托人退还已收取的费用", .duty⟩
theorem rule_f9c337ff9d6b_43 (e : Evidence) :
    review check_f9c337ff9d6b_43 e = outcome check_f9c337ff9d6b_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9c337ff9d6b_43.context = .yes ∧ e.party check_f9c337ff9d6b_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9c337ff9d6b_43.action = .yes ∧ qualification check_f9c337ff9d6b_43 e = .yes :=
  review_iff check_f9c337ff9d6b_43 e
example : tests check_f9c337ff9d6b_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第二十四条（节选）　职工申请仲裁或提起诉讼的，工会应当依法给予支持和帮助。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0fb94d727ff2_24 : Rule :=
  ⟨"职工申请仲裁或提起诉讼的，工会", "本分句依上下文确定的适用主体", "", "依法给予支持和帮助", .duty⟩
theorem rule_0fb94d727ff2_24 (e : Evidence) :
    review check_0fb94d727ff2_24 e = outcome check_0fb94d727ff2_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fb94d727ff2_24.context = .yes ∧ e.party check_0fb94d727ff2_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fb94d727ff2_24.action = .yes ∧ qualification check_0fb94d727ff2_24 e = .yes :=
  review_iff check_0fb94d727ff2_24 e
example : tests check_0fb94d727ff2_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第三十三条（节选）　建立工会的外商投资企业应当每月按上月企业全部职工实际工资总额的百分之二向本企业工会拨交经费;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0fb94d727ff2_33 : Rule :=
  ⟨"本条适用范围与共同条件", "建立工会的外商投资企业", "", "每月按上月企业全部职工实际工资总额的百分之二向本企业工会拨交经费", .duty⟩
theorem rule_0fb94d727ff2_33 (e : Evidence) :
    review check_0fb94d727ff2_33 e = outcome check_0fb94d727ff2_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fb94d727ff2_33.context = .yes ∧ e.party check_0fb94d727ff2_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fb94d727ff2_33.action = .yes ∧ qualification check_0fb94d727ff2_33 e = .yes :=
  review_iff check_0fb94d727ff2_33 e
example : tests check_0fb94d727ff2_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十六条（节选）　禁止在可燃性粉尘作业场所违规使用明火。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d5ea0dcba52e_46 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在可燃性粉尘作业场所违规使用明火", .ban⟩
theorem rule_d5ea0dcba52e_46 (e : Evidence) :
    review check_d5ea0dcba52e_46 e = outcome check_d5ea0dcba52e_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5ea0dcba52e_46.context = .yes ∧ e.party check_d5ea0dcba52e_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5ea0dcba52e_46.action = .yes ∧ qualification check_d5ea0dcba52e_46 e = .yes :=
  review_iff check_d5ea0dcba52e_46 e
example : tests check_d5ea0dcba52e_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第二十四条（节选）　严禁毁林开垦和毁林采石、挖砂、采土、采种、挖苗、挖根、采松针以及其他毁林行为;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_06e6f8ea9e51_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "毁林开垦和毁林采石、挖砂、采土、采种、挖苗、挖根、采松针以及其他毁林行为", .ban⟩
theorem rule_06e6f8ea9e51_24 (e : Evidence) :
    review check_06e6f8ea9e51_24 e = outcome check_06e6f8ea9e51_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_06e6f8ea9e51_24.context = .yes ∧ e.party check_06e6f8ea9e51_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06e6f8ea9e51_24.action = .yes ∧ qualification check_06e6f8ea9e51_24 e = .yes :=
  review_iff check_06e6f8ea9e51_24 e
example : tests check_06e6f8ea9e51_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第十一条（节选）　实施学历教育的民办学校，应当称为学校或者学院;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_047247a013ef_11 : Rule :=
  ⟨"实施学历教育的民办学校，", "本分句依上下文确定的适用主体", "", "称为学校或者学院", .duty⟩
theorem rule_047247a013ef_11 (e : Evidence) :
    review check_047247a013ef_11 e = outcome check_047247a013ef_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_047247a013ef_11.context = .yes ∧ e.party check_047247a013ef_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_047247a013ef_11.action = .yes ∧ qualification check_047247a013ef_11 e = .yes :=
  review_iff check_047247a013ef_11 e
example : tests check_047247a013ef_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第十三条（节选）　在三门峡、小浪底水库库区养殖，应当满足水沙调控和防洪要求，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5926530a6f55_13 : Rule :=
  ⟨"在三门峡、小浪底水库库区养殖，", "本分句依上下文确定的适用主体", "", "满足水沙调控和防洪要求", .duty⟩
theorem rule_5926530a6f55_13 (e : Evidence) :
    review check_5926530a6f55_13 e = outcome check_5926530a6f55_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5926530a6f55_13.context = .yes ∧ e.party check_5926530a6f55_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5926530a6f55_13.action = .yes ∧ qualification check_5926530a6f55_13 e = .yes :=
  review_iff check_5926530a6f55_13 e
example : tests check_5926530a6f55_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188
原文节选
第四条（节选）　科普工作应当反对和抵制伪科学，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af2c12cd3728_4 : Rule :=
  ⟨"本条适用范围与共同条件", "科普工作", "", "反对和抵制伪科学", .duty⟩
theorem rule_af2c12cd3728_4 (e : Evidence) :
    review check_af2c12cd3728_4 e = outcome check_af2c12cd3728_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_af2c12cd3728_4.context = .yes ∧ e.party check_af2c12cd3728_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af2c12cd3728_4.action = .yes ∧ qualification check_af2c12cd3728_4 e = .yes :=
  review_iff check_af2c12cd3728_4 e
example : tests check_af2c12cd3728_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第三十三条（节选）　影响道路交通安全、畅通的，公安机关交通管理部门应当责令拆除。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4729a5747ba5_33 : Rule :=
  ⟨"影响道路交通安全、畅通的", "公安机关交通管理部门", "", "责令拆除", .duty⟩
theorem rule_4729a5747ba5_33 (e : Evidence) :
    review check_4729a5747ba5_33 e = outcome check_4729a5747ba5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_33.context = .yes ∧ e.party check_4729a5747ba5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_33.action = .yes ∧ qualification check_4729a5747ba5_33 e = .yes :=
  review_iff check_4729a5747ba5_33 e
example : tests check_4729a5747ba5_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第五十七条（节选）　发生交通事故造成人身伤亡、财产损失不能及时达成损害赔偿协议的，有赔偿责任的当事人或者事故车辆所有人应当提供有效担保;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4729a5747ba5_57 : Rule :=
  ⟨"发生交通事故造成人身伤亡、财产损失不能及时达成损害赔偿协议的", "有赔偿责任的当事人或者事故车辆所有人", "", "提供有效担保", .duty⟩
theorem rule_4729a5747ba5_57 (e : Evidence) :
    review check_4729a5747ba5_57 e = outcome check_4729a5747ba5_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_57.context = .yes ∧ e.party check_4729a5747ba5_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_57.action = .yes ∧ qualification check_4729a5747ba5_57 e = .yes :=
  review_iff check_4729a5747ba5_57 e
example : tests check_4729a5747ba5_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第八十三条（节选）　驾驶机动车行驶超过规定时速百分之五十以上的，处一千元罚款，可以并处吊销机动车驾驶证。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4729a5747ba5_83 : Rule :=
  ⟨"驾驶机动车行驶超过规定时速百分之五十以上的，处一千元罚款，", "本分句依上下文确定的适用主体", "", "并处吊销机动车驾驶证", .choice⟩
theorem rule_4729a5747ba5_83 (e : Evidence) :
    review check_4729a5747ba5_83 e = outcome check_4729a5747ba5_83.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_83.context = .yes ∧ e.party check_4729a5747ba5_83.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_83.action = .yes ∧ qualification check_4729a5747ba5_83 e = .yes :=
  review_iff check_4729a5747ba5_83 e
example : tests check_4729a5747ba5_83 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第八十七条（节选）　饮酒后或者醉酒驾驶机动车发生重大交通事故，构成犯罪的，依法追究刑事责任，并由公安机关交通管理部门吊销机动车驾驶证，终生不得重新取得机动车驾驶证。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4729a5747ba5_87 : Rule :=
  ⟨"饮酒后或者醉酒驾驶机动车发生重大交通事故，构成犯罪的，依法追究刑事责任，并由公安机关交通管理部门吊销机动车驾驶证，终生", "本分句依上下文确定的适用主体", "", "重新取得机动车驾驶证", .ban⟩
theorem rule_4729a5747ba5_87 (e : Evidence) :
    review check_4729a5747ba5_87 e = outcome check_4729a5747ba5_87.mode true ↔ e.sameEvent = true ∧
    e.applies check_4729a5747ba5_87.context = .yes ∧ e.party check_4729a5747ba5_87.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4729a5747ba5_87.action = .yes ∧ qualification check_4729a5747ba5_87 e = .yes :=
  review_iff check_4729a5747ba5_87 e
example : tests check_4729a5747ba5_87 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第六条（节选）　不进行招标、邀请招标或者自行招标的，应当符合国家规定的条件，按照规定的程序办理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_18b91f7b3923_6 : Rule :=
  ⟨"不进行招标、邀请招标或者自行招标的，", "本分句依上下文确定的适用主体", "", "符合国家规定的条件，按照规定的程序办理", .duty⟩
theorem rule_18b91f7b3923_6 (e : Evidence) :
    review check_18b91f7b3923_6 e = outcome check_18b91f7b3923_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_18b91f7b3923_6.context = .yes ∧ e.party check_18b91f7b3923_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_18b91f7b3923_6.action = .yes ∧ qualification check_18b91f7b3923_6 e = .yes :=
  review_iff check_18b91f7b3923_6 e
example : tests check_18b91f7b3923_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第三十一条（节选）　符合减免税条件的技术合同当事人，可以持技术合同文本原件及相关资料到省技术市场主管部门进行认定;
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6dd7ebcc7278_31 : Rule :=
  ⟨"符合减免税条件的技术合同当事人，", "本分句依上下文确定的适用主体", "", "持技术合同文本原件及相关资料到省技术市场主管部门进行认定", .choice⟩
theorem rule_6dd7ebcc7278_31 (e : Evidence) :
    review check_6dd7ebcc7278_31 e = outcome check_6dd7ebcc7278_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd7ebcc7278_31.context = .yes ∧ e.party check_6dd7ebcc7278_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd7ebcc7278_31.action = .yes ∧ qualification check_6dd7ebcc7278_31 e = .yes :=
  review_iff check_6dd7ebcc7278_31 e
example : tests check_6dd7ebcc7278_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当提高对未成年人户外安全保护的意识，避免未成年人发生溺水、动物伤害、走失等事故。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb49d8ffcad8_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "提高对未成年人户外安全保护的意识，避免未成年人发生溺水、动物伤害、走失等事故", .duty⟩
theorem rule_cb49d8ffcad8_10 (e : Evidence) :
    review check_cb49d8ffcad8_10 e = outcome check_cb49d8ffcad8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb49d8ffcad8_10.context = .yes ∧ e.party check_cb49d8ffcad8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb49d8ffcad8_10.action = .yes ∧ qualification check_cb49d8ffcad8_10 e = .yes :=
  review_iff check_cb49d8ffcad8_10 e
example : tests check_cb49d8ffcad8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第五十条（节选）　公安机关、人民检察院、人民法院办理未成年人刑事案件，可以根据有关规定自行或者委托相关社会组织对未成年犯罪嫌疑人或者未成年被告人的成长经历、犯罪原因、监护教育等情况进行社会调查，制作社会调查报告，为办理案件提供参考。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_cb49d8ffcad8_50 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人刑事案件，", "本分句依上下文确定的适用主体", "", "根据有关规定自行或者委托相关社会组织对未成年犯罪嫌疑人或者未成年被告人的成长经历、犯罪原因、监护教育等情况进行社会调查，制作社会调查报告，为办理案件提供参考", .choice⟩
theorem rule_cb49d8ffcad8_50 (e : Evidence) :
    review check_cb49d8ffcad8_50 e = outcome check_cb49d8ffcad8_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_cb49d8ffcad8_50.context = .yes ∧ e.party check_cb49d8ffcad8_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cb49d8ffcad8_50.action = .yes ∧ qualification check_cb49d8ffcad8_50 e = .yes :=
  review_iff check_cb49d8ffcad8_50 e
example : tests check_cb49d8ffcad8_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十八条（节选）　居住建筑和本条例第二十七条第二款规定以外的其他公共建筑不符合民用建筑节能强制性标准的，在尊重建筑所有权人意愿的基础上，可以结合改建、扩建，逐步实施节能改造。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fe8bf1208709_28 : Rule :=
  ⟨"居住建筑和本条例第二十七条第二款规定以外的其他公共建筑不符合民用建筑节能强制性标准的，在尊重建筑所有权人意愿的基础上，", "本分句依上下文确定的适用主体", "", "结合改建、扩建，逐步实施节能改造", .choice⟩
theorem rule_fe8bf1208709_28 (e : Evidence) :
    review check_fe8bf1208709_28 e = outcome check_fe8bf1208709_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bf1208709_28.context = .yes ∧ e.party check_fe8bf1208709_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bf1208709_28.action = .yes ∧ qualification check_fe8bf1208709_28 e = .yes :=
  review_iff check_fe8bf1208709_28 e
example : tests check_fe8bf1208709_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第二十九条（节选）　实行集中供热的民用建筑进行节能改造的，应当安装供热系统调控装置、分户用热计量装置和室内温度调控装置;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fe8bf1208709_29 : Rule :=
  ⟨"实行集中供热的民用建筑进行节能改造的，", "本分句依上下文确定的适用主体", "", "安装供热系统调控装置、分户用热计量装置和室内温度调控装置", .duty⟩
theorem rule_fe8bf1208709_29 (e : Evidence) :
    review check_fe8bf1208709_29 e = outcome check_fe8bf1208709_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bf1208709_29.context = .yes ∧ e.party check_fe8bf1208709_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bf1208709_29.action = .yes ∧ qualification check_fe8bf1208709_29 e = .yes :=
  review_iff check_fe8bf1208709_29 e
example : tests check_fe8bf1208709_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第三十二条（节选）　民用建筑所有权人或者使用权人应当保证建筑用能系统的正常运行，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fe8bf1208709_32 : Rule :=
  ⟨"本条适用范围与共同条件", "民用建筑所有权人或者使用权人", "", "保证建筑用能系统的正常运行", .duty⟩
theorem rule_fe8bf1208709_32 (e : Evidence) :
    review check_fe8bf1208709_32 e = outcome check_fe8bf1208709_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bf1208709_32.context = .yes ∧ e.party check_fe8bf1208709_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bf1208709_32.action = .yes ∧ qualification check_fe8bf1208709_32 e = .yes :=
  review_iff check_fe8bf1208709_32 e
example : tests check_fe8bf1208709_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a
原文节选
第三十七条（节选）　设区的市、县（市、区）人民政府建设主管部门应当制定本行政区域内供热单位的能耗指标;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fe8bf1208709_37 : Rule :=
  ⟨"本条适用范围与共同条件", "设区的市、县（市、区）人民政府建设主管部门", "", "制定本行政区域内供热单位的能耗指标", .duty⟩
theorem rule_fe8bf1208709_37 (e : Evidence) :
    review check_fe8bf1208709_37 e = outcome check_fe8bf1208709_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bf1208709_37.context = .yes ∧ e.party check_fe8bf1208709_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bf1208709_37.action = .yes ∧ qualification check_fe8bf1208709_37 e = .yes :=
  review_iff check_fe8bf1208709_37 e
example : tests check_fe8bf1208709_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e
原文节选
第二十八条（节选）　不得提供其作品的视频点播、电视回看等服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_71629d58bdc4_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "提供其作品的视频点播、电视回看等服务", .ban⟩
theorem rule_71629d58bdc4_28 (e : Evidence) :
    review check_71629d58bdc4_28 e = outcome check_71629d58bdc4_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_71629d58bdc4_28.context = .yes ∧ e.party check_71629d58bdc4_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_71629d58bdc4_28.action = .yes ∧ qualification check_71629d58bdc4_28 e = .yes :=
  review_iff check_71629d58bdc4_28 e
example : tests check_71629d58bdc4_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第十五条（节选）　不得用残次零部件组装和修理计量器具。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2127be64680_15 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "用残次零部件组装和修理计量器具", .ban⟩
theorem rule_e2127be64680_15 (e : Evidence) :
    review check_e2127be64680_15 e = outcome check_e2127be64680_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2127be64680_15.context = .yes ∧ e.party check_e2127be64680_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2127be64680_15.action = .yes ∧ qualification check_e2127be64680_15 e = .yes :=
  review_iff check_e2127be64680_15 e
example : tests check_e2127be64680_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二十条（节选）　对商品量短缺的，必须补足或者按实际量值结算;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2127be64680_20 : Rule :=
  ⟨"对商品量短缺的，", "本分句依上下文确定的适用主体", "", "补足或者按实际量值结算", .duty⟩
theorem rule_e2127be64680_20 (e : Evidence) :
    review check_e2127be64680_20 e = outcome check_e2127be64680_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2127be64680_20.context = .yes ∧ e.party check_e2127be64680_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2127be64680_20.action = .yes ∧ qualification check_e2127be64680_20 e = .yes :=
  review_iff check_e2127be64680_20 e
example : tests check_e2127be64680_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11
原文节选
第二十六条（节选）　任何单位和个人不得阻碍、拒绝技术监督行政部门依法进行计量监督检查;
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2127be64680_26 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "阻碍、拒绝技术监督行政部门依法进行计量监督检查", .ban⟩
theorem rule_e2127be64680_26 (e : Evidence) :
    review check_e2127be64680_26 e = outcome check_e2127be64680_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2127be64680_26.context = .yes ∧ e.party check_e2127be64680_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2127be64680_26.action = .yes ∧ qualification check_e2127be64680_26 e = .yes :=
  review_iff check_e2127be64680_26 e
example : tests check_e2127be64680_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第二十二条（节选）　禁止向未成年人销售烟（含电子烟等新型烟草制品）、酒、彩票或者兑付彩票奖金；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2e5ce352c7f_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向未成年人销售烟（含电子烟等新型烟草制品）、酒、彩票或者兑付彩票奖金", .ban⟩
theorem rule_e2e5ce352c7f_22 (e : Evidence) :
    review check_e2e5ce352c7f_22 e = outcome check_e2e5ce352c7f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2e5ce352c7f_22.context = .yes ∧ e.party check_e2e5ce352c7f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2e5ce352c7f_22.action = .yes ∧ qualification check_e2e5ce352c7f_22 e = .yes :=
  review_iff check_e2e5ce352c7f_22 e
example : tests check_e2e5ce352c7f_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第三十七条（节选）　公安机关、人民检察院、人民法院办理未成年人刑事案件过程中，需要进行社会调查时，应当依法要求未成年人的父母或者其他监护人、所在学校校长、居民委员会或者村民委员会主任以及其他有关人员参加。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e2e5ce352c7f_37 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人刑事案件过程中，需要进行社会调查时，", "本分句依上下文确定的适用主体", "", "依法要求未成年人的父母或者其他监护人、所在学校校长、居民委员会或者村民委员会主任以及其他有关人员参加", .duty⟩
theorem rule_e2e5ce352c7f_37 (e : Evidence) :
    review check_e2e5ce352c7f_37 e = outcome check_e2e5ce352c7f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2e5ce352c7f_37.context = .yes ∧ e.party check_e2e5ce352c7f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2e5ce352c7f_37.action = .yes ∧ qualification check_e2e5ce352c7f_37 e = .yes :=
  review_iff check_e2e5ce352c7f_37 e
example : tests check_e2e5ce352c7f_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三十五条（节选）　在高速公路以及高速公路用地范围内，禁止摆摊设点、兜售商品、堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采空作业、焚烧物品、利用高速公路边沟排放污物，或者进行其他损坏、污染高速公路和影响高速公路畅通的行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bc3d1024eb4a_35 : Rule :=
  ⟨"在高速公路以及高速公路用地范围内，", "本分句依上下文确定的适用主体", "", "摆摊设点、兜售商品、堆放物品、倾倒垃圾、设置障碍、挖沟引水、打场晒粮、种植作物、放养牲畜、采石、取土、采空作业、焚烧物品、利用高速公路边沟排放污物，或者进行其他损坏、污染高速公路和影响高速公路畅通的行为", .ban⟩
theorem rule_bc3d1024eb4a_35 (e : Evidence) :
    review check_bc3d1024eb4a_35 e = outcome check_bc3d1024eb4a_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3d1024eb4a_35.context = .yes ∧ e.party check_bc3d1024eb4a_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3d1024eb4a_35.action = .yes ∧ qualification check_bc3d1024eb4a_35 e = .yes :=
  review_iff check_bc3d1024eb4a_35 e
example : tests check_bc3d1024eb4a_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第三十七条（节选）　影响交通安全的，省人民政府交通运输主管部门在审批超限运输申请时，应当征求省公安机关交通管理部门意见。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bc3d1024eb4a_37 : Rule :=
  ⟨"影响交通安全的，省人民政府交通运输主管部门在审批超限运输申请时，", "本分句依上下文确定的适用主体", "", "征求省公安机关交通管理部门意见", .duty⟩
theorem rule_bc3d1024eb4a_37 (e : Evidence) :
    review check_bc3d1024eb4a_37 e = outcome check_bc3d1024eb4a_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_bc3d1024eb4a_37.context = .yes ∧ e.party check_bc3d1024eb4a_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bc3d1024eb4a_37.action = .yes ∧ qualification check_bc3d1024eb4a_37 e = .yes :=
  review_iff check_bc3d1024eb4a_37 e
example : tests check_bc3d1024eb4a_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
