import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十八条（节选）　撤职案应当写明撤职的对象和理由，
明示记载内容核对
-/
def check_01c31fa0278a_28 : Rule := ⟨"撤职案", .record, none, "写明", "撤职的对象和理由", []⟩
theorem rule_01c31fa0278a_28 (e : Evidence) :
    review check_01c31fa0278a_28 e = .unmet ↔ deficient check_01c31fa0278a_28 e :=
  gap_iff check_01c31fa0278a_28 e
example : tests check_01c31fa0278a_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第三十八条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_38835c5162f5_38 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_38835c5162f5_38 (e : Evidence) :
    review check_38835c5162f5_38 e = .unmet ↔ deficient check_38835c5162f5_38 e :=
  gap_iff check_38835c5162f5_38 e
example : tests check_38835c5162f5_38 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第三十条（节选）　向市人民代表大会提出的议案，应当写明要求解决的问题、理由和方案。
明示记载内容核对
-/
def check_7de648ef3620_30 : Rule := ⟨"向市人民代表大会提出的议案，", .record, none, "写明", "要求解决的问题、理由和方案", []⟩
theorem rule_7de648ef3620_30 (e : Evidence) :
    review check_7de648ef3620_30 e = .unmet ↔ deficient check_7de648ef3620_30 e :=
  gap_iff check_7de648ef3620_30 e
example : tests check_7de648ef3620_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第五十三条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_7de648ef3620_53 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_7de648ef3620_53 (e : Evidence) :
    review check_7de648ef3620_53 e = .unmet ↔ deficient check_7de648ef3620_53 e :=
  gap_iff check_7de648ef3620_53 e
example : tests check_7de648ef3620_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第十六条（节选）　出租人和承租人应当依法订立住房租赁合同。
签署事项核对
-/
def check_c9246deba8e8_16 : Rule := ⟨"出租人和承租人", .sign, some "依法", "订立", "住房租赁合同", []⟩
theorem rule_c9246deba8e8_16 (e : Evidence) :
    review check_c9246deba8e8_16 e = .unmet ↔ deficient check_c9246deba8e8_16 e :=
  gap_iff check_c9246deba8e8_16 e
example : tests check_c9246deba8e8_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第八条（节选）　共享服务的承诺应当包括共享服务可行性论证以及共享时长、范围、方式等内容。
明确事项核对
-/
def check_3530722c2e52_8 : Rule := ⟨"共享服务的承诺", .specify, none, "包括", "共享服务可行性论证以及共享时长、范围、方式等内容", []⟩
theorem rule_3530722c2e52_8 (e : Evidence) :
    review check_3530722c2e52_8 e = .unmet ↔ deficient check_3530722c2e52_8 e :=
  gap_iff check_3530722c2e52_8 e
example : tests check_3530722c2e52_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9feaca952ca
原文节选
第四条（节选）　清单应当明确事项名称、服务方式、责任部门等内容。
明确事项核对
-/
def check_a03b36f81274_4 : Rule := ⟨"清单", .specify, none, "明确", "事项名称、服务方式、责任部门等内容", []⟩
theorem rule_a03b36f81274_4 (e : Evidence) :
    review check_a03b36f81274_4 e = .unmet ↔ deficient check_a03b36f81274_4 e :=
  gap_iff check_a03b36f81274_4 e
example : tests check_a03b36f81274_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第七十七条（节选）　地方性法规标题的题注应当载明制定机关、通过日期。
明示记载内容核对
-/
def check_46784262d050_77 : Rule := ⟨"地方性法规标题的题注", .record, none, "载明", "制定机关、通过日期", []⟩
theorem rule_46784262d050_77 (e : Evidence) :
    review check_46784262d050_77 e = .unmet ↔ deficient check_46784262d050_77 e :=
  gap_iff check_46784262d050_77 e
example : tests check_46784262d050_77 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第四十条（节选）　执法检查工作方案应当包括执法检查的目的、要求、重点内容、执法检查方式、时间安排以及执法检查组成员等事项。
明确事项核对
-/
def check_c63def2813fc_40 : Rule := ⟨"执法检查工作方案", .specify, none, "包括", "执法检查的目的、要求、重点内容、执法检查方式、时间安排以及执法检查组成员等事项", []⟩
theorem rule_c63def2813fc_40 (e : Evidence) :
    review check_c63def2813fc_40 e = .unmet ↔ deficient check_c63def2813fc_40 e :=
  gap_iff check_c63def2813fc_40 e
example : tests check_c63def2813fc_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十三条（节选）　研究处理情况报告应当说明研究处理的过程、内容、问题落实情况以及其他需要说明的问题。
说明与告知内容核对
-/
def check_c63def2813fc_63 : Rule := ⟨"研究处理情况报告", .explain, none, "说明", "研究处理的过程、内容、问题落实情况以及其他需要说明的问题", []⟩
theorem rule_c63def2813fc_63 (e : Evidence) :
    review check_c63def2813fc_63 e = .unmet ↔ deficient check_c63def2813fc_63 e :=
  gap_iff check_c63def2813fc_63 e
example : tests check_c63def2813fc_63 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第十条（节选）　编制涉及地下空间安排的控制性详细规划，应当明确地下交通设施之间、地下交通设施与相邻地下公共活动场所之间互连互通的要求。
明确事项核对
-/
def check_4e0a855a74b7_10 : Rule := ⟨"编制涉及地下空间安排的控制性详细规划，", .specify, none, "明确", "地下交通设施之间、地下交通设施与相邻地下公共活动场所之间互连互通的要求", []⟩
theorem rule_4e0a855a74b7_10 (e : Evidence) :
    review check_4e0a855a74b7_10 e = .unmet ↔ deficient check_4e0a855a74b7_10 e :=
  gap_iff check_4e0a855a74b7_10 e
example : tests check_4e0a855a74b7_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第十三条（节选）　城市更新指引应当明确城市更新的指导思想、总体目标、重点任务、实施策略、保障措施等内容，
明确事项核对
-/
def check_6b4826a0ef79_13 : Rule := ⟨"城市更新指引", .specify, none, "明确", "城市更新的指导思想、总体目标、重点任务、实施策略、保障措施等内容", []⟩
theorem rule_6b4826a0ef79_13 (e : Evidence) :
    review check_6b4826a0ef79_13 e = .unmet ↔ deficient check_6b4826a0ef79_13 e :=
  gap_iff check_6b4826a0ef79_13 e
example : tests check_6b4826a0ef79_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第九条（节选）　市妇女儿童工作委员会会同有关部门定期发布社会性别统计报告，其他相关部门应当提供性别统计情况。
文书及材料核对
-/
def check_60170d42a2fb_9 : Rule := ⟨"市妇女儿童工作委员会会同有关部门定期发布社会性别统计报告，其他相关部门", .submit, none, "提供", "性别统计情况", []⟩
theorem rule_60170d42a2fb_9 (e : Evidence) :
    review check_60170d42a2fb_9 e = .unmet ↔ deficient check_60170d42a2fb_9 e :=
  gap_iff check_60170d42a2fb_9 e
example : tests check_60170d42a2fb_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十二条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_862463fa6200_22 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_862463fa6200_22 (e : Evidence) :
    review check_862463fa6200_22 e = .unmet ↔ deficient check_862463fa6200_22 e :=
  gap_iff check_862463fa6200_22 e
example : tests check_862463fa6200_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第二十三条（节选）　代表提出罢免案应当写明罢免的理由，
明示记载内容核对
-/
def check_862463fa6200_23 : Rule := ⟨"代表提出罢免案", .record, none, "写明", "罢免的理由", []⟩
theorem rule_862463fa6200_23 (e : Evidence) :
    review check_862463fa6200_23 e = .unmet ↔ deficient check_862463fa6200_23 e :=
  gap_iff check_862463fa6200_23 e
example : tests check_862463fa6200_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十二条（节选）　评估指标应当包括经济产出、社会效益、生态环境、创新引领等内容。
明确事项核对
-/
def check_0a5e96b40015_32 : Rule := ⟨"评估指标", .specify, none, "包括", "经济产出、社会效益、生态环境、创新引领等内容", []⟩
theorem rule_0a5e96b40015_32 (e : Evidence) :
    review check_0a5e96b40015_32 e = .unmet ↔ deficient check_0a5e96b40015_32 e :=
  gap_iff check_0a5e96b40015_32 e
example : tests check_0a5e96b40015_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十五条（节选）　公共气象数据需求应当明确公共气象数据使用范围、使用期限和安全管控等内容。
明确事项核对
-/
def check_3d1bc764b829_35 : Rule := ⟨"公共气象数据需求", .specify, none, "明确", "公共气象数据使用范围、使用期限和安全管控等内容", []⟩
theorem rule_3d1bc764b829_35 (e : Evidence) :
    review check_3d1bc764b829_35 e = .unmet ↔ deficient check_3d1bc764b829_35 e :=
  gap_iff check_3d1bc764b829_35 e
example : tests check_3d1bc764b829_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十六条（节选）　经营者应当标明其真实名称和标记。
明示记载内容核对
-/
def check_f4f5dee5a30b_26 : Rule := ⟨"经营者", .record, none, "标明", "其真实名称和标记", []⟩
theorem rule_f4f5dee5a30b_26 (e : Evidence) :
    review check_f4f5dee5a30b_26 e = .unmet ↔ deficient check_f4f5dee5a30b_26 e :=
  gap_iff check_f4f5dee5a30b_26 e
example : tests check_f4f5dee5a30b_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第九条（节选）　市绿化系统规划应当明确本市绿化目标、规划布局、各类绿地的面积和控制原则。
明确事项核对
-/
def check_56ed3d6c96c9_9 : Rule := ⟨"市绿化系统规划", .specify, none, "明确", "本市绿化目标、规划布局、各类绿地的面积和控制原则", []⟩
theorem rule_56ed3d6c96c9_9 (e : Evidence) :
    review check_56ed3d6c96c9_9 e = .unmet ↔ deficient check_56ed3d6c96c9_9 e :=
  gap_iff check_56ed3d6c96c9_9 e
example : tests check_56ed3d6c96c9_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十八条（节选）　卫生行政管理部门作出行政处罚，应当出具行政处罚决定书。
文书及材料核对
-/
def check_7e65e32e17f3_38 : Rule := ⟨"卫生行政管理部门作出行政处罚，", .submit, none, "出具", "行政处罚决定书", []⟩
theorem rule_7e65e32e17f3_38 (e : Evidence) :
    review check_7e65e32e17f3_38 e = .unmet ↔ deficient check_7e65e32e17f3_38 e :=
  gap_iff check_7e65e32e17f3_38 e
example : tests check_7e65e32e17f3_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十条（节选）　相关区域规划、专项规划的编制，应当包括节水的内容。
明确事项核对
-/
def check_00e95d6e8d64_10 : Rule := ⟨"相关区域规划、专项规划的编制，", .specify, none, "包括", "节水的内容", []⟩
theorem rule_00e95d6e8d64_10 (e : Evidence) :
    review check_00e95d6e8d64_10 e = .unmet ↔ deficient check_00e95d6e8d64_10 e :=
  gap_iff check_00e95d6e8d64_10 e
example : tests check_00e95d6e8d64_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
