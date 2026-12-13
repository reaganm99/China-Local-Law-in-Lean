import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第三十八条（节选）　列入常务委员会会议议程审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_16dfab14d359_38 : Rule :=
  ⟨"列入常务委员会会议议程审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的", "由主任会议向常务委员会报告，该地方性法规案终止审议", .assignment⟩
theorem rule_16dfab14d359_38 (e : Evidence) :
    applyRule check_16dfab14d359_38 e = result check_16dfab14d359_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16dfab14d359_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16dfab14d359_38.response = .yes :=
  triggered_iff check_16dfab14d359_38 e
example : tests check_16dfab14d359_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十四条（节选）　职工董事、职工监事违背职工（代表）大会决议的，由职工（代表）大会予以警告或者依照民主程序罢免其职务。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_7cbb41a6faf5_24 : Rule :=
  ⟨"职工董事、职工监事违背职工（代表）大会决议的", "由职工（代表）大会予以警告或者依照民主程序罢免其职务", .assignment⟩
theorem rule_7cbb41a6faf5_24 (e : Evidence) :
    applyRule check_7cbb41a6faf5_24 e = result check_7cbb41a6faf5_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cbb41a6faf5_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cbb41a6faf5_24.response = .yes :=
  triggered_iff check_7cbb41a6faf5_24 e
example : tests check_7cbb41a6faf5_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第十条（节选）　救治见义勇为人员的医疗费用，本人参加工伤保险的，由工伤保险机构支付；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_2cb6c1df2582_10 : Rule :=
  ⟨"救治见义勇为人员的医疗费用，本人参加工伤保险的", "由工伤保险机构支付", .assignment⟩
theorem rule_2cb6c1df2582_10 (e : Evidence) :
    applyRule check_2cb6c1df2582_10 e = result check_2cb6c1df2582_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2cb6c1df2582_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2cb6c1df2582_10.response = .yes :=
  triggered_iff check_2cb6c1df2582_10 e
example : tests check_2cb6c1df2582_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第二十七条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_488d2070ba75_27 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关予以处罚", .assignment⟩
theorem rule_488d2070ba75_27 (e : Evidence) :
    applyRule check_488d2070ba75_27 e = result check_488d2070ba75_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_488d2070ba75_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_488d2070ba75_27.response = .yes :=
  triggered_iff check_488d2070ba75_27 e
example : tests check_488d2070ba75_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第五十三条（节选）　城乡规划主管部门对依法立案查处的违法建设项目，在其立案查处后至行政处罚执行完毕前，不得办理任何规划手续。
条件或办理时点对应的完整前件与禁止分支
-/
def check_a3a759068a4b_53 : Rule :=
  ⟨"城乡规划主管部门对依法立案查处的违法建设项目，在其立案查处后至行政处罚执行完毕前", "不得办理任何规划手续", .ban⟩
theorem rule_a3a759068a4b_53 (e : Evidence) :
    applyRule check_a3a759068a4b_53 e = result check_a3a759068a4b_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3a759068a4b_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3a759068a4b_53.response = .yes :=
  triggered_iff check_a3a759068a4b_53 e
example : tests check_a3a759068a4b_53 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第六十条（节选）　情节严重的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_cbeff2c52096_60 : Rule :=
  ⟨"情节严重的", "由公安机关依法处理", .assignment⟩
theorem rule_cbeff2c52096_60 (e : Evidence) :
    applyRule check_cbeff2c52096_60 e = result check_cbeff2c52096_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cbeff2c52096_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cbeff2c52096_60.response = .yes :=
  triggered_iff check_cbeff2c52096_60 e
example : tests check_cbeff2c52096_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6973e158e
原文节选
第三十九条（节选）　燃气事故发生后，由市、县（市）人民政府或者委托的有关部门勘查事故现场，调查取证，确定事故原因和责任，并提出相应的处理意见。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_615ac503356b_39 : Rule :=
  ⟨"燃气事故发生后", "由市、县（市）人民政府或者委托的有关部门勘查事故现场，调查取证，确定事故原因和责任，并提出相应的处理意见", .assignment⟩
theorem rule_615ac503356b_39 (e : Evidence) :
    applyRule check_615ac503356b_39 e = result check_615ac503356b_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_615ac503356b_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_615ac503356b_39.response = .yes :=
  triggered_iff check_615ac503356b_39 e
example : tests check_615ac503356b_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二十三条（节选）　未履行代扣义务的，由扣缴义务人缴纳应代扣的矿产资源补偿费。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5a6081d19124_23 : Rule :=
  ⟨"未履行代扣义务的", "由扣缴义务人缴纳应代扣的矿产资源补偿费", .assignment⟩
theorem rule_5a6081d19124_23 (e : Evidence) :
    applyRule check_5a6081d19124_23 e = result check_5a6081d19124_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a6081d19124_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a6081d19124_23.response = .yes :=
  triggered_iff check_5a6081d19124_23 e
example : tests check_5a6081d19124_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第二十一条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_9c37f08165b3_21 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法处理", .assignment⟩
theorem rule_9c37f08165b3_21 (e : Evidence) :
    applyRule check_9c37f08165b3_21 e = result check_9c37f08165b3_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c37f08165b3_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c37f08165b3_21.response = .yes :=
  triggered_iff check_9c37f08165b3_21 e
example : tests check_9c37f08165b3_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第四十九条（节选）　违反第二款规定，擅自施划停车泊位的，由公安机关交通管理部门处以五百元罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1a070ede4f66_49 : Rule :=
  ⟨"违反第二款规定，擅自施划停车泊位的", "由公安机关交通管理部门处以五百元罚款", .assignment⟩
theorem rule_1a070ede4f66_49 (e : Evidence) :
    applyRule check_1a070ede4f66_49 e = result check_1a070ede4f66_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a070ede4f66_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a070ede4f66_49.response = .yes :=
  triggered_iff check_1a070ede4f66_49 e
example : tests check_1a070ede4f66_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市集中供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93583b46b72
原文节选
第四十八条（节选）　违反本条例第三十三条第二款规定，有关单位和个人损坏或者擅自改装、拆除、迁移公共供热设施或者安全警示标志的，由供热行政主管部门责令恢复原状、赔偿损失，对单位处一万元以上五万元以下罚款，对个人处五百元以上五千元以下罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1a591a385af0_48 : Rule :=
  ⟨"违反本条例第三十三条第二款规定，有关单位和个人损坏或者擅自改装、拆除、迁移公共供热设施或者安全警示标志的", "由供热行政主管部门责令恢复原状、赔偿损失，对单位处一万元以上五万元以下罚款，对个人处五百元以上五千元以下罚款", .assignment⟩
theorem rule_1a591a385af0_48 (e : Evidence) :
    applyRule check_1a591a385af0_48 e = result check_1a591a385af0_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1a591a385af0_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1a591a385af0_48.response = .yes :=
  triggered_iff check_1a591a385af0_48 e
example : tests check_1a591a385af0_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
