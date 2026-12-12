import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第十一条（节选）　出租人和承租人应当依法订立住房租赁合同。
签署事项核对
-/
def check_607d4feb01b4_11 : Rule := ⟨"出租人和承租人", .sign, some "依法", "订立", "住房租赁合同", []⟩
theorem rule_607d4feb01b4_11 (e : Evidence) :
    review check_607d4feb01b4_11 e = .unmet ↔ deficient check_607d4feb01b4_11 e :=
  gap_iff check_607d4feb01b4_11 e
example : tests check_607d4feb01b4_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十三条（节选）　立法建议项目的主要内容应当包括立法项目的名称，
明确事项核对
-/
def check_c00845561029_13 : Rule := ⟨"立法建议项目的主要内容", .specify, none, "包括", "立法项目的名称", []⟩
theorem rule_c00845561029_13 (e : Evidence) :
    review check_c00845561029_13 e = .unmet ↔ deficient check_c00845561029_13 e :=
  gap_iff check_c00845561029_13 e
example : tests check_c00845561029_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第三十二条（节选）　城市公共供水企业与用户应当签订供用水合同，
签署事项核对
-/
def check_9ce0e58db64b_32 : Rule := ⟨"城市公共供水企业与用户", .sign, none, "签订", "供用水合同", []⟩
theorem rule_9ce0e58db64b_32 (e : Evidence) :
    review check_9ce0e58db64b_32 e = .unmet ↔ deficient check_9ce0e58db64b_32 e :=
  gap_iff check_9ce0e58db64b_32 e
example : tests check_9ce0e58db64b_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三十七条（节选）　房地产拍卖成交后，买受人与拍卖人应当签署成交确认书。
签署事项核对
-/
def check_1f60d6f30c91_37 : Rule := ⟨"房地产拍卖成交后，买受人与拍卖人", .sign, none, "签署", "成交确认书", []⟩
theorem rule_1f60d6f30c91_37 (e : Evidence) :
    review check_1f60d6f30c91_37 e = .unmet ↔ deficient check_1f60d6f30c91_37 e :=
  gap_iff check_1f60d6f30c91_37 e
example : tests check_1f60d6f30c91_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第十七条（节选）　客运出租汽车企业同意个体出租汽车经营者加入的，应当签订合同，
签署事项核对
-/
def check_ab3eb89e0c19_17 : Rule := ⟨"客运出租汽车企业同意个体出租汽车经营者加入的，", .sign, none, "签订", "合同", []⟩
theorem rule_ab3eb89e0c19_17 (e : Evidence) :
    review check_ab3eb89e0c19_17 e = .unmet ↔ deficient check_ab3eb89e0c19_17 e :=
  gap_iff check_ab3eb89e0c19_17 e
example : tests check_ab3eb89e0c19_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第六条（节选）　建设工程的发包单位与承包单位应当依法订立书面合同，
签署事项核对
-/
def check_3cff60a6dfe5_6 : Rule := ⟨"建设工程的发包单位与承包单位", .sign, some "依法", "订立", "书面合同", []⟩
theorem rule_3cff60a6dfe5_6 (e : Evidence) :
    review check_3cff60a6dfe5_6 e = .unmet ↔ deficient check_3cff60a6dfe5_6 e :=
  gap_iff check_3cff60a6dfe5_6 e
example : tests check_3cff60a6dfe5_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第二十条（节选）　建设、勘察、设计、施工、监理等建设工程相关单位法定代表人、项目负责人应当依法签署工程质量终身责任承诺书。
签署事项核对
-/
def check_3cff60a6dfe5_20 : Rule := ⟨"建设、勘察、设计、施工、监理等建设工程相关单位法定代表人、项目负责人", .sign, some "依法", "签署", "工程质量终身责任承诺书", []⟩
theorem rule_3cff60a6dfe5_20 (e : Evidence) :
    review check_3cff60a6dfe5_20 e = .unmet ↔ deficient check_3cff60a6dfe5_20 e :=
  gap_iff check_3cff60a6dfe5_20 e
example : tests check_3cff60a6dfe5_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第九条（节选）　司法机关、行政执法机关、仲裁机构委托涉案物品价格鉴证机构对涉案物品进行价格鉴证，应当出具涉案物品价格鉴证委托书。
文书及材料核对
-/
def check_0db41c3d6b38_9 : Rule := ⟨"司法机关、行政执法机关、仲裁机构委托涉案物品价格鉴证机构对涉案物品进行价格鉴证，", .submit, none, "出具", "涉案物品价格鉴证委托书", []⟩
theorem rule_0db41c3d6b38_9 (e : Evidence) :
    review check_0db41c3d6b38_9 e = .unmet ↔ deficient check_0db41c3d6b38_9 e :=
  gap_iff check_0db41c3d6b38_9 e
example : tests check_0db41c3d6b38_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第十三条（节选）　湿地保护规划应当包括湿地保护的目标任务、总体布局、重点项目、生态红线划定及具体保护措施等内容。
明确事项核对
-/
def check_2f7b9219ebfa_13 : Rule := ⟨"湿地保护规划", .specify, none, "包括", "湿地保护的目标任务、总体布局、重点项目、生态红线划定及具体保护措施等内容", []⟩
theorem rule_2f7b9219ebfa_13 (e : Evidence) :
    review check_2f7b9219ebfa_13 e = .unmet ↔ deficient check_2f7b9219ebfa_13 e :=
  gap_iff check_2f7b9219ebfa_13 e
example : tests check_2f7b9219ebfa_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
