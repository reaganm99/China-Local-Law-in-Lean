import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十二条（节选）　权属明确的森林、林木和林地的使用权，在不改变林地用途的前提下，可以依法继承、抵押、担保、入股和作为合资、合作的出资或者条件。
可选行为记录
-/
def check_12753e8c963d_22 : Rule :=
  ⟨"权属明确的森林、林木和林地的使用权，在不改变林地用途的前提下，", "依法继承、抵押、担保、入股和作为合资、合作的出资或者条件", .ordinary⟩
theorem rule_12753e8c963d_22 (e : Evidence) :
    (review check_12753e8c963d_22 e = success check_12753e8c963d_22.mode ↔
      e.scope check_12753e8c963d_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_12753e8c963d_22 e = .yes ∧ e.actionRecord check_12753e8c963d_22.action = .yes) ∧
    (review check_12753e8c963d_22 e = .unused ↔
      e.scope check_12753e8c963d_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_12753e8c963d_22 e, unused_iff check_12753e8c963d_22 e⟩
example : tests check_12753e8c963d_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第十三条（节选）　两个以上农民专业合作社可以根据自愿、平等的原则组成联合社，参照本条例有关规定依法登记，并享受农民专业合作社的相关优惠政策。
可选行为记录
-/
def check_e843eefbe43f_13 : Rule :=
  ⟨"两个以上农民专业合作社", "根据自愿、平等的原则组成联合社，参照本条例有关规定依法登记，并享受农民专业合作社的相关优惠政策", .ordinary⟩
theorem rule_e843eefbe43f_13 (e : Evidence) :
    (review check_e843eefbe43f_13 e = success check_e843eefbe43f_13.mode ↔
      e.scope check_e843eefbe43f_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e843eefbe43f_13 e = .yes ∧ e.actionRecord check_e843eefbe43f_13.action = .yes) ∧
    (review check_e843eefbe43f_13 e = .unused ↔
      e.scope check_e843eefbe43f_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e843eefbe43f_13 e, unused_iff check_e843eefbe43f_13 e⟩
example : tests check_e843eefbe43f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第二十一条（节选）　社会各界可以捐献资金,资助对见义勇为人员的奖励。
可选行为记录
-/
def check_86a89776543f_21 : Rule :=
  ⟨"社会各界", "捐献资金,资助对见义勇为人员的奖励", .ordinary⟩
theorem rule_86a89776543f_21 (e : Evidence) :
    (review check_86a89776543f_21 e = success check_86a89776543f_21.mode ↔
      e.scope check_86a89776543f_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_86a89776543f_21 e = .yes ∧ e.actionRecord check_86a89776543f_21.action = .yes) ∧
    (review check_86a89776543f_21 e = .unused ↔
      e.scope check_86a89776543f_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_86a89776543f_21 e, unused_iff check_86a89776543f_21 e⟩
example : tests check_86a89776543f_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第四十七条（节选）　法规案经常务委员会两次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不付表决，交法制委员会进一步审议。
暂缓表决记录
-/
def check_ed9f88aacf0d_47 : Rule :=
  ⟨"法规案经常务委员会两次会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，", "暂不付表决，交法制委员会进一步审议", .deferVote⟩
theorem rule_ed9f88aacf0d_47 (e : Evidence) :
    (review check_ed9f88aacf0d_47 e = success check_ed9f88aacf0d_47.mode ↔
      e.scope check_ed9f88aacf0d_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ed9f88aacf0d_47 e = .yes ∧ e.actionRecord check_ed9f88aacf0d_47.action = .yes) ∧
    (review check_ed9f88aacf0d_47 e = .unused ↔
      e.scope check_ed9f88aacf0d_47.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ed9f88aacf0d_47 e, unused_iff check_ed9f88aacf0d_47 e⟩
example : tests check_ed9f88aacf0d_47 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第十六条（节选）　赡养人之间可以就履行赡养义务签订协议，并征得老年人同意。
可选行为记录
-/
def check_8a3ff8ccc4bd_16 : Rule :=
  ⟨"赡养人之间", "就履行赡养义务签订协议，并征得老年人同意", .ordinary⟩
theorem rule_8a3ff8ccc4bd_16 (e : Evidence) :
    (review check_8a3ff8ccc4bd_16 e = success check_8a3ff8ccc4bd_16.mode ↔
      e.scope check_8a3ff8ccc4bd_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8a3ff8ccc4bd_16 e = .yes ∧ e.actionRecord check_8a3ff8ccc4bd_16.action = .yes) ∧
    (review check_8a3ff8ccc4bd_16 e = .unused ↔
      e.scope check_8a3ff8ccc4bd_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8a3ff8ccc4bd_16 e, unused_iff check_8a3ff8ccc4bd_16 e⟩
example : tests check_8a3ff8ccc4bd_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第五条（节选）　财政部门委托评审机构实施本级财政投资评审工作，可以择优选择具有资质的中介机构和聘请专业人员参与项目评审。
可选行为记录
-/
def check_e3a1147da111_5 : Rule :=
  ⟨"财政部门委托评审机构实施本级财政投资评审工作，", "择优选择具有资质的中介机构和聘请专业人员参与项目评审", .ordinary⟩
theorem rule_e3a1147da111_5 (e : Evidence) :
    (review check_e3a1147da111_5 e = success check_e3a1147da111_5.mode ↔
      e.scope check_e3a1147da111_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e3a1147da111_5 e = .yes ∧ e.actionRecord check_e3a1147da111_5.action = .yes) ∧
    (review check_e3a1147da111_5 e = .unused ↔
      e.scope check_e3a1147da111_5.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e3a1147da111_5 e, unused_iff check_e3a1147da111_5 e⟩
example : tests check_e3a1147da111_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
