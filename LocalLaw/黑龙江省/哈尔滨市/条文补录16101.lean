import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
原文节选
第二十九条（节选）　体育、城乡规划、城乡建设、国土资源、住房保障、公安、教育、卫生等国家行政机关工作人员及体育场所管理人员违反本条例，滥用职权，徇私舞弊，玩忽职守的，由其所在单位或其上级主管部门视情节轻重给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_9caed8fef630_29 : Rule :=
  ⟨"体育、城乡规划、城乡建设、国土资源、住房保障、公安、教育、卫生等国家行政机关工作人员及体育场所管理人员违反本条例，滥用职权，徇私舞弊，玩忽职守的", "由其所在单位或其上级主管部门视情节轻重给予行政处分", .assignment⟩
theorem rule_9caed8fef630_29 (e : Evidence) :
    applyRule check_9caed8fef630_29 e = result check_9caed8fef630_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9caed8fef630_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9caed8fef630_29.response = .yes :=
  triggered_iff check_9caed8fef630_29 e
example : tests check_9caed8fef630_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
原文节选
第六十五条（节选）　养犬人违反本条例规定被公安机关给予没收犬只、吊销养犬登记证书处罚的，三年内不得再次申请养犬。
分句明示条件·完整前件与禁止分支
-/
def check_fe3a14d16910_65 : Rule :=
  ⟨"养犬人违反本条例规定被公安机关给予没收犬只、吊销养犬登记证书处罚的", "三年内不得再次申请养犬", .ban⟩
theorem rule_fe3a14d16910_65 (e : Evidence) :
    applyRule check_fe3a14d16910_65 e = result check_fe3a14d16910_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe3a14d16910_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe3a14d16910_65.response = .yes :=
  triggered_iff check_fe3a14d16910_65 e
example : tests check_fe3a14d16910_65 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
原文节选
第二十五条（节选）　用人单位拒绝提供或者逾期不能提供证据的，人社部门可以根据劳动者投诉时提供的材料及其他有关证据认定事实，责令用人单位限期支付；
分句明示条件·完整前件与可选分支
-/
def check_0827004afcca_25 : Rule :=
  ⟨"用人单位拒绝提供或者逾期不能提供证据的", "人社部门可以根据劳动者投诉时提供的材料及其他有关证据认定事实，责令用人单位限期支付", .option⟩
theorem rule_0827004afcca_25 (e : Evidence) :
    applyRule check_0827004afcca_25 e = result check_0827004afcca_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0827004afcca_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0827004afcca_25.response = .yes :=
  triggered_iff check_0827004afcca_25 e
example : tests check_0827004afcca_25 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第五十条（节选）　所有权人不明确且无使用人的，由市、县（市）人民政府确定保护责任人。
分句明示条件·完整前件与指定办理分支
-/
def check_826390397154_50 : Rule :=
  ⟨"所有权人不明确且无使用人的", "由市、县（市）人民政府确定保护责任人", .assignment⟩
theorem rule_826390397154_50 (e : Evidence) :
    applyRule check_826390397154_50 e = result check_826390397154_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_826390397154_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_826390397154_50.response = .yes :=
  triggered_iff check_826390397154_50 e
example : tests check_826390397154_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第五十一条（节选）　违反本条例第三十条第二款规定，乘客无票或者持无效票乘车的，由城市轨道交通经营单位按照线网最高票价补收票款；
分句明示条件·完整前件与指定办理分支
-/
def check_8bb90a4ad258_51 : Rule :=
  ⟨"违反本条例第三十条第二款规定，乘客无票或者持无效票乘车的", "由城市轨道交通经营单位按照线网最高票价补收票款", .assignment⟩
theorem rule_8bb90a4ad258_51 (e : Evidence) :
    applyRule check_8bb90a4ad258_51 e = result check_8bb90a4ad258_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8bb90a4ad258_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8bb90a4ad258_51.response = .yes :=
  triggered_iff check_8bb90a4ad258_51 e
example : tests check_8bb90a4ad258_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第十八条（节选）　城市道路建设工程未申报建管交接或者未完成建管交接的，由建设单位自行组织管理维护，并承担因维护不力造成的人身伤害、财产损失等责任。
分句明示条件·完整前件与指定办理分支
-/
def check_764f5b15458f_18 : Rule :=
  ⟨"城市道路建设工程未申报建管交接或者未完成建管交接的", "由建设单位自行组织管理维护，并承担因维护不力造成的人身伤害、财产损失等责任", .assignment⟩
theorem rule_764f5b15458f_18 (e : Evidence) :
    applyRule check_764f5b15458f_18 e = result check_764f5b15458f_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_764f5b15458f_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_764f5b15458f_18.response = .yes :=
  triggered_iff check_764f5b15458f_18 e
example : tests check_764f5b15458f_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第三十三条（节选）　不文明行为实施人对劝阻者进行侮辱、威胁、推搡或者阻碍执法人员依法执行职务的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_0f638236db51_33 : Rule :=
  ⟨"不文明行为实施人对劝阻者进行侮辱、威胁、推搡或者阻碍执法人员依法执行职务的", "由公安机关依法处理", .assignment⟩
theorem rule_0f638236db51_33 (e : Evidence) :
    applyRule check_0f638236db51_33 e = result check_0f638236db51_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f638236db51_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f638236db51_33.response = .yes :=
  triggered_iff check_0f638236db51_33 e
example : tests check_0f638236db51_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第十八条（节选）　教育、公安机关交通管理、交通运输、应急管理、市场监督管理等有关部门及其工作人员违反本条例规定，不依法履行校车安全管理职责或者滥用职权、玩忽职守、徇私舞弊的，由有权机关对直接负责的主管人员和其他直接责任人员依法予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_ed2472ebe6fb_18 : Rule :=
  ⟨"教育、公安机关交通管理、交通运输、应急管理、市场监督管理等有关部门及其工作人员违反本条例规定，不依法履行校车安全管理职责或者滥用职权、玩忽职守、徇私舞弊的", "由有权机关对直接负责的主管人员和其他直接责任人员依法予以处理", .assignment⟩
theorem rule_ed2472ebe6fb_18 (e : Evidence) :
    applyRule check_ed2472ebe6fb_18 e = result check_ed2472ebe6fb_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ed2472ebe6fb_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ed2472ebe6fb_18.response = .yes :=
  triggered_iff check_ed2472ebe6fb_18 e
example : tests check_ed2472ebe6fb_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第十四条（节选）　法律法规另有规定或者当事人有约定的，从其规定或者约定。
分句明示条件·完整前件与适用依据分支
-/
def check_7772e4cc1411_14 : Rule :=
  ⟨"法律法规另有规定或者当事人有约定的", "从其规定或者约定", .referral⟩
theorem rule_7772e4cc1411_14 (e : Evidence) :
    applyRule check_7772e4cc1411_14 e = result check_7772e4cc1411_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7772e4cc1411_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7772e4cc1411_14.response = .yes :=
  triggered_iff check_7772e4cc1411_14 e
example : tests check_7772e4cc1411_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第四十条（节选）　国家机关要求施工单位对政府投资项目垫资建设的，依照法律、行政法规和国家有关规定追究责任。
分句明示条件·完整前件与适用依据分支
-/
def check_94544702489d_40 : Rule :=
  ⟨"国家机关要求施工单位对政府投资项目垫资建设的", "依照法律、行政法规和国家有关规定追究责任", .referral⟩
theorem rule_94544702489d_40 (e : Evidence) :
    applyRule check_94544702489d_40 e = result check_94544702489d_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_94544702489d_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_94544702489d_40.response = .yes :=
  triggered_iff check_94544702489d_40 e
example : tests check_94544702489d_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
