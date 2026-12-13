import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818df2759a4
原文节选
第四十八条（节选）　养犬人违反本条例规定，被没收犬只的，由公安机关注销养犬登记证，并在三年内不予其办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_9646b249413f_48 : Rule :=
  ⟨"养犬人违反本条例规定，被没收犬只的", "由公安机关注销养犬登记证，并在三年内不予其办理养犬登记", .exclusion⟩
theorem rule_9646b249413f_48 (e : Evidence) :
    applyRule check_9646b249413f_48 e = result check_9646b249413f_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9646b249413f_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9646b249413f_48.response = .yes :=
  triggered_iff check_9646b249413f_48 e
example : tests check_9646b249413f_48 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第四十四条（节选）　当事人对行政处罚决定不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_0f9b0e745a36_44 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼", .option⟩
theorem rule_0f9b0e745a36_44 (e : Evidence) :
    applyRule check_0f9b0e745a36_44 e = result check_0f9b0e745a36_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0f9b0e745a36_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0f9b0e745a36_44.response = .yes :=
  triggered_iff check_0f9b0e745a36_44 e
example : tests check_0f9b0e745a36_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bb7065ce2
原文节选
第三十六条（节选）　违反本条例规定，建筑垃圾运输车辆未加装车牌号识别灯，故意遮挡、污损车牌号识别灯或者不按照规定使用车牌号识别灯的，由公安机关交通管理部门按照故意遮挡、污损或者不按照规定安装机动车号牌的规定处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_d6e0ab594e11_36 : Rule :=
  ⟨"违反本条例规定，建筑垃圾运输车辆未加装车牌号识别灯，故意遮挡、污损车牌号识别灯或者不按照规定使用车牌号识别灯的", "由公安机关交通管理部门按照故意遮挡、污损或者不按照规定安装机动车号牌的规定处罚", .assignment⟩
theorem rule_d6e0ab594e11_36 (e : Evidence) :
    applyRule check_d6e0ab594e11_36 e = result check_d6e0ab594e11_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6e0ab594e11_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6e0ab594e11_36.response = .yes :=
  triggered_iff check_d6e0ab594e11_36 e
example : tests check_d6e0ab594e11_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第五十二条（节选）　本条例规定的行政处罚事项属于城市管理相对集中行政处罚权范围的，按照有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_40c423ded152_52 : Rule :=
  ⟨"本条例规定的行政处罚事项属于城市管理相对集中行政处罚权范围的", "按照有关规定执行", .referral⟩
theorem rule_40c423ded152_52 (e : Evidence) :
    applyRule check_40c423ded152_52 e = result check_40c423ded152_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40c423ded152_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40c423ded152_52.response = .yes :=
  triggered_iff check_40c423ded152_52 e
example : tests check_40c423ded152_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128756498334d
原文节选
第三十条（节选）　退出现役的七级至十级残疾军人旧伤复发的医疗费用，已经参加工伤保险的，由工伤保险基金支付；
分句明示条件·完整前件与指定办理分支
-/
def check_608bec242744_30 : Rule :=
  ⟨"退出现役的七级至十级残疾军人旧伤复发的医疗费用，已经参加工伤保险的", "由工伤保险基金支付", .assignment⟩
theorem rule_608bec242744_30 (e : Evidence) :
    applyRule check_608bec242744_30 e = result check_608bec242744_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_608bec242744_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_608bec242744_30.response = .yes :=
  triggered_iff check_608bec242744_30 e
example : tests check_608bec242744_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01673438ce2216b0
原文节选
第四十四条（节选）　对制止、劝阻不文明行为的公民进行辱骂、威胁、推搡或者公然侮辱的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_ba6bf778f9ca_44 : Rule :=
  ⟨"对制止、劝阻不文明行为的公民进行辱骂、威胁、推搡或者公然侮辱的", "由公安机关按照《中华人民共和国治安管理处罚法》的有关规定予以处罚", .assignment⟩
theorem rule_ba6bf778f9ca_44 (e : Evidence) :
    applyRule check_ba6bf778f9ca_44 e = result check_ba6bf778f9ca_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba6bf778f9ca_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba6bf778f9ca_44.response = .yes :=
  triggered_iff check_ba6bf778f9ca_44 e
example : tests check_ba6bf778f9ca_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第四十八条（节选）　本条例中涉及到殡葬收费的，按价格部门核准的项目和标准执行。
分句明示条件·完整前件与适用依据分支
-/
def check_0929beb286f5_48 : Rule :=
  ⟨"本条例中涉及到殡葬收费的", "按价格部门核准的项目和标准执行", .referral⟩
theorem rule_0929beb286f5_48 (e : Evidence) :
    applyRule check_0929beb286f5_48 e = result check_0929beb286f5_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0929beb286f5_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0929beb286f5_48.response = .yes :=
  triggered_iff check_0929beb286f5_48 e
example : tests check_0929beb286f5_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第三十七条（节选）　在燃气设施保护范围内，禁止从事危及燃气设施安全的活动，有关单位从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的，应当提前与燃气经营企业共同制定燃气设施保护方案，签订保护协议，采取相应的安全保护措施。
分句明示条件·完整前件与应办分支
-/
def check_dfc427545f59_37 : Rule :=
  ⟨"在燃气设施保护范围内，禁止从事危及燃气设施安全的活动，有关单位从事敷设管道、打桩、顶进、挖掘、钻探、堆土、基坑降水等可能影响燃气设施安全活动的", "应当提前与燃气经营企业共同制定燃气设施保护方案，签订保护协议，采取相应的安全保护措施", .duty⟩
theorem rule_dfc427545f59_37 (e : Evidence) :
    applyRule check_dfc427545f59_37 e = result check_dfc427545f59_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dfc427545f59_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dfc427545f59_37.response = .yes :=
  triggered_iff check_dfc427545f59_37 e
example : tests check_dfc427545f59_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287d57553886
原文节选
第四十四条（节选）　发生燃气安全事故的，由市、县（区）人民政府组织燃气主管部门和安全生产监督、公安等部门依法进行调查处理。
分句明示条件·完整前件与指定办理分支
-/
def check_dfc427545f59_44 : Rule :=
  ⟨"发生燃气安全事故的", "由市、县（区）人民政府组织燃气主管部门和安全生产监督、公安等部门依法进行调查处理", .assignment⟩
theorem rule_dfc427545f59_44 (e : Evidence) :
    applyRule check_dfc427545f59_44 e = result check_dfc427545f59_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dfc427545f59_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dfc427545f59_44.response = .yes :=
  triggered_iff check_dfc427545f59_44 e
example : tests check_dfc427545f59_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第五十五条（节选）　违反本条例第三十四条第一项至第五项、第四十五条规定的，轨道交通经营单位有权对行为人进行劝阻和制止；
分句明示条件·完整前件与行权分支
-/
def check_28c96519ed73_55 : Rule :=
  ⟨"违反本条例第三十四条第一项至第五项、第四十五条规定的", "轨道交通经营单位有权对行为人进行劝阻和制止", .right⟩
theorem rule_28c96519ed73_55 (e : Evidence) :
    applyRule check_28c96519ed73_55 e = result check_28c96519ed73_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_28c96519ed73_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_28c96519ed73_55.response = .yes :=
  triggered_iff check_28c96519ed73_55 e
example : tests check_28c96519ed73_55 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
