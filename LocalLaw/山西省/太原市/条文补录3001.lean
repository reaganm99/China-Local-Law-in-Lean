import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第十二条（节选）　需要取水的，建设单位还应当提供该项目的水资源论证报告。
文书及材料核对
-/
def check_d37420083469_12 : Rule := ⟨"需要取水的，建设单位还", .submit, none, "提供", "该项目的水资源论证报告", []⟩
theorem rule_d37420083469_12 (e : Evidence) :
    review check_d37420083469_12 e = .unmet ↔ deficient check_d37420083469_12 e :=
  gap_iff check_d37420083469_12 e
example : tests check_d37420083469_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第十五条（节选）　农民专业合作社根据成员大会的决议向成员借款的，双方应当订立书面借款合同。
签署事项核对
-/
def check_e843eefbe43f_15 : Rule := ⟨"农民专业合作社根据成员大会的决议向成员借款的，双方", .sign, none, "订立", "书面借款合同", []⟩
theorem rule_e843eefbe43f_15 (e : Evidence) :
    review check_e843eefbe43f_15 e = .unmet ↔ deficient check_e843eefbe43f_15 e :=
  gap_iff check_e843eefbe43f_15 e
example : tests check_e843eefbe43f_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十七条（节选）　销售者应当提供产品的质量检验合格证明。
文书及材料核对
-/
def check_fa05841297a5_17 : Rule := ⟨"销售者", .submit, none, "提供", "产品的质量检验合格证明", []⟩
theorem rule_fa05841297a5_17 (e : Evidence) :
    review check_fa05841297a5_17 e = .unmet ↔ deficient check_fa05841297a5_17 e :=
  gap_iff check_fa05841297a5_17 e
example : tests check_fa05841297a5_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第二十五条（节选）　使用城市供水应当签订供用水合同。
签署事项核对
-/
def check_ab59f7882512_25 : Rule := ⟨"使用城市供水", .sign, none, "签订", "供用水合同", []⟩
theorem rule_ab59f7882512_25 (e : Evidence) :
    review check_ab59f7882512_25 e = .unmet ↔ deficient check_ab59f7882512_25 e :=
  gap_iff check_ab59f7882512_25 e
example : tests check_ab59f7882512_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第十条（节选）　未成年人申请办理房地产交易的，监护人还应当出具保证未成年人利益的书面材料。
文书及材料核对
-/
def check_e25811167d23_10 : Rule := ⟨"未成年人申请办理房地产交易的，监护人还", .submit, none, "出具", "保证未成年人利益的书面材料", []⟩
theorem rule_e25811167d23_10 (e : Evidence) :
    review check_e25811167d23_10 e = .unmet ↔ deficient check_e25811167d23_10 e :=
  gap_iff check_e25811167d23_10 e
example : tests check_e25811167d23_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第十一条（节选）　不予接收的书面意见应当注明不予接收的事实、理由和依据，
明示记载内容核对
-/
def check_51625aff058f_11 : Rule := ⟨"不予接收的书面意见", .record, none, "注明", "不予接收的事实、理由和依据", []⟩
theorem rule_51625aff058f_11 (e : Evidence) :
    review check_51625aff058f_11 e = .unmet ↔ deficient check_51625aff058f_11 e :=
  gap_iff check_51625aff058f_11 e
example : tests check_51625aff058f_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第十八条（节选）　城市新建、改建、扩建项目，需要绿化的，其建设投资中应当包括配套的绿化建设资金。
明确事项核对
-/
def check_c2ddfae5d921_18 : Rule := ⟨"城市新建、改建、扩建项目，需要绿化的，其建设投资中", .specify, none, "包括", "配套的绿化建设资金", []⟩
theorem rule_c2ddfae5d921_18 (e : Evidence) :
    review check_c2ddfae5d921_18 e = .unmet ↔ deficient check_c2ddfae5d921_18 e :=
  gap_iff check_c2ddfae5d921_18 e
example : tests check_c2ddfae5d921_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第十二条（节选）　需要取水的，建设单位还应当提供该项目的水资源论证报告。
文书及材料核对
-/
def check_5289593fbb88_12 : Rule := ⟨"需要取水的，建设单位还", .submit, none, "提供", "该项目的水资源论证报告", []⟩
theorem rule_5289593fbb88_12 (e : Evidence) :
    review check_5289593fbb88_12 e = .unmet ↔ deficient check_5289593fbb88_12 e :=
  gap_iff check_5289593fbb88_12 e
example : tests check_5289593fbb88_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第十九条（节选）　市文物行政部门制订晋阳古城遗址考古工作规划，应当明确晋阳古城遗址考古的长期目标、近期任务和考古发掘计划。
明确事项核对
-/
def check_ce1786100d58_19 : Rule := ⟨"市文物行政部门制订晋阳古城遗址考古工作规划，", .specify, none, "明确", "晋阳古城遗址考古的长期目标、近期任务和考古发掘计划", []⟩
theorem rule_ce1786100d58_19 (e : Evidence) :
    review check_ce1786100d58_19 e = .unmet ↔ deficient check_ce1786100d58_19 e :=
  gap_iff check_ce1786100d58_19 e
example : tests check_ce1786100d58_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第十三条（节选）　建设单位申领施工许可证时提交的建设单位勘察设计质量承诺书中，应当包括海绵城市建设内容。
明确事项核对
-/
def check_1364724a2e98_13 : Rule := ⟨"建设单位申领施工许可证时提交的建设单位勘察设计质量承诺书中，", .specify, none, "包括", "海绵城市建设内容", []⟩
theorem rule_1364724a2e98_13 (e : Evidence) :
    review check_1364724a2e98_13 e = .unmet ↔ deficient check_1364724a2e98_13 e :=
  gap_iff check_1364724a2e98_13 e
example : tests check_1364724a2e98_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第二十七条（节选）　市人民政府在绿色转型总体规划纲要中应当明确发展循环经济的目标和要求，
明确事项核对
-/
def check_85861e3d6f3a_27 : Rule := ⟨"市人民政府在绿色转型总体规划纲要中", .specify, none, "明确", "发展循环经济的目标和要求", []⟩
theorem rule_85861e3d6f3a_27 (e : Evidence) :
    review check_85861e3d6f3a_27 e = .unmet ↔ deficient check_85861e3d6f3a_27 e :=
  gap_iff check_85861e3d6f3a_27 e
example : tests check_85861e3d6f3a_27 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《太原市艾滋病性病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
原文节选
第十五条（节选）　健康体检应当包括艾滋病、性病检测项目。
明确事项核对
-/
def check_dad72953b103_15 : Rule := ⟨"健康体检", .specify, none, "包括", "艾滋病、性病检测项目", []⟩
theorem rule_dad72953b103_15 (e : Evidence) :
    review check_dad72953b103_15 e = .unmet ↔ deficient check_dad72953b103_15 e :=
  gap_iff check_dad72953b103_15 e
example : tests check_dad72953b103_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
