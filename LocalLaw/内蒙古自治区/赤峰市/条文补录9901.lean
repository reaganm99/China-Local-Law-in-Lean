import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第三十七条（节选）　地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，可以暂不付表决，交法制委员会和有关专门委员会或者常务委员会有关工作机构进一步研究。
暂缓表决记录
-/
def check_68191288a642_37 : Rule :=
  ⟨"地方性法规案经常务委员会会议第二次或者第三次审议后仍有重大问题需要进一步研究的，经常务委员会主任会议决定，", "暂不付表决，交法制委员会和有关专门委员会或者常务委员会有关工作机构进一步研究", .deferVote⟩
theorem rule_68191288a642_37 (e : Evidence) :
    (review check_68191288a642_37 e = success check_68191288a642_37.mode ↔
      e.scope check_68191288a642_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_68191288a642_37 e = .yes ∧ e.actionRecord check_68191288a642_37.action = .yes) ∧
    (review check_68191288a642_37 e = .unused ↔
      e.scope check_68191288a642_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_68191288a642_37 e, unused_iff check_68191288a642_37 e⟩
example : tests check_68191288a642_37 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第十四条（节选）　按照产生者付费原则，嘎查村民委员会、居民委员会可以根据市、旗县区人民政府制定的生活垃圾处理收费标准，综合考虑经济发展水平、村民承受能力和资金需求等因素，通过村民会议或者村民代表会议等形式，规定村民、驻村单位等缴纳垃圾处理费。
可选行为记录
-/
def check_8447f03c27c9_14 : Rule :=
  ⟨"按照产生者付费原则，嘎查村民委员会、居民委员会", "根据市、旗县区人民政府制定的生活垃圾处理收费标准，综合考虑经济发展水平、村民承受能力和资金需求等因素，通过村民会议或者村民代表会议等形式，规定村民、驻村单位等缴纳垃圾处理费", .ordinary⟩
theorem rule_8447f03c27c9_14 (e : Evidence) :
    (review check_8447f03c27c9_14 e = success check_8447f03c27c9_14.mode ↔
      e.scope check_8447f03c27c9_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8447f03c27c9_14 e = .yes ∧ e.actionRecord check_8447f03c27c9_14.action = .yes) ∧
    (review check_8447f03c27c9_14 e = .unused ↔
      e.scope check_8447f03c27c9_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8447f03c27c9_14 e, unused_iff check_8447f03c27c9_14 e⟩
example : tests check_8447f03c27c9_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《赤峰市禁牧休牧和草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e
原文节选
第十一条（节选）　旗县区人民政府林业草原主管部门根据草原权属证，按照草畜平衡的规定，核定草原承包经营者可以放牧的草原地理位置和羊单位数量，颁发放牧证，草原承包经营者凭证放牧。
可选行为记录
-/
def check_eb9d6bd10dd5_11 : Rule :=
  ⟨"旗县区人民政府林业草原主管部门根据草原权属证，按照草畜平衡的规定，核定草原承包经营者", "放牧的草原地理位置和羊单位数量，颁发放牧证，草原承包经营者凭证放牧", .ordinary⟩
theorem rule_eb9d6bd10dd5_11 (e : Evidence) :
    (review check_eb9d6bd10dd5_11 e = success check_eb9d6bd10dd5_11.mode ↔
      e.scope check_eb9d6bd10dd5_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_eb9d6bd10dd5_11 e = .yes ∧ e.actionRecord check_eb9d6bd10dd5_11.action = .yes) ∧
    (review check_eb9d6bd10dd5_11 e = .unused ↔
      e.scope check_eb9d6bd10dd5_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_eb9d6bd10dd5_11 e, unused_iff check_eb9d6bd10dd5_11 e⟩
example : tests check_eb9d6bd10dd5_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第二十六条（节选）　市、旗县区人民政府在确保辽代都城州城帝陵遗址安全的前提下，可以鼓励社会力量参与遗址的利用和运营管理，引导促进文物旅游融合发展。
可选行为记录
-/
def check_f4b4f5e90d3d_26 : Rule :=
  ⟨"市、旗县区人民政府在确保辽代都城州城帝陵遗址安全的前提下，", "鼓励社会力量参与遗址的利用和运营管理，引导促进文物旅游融合发展", .ordinary⟩
theorem rule_f4b4f5e90d3d_26 (e : Evidence) :
    (review check_f4b4f5e90d3d_26 e = success check_f4b4f5e90d3d_26.mode ↔
      e.scope check_f4b4f5e90d3d_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f4b4f5e90d3d_26 e = .yes ∧ e.actionRecord check_f4b4f5e90d3d_26.action = .yes) ∧
    (review check_f4b4f5e90d3d_26 e = .unused ↔
      e.scope check_f4b4f5e90d3d_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f4b4f5e90d3d_26 e, unused_iff check_f4b4f5e90d3d_26 e⟩
example : tests check_f4b4f5e90d3d_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
