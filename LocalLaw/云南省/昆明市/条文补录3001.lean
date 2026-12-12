import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第八条（节选）　立法规划和年度立法计划应当包括立法项目、地方性法规案提出人、起草单位、审议机关和部门、立法时限等主要内容。
明确事项核对
-/
def check_ad2f08168a05_8 : Rule := ⟨"立法规划和年度立法计划", .specify, none, "包括", "立法项目、地方性法规案提出人、起草单位、审议机关和部门、立法时限等主要内容", []⟩
theorem rule_ad2f08168a05_8 (e : Evidence) :
    review check_ad2f08168a05_8 e = .unmet ↔ deficient check_ad2f08168a05_8 e :=
  gap_iff check_ad2f08168a05_8 e
example : tests check_ad2f08168a05_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十一条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_2a43a59234a9_61 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_2a43a59234a9_61 (e : Evidence) :
    review check_2a43a59234a9_61 e = .unmet ↔ deficient check_2a43a59234a9_61 e :=
  gap_iff check_2a43a59234a9_61 e
example : tests check_2a43a59234a9_61 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第六十六条（节选）　质询案必须写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_2a43a59234a9_66 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_2a43a59234a9_66 (e : Evidence) :
    review check_2a43a59234a9_66 e = .unmet ↔ deficient check_2a43a59234a9_66 e :=
  gap_iff check_2a43a59234a9_66 e
example : tests check_2a43a59234a9_66 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三十八条（节选）　二次供水设施设备委托管理的，应当签订二次供水服务协议，
签署事项核对
-/
def check_bc9b53592022_38 : Rule := ⟨"二次供水设施设备委托管理的，", .sign, none, "签订", "二次供水服务协议", []⟩
theorem rule_bc9b53592022_38 (e : Evidence) :
    review check_bc9b53592022_38 e = .unmet ↔ deficient check_bc9b53592022_38 e :=
  gap_iff check_bc9b53592022_38 e
example : tests check_bc9b53592022_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第九条（节选）　绿地系统规划应当包括各类绿地的功能形态、绿地指标、绿地布局面积和控制原则等内容。
明确事项核对
-/
def check_9068056a7dfd_9 : Rule := ⟨"绿地系统规划", .specify, none, "包括", "各类绿地的功能形态、绿地指标、绿地布局面积和控制原则等内容", []⟩
theorem rule_9068056a7dfd_9 (e : Evidence) :
    review check_9068056a7dfd_9 e = .unmet ↔ deficient check_9068056a7dfd_9 e :=
  gap_iff check_9068056a7dfd_9 e
example : tests check_9068056a7dfd_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二十九条（节选）　用人单位应当以书面形式通知劳动者扣除工资的原因、金额、时间等事项。
说明与告知内容核对
-/
def check_3aa9a383fe68_29 : Rule := ⟨"用人单位", .explain, some "以书面形式", "通知", "劳动者扣除工资的原因、金额、时间等事项", []⟩
theorem rule_3aa9a383fe68_29 (e : Evidence) :
    review check_3aa9a383fe68_29 e = .unmet ↔ deficient check_3aa9a383fe68_29 e :=
  gap_iff check_3aa9a383fe68_29 e
example : tests check_3aa9a383fe68_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
