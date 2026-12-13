import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第二十四条（节选）　电子证照和加盖电子印章的电子材料可以作为办理政务服务事项的依据。
可选行为记录
-/
def check_1135e221887c_24 : Rule :=
  ⟨"电子证照和加盖电子印章的电子材料", "作为办理政务服务事项的依据", .ordinary⟩
theorem rule_1135e221887c_24 (e : Evidence) :
    (review check_1135e221887c_24 e = success check_1135e221887c_24.mode ↔
      e.scope check_1135e221887c_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1135e221887c_24 e = .yes ∧ e.actionRecord check_1135e221887c_24.action = .yes) ∧
    (review check_1135e221887c_24 e = .unused ↔
      e.scope check_1135e221887c_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1135e221887c_24 e, unused_iff check_1135e221887c_24 e⟩
example : tests check_1135e221887c_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第三十四条（节选）　对具备文物申报条件或者具有显著文物价值的工业遗产物质遗存可以参照本条例予以先行保护和利用。
可选行为记录
-/
def check_ca0e308ea003_34 : Rule :=
  ⟨"对具备文物申报条件或者具有显著文物价值的工业遗产物质遗存", "参照本条例予以先行保护和利用", .ordinary⟩
theorem rule_ca0e308ea003_34 (e : Evidence) :
    (review check_ca0e308ea003_34 e = success check_ca0e308ea003_34.mode ↔
      e.scope check_ca0e308ea003_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ca0e308ea003_34 e = .yes ∧ e.actionRecord check_ca0e308ea003_34.action = .yes) ∧
    (review check_ca0e308ea003_34 e = .unused ↔
      e.scope check_ca0e308ea003_34.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ca0e308ea003_34 e, unused_iff check_ca0e308ea003_34 e⟩
example : tests check_ca0e308ea003_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《马鞍山市采石风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a66e9b5c6063d
原文节选
第二十条（节选）　保护资金可以通过国家财政给予风景名胜区的专项资金、社会资助、风景名胜区资源有偿使用费等渠道筹集，专项用于风景名胜区的保护和管理。
可选行为记录
-/
def check_0d0b2a2ed124_20 : Rule :=
  ⟨"保护资金", "通过国家财政给予风景名胜区的专项资金、社会资助、风景名胜区资源有偿使用费等渠道筹集，专项用于风景名胜区的保护和管理", .ordinary⟩
theorem rule_0d0b2a2ed124_20 (e : Evidence) :
    (review check_0d0b2a2ed124_20 e = success check_0d0b2a2ed124_20.mode ↔
      e.scope check_0d0b2a2ed124_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0d0b2a2ed124_20 e = .yes ∧ e.actionRecord check_0d0b2a2ed124_20.action = .yes) ∧
    (review check_0d0b2a2ed124_20 e = .unused ↔
      e.scope check_0d0b2a2ed124_20.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0d0b2a2ed124_20 e, unused_iff check_0d0b2a2ed124_20 e⟩
example : tests check_0d0b2a2ed124_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
