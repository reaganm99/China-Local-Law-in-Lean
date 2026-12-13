import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第十四条（节选）　依法由不同行政审批机关分别实施的现场踏勘、技术检测、听证、论证等，可以由政务服务机构在并联审批启动之前组织相关机关联合实施，并进行监督。
可选行为记录
-/
def check_0e9bc235eedd_14 : Rule :=
  ⟨"依法由不同行政审批机关分别实施的现场踏勘、技术检测、听证、论证等，", "由政务服务机构在并联审批启动之前组织相关机关联合实施，并进行监督", .ordinary⟩
theorem rule_0e9bc235eedd_14 (e : Evidence) :
    (review check_0e9bc235eedd_14 e = success check_0e9bc235eedd_14.mode ↔
      e.scope check_0e9bc235eedd_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0e9bc235eedd_14 e = .yes ∧ e.actionRecord check_0e9bc235eedd_14.action = .yes) ∧
    (review check_0e9bc235eedd_14 e = .unused ↔
      e.scope check_0e9bc235eedd_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0e9bc235eedd_14 e, unused_iff check_0e9bc235eedd_14 e⟩
example : tests check_0e9bc235eedd_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第十三条（节选）　新建、改建、扩建地下公共停车场和地上公共立体停车场停车泊位超过一百个的，在不改变用地性质、不减少停车泊位的前提下，可以配建部分商业设施。
可选行为记录
-/
def check_6c355f97f29f_13 : Rule :=
  ⟨"新建、改建、扩建地下公共停车场和地上公共立体停车场停车泊位超过一百个的，在不改变用地性质、不减少停车泊位的前提下，", "配建部分商业设施", .ordinary⟩
theorem rule_6c355f97f29f_13 (e : Evidence) :
    (review check_6c355f97f29f_13 e = success check_6c355f97f29f_13.mode ↔
      e.scope check_6c355f97f29f_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_6c355f97f29f_13 e = .yes ∧ e.actionRecord check_6c355f97f29f_13.action = .yes) ∧
    (review check_6c355f97f29f_13 e = .unused ↔
      e.scope check_6c355f97f29f_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_6c355f97f29f_13 e, unused_iff check_6c355f97f29f_13 e⟩
example : tests check_6c355f97f29f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第十一条（节选）　已取得取水权的单位和个人，在取水许可的有效期和取水限额内，可以将节约的水资源进行有偿转让，并依法办理取水权变更手续。
可选行为记录
-/
def check_7faa80535d7c_11 : Rule :=
  ⟨"已取得取水权的单位和个人，在取水许可的有效期和取水限额内，", "将节约的水资源进行有偿转让，并依法办理取水权变更手续", .ordinary⟩
theorem rule_7faa80535d7c_11 (e : Evidence) :
    (review check_7faa80535d7c_11 e = success check_7faa80535d7c_11.mode ↔
      e.scope check_7faa80535d7c_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7faa80535d7c_11 e = .yes ∧ e.actionRecord check_7faa80535d7c_11.action = .yes) ∧
    (review check_7faa80535d7c_11 e = .unused ↔
      e.scope check_7faa80535d7c_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7faa80535d7c_11 e, unused_iff check_7faa80535d7c_11 e⟩
example : tests check_7faa80535d7c_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
