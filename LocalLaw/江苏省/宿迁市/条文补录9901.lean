import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第十四条（节选）　符合评价能力和条件的企业和第三方机构可以依据国家职业标准或者行业企业评价规范，对产业工人的职业技能等级进行评价。
可选行为记录
-/
def check_9dd47e6b6c41_14 : Rule :=
  ⟨"符合评价能力和条件的企业和第三方机构", "依据国家职业标准或者行业企业评价规范，对产业工人的职业技能等级进行评价", .ordinary⟩
theorem rule_9dd47e6b6c41_14 (e : Evidence) :
    (review check_9dd47e6b6c41_14 e = success check_9dd47e6b6c41_14.mode ↔
      e.scope check_9dd47e6b6c41_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9dd47e6b6c41_14 e = .yes ∧ e.actionRecord check_9dd47e6b6c41_14.action = .yes) ∧
    (review check_9dd47e6b6c41_14 e = .unused ↔
      e.scope check_9dd47e6b6c41_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9dd47e6b6c41_14 e, unused_iff check_9dd47e6b6c41_14 e⟩
example : tests check_9dd47e6b6c41_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第十一条（节选）　行政检查主体可以根据企业所属的行业领域、信用评价和风险程度等情况，确定年度现场检查频次。
可选行为记录
-/
def check_a7fbb1ecba24_11 : Rule :=
  ⟨"行政检查主体", "根据企业所属的行业领域、信用评价和风险程度等情况，确定年度现场检查频次", .ordinary⟩
theorem rule_a7fbb1ecba24_11 (e : Evidence) :
    (review check_a7fbb1ecba24_11 e = success check_a7fbb1ecba24_11.mode ↔
      e.scope check_a7fbb1ecba24_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a7fbb1ecba24_11 e = .yes ∧ e.actionRecord check_a7fbb1ecba24_11.action = .yes) ∧
    (review check_a7fbb1ecba24_11 e = .unused ↔
      e.scope check_a7fbb1ecba24_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a7fbb1ecba24_11 e, unused_iff check_a7fbb1ecba24_11 e⟩
example : tests check_a7fbb1ecba24_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第五十二条（节选）　拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会、常务委员会工作机构进一步审议或者审查。
暂缓表决记录
-/
def check_293e5007a7be_52 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步论证、协商的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会和有关专门委员会、常务委员会工作机构进一步审议或者审查", .deferVote⟩
theorem rule_293e5007a7be_52 (e : Evidence) :
    (review check_293e5007a7be_52 e = success check_293e5007a7be_52.mode ↔
      e.scope check_293e5007a7be_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_293e5007a7be_52 e = .yes ∧ e.actionRecord check_293e5007a7be_52.action = .yes) ∧
    (review check_293e5007a7be_52 e = .unused ↔
      e.scope check_293e5007a7be_52.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_293e5007a7be_52 e, unused_iff check_293e5007a7be_52 e⟩
example : tests check_293e5007a7be_52 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第五十四条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选行为记录
-/
def check_293e5007a7be_54 : Rule :=
  ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", "决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决", .ordinary⟩
theorem rule_293e5007a7be_54 (e : Evidence) :
    (review check_293e5007a7be_54 e = success check_293e5007a7be_54.mode ↔
      e.scope check_293e5007a7be_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_293e5007a7be_54 e = .yes ∧ e.actionRecord check_293e5007a7be_54.action = .yes) ∧
    (review check_293e5007a7be_54 e = .unused ↔
      e.scope check_293e5007a7be_54.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_293e5007a7be_54 e, unused_iff check_293e5007a7be_54 e⟩
example : tests check_293e5007a7be_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第二十二条（节选）　市场信用信息可以通过由社会信用主体主动公布、社会信用服务机构依照约定提供等方式披露。
可选行为记录
-/
def check_5079ded6f420_22 : Rule :=
  ⟨"市场信用信息", "通过由社会信用主体主动公布、社会信用服务机构依照约定提供等方式披露", .ordinary⟩
theorem rule_5079ded6f420_22 (e : Evidence) :
    (review check_5079ded6f420_22 e = success check_5079ded6f420_22.mode ↔
      e.scope check_5079ded6f420_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5079ded6f420_22 e = .yes ∧ e.actionRecord check_5079ded6f420_22.action = .yes) ∧
    (review check_5079ded6f420_22 e = .unused ↔
      e.scope check_5079ded6f420_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5079ded6f420_22 e, unused_iff check_5079ded6f420_22 e⟩
example : tests check_5079ded6f420_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
