import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第七十三条（节选）　市人民政府按照实际需要，可以根据本条例规定对城市管理事项制定管理办法。
可选行为记录
-/
def check_0369012b6af4_73 : Rule :=
  ⟨"市人民政府按照实际需要，", "根据本条例规定对城市管理事项制定管理办法", .ordinary⟩
theorem rule_0369012b6af4_73 (e : Evidence) :
    (review check_0369012b6af4_73 e = success check_0369012b6af4_73.mode ↔
      e.scope check_0369012b6af4_73.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0369012b6af4_73 e = .yes ∧ e.actionRecord check_0369012b6af4_73.action = .yes) ∧
    (review check_0369012b6af4_73 e = .unused ↔
      e.scope check_0369012b6af4_73.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0369012b6af4_73 e, unused_iff check_0369012b6af4_73 e⟩
example : tests check_0369012b6af4_73 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《荆门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce
原文节选
第四十五条（节选）　负有文明行为促进工作职责的单位，可以从热心公益的人员中招募、聘请文明行为劝导员，协助做好文明行为的宣传、教育和不文明行为的劝阻等工作。
可选行为记录
-/
def check_9d27e3a0d5f8_45 : Rule :=
  ⟨"负有文明行为促进工作职责的单位，", "从热心公益的人员中招募、聘请文明行为劝导员，协助做好文明行为的宣传、教育和不文明行为的劝阻等工作", .ordinary⟩
theorem rule_9d27e3a0d5f8_45 (e : Evidence) :
    (review check_9d27e3a0d5f8_45 e = success check_9d27e3a0d5f8_45.mode ↔
      e.scope check_9d27e3a0d5f8_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9d27e3a0d5f8_45 e = .yes ∧ e.actionRecord check_9d27e3a0d5f8_45.action = .yes) ∧
    (review check_9d27e3a0d5f8_45 e = .unused ↔
      e.scope check_9d27e3a0d5f8_45.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9d27e3a0d5f8_45 e, unused_iff check_9d27e3a0d5f8_45 e⟩
example : tests check_9d27e3a0d5f8_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《荆门市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6
原文节选
第九条（节选）　加装主体可以书面委托业主代表、业主委员会、物业服务企业、电梯安装单位等，办理加装电梯相关事项。
可选行为记录
-/
def check_4f107cc1857d_9 : Rule :=
  ⟨"加装主体", "书面委托业主代表、业主委员会、物业服务企业、电梯安装单位等，办理加装电梯相关事项", .ordinary⟩
theorem rule_4f107cc1857d_9 (e : Evidence) :
    (review check_4f107cc1857d_9 e = success check_4f107cc1857d_9.mode ↔
      e.scope check_4f107cc1857d_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_4f107cc1857d_9 e = .yes ∧ e.actionRecord check_4f107cc1857d_9.action = .yes) ∧
    (review check_4f107cc1857d_9 e = .unused ↔
      e.scope check_4f107cc1857d_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_4f107cc1857d_9 e, unused_iff check_4f107cc1857d_9 e⟩
example : tests check_4f107cc1857d_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
