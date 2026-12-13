import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第三十二条（节选）　当事人在调解过程中，辱骂、殴打对方当事人，或者有其他干扰、阻挠人民调解工作行为的，由人民调解委员会予以批评教育；
分句明示条件·完整前件与指定办理分支
-/
def check_619a5241e8c3_32 : Rule :=
  ⟨"当事人在调解过程中，辱骂、殴打对方当事人，或者有其他干扰、阻挠人民调解工作行为的", "由人民调解委员会予以批评教育", .assignment⟩
theorem rule_619a5241e8c3_32 (e : Evidence) :
    applyRule check_619a5241e8c3_32 e = result check_619a5241e8c3_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_619a5241e8c3_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_619a5241e8c3_32.response = .yes :=
  triggered_iff check_619a5241e8c3_32 e
example : tests check_619a5241e8c3_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第二十五条（节选）　履带车、铁轮车或者超重、超高、超长车辆确需通过城市道路和桥涵的，应当经市政设施管理部门同意，采取必要的保护措施后，按照公安交通管理部门指定的时间、路线行驶。
分句明示条件·完整前件与应办分支
-/
def check_4af20b95db40_25 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长车辆确需通过城市道路和桥涵的", "应当经市政设施管理部门同意，采取必要的保护措施后，按照公安交通管理部门指定的时间、路线行驶", .duty⟩
theorem rule_4af20b95db40_25 (e : Evidence) :
    applyRule check_4af20b95db40_25 e = result check_4af20b95db40_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4af20b95db40_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4af20b95db40_25.response = .yes :=
  triggered_iff check_4af20b95db40_25 e
example : tests check_4af20b95db40_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第二十五条（节选）　电梯的维修、更新或者改造不需要通过技术手段进行安全评估的，市场监管部门应当出具核实意见；
分句明示条件·完整前件与应办分支
-/
def check_cc57744a5e67_25 : Rule :=
  ⟨"电梯的维修、更新或者改造不需要通过技术手段进行安全评估的", "市场监管部门应当出具核实意见", .duty⟩
theorem rule_cc57744a5e67_25 (e : Evidence) :
    applyRule check_cc57744a5e67_25 e = result check_cc57744a5e67_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cc57744a5e67_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cc57744a5e67_25.response = .yes :=
  triggered_iff check_cc57744a5e67_25 e
example : tests check_cc57744a5e67_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第二十一条（节选）　在对不文明行为的整治中，需要实施行政处罚的，由相关执法部门依照法律、法规的规定执行。
分句明示条件·完整前件与指定办理分支
-/
def check_25bb6aea62f4_21 : Rule :=
  ⟨"在对不文明行为的整治中，需要实施行政处罚的", "由相关执法部门依照法律、法规的规定执行", .assignment⟩
theorem rule_25bb6aea62f4_21 (e : Evidence) :
    applyRule check_25bb6aea62f4_21 e = result check_25bb6aea62f4_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25bb6aea62f4_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25bb6aea62f4_21.response = .yes :=
  triggered_iff check_25bb6aea62f4_21 e
example : tests check_25bb6aea62f4_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第二十三条（节选）　本规定中的有关补助、奖励等标准，国家和省没有规定，或者国家和省虽有规定但本市需要提高标准的，由残疾人联合会会同有关主管部门拟定，报同级人民政府批准后公布。
分句明示条件·完整前件与指定办理分支
-/
def check_064d3b7bbd89_23 : Rule :=
  ⟨"本规定中的有关补助、奖励等标准，国家和省没有规定，或者国家和省虽有规定但本市需要提高标准的", "由残疾人联合会会同有关主管部门拟定，报同级人民政府批准后公布", .assignment⟩
theorem rule_064d3b7bbd89_23 (e : Evidence) :
    applyRule check_064d3b7bbd89_23 e = result check_064d3b7bbd89_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_064d3b7bbd89_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_064d3b7bbd89_23.response = .yes :=
  triggered_iff check_064d3b7bbd89_23 e
example : tests check_064d3b7bbd89_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第二十二条（节选）　户籍所在地与现居住地不一致，并且在现居住地有固定住所、连续居住6个月以上的，由现居住地公安机关进行管控，户籍所在地公安机关予以配合。
分句明示条件·完整前件与指定办理分支
-/
def check_454554ce01c4_22 : Rule :=
  ⟨"户籍所在地与现居住地不一致，并且在现居住地有固定住所、连续居住6个月以上的", "由现居住地公安机关进行管控，户籍所在地公安机关予以配合", .assignment⟩
theorem rule_454554ce01c4_22 (e : Evidence) :
    applyRule check_454554ce01c4_22 e = result check_454554ce01c4_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_454554ce01c4_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_454554ce01c4_22.response = .yes :=
  triggered_iff check_454554ce01c4_22 e
example : tests check_454554ce01c4_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第四十九条（节选）　国家机关、有关单位、机构和个人骗取扶持资金、社会保险补贴、培训资金等，尚不构成犯罪的，由有关部门追回资金，并且依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_454554ce01c4_49 : Rule :=
  ⟨"国家机关、有关单位、机构和个人骗取扶持资金、社会保险补贴、培训资金等，尚不构成犯罪的", "由有关部门追回资金，并且依法处理", .assignment⟩
theorem rule_454554ce01c4_49 (e : Evidence) :
    applyRule check_454554ce01c4_49 e = result check_454554ce01c4_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_454554ce01c4_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_454554ce01c4_49.response = .yes :=
  triggered_iff check_454554ce01c4_49 e
example : tests check_454554ce01c4_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第十三条（节选）　综合行政执法部门对违法建设作出责令停止建设或者限期拆除决定后，当事人不停止建设或者逾期不拆除的，由同级人民政府统一责成或者一案一责成综合行政执法部门按照执法权限，依法采取查封施工现场、强制拆除等措施。
分句明示条件·完整前件与指定办理分支
-/
def check_00a22f5ba829_13 : Rule :=
  ⟨"综合行政执法部门对违法建设作出责令停止建设或者限期拆除决定后，当事人不停止建设或者逾期不拆除的", "由同级人民政府统一责成或者一案一责成综合行政执法部门按照执法权限，依法采取查封施工现场、强制拆除等措施", .assignment⟩
theorem rule_00a22f5ba829_13 (e : Evidence) :
    applyRule check_00a22f5ba829_13 e = result check_00a22f5ba829_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_00a22f5ba829_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_00a22f5ba829_13.response = .yes :=
  triggered_iff check_00a22f5ba829_13 e
example : tests check_00a22f5ba829_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第三十一条（节选）　管委会、其他有关主管部门及其工作人员在履行职责中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，由上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_61a23c41406f_31 : Rule :=
  ⟨"管委会、其他有关主管部门及其工作人员在履行职责中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "由上级主管机关或者监察机关对直接负责的主管人员和其他直接责任人员依法处理", .assignment⟩
theorem rule_61a23c41406f_31 (e : Evidence) :
    applyRule check_61a23c41406f_31 e = result check_61a23c41406f_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_61a23c41406f_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_61a23c41406f_31.response = .yes :=
  triggered_iff check_61a23c41406f_31 e
example : tests check_61a23c41406f_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
