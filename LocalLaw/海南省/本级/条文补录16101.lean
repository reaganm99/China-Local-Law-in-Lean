import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第三十六条（节选）　本规定没有设定处罚的，依照法律、行政法规和本省其他法规的有关规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_d858a1088755_36 : Rule :=
  ⟨"本规定没有设定处罚的", "依照法律、行政法规和本省其他法规的有关规定予以处罚", .referral⟩
theorem rule_d858a1088755_36 (e : Evidence) :
    applyRule check_d858a1088755_36 e = result check_d858a1088755_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d858a1088755_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d858a1088755_36.response = .yes :=
  triggered_iff check_d858a1088755_36 e
example : tests check_d858a1088755_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第二十四条（节选）　检验机构或者检验人员泄露被检验人的产品技术秘密或者商业秘密的，依照《中华人民共和国反不正当竞争法》的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_817c99c75cae_24 : Rule :=
  ⟨"检验机构或者检验人员泄露被检验人的产品技术秘密或者商业秘密的", "依照《中华人民共和国反不正当竞争法》的规定处罚", .referral⟩
theorem rule_817c99c75cae_24 (e : Evidence) :
    applyRule check_817c99c75cae_24 e = result check_817c99c75cae_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_817c99c75cae_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_817c99c75cae_24.response = .yes :=
  triggered_iff check_817c99c75cae_24 e
example : tests check_817c99c75cae_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第三十九条（节选）　公安机关面向特别优秀辅警招录人民警察的，按照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_1f63e24732fc_39 : Rule :=
  ⟨"公安机关面向特别优秀辅警招录人民警察的", "按照国家有关规定执行", .referral⟩
theorem rule_1f63e24732fc_39 (e : Evidence) :
    applyRule check_1f63e24732fc_39 e = result check_1f63e24732fc_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f63e24732fc_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f63e24732fc_39.response = .yes :=
  triggered_iff check_1f63e24732fc_39 e
example : tests check_1f63e24732fc_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第五十四条（节选）　违反本条例规定的行为，本条例未设定处罚但有关法律、法规已有处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_d41770e9370c_54 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚但有关法律、法规已有处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_d41770e9370c_54 (e : Evidence) :
    applyRule check_d41770e9370c_54 e = result check_d41770e9370c_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d41770e9370c_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d41770e9370c_54.response = .yes :=
  triggered_iff check_d41770e9370c_54 e
example : tests check_d41770e9370c_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第三十条（节选）　设立非营利性养老机构的，可按相关规定申请小额担保贷款，并享受财政贴息。
分句明示条件·完整前件与可选分支
-/
def check_0d894aa28dd8_30 : Rule :=
  ⟨"设立非营利性养老机构的", "可按相关规定申请小额担保贷款，并享受财政贴息", .option⟩
theorem rule_0d894aa28dd8_30 (e : Evidence) :
    applyRule check_0d894aa28dd8_30 e = result check_0d894aa28dd8_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d894aa28dd8_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d894aa28dd8_30.response = .yes :=
  triggered_iff check_0d894aa28dd8_30 e
example : tests check_0d894aa28dd8_30 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第四十三条（节选）　违反本条例规定的行为，本条例未设定处罚但有关法律、法规已有处罚规定的，依照有关法律、法规处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_0d894aa28dd8_43 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚但有关法律、法规已有处罚规定的", "依照有关法律、法规处罚", .referral⟩
theorem rule_0d894aa28dd8_43 (e : Evidence) :
    applyRule check_0d894aa28dd8_43 e = result check_0d894aa28dd8_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d894aa28dd8_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d894aa28dd8_43.response = .yes :=
  triggered_iff check_0d894aa28dd8_43 e
example : tests check_0d894aa28dd8_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十八条（节选）　列入大会议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
分句明示条件·完整前件与应办分支
-/
def check_f96c7ddec92d_28 : Rule :=
  ⟨"列入大会议程的地方性法规案，在交付表决前，提案人要求撤回的", "应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止", .duty⟩
theorem rule_f96c7ddec92d_28 (e : Evidence) :
    applyRule check_f96c7ddec92d_28 e = result check_f96c7ddec92d_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f96c7ddec92d_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f96c7ddec92d_28.response = .yes :=
  triggered_iff check_f96c7ddec92d_28 e
example : tests check_f96c7ddec92d_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第九条（节选）　华侨申请在本省定居，符合本省规定条件的，由县级以上侨务主管部门受理并核发华侨回国定居证明，公安机关依据华侨回国定居证明和其他需要交验的材料为申请人办理常住户口登记手续。
分句明示条件·完整前件与指定办理分支
-/
def check_ce186ae79d0c_9 : Rule :=
  ⟨"华侨申请在本省定居，符合本省规定条件的", "由县级以上侨务主管部门受理并核发华侨回国定居证明，公安机关依据华侨回国定居证明和其他需要交验的材料为申请人办理常住户口登记手续", .assignment⟩
theorem rule_ce186ae79d0c_9 (e : Evidence) :
    applyRule check_ce186ae79d0c_9 e = result check_ce186ae79d0c_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce186ae79d0c_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce186ae79d0c_9.response = .yes :=
  triggered_iff check_ce186ae79d0c_9 e
example : tests check_ce186ae79d0c_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第四十五条（节选）　违反规定的，按照国家有关法律、法规处理。
分句明示条件·完整前件与适用依据分支
-/
def check_062b51c15ee9_45 : Rule :=
  ⟨"违反规定的", "按照国家有关法律、法规处理", .referral⟩
theorem rule_062b51c15ee9_45 (e : Evidence) :
    applyRule check_062b51c15ee9_45 e = result check_062b51c15ee9_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_062b51c15ee9_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_062b51c15ee9_45.response = .yes :=
  triggered_iff check_062b51c15ee9_45 e
example : tests check_062b51c15ee9_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第五十九条（节选）　违反本条例规定的行为，本条例未设定处罚但其他法律法规已设定处罚规定的，依照有关法律法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_062b51c15ee9_59 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚但其他法律法规已设定处罚规定的", "依照有关法律法规的规定处罚", .referral⟩
theorem rule_062b51c15ee9_59 (e : Evidence) :
    applyRule check_062b51c15ee9_59 e = result check_062b51c15ee9_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_062b51c15ee9_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_062b51c15ee9_59.response = .yes :=
  triggered_iff check_062b51c15ee9_59 e
example : tests check_062b51c15ee9_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第五十一条（节选）　故意阻碍管理人员依法履行职责的，由公安机关依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_814bb514de71_51 : Rule :=
  ⟨"故意阻碍管理人员依法履行职责的", "由公安机关依法查处", .assignment⟩
theorem rule_814bb514de71_51 (e : Evidence) :
    applyRule check_814bb514de71_51 e = result check_814bb514de71_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_814bb514de71_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_814bb514de71_51.response = .yes :=
  triggered_iff check_814bb514de71_51 e
example : tests check_814bb514de71_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五十一条（节选）　医疗保障行政部门、医疗保障经办机构、医疗保险费征收机构或者其他有关行政部门及其工作人员泄露用人单位商业秘密的，依照国家有关法律、法规的规定追究法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_42f4603e0bfc_51 : Rule :=
  ⟨"医疗保障行政部门、医疗保障经办机构、医疗保险费征收机构或者其他有关行政部门及其工作人员泄露用人单位商业秘密的", "依照国家有关法律、法规的规定追究法律责任", .referral⟩
theorem rule_42f4603e0bfc_51 (e : Evidence) :
    applyRule check_42f4603e0bfc_51 e = result check_42f4603e0bfc_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42f4603e0bfc_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42f4603e0bfc_51.response = .yes :=
  triggered_iff check_42f4603e0bfc_51 e
example : tests check_42f4603e0bfc_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十六条（节选）　人大常委会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_2bb9efee1002_36 : Rule :=
  ⟨"人大常委会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_2bb9efee1002_36 (e : Evidence) :
    applyRule check_2bb9efee1002_36 e = result check_2bb9efee1002_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2bb9efee1002_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2bb9efee1002_36.response = .yes :=
  triggered_iff check_2bb9efee1002_36 e
example : tests check_2bb9efee1002_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第三十五条（节选）　用人单位单方解除职工劳动合同，事先未将理由通知工会，或者对工会的书面建议不予研究处理、不予书面答复的，工会可以提请县级以上人民政府劳动行政部门责令改正。
分句明示条件·完整前件与可选分支
-/
def check_b30070b3e33a_35 : Rule :=
  ⟨"用人单位单方解除职工劳动合同，事先未将理由通知工会，或者对工会的书面建议不予研究处理、不予书面答复的", "工会可以提请县级以上人民政府劳动行政部门责令改正", .option⟩
theorem rule_b30070b3e33a_35 (e : Evidence) :
    applyRule check_b30070b3e33a_35 e = result check_b30070b3e33a_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b30070b3e33a_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b30070b3e33a_35.response = .yes :=
  triggered_iff check_b30070b3e33a_35 e
example : tests check_b30070b3e33a_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第二十五条（节选）　在本办法施行前已经在禁止开垦二十五度以上的陡坡地和二十度以上直接面向水库集水区的荒坡地上开垦种植农作物的，应当按照国家有关规定退耕，并采取水土保持措施，防止水土流失。
分句明示条件·完整前件与应办分支
-/
def check_1a0fea2e80a9_25 : Rule :=
  ⟨"在本办法施行前已经在禁止开垦二十五度以上的陡坡地和二十度以上直接面向水库集水区的荒坡地上开垦种植农作物的", "应当按照国家有关规定退耕，并采取水土保持措施，防止水土流失", .duty⟩
theorem rule_1a0fea2e80a9_25 (e : Evidence) :
    applyRule check_1a0fea2e80a9_25 e = result check_1a0fea2e80a9_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a0fea2e80a9_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a0fea2e80a9_25.response = .yes :=
  triggered_iff check_1a0fea2e80a9_25 e
example : tests check_1a0fea2e80a9_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第三十五条（节选）　经营者对行政处罚决定不服的，可以依照国家法律、法规的规定，申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_f748abf5ed92_35 : Rule :=
  ⟨"经营者对行政处罚决定不服的", "可以依照国家法律、法规的规定，申请行政复议或者提起行政诉讼", .option⟩
theorem rule_f748abf5ed92_35 (e : Evidence) :
    applyRule check_f748abf5ed92_35 e = result check_f748abf5ed92_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f748abf5ed92_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f748abf5ed92_35.response = .yes :=
  triggered_iff check_f748abf5ed92_35 e
example : tests check_f748abf5ed92_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第四十三条（节选）　在道路上或者停车场发生交通事故，仅造成轻微财产损失，且基本事实清楚的，当事人应当在确保安全的情况下，对现场拍照或者标划车辆位置等方式固定证据后，将车辆移至不妨碍交通的安全地点，自行协商处理或者等候处理。
分句明示条件·完整前件与应办分支
-/
def check_e83476478a4d_43 : Rule :=
  ⟨"在道路上或者停车场发生交通事故，仅造成轻微财产损失，且基本事实清楚的", "当事人应当在确保安全的情况下，对现场拍照或者标划车辆位置等方式固定证据后，将车辆移至不妨碍交通的安全地点，自行协商处理或者等候处理", .duty⟩
theorem rule_e83476478a4d_43 (e : Evidence) :
    applyRule check_e83476478a4d_43 e = result check_e83476478a4d_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e83476478a4d_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e83476478a4d_43.response = .yes :=
  triggered_iff check_e83476478a4d_43 e
example : tests check_e83476478a4d_43 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第六十条（节选）　行人、乘车人、非机动车驾驶人违反道路交通安全法律、法规情节轻微，自愿接受教育协助维护交通秩序的，可以免于处罚。
分句明示条件·完整前件与可选分支
-/
def check_e83476478a4d_60 : Rule :=
  ⟨"行人、乘车人、非机动车驾驶人违反道路交通安全法律、法规情节轻微，自愿接受教育协助维护交通秩序的", "可以免于处罚", .option⟩
theorem rule_e83476478a4d_60 (e : Evidence) :
    applyRule check_e83476478a4d_60 e = result check_e83476478a4d_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e83476478a4d_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e83476478a4d_60.response = .yes :=
  triggered_iff check_e83476478a4d_60 e
example : tests check_e83476478a4d_60 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第八十一条（节选）　向公安机关交通管理部门下达或者变相下达罚款指标，将罚款数额与向公安机关交通管理部门拨付经费挂钩，或者以罚款数额作为交通安全管理考核标准的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评，并对负有责任的主管人员和其他直接责任人员，依法给予行政处分。
分句明示条件·完整前件与指定办理分支
-/
def check_e83476478a4d_81 : Rule :=
  ⟨"向公安机关交通管理部门下达或者变相下达罚款指标，将罚款数额与向公安机关交通管理部门拨付经费挂钩，或者以罚款数额作为交通安全管理考核标准的", "由本级人民政府或者上级人民政府有关部门责令改正，通报批评，并对负有责任的主管人员和其他直接责任人员，依法给予行政处分", .assignment⟩
theorem rule_e83476478a4d_81 (e : Evidence) :
    applyRule check_e83476478a4d_81 e = result check_e83476478a4d_81.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e83476478a4d_81.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e83476478a4d_81.response = .yes :=
  triggered_iff check_e83476478a4d_81 e
example : tests check_e83476478a4d_81 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文节选
第十七条（节选）　违反《中华人民共和国野生动物保护法》和本办法规定的行为，国家和本省规定已实施综合行政执法管理的，由省人民政府确定的执法机构或者市、县、自治县人民政府综合行政执法机构处理。
分句明示条件·完整前件与指定办理分支
-/
def check_a98e0f40762a_17 : Rule :=
  ⟨"违反《中华人民共和国野生动物保护法》和本办法规定的行为，国家和本省规定已实施综合行政执法管理的", "由省人民政府确定的执法机构或者市、县、自治县人民政府综合行政执法机构处理", .assignment⟩
theorem rule_a98e0f40762a_17 (e : Evidence) :
    applyRule check_a98e0f40762a_17 e = result check_a98e0f40762a_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a98e0f40762a_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a98e0f40762a_17.response = .yes :=
  triggered_iff check_a98e0f40762a_17 e
example : tests check_a98e0f40762a_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第四十三条（节选）　未完成本行政区域征兵任务，或者在征兵工作中出现严重失误的，由上一级人民政府或其监察部门追究该行政区域征兵工作主管领导人和直接责任人的行政责任。
分句明示条件·完整前件与指定办理分支
-/
def check_01ae8465a5f7_43 : Rule :=
  ⟨"未完成本行政区域征兵任务，或者在征兵工作中出现严重失误的", "由上一级人民政府或其监察部门追究该行政区域征兵工作主管领导人和直接责任人的行政责任", .assignment⟩
theorem rule_01ae8465a5f7_43 (e : Evidence) :
    applyRule check_01ae8465a5f7_43 e = result check_01ae8465a5f7_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01ae8465a5f7_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01ae8465a5f7_43.response = .yes :=
  triggered_iff check_01ae8465a5f7_43 e
example : tests check_01ae8465a5f7_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第四十五条（节选）　干扰、阻碍征兵工作人员执行公务的，按照《中华人民共和国治安管理处罚条例》处罚；
分句明示条件·完整前件与适用依据分支
-/
def check_01ae8465a5f7_45 : Rule :=
  ⟨"干扰、阻碍征兵工作人员执行公务的", "按照《中华人民共和国治安管理处罚条例》处罚", .referral⟩
theorem rule_01ae8465a5f7_45 (e : Evidence) :
    applyRule check_01ae8465a5f7_45 e = result check_01ae8465a5f7_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_01ae8465a5f7_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_01ae8465a5f7_45.response = .yes :=
  triggered_iff check_01ae8465a5f7_45 e
example : tests check_01ae8465a5f7_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第四十八条（节选）　违反本规定的行为，本规定未设定处罚规定，但有关法律、法规已有处罚规定的，依照有关法律、法规处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_1b2cdf90fd3b_48 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚规定，但有关法律、法规已有处罚规定的", "依照有关法律、法规处罚", .referral⟩
theorem rule_1b2cdf90fd3b_48 (e : Evidence) :
    applyRule check_1b2cdf90fd3b_48 e = result check_1b2cdf90fd3b_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b2cdf90fd3b_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b2cdf90fd3b_48.response = .yes :=
  triggered_iff check_1b2cdf90fd3b_48 e
example : tests check_1b2cdf90fd3b_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十八条（节选）　违反本条例第十五条规定，肢体残疾人驾驶或者乘坐的机动车以外的机动车占用公共停车场无障碍停车位，影响肢体残疾人使用的，县级以上人民政府公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
分句明示条件·完整前件与可选分支
-/
def check_a5a87b670d7f_28 : Rule :=
  ⟨"违反本条例第十五条规定，肢体残疾人驾驶或者乘坐的机动车以外的机动车占用公共停车场无障碍停车位，影响肢体残疾人使用的", "县级以上人民政府公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离", .option⟩
theorem rule_a5a87b670d7f_28 (e : Evidence) :
    applyRule check_a5a87b670d7f_28 e = result check_a5a87b670d7f_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5a87b670d7f_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5a87b670d7f_28.response = .yes :=
  triggered_iff check_a5a87b670d7f_28 e
example : tests check_a5a87b670d7f_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十四条（节选）　违反本条例第十三条规定，谎报、故意夸大险情或者发现误报后未采取措施消除影响的，由此发生的海上搜救费用应当由当事人承担；
分句明示条件·完整前件与应办分支
-/
def check_40a5c8f5e54a_44 : Rule :=
  ⟨"违反本条例第十三条规定，谎报、故意夸大险情或者发现误报后未采取措施消除影响的", "由此发生的海上搜救费用应当由当事人承担", .duty⟩
theorem rule_40a5c8f5e54a_44 (e : Evidence) :
    applyRule check_40a5c8f5e54a_44 e = result check_40a5c8f5e54a_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40a5c8f5e54a_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40a5c8f5e54a_44.response = .yes :=
  triggered_iff check_40a5c8f5e54a_44 e
example : tests check_40a5c8f5e54a_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四十六条（节选）　违反本条例规定的行为，本条例未设定处罚但国家有关法律、法规已有处罚规定的，依照国家有关法律、法规的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_40a5c8f5e54a_46 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚但国家有关法律、法规已有处罚规定的", "依照国家有关法律、法规的规定予以处罚", .referral⟩
theorem rule_40a5c8f5e54a_46 (e : Evidence) :
    applyRule check_40a5c8f5e54a_46 e = result check_40a5c8f5e54a_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40a5c8f5e54a_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40a5c8f5e54a_46.response = .yes :=
  triggered_iff check_40a5c8f5e54a_46 e
example : tests check_40a5c8f5e54a_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第三十九条（节选）　对违反本条例的行为，负有监督管理职责的有关部门未依法处理的，同级爱卫会有权建议该部门依法处理；
分句明示条件·完整前件与行权分支
-/
def check_1e8dbf9f5a46_39 : Rule :=
  ⟨"对违反本条例的行为，负有监督管理职责的有关部门未依法处理的", "同级爱卫会有权建议该部门依法处理", .right⟩
theorem rule_1e8dbf9f5a46_39 (e : Evidence) :
    applyRule check_1e8dbf9f5a46_39 e = result check_1e8dbf9f5a46_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e8dbf9f5a46_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e8dbf9f5a46_39.response = .yes :=
  triggered_iff check_1e8dbf9f5a46_39 e
example : tests check_1e8dbf9f5a46_39 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第四十一条（节选）　违反本条例的行为，本条例未设定处罚但其他法律法规已设定处罚规定的，依照有关法律法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_1e8dbf9f5a46_41 : Rule :=
  ⟨"违反本条例的行为，本条例未设定处罚但其他法律法规已设定处罚规定的", "依照有关法律法规的规定处罚", .referral⟩
theorem rule_1e8dbf9f5a46_41 (e : Evidence) :
    applyRule check_1e8dbf9f5a46_41 e = result check_1e8dbf9f5a46_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e8dbf9f5a46_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e8dbf9f5a46_41.response = .yes :=
  triggered_iff check_1e8dbf9f5a46_41 e
example : tests check_1e8dbf9f5a46_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第十六条（节选）　以协议方式出让探矿权的，受让人履行合同约定的取得探矿权应当履行的义务后，省人民政府自然资源主管部门予以登记，颁发勘查许可证。
分句明示条件·完整前件与应办分支
-/
def check_06c0be1e6aae_16 : Rule :=
  ⟨"以协议方式出让探矿权的", "受让人履行合同约定的取得探矿权应当履行的义务后，省人民政府自然资源主管部门予以登记，颁发勘查许可证", .duty⟩
theorem rule_06c0be1e6aae_16 (e : Evidence) :
    applyRule check_06c0be1e6aae_16 e = result check_06c0be1e6aae_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_06c0be1e6aae_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_06c0be1e6aae_16.response = .yes :=
  triggered_iff check_06c0be1e6aae_16 e
example : tests check_06c0be1e6aae_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第七十九条（节选）　违反本条例规定的行为，本条例未设定处罚但其他法律、法规已设定处罚规定的，依照有关法律、法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_06c0be1e6aae_79 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚但其他法律、法规已设定处罚规定的", "依照有关法律、法规的规定处罚", .referral⟩
theorem rule_06c0be1e6aae_79 (e : Evidence) :
    applyRule check_06c0be1e6aae_79 e = result check_06c0be1e6aae_79.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_06c0be1e6aae_79.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_06c0be1e6aae_79.response = .yes :=
  triggered_iff check_06c0be1e6aae_79 e
example : tests check_06c0be1e6aae_79 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第二十四条（节选）　违反本规定的行为，本规定未设定处罚但其他法律法规已设定处罚规定的，依照有关法律法规的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_81c924884f23_24 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚但其他法律法规已设定处罚规定的", "依照有关法律法规的规定处罚", .referral⟩
theorem rule_81c924884f23_24 (e : Evidence) :
    applyRule check_81c924884f23_24 e = result check_81c924884f23_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_81c924884f23_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_81c924884f23_24.response = .yes :=
  triggered_iff check_81c924884f23_24 e
example : tests check_81c924884f23_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十四条（节选）　当事人对检定、计量结果有异议的，可向当地计量行政部门申请复检。
分句明示条件·完整前件与可选分支
-/
def check_80853f44d315_14 : Rule :=
  ⟨"当事人对检定、计量结果有异议的", "可向当地计量行政部门申请复检", .option⟩
theorem rule_80853f44d315_14 (e : Evidence) :
    applyRule check_80853f44d315_14 e = result check_80853f44d315_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80853f44d315_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80853f44d315_14.response = .yes :=
  triggered_iff check_80853f44d315_14 e
example : tests check_80853f44d315_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四十四条（节选）　对仲裁裁决不服的，可依法向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_c4ae13643224_44 : Rule :=
  ⟨"对仲裁裁决不服的", "可依法向人民法院提起诉讼", .option⟩
theorem rule_c4ae13643224_44 (e : Evidence) :
    applyRule check_c4ae13643224_44 e = result check_c4ae13643224_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4ae13643224_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4ae13643224_44.response = .yes :=
  triggered_iff check_c4ae13643224_44 e
example : tests check_c4ae13643224_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四十八条（节选）　用人单位违反本条例第十七条规定，以调动工作岗位、免除职务、降低待遇等方式对职工协商代表进行打击报复的，劳动行政部门应当责令用人单位限期改正，恢复其工作和职务、待遇；
分句明示条件·完整前件与应办分支
-/
def check_c4ae13643224_48 : Rule :=
  ⟨"用人单位违反本条例第十七条规定，以调动工作岗位、免除职务、降低待遇等方式对职工协商代表进行打击报复的", "劳动行政部门应当责令用人单位限期改正，恢复其工作和职务、待遇", .duty⟩
theorem rule_c4ae13643224_48 (e : Evidence) :
    applyRule check_c4ae13643224_48 e = result check_c4ae13643224_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4ae13643224_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4ae13643224_48.response = .yes :=
  triggered_iff check_c4ae13643224_48 e
example : tests check_c4ae13643224_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
