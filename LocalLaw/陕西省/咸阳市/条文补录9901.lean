import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第二十八条（节选）　市人大常委会及备案审查机构根据需要，可以对涉及法律、法规制定或者修改、社会公共利益等方面的规范性文件组织开展集中清理，督促制定机关及时修改或者废止不符合、不衔接、不适应法律、法规规定、中央精神、时代要求的规定，并及时制定配套规定。
可选行为记录
-/
def check_3d27038124b3_28 : Rule :=
  ⟨"市人大常委会及备案审查机构根据需要，", "对涉及法律、法规制定或者修改、社会公共利益等方面的规范性文件组织开展集中清理，督促制定机关及时修改或者废止不符合、不衔接、不适应法律、法规规定、中央精神、时代要求的规定，并及时制定配套规定", .ordinary⟩
theorem rule_3d27038124b3_28 (e : Evidence) :
    (review check_3d27038124b3_28 e = success check_3d27038124b3_28.mode ↔
      e.scope check_3d27038124b3_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3d27038124b3_28 e = .yes ∧ e.actionRecord check_3d27038124b3_28.action = .yes) ∧
    (review check_3d27038124b3_28 e = .unused ↔
      e.scope check_3d27038124b3_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3d27038124b3_28 e, unused_iff check_3d27038124b3_28 e⟩
example : tests check_3d27038124b3_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第六条（节选）　本市与其他城市可以建立协同机制，共同推进优化营商环境工作。
可选行为记录
-/
def check_5ba6611f49a4_6 : Rule :=
  ⟨"本市与其他城市", "建立协同机制，共同推进优化营商环境工作", .ordinary⟩
theorem rule_5ba6611f49a4_6 (e : Evidence) :
    (review check_5ba6611f49a4_6 e = success check_5ba6611f49a4_6.mode ↔
      e.scope check_5ba6611f49a4_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_5ba6611f49a4_6 e = .yes ∧ e.actionRecord check_5ba6611f49a4_6.action = .yes) ∧
    (review check_5ba6611f49a4_6 e = .unused ↔
      e.scope check_5ba6611f49a4_6.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_5ba6611f49a4_6 e, unused_iff check_5ba6611f49a4_6 e⟩
example : tests check_5ba6611f49a4_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第二十六条（节选）　调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致的，或者遇有紧急情况的，也可以经一次常务委员会会议审议即交付表决。
可选行为记录
-/
def check_6cb0dcf265d9_26 : Rule :=
  ⟨"调整事项较为单一、部分修改或者废止、解释的法规案，经常务委员会会议审议各方面的意见比较一致的，或者遇有紧急情况的，也", "经一次常务委员会会议审议即交付表决", .ordinary⟩
theorem rule_6cb0dcf265d9_26 (e : Evidence) :
    (review check_6cb0dcf265d9_26 e = success check_6cb0dcf265d9_26.mode ↔
      e.scope check_6cb0dcf265d9_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6cb0dcf265d9_26 e = .yes ∧ e.actionRecord check_6cb0dcf265d9_26.action = .yes) ∧
    (review check_6cb0dcf265d9_26 e = .unused ↔
      e.scope check_6cb0dcf265d9_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6cb0dcf265d9_26 e, unused_iff check_6cb0dcf265d9_26 e⟩
example : tests check_6cb0dcf265d9_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
