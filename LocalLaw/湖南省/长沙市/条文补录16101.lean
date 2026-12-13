import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第二十条（节选）　当事人对行政处罚决定不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_9723e4b8a9b8_20 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼", .option⟩
theorem rule_9723e4b8a9b8_20 (e : Evidence) :
    applyRule check_9723e4b8a9b8_20 e = result check_9723e4b8a9b8_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9723e4b8a9b8_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9723e4b8a9b8_20.response = .yes :=
  triggered_iff check_9723e4b8a9b8_20 e
example : tests check_9723e4b8a9b8_20 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的，适用特别规定；
分句明示条件·完整前件与适用依据分支
-/
def check_d3f3ca786257_52 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规之间，特别规定与一般规定不一致的", "适用特别规定", .referral⟩
theorem rule_d3f3ca786257_52 (e : Evidence) :
    applyRule check_d3f3ca786257_52 e = result check_d3f3ca786257_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3f3ca786257_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3f3ca786257_52.response = .yes :=
  triggered_iff check_d3f3ca786257_52 e
example : tests check_d3f3ca786257_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
原文节选
第二十七条（节选）　会展业主管部门发现会展活动各方主体存在违反本条例规定行为的，可以会同市场监督管理、公安等部门约谈有关单位主要负责人，要求其采取有效措施予以整改。
分句明示条件·完整前件与可选分支
-/
def check_3f2aa6336533_27 : Rule :=
  ⟨"会展业主管部门发现会展活动各方主体存在违反本条例规定行为的", "可以会同市场监督管理、公安等部门约谈有关单位主要负责人，要求其采取有效措施予以整改", .option⟩
theorem rule_3f2aa6336533_27 (e : Evidence) :
    applyRule check_3f2aa6336533_27 e = result check_3f2aa6336533_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f2aa6336533_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f2aa6336533_27.response = .yes :=
  triggered_iff check_3f2aa6336533_27 e
example : tests check_3f2aa6336533_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
原文节选
第二十七条（节选）　职工死亡或者被宣告死亡的，职工的继承人、受遗赠人可以提取职工住房公积金账户内的存储余额；
分句明示条件·完整前件与可选分支
-/
def check_1d3b17c1168b_27 : Rule :=
  ⟨"职工死亡或者被宣告死亡的", "职工的继承人、受遗赠人可以提取职工住房公积金账户内的存储余额", .option⟩
theorem rule_1d3b17c1168b_27 (e : Evidence) :
    applyRule check_1d3b17c1168b_27 e = result check_1d3b17c1168b_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d3b17c1168b_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d3b17c1168b_27.response = .yes :=
  triggered_iff check_1d3b17c1168b_27 e
example : tests check_1d3b17c1168b_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第二十四条（节选）　当事人对行政处罚决定不服的，可依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定申请复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_6a80de6dc6a8_24 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定申请复议或提起行政诉讼", .option⟩
theorem rule_6a80de6dc6a8_24 (e : Evidence) :
    applyRule check_6a80de6dc6a8_24 e = result check_6a80de6dc6a8_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a80de6dc6a8_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a80de6dc6a8_24.response = .yes :=
  triggered_iff check_6a80de6dc6a8_24 e
example : tests check_6a80de6dc6a8_24 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
原文节选
第十三条（节选）　在城市桥梁、隧道安全保护区范围内架（铺）设、迁改、维护管线的，按照本条例第十条执行。
分句明示条件·完整前件与适用依据分支
-/
def check_96d06283357f_13 : Rule :=
  ⟨"在城市桥梁、隧道安全保护区范围内架（铺）设、迁改、维护管线的", "按照本条例第十条执行", .referral⟩
theorem rule_96d06283357f_13 (e : Evidence) :
    applyRule check_96d06283357f_13 e = result check_96d06283357f_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96d06283357f_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96d06283357f_13.response = .yes :=
  triggered_iff check_96d06283357f_13 e
example : tests check_96d06283357f_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
原文节选
第十八条（节选）　电动车、电动自行车驾驶人未达到驾驶年龄的，由公安机关交通管理部门责令停止驾驶，处以五十元罚款，并通知其监护人接车。
分句明示条件·完整前件与指定办理分支
-/
def check_35bf5e19674b_18 : Rule :=
  ⟨"电动车、电动自行车驾驶人未达到驾驶年龄的", "由公安机关交通管理部门责令停止驾驶，处以五十元罚款，并通知其监护人接车", .assignment⟩
theorem rule_35bf5e19674b_18 (e : Evidence) :
    applyRule check_35bf5e19674b_18 e = result check_35bf5e19674b_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35bf5e19674b_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35bf5e19674b_18.response = .yes :=
  triggered_iff check_35bf5e19674b_18 e
example : tests check_35bf5e19674b_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第三十八条（节选）　对不文明行为的劝阻人、举报人进行侮辱、殴打，违反治安管理规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_e183ce488332_38 : Rule :=
  ⟨"对不文明行为的劝阻人、举报人进行侮辱、殴打，违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_e183ce488332_38 (e : Evidence) :
    applyRule check_e183ce488332_38 e = result check_e183ce488332_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e183ce488332_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e183ce488332_38.response = .yes :=
  triggered_iff check_e183ce488332_38 e
example : tests check_e183ce488332_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十六条（节选）　自动驾驶汽车发生道路交通安全违法行为，属于驾驶人或者安全员操作责任的，由公安机关交通管理部门依法对驾驶人或者安全员进行处理；
分句明示条件·完整前件与指定办理分支
-/
def check_4f34282a3343_26 : Rule :=
  ⟨"自动驾驶汽车发生道路交通安全违法行为，属于驾驶人或者安全员操作责任的", "由公安机关交通管理部门依法对驾驶人或者安全员进行处理", .assignment⟩
theorem rule_4f34282a3343_26 (e : Evidence) :
    applyRule check_4f34282a3343_26 e = result check_4f34282a3343_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f34282a3343_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f34282a3343_26.response = .yes :=
  triggered_iff check_4f34282a3343_26 e
example : tests check_4f34282a3343_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
