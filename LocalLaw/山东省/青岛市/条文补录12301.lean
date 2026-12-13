import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十四条（节选）　在处理专利侵权纠纷过程中,被请求人提出专利权无效宣告请求并被专利复审委员会受理的,可以请求市专利管理部门中止处理。
触发事实下的可选路径记录
-/
def check_46af0c27b3cf_14 : Rule :=
  ⟨"在处理专利侵权纠纷过程中,被请求人提出专利权无效宣告请求并被专利复审委员会受理的", "", "请求市专利管理部门中止处理", .condition, .option⟩
theorem rule_46af0c27b3cf_14 (e : Evidence) :
    review check_46af0c27b3cf_14 e = .selected ↔ e.scope = .yes ∧ e.facts check_46af0c27b3cf_14.condition = .yes ∧
      e.sameSubject check_46af0c27b3cf_14.subject = .yes ∧ stageFact check_46af0c27b3cf_14 e = .yes ∧
      e.occurrence check_46af0c27b3cf_14.action = .yes :=
  positive_iff check_46af0c27b3cf_14 e
example : tests check_46af0c27b3cf_14 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第十八条（节选）　当事人一方不履行调解协议的,另一方可以依法向人民法院提起民事诉讼。
触发事实下的可选路径记录
-/
def check_46af0c27b3cf_18 : Rule :=
  ⟨"当事人一方不履行调解协议的", "另一方", "依法向人民法院提起民事诉讼", .condition, .option⟩
theorem rule_46af0c27b3cf_18 (e : Evidence) :
    review check_46af0c27b3cf_18 e = .selected ↔ e.scope = .yes ∧ e.facts check_46af0c27b3cf_18.condition = .yes ∧
      e.sameSubject check_46af0c27b3cf_18.subject = .yes ∧ stageFact check_46af0c27b3cf_18 e = .yes ∧
      e.occurrence check_46af0c27b3cf_18.action = .yes :=
  positive_iff check_46af0c27b3cf_18 e
example : tests check_46af0c27b3cf_18 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十五条（节选）　凡因房产租赁、买卖、交换、抵押、修缮、相邻关系、使用权互换以及侵害房产所有权和使用权等发生纠纷的，当事人可以向房产所在地房产纠纷仲裁机构申请仲裁。
触发事实下的可选路径记录
-/
def check_4b8f453a6c21_35 : Rule :=
  ⟨"凡因房产租赁、买卖、交换、抵押、修缮、相邻关系、使用权互换以及侵害房产所有权和使用权等发生纠纷的", "当事人", "向房产所在地房产纠纷仲裁机构申请仲裁", .condition, .option⟩
theorem rule_4b8f453a6c21_35 (e : Evidence) :
    review check_4b8f453a6c21_35 e = .selected ↔ e.scope = .yes ∧ e.facts check_4b8f453a6c21_35.condition = .yes ∧
      e.sameSubject check_4b8f453a6c21_35.subject = .yes ∧ stageFact check_4b8f453a6c21_35 e = .yes ∧
      e.occurrence check_4b8f453a6c21_35.action = .yes :=
  positive_iff check_4b8f453a6c21_35 e
example : tests check_4b8f453a6c21_35 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《青岛市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf44c4f71fe
原文节选
第二十一条（节选）　需取用城市规划区地下水的,必须经节水行政主管部门审核同意并签署意见后,方可向水行政主管部门办理取水许可手续,并按规定缴纳水资源费。
触发事实下的义务记录
-/
def check_4d2331ec7b76_21 : Rule :=
  ⟨"需取用城市规划区地下水的", "", "经节水行政主管部门审核同意并签署意见后,方可向水行政主管部门办理取水许可手续,并按规定缴纳水资源费", .condition, .duty⟩
theorem rule_4d2331ec7b76_21 (e : Evidence) :
    review check_4d2331ec7b76_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_4d2331ec7b76_21.condition = .yes ∧
      e.sameSubject check_4d2331ec7b76_21.subject = .yes ∧ stageFact check_4d2331ec7b76_21 e = .yes ∧
      e.occurrence check_4d2331ec7b76_21.action = .yes :=
  positive_iff check_4d2331ec7b76_21 e
example : tests check_4d2331ec7b76_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第二十三条（节选）　国家机关和依法属于审计机关审计监督对象的其他单位的主要负责人（以下简称主要负责人），在任期届满、届中，或者因调任、免职、辞职、退休等原因不再担任原职务的，应当接受经济责任审计。
触发事实下的义务记录
-/
def check_f4da8b1917eb_23 : Rule :=
  ⟨"国家机关和依法属于审计机关审计监督对象的其他单位的主要负责人（以下简称主要负责人），在任期届满、届中，或者因调任、免职、辞职、退休等原因不再担任原职务的", "", "接受经济责任审计", .condition, .duty⟩
theorem rule_f4da8b1917eb_23 (e : Evidence) :
    review check_f4da8b1917eb_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_f4da8b1917eb_23.condition = .yes ∧
      e.sameSubject check_f4da8b1917eb_23.subject = .yes ∧ stageFact check_f4da8b1917eb_23 e = .yes ∧
      e.occurrence check_f4da8b1917eb_23.action = .yes :=
  positive_iff check_f4da8b1917eb_23 e
example : tests check_f4da8b1917eb_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十三条（节选）　中外合资、中外合作企业自协议(合同)生效后形成的全部档案,在协议(合同)终止后,应当归中方保存。
后续时点下的义务记录
-/
def check_51c366a4ef51_23 : Rule :=
  ⟨"中外合资、中外合作企业自协议(合同)生效后形成的全部档案,在协议(合同)终止后", "", "归中方保存", .after, .duty⟩
theorem rule_51c366a4ef51_23 (e : Evidence) :
    review check_51c366a4ef51_23 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_51c366a4ef51_23.condition = .yes ∧
      e.sameSubject check_51c366a4ef51_23.subject = .yes ∧ stageFact check_51c366a4ef51_23 e = .yes ∧
      e.occurrence check_51c366a4ef51_23.action = .yes :=
  positive_iff check_51c366a4ef51_23 e
example : tests check_51c366a4ef51_23 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第三十五条（节选）　未取得相应证书的,不得出海作业。
触发事实下的禁令记录
-/
def check_0072a0012f50_35 : Rule :=
  ⟨"未取得相应证书的", "", "出海作业", .condition, .ban⟩
theorem rule_0072a0012f50_35 (e : Evidence) :
    review check_0072a0012f50_35 e = .prohibitedAct ↔ e.scope = .yes ∧ e.facts check_0072a0012f50_35.condition = .yes ∧
      e.sameSubject check_0072a0012f50_35.subject = .yes ∧ stageFact check_0072a0012f50_35 e = .yes ∧
      e.occurrence check_0072a0012f50_35.action = .yes :=
  positive_iff check_0072a0012f50_35 e
example : tests check_0072a0012f50_35 =
    [.prohibitedAct, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSeen, .pending, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct] := by rfl

end LocalLaw.Supplement
