import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第八十四条（节选）　本市地方性法规之间，特别规定与一般规定不一致的，适用特别规定；
分句明示条件·完整前件与适用依据分支
-/
def check_36c6976a8d08_84 : Rule :=
  ⟨"本市地方性法规之间，特别规定与一般规定不一致的", "适用特别规定", .referral⟩
theorem rule_36c6976a8d08_84 (e : Evidence) :
    applyRule check_36c6976a8d08_84 e = result check_36c6976a8d08_84.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_36c6976a8d08_84.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_36c6976a8d08_84.response = .yes :=
  triggered_iff check_36c6976a8d08_84 e
example : tests check_36c6976a8d08_84 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十七条（节选）　参加基本医疗保险的华侨和在本市离休、退休后出国定居的华侨，回本市就医的，按照有关规定享受医疗保险待遇。
分句明示条件·完整前件与适用依据分支
-/
def check_54ae7fbd9045_17 : Rule :=
  ⟨"参加基本医疗保险的华侨和在本市离休、退休后出国定居的华侨，回本市就医的", "按照有关规定享受医疗保险待遇", .referral⟩
theorem rule_54ae7fbd9045_17 (e : Evidence) :
    applyRule check_54ae7fbd9045_17 e = result check_54ae7fbd9045_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54ae7fbd9045_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54ae7fbd9045_17.response = .yes :=
  triggered_iff check_54ae7fbd9045_17 e
example : tests check_54ae7fbd9045_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十五条（节选）　当事人对行政处理决定不服的，可依法申请复议或向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_ab2ca66d99b5_55 : Rule :=
  ⟨"当事人对行政处理决定不服的", "可依法申请复议或向人民法院起诉", .option⟩
theorem rule_ab2ca66d99b5_55 (e : Evidence) :
    applyRule check_ab2ca66d99b5_55 e = result check_ab2ca66d99b5_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ab2ca66d99b5_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ab2ca66d99b5_55.response = .yes :=
  triggered_iff check_ab2ca66d99b5_55 e
example : tests check_ab2ca66d99b5_55 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第二十五条（节选）　违反本条例，情节严重构成犯罪或者严重妨碍执行公务、寻衅滋事、侮辱殴打管理人员的，由公安、司法机关依法惩处。
分句明示条件·完整前件与指定办理分支
-/
def check_a3e1d093d421_25 : Rule :=
  ⟨"违反本条例，情节严重构成犯罪或者严重妨碍执行公务、寻衅滋事、侮辱殴打管理人员的", "由公安、司法机关依法惩处", .assignment⟩
theorem rule_a3e1d093d421_25 (e : Evidence) :
    applyRule check_a3e1d093d421_25 e = result check_a3e1d093d421_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3e1d093d421_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3e1d093d421_25.response = .yes :=
  triggered_iff check_a3e1d093d421_25 e
example : tests check_a3e1d093d421_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三十九条（节选）　公民因实施不文明行为，多次受到行政处罚仍不改正的，由负责处理的行政执法部门通报行为人所在单位或者村（居）民委员会；
分句明示条件·完整前件与指定办理分支
-/
def check_32261f92ae51_39 : Rule :=
  ⟨"公民因实施不文明行为，多次受到行政处罚仍不改正的", "由负责处理的行政执法部门通报行为人所在单位或者村（居）民委员会", .assignment⟩
theorem rule_32261f92ae51_39 (e : Evidence) :
    applyRule check_32261f92ae51_39 e = result check_32261f92ae51_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32261f92ae51_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32261f92ae51_39.response = .yes :=
  triggered_iff check_32261f92ae51_39 e
example : tests check_32261f92ae51_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第四十条（节选）　向车外抛撒冥纸、冥币、纸钱的，由公安机关交通管理部门责令停止违法行为；
分句明示条件·完整前件与指定办理分支
-/
def check_e2dbbb55ca39_40 : Rule :=
  ⟨"向车外抛撒冥纸、冥币、纸钱的", "由公安机关交通管理部门责令停止违法行为", .assignment⟩
theorem rule_e2dbbb55ca39_40 (e : Evidence) :
    applyRule check_e2dbbb55ca39_40 e = result check_e2dbbb55ca39_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e2dbbb55ca39_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e2dbbb55ca39_40.response = .yes :=
  triggered_iff check_e2dbbb55ca39_40 e
example : tests check_e2dbbb55ca39_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第二十四条（节选）　违反本条例构成犯罪嫌疑的，由司法机关依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_11720c215635_24 : Rule :=
  ⟨"违反本条例构成犯罪嫌疑的", "由司法机关依法查处", .assignment⟩
theorem rule_11720c215635_24 (e : Evidence) :
    applyRule check_11720c215635_24 e = result check_11720c215635_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11720c215635_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11720c215635_24.response = .yes :=
  triggered_iff check_11720c215635_24 e
example : tests check_11720c215635_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第二十五条（节选）　当事人对行政处罚不服的，可依照《中华人民共和国行政复议法》、《中华人民共和国行政诉讼法》的规定提起行政复议或行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_11720c215635_25 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依照《中华人民共和国行政复议法》、《中华人民共和国行政诉讼法》的规定提起行政复议或行政诉讼", .option⟩
theorem rule_11720c215635_25 (e : Evidence) :
    applyRule check_11720c215635_25 e = result check_11720c215635_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11720c215635_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11720c215635_25.response = .yes :=
  triggered_iff check_11720c215635_25 e
example : tests check_11720c215635_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第六十条（节选）　拒绝、妨碍轨道交通运营行政主管部门及其所属的轨道交通运营管理机构或者轨道交通运营单位的执法人员依法执行职务，构成违反治安管理行为的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_146540e08c10_60 : Rule :=
  ⟨"拒绝、妨碍轨道交通运营行政主管部门及其所属的轨道交通运营管理机构或者轨道交通运营单位的执法人员依法执行职务，构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_146540e08c10_60 (e : Evidence) :
    applyRule check_146540e08c10_60 e = result check_146540e08c10_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_146540e08c10_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_146540e08c10_60.response = .yes :=
  triggered_iff check_146540e08c10_60 e
example : tests check_146540e08c10_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
