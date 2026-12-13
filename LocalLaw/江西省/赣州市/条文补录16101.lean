import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三十二条（节选）　赣南客家围屋作为旅游景区的，景区经营者应当根据自愿原则与赣南客家围屋所有人订立合同，约定收益分成、保护措施、禁止行为等内容，并从旅游收入中提取一定的比例用于赣南客家围屋保护。
分句明示条件·完整前件与应办分支
-/
def check_c6344acd3aa4_32 : Rule :=
  ⟨"赣南客家围屋作为旅游景区的", "景区经营者应当根据自愿原则与赣南客家围屋所有人订立合同，约定收益分成、保护措施、禁止行为等内容，并从旅游收入中提取一定的比例用于赣南客家围屋保护", .duty⟩
theorem rule_c6344acd3aa4_32 (e : Evidence) :
    applyRule check_c6344acd3aa4_32 e = result check_c6344acd3aa4_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c6344acd3aa4_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c6344acd3aa4_32.response = .yes :=
  triggered_iff check_c6344acd3aa4_32 e
example : tests check_c6344acd3aa4_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第二十三条（节选）　禁止携带犬只进入的，应当在场所入口处设置明显的禁入标志。
分句明示条件·完整前件与应办分支
-/
def check_49e04f2055dd_23 : Rule :=
  ⟨"禁止携带犬只进入的", "应当在场所入口处设置明显的禁入标志", .duty⟩
theorem rule_49e04f2055dd_23 (e : Evidence) :
    applyRule check_49e04f2055dd_23 e = result check_49e04f2055dd_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49e04f2055dd_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49e04f2055dd_23.response = .yes :=
  triggered_iff check_49e04f2055dd_23 e
example : tests check_49e04f2055dd_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第三十一条（节选）　在道路交通违法处理或者道路交通事故责任认定时，当事人对不符合国家标准的电动自行车属性有异议的，公安机关交通管理部门应当委托具备资格的鉴定机构进行鉴定。
分句明示条件·完整前件与应办分支
-/
def check_ea365291c51e_31 : Rule :=
  ⟨"在道路交通违法处理或者道路交通事故责任认定时，当事人对不符合国家标准的电动自行车属性有异议的", "公安机关交通管理部门应当委托具备资格的鉴定机构进行鉴定", .duty⟩
theorem rule_ea365291c51e_31 (e : Evidence) :
    applyRule check_ea365291c51e_31 e = result check_ea365291c51e_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea365291c51e_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea365291c51e_31.response = .yes :=
  triggered_iff check_ea365291c51e_31 e
example : tests check_ea365291c51e_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第五十一条（节选）　本规定涉及的行政处罚事项已经按照相对集中行政处罚权有关规定移交城市管理主管部门行使的，由城市管理主管部门进行处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_ea365291c51e_51 : Rule :=
  ⟨"本规定涉及的行政处罚事项已经按照相对集中行政处罚权有关规定移交城市管理主管部门行使的", "由城市管理主管部门进行处罚", .assignment⟩
theorem rule_ea365291c51e_51 (e : Evidence) :
    applyRule check_ea365291c51e_51 e = result check_ea365291c51e_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea365291c51e_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea365291c51e_51.response = .yes :=
  triggered_iff check_ea365291c51e_51 e
example : tests check_ea365291c51e_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第四十条（节选）　本条例涉及的行政处罚事项，已经按照相对集中行政处罚权有关规定移交城市管理部门行使的，由城市管理部门进行处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_7c48223a669e_40 : Rule :=
  ⟨"本条例涉及的行政处罚事项，已经按照相对集中行政处罚权有关规定移交城市管理部门行使的", "由城市管理部门进行处罚", .assignment⟩
theorem rule_7c48223a669e_40 (e : Evidence) :
    applyRule check_7c48223a669e_40 e = result check_7c48223a669e_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c48223a669e_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c48223a669e_40.response = .yes :=
  triggered_iff check_7c48223a669e_40 e
example : tests check_7c48223a669e_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第四十一条（节选）　本条例涉及的行政处罚事项，已经按照相对集中行政处罚权有关规定移交市、县（市、区）人民政府城市管理部门行使的，由市、县（市、区）人民政府城市管理部门进行处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_0193af348d4b_41 : Rule :=
  ⟨"本条例涉及的行政处罚事项，已经按照相对集中行政处罚权有关规定移交市、县（市、区）人民政府城市管理部门行使的", "由市、县（市、区）人民政府城市管理部门进行处罚", .assignment⟩
theorem rule_0193af348d4b_41 (e : Evidence) :
    applyRule check_0193af348d4b_41 e = result check_0193af348d4b_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0193af348d4b_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0193af348d4b_41.response = .yes :=
  triggered_iff check_0193af348d4b_41 e
example : tests check_0193af348d4b_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第四十条（节选）　经人民法院依法确认的调解协议、对公证机构依法赋予强制执行效力的债权文书，一方当事人不履行的，对方当事人可以依法向人民法院申请强制执行。
分句明示条件·完整前件与可选分支
-/
def check_12aaa2da370d_40 : Rule :=
  ⟨"经人民法院依法确认的调解协议、对公证机构依法赋予强制执行效力的债权文书，一方当事人不履行的", "对方当事人可以依法向人民法院申请强制执行", .option⟩
theorem rule_12aaa2da370d_40 (e : Evidence) :
    applyRule check_12aaa2da370d_40 e = result check_12aaa2da370d_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12aaa2da370d_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12aaa2da370d_40.response = .yes :=
  triggered_iff check_12aaa2da370d_40 e
example : tests check_12aaa2da370d_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第四十三条（节选）　本条例涉及的行政处罚事项，已经按照相对集中行政处罚权有关规定移交城市管理主管部门行使的，由城市管理主管部门进行处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_a65a7667c67c_43 : Rule :=
  ⟨"本条例涉及的行政处罚事项，已经按照相对集中行政处罚权有关规定移交城市管理主管部门行使的", "由城市管理主管部门进行处罚", .assignment⟩
theorem rule_a65a7667c67c_43 (e : Evidence) :
    applyRule check_a65a7667c67c_43 e = result check_a65a7667c67c_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a65a7667c67c_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a65a7667c67c_43.response = .yes :=
  triggered_iff check_a65a7667c67c_43 e
example : tests check_a65a7667c67c_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
