import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第三十六条（节选）　列入常务委员会会议的法规案，涉及本市重大事项或者存在较大意见分歧，经三次常务委员会会议审议后仍需要对重大问题进一步研究论证的，经主任会议决定，可以暂不付表决，交法制委员会进一步审议，待条件成熟后提请常务委员会会议继续审议后交付表决。
暂缓表决记录
-/
def check_578ea3df8164_36 : Rule :=
  ⟨"列入常务委员会会议的法规案，涉及本市重大事项或者存在较大意见分歧，经三次常务委员会会议审议后仍需要对重大问题进一步研究论证的，经主任会议决定，", "暂不付表决，交法制委员会进一步审议，待条件成熟后提请常务委员会会议继续审议后交付表决", .deferVote⟩
theorem rule_578ea3df8164_36 (e : Evidence) :
    (review check_578ea3df8164_36 e = success check_578ea3df8164_36.mode ↔
      e.scope check_578ea3df8164_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_578ea3df8164_36 e = .yes ∧ e.actionRecord check_578ea3df8164_36.action = .yes) ∧
    (review check_578ea3df8164_36 e = .unused ↔
      e.scope check_578ea3df8164_36.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_578ea3df8164_36 e, unused_iff check_578ea3df8164_36 e⟩
example : tests check_578ea3df8164_36 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第七十八条（节选）　对经教育、劝阻，拒不停止违法行为的，经城市管理行政主管部门负责人批准，可以先行登记保存其使用的工具和有关物品。
可选行为记录
-/
def check_2b7615f24642_78 : Rule :=
  ⟨"对经教育、劝阻，拒不停止违法行为的，经城市管理行政主管部门负责人批准，", "先行登记保存其使用的工具和有关物品", .ordinary⟩
theorem rule_2b7615f24642_78 (e : Evidence) :
    (review check_2b7615f24642_78 e = success check_2b7615f24642_78.mode ↔
      e.scope check_2b7615f24642_78.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2b7615f24642_78 e = .yes ∧ e.actionRecord check_2b7615f24642_78.action = .yes) ∧
    (review check_2b7615f24642_78 e = .unused ↔
      e.scope check_2b7615f24642_78.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2b7615f24642_78 e, unused_iff check_2b7615f24642_78 e⟩
example : tests check_2b7615f24642_78 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《邯郸市居住证条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
原文节选
第十一条（节选）　在本市市区居住的居住证持有人，可以在居住地申请登记常住户口。
可选行为记录
-/
def check_6a37607592b5_11 : Rule :=
  ⟨"在本市市区居住的居住证持有人，", "在居住地申请登记常住户口", .ordinary⟩
theorem rule_6a37607592b5_11 (e : Evidence) :
    (review check_6a37607592b5_11 e = success check_6a37607592b5_11.mode ↔
      e.scope check_6a37607592b5_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6a37607592b5_11 e = .yes ∧ e.actionRecord check_6a37607592b5_11.action = .yes) ∧
    (review check_6a37607592b5_11 e = .unused ↔
      e.scope check_6a37607592b5_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6a37607592b5_11 e, unused_iff check_6a37607592b5_11 e⟩
example : tests check_6a37607592b5_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十八条（节选）　国有或集体所有的荒山、荒沟、荒滩、荒坡、荒沙地，经县级以上人民政府批准或与农业集体经济组织协商，可以划出一部分作为水土保持部门科学试验、示范用地。
可选行为记录
-/
def check_77b68d9072af_18 : Rule :=
  ⟨"国有或集体所有的荒山、荒沟、荒滩、荒坡、荒沙地，经县级以上人民政府批准或与农业集体经济组织协商，", "划出一部分作为水土保持部门科学试验、示范用地", .ordinary⟩
theorem rule_77b68d9072af_18 (e : Evidence) :
    (review check_77b68d9072af_18 e = success check_77b68d9072af_18.mode ↔
      e.scope check_77b68d9072af_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_77b68d9072af_18 e = .yes ∧ e.actionRecord check_77b68d9072af_18.action = .yes) ∧
    (review check_77b68d9072af_18 e = .unused ↔
      e.scope check_77b68d9072af_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_77b68d9072af_18 e, unused_iff check_77b68d9072af_18 e⟩
example : tests check_77b68d9072af_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
