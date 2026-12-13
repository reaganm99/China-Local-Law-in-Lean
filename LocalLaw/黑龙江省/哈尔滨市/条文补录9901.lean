import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第十五条（节选）　保存历史建筑集中成片，建筑样式、空间结构和街区景观等较完整地体现某一历史时期地域文化特点的，并且具有一定规模的地区，可以确定为历史文化风貌区。
可选行为记录
-/
def check_826390397154_15 : Rule :=
  ⟨"保存历史建筑集中成片，建筑样式、空间结构和街区景观等较完整地体现某一历史时期地域文化特点的，并且具有一定规模的地区，", "确定为历史文化风貌区", .ordinary⟩
theorem rule_826390397154_15 (e : Evidence) :
    (review check_826390397154_15 e = success check_826390397154_15.mode ↔
      e.scope check_826390397154_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_826390397154_15 e = .yes ∧ e.actionRecord check_826390397154_15.action = .yes) ∧
    (review check_826390397154_15 e = .unused ↔
      e.scope check_826390397154_15.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_826390397154_15 e, unused_iff check_826390397154_15 e⟩
example : tests check_826390397154_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第十六条（节选）　保留遗存较为丰富，能够比较完整、真实地反映一定历史时期传统风貌或者民族、地方特色的院落，可以确定为历史院落。
可选行为记录
-/
def check_826390397154_16 : Rule :=
  ⟨"保留遗存较为丰富，能够比较完整、真实地反映一定历史时期传统风貌或者民族、地方特色的院落，", "确定为历史院落", .ordinary⟩
theorem rule_826390397154_16 (e : Evidence) :
    (review check_826390397154_16 e = success check_826390397154_16.mode ↔
      e.scope check_826390397154_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_826390397154_16 e = .yes ∧ e.actionRecord check_826390397154_16.action = .yes) ∧
    (review check_826390397154_16 e = .unused ↔
      e.scope check_826390397154_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_826390397154_16 e, unused_iff check_826390397154_16 e⟩
example : tests check_826390397154_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第十七条（节选）　特殊情况可以通过直接授予方式实施，直接授予的范围由市人民政府确定。
可选行为记录
-/
def check_b5fb1aad4ce3_17 : Rule :=
  ⟨"特殊情况", "通过直接授予方式实施，直接授予的范围由市人民政府确定", .ordinary⟩
theorem rule_b5fb1aad4ce3_17 (e : Evidence) :
    (review check_b5fb1aad4ce3_17 e = success check_b5fb1aad4ce3_17.mode ↔
      e.scope check_b5fb1aad4ce3_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b5fb1aad4ce3_17 e = .yes ∧ e.actionRecord check_b5fb1aad4ce3_17.action = .yes) ∧
    (review check_b5fb1aad4ce3_17 e = .unused ↔
      e.scope check_b5fb1aad4ce3_17.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b5fb1aad4ce3_17 e, unused_iff check_b5fb1aad4ce3_17 e⟩
example : tests check_b5fb1aad4ce3_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第三十七条（节选）　盲人、重度肢体残疾人以外的残疾人可以半费乘坐市区公共汽车、电车和轮渡船。
可选行为记录
-/
def check_b5fb1aad4ce3_37 : Rule :=
  ⟨"盲人、重度肢体残疾人以外的残疾人", "半费乘坐市区公共汽车、电车和轮渡船", .ordinary⟩
theorem rule_b5fb1aad4ce3_37 (e : Evidence) :
    (review check_b5fb1aad4ce3_37 e = success check_b5fb1aad4ce3_37.mode ↔
      e.scope check_b5fb1aad4ce3_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b5fb1aad4ce3_37 e = .yes ∧ e.actionRecord check_b5fb1aad4ce3_37.action = .yes) ∧
    (review check_b5fb1aad4ce3_37 e = .unused ↔
      e.scope check_b5fb1aad4ce3_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b5fb1aad4ce3_37 e, unused_iff check_b5fb1aad4ce3_37 e⟩
example : tests check_b5fb1aad4ce3_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《哈尔滨市立法听证规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aeef55bff
原文节选
第三十二条（节选）　听证陈述人发言结束后，经听证主持人同意，听证人可以对听证陈述人询问。
可选行为记录
-/
def check_38db80434386_32 : Rule :=
  ⟨"听证陈述人发言结束后，经听证主持人同意，听证人", "对听证陈述人询问", .ordinary⟩
theorem rule_38db80434386_32 (e : Evidence) :
    (review check_38db80434386_32 e = success check_38db80434386_32.mode ↔
      e.scope check_38db80434386_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_38db80434386_32 e = .yes ∧ e.actionRecord check_38db80434386_32.action = .yes) ∧
    (review check_38db80434386_32 e = .unused ↔
      e.scope check_38db80434386_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_38db80434386_32 e, unused_iff check_38db80434386_32 e⟩
example : tests check_38db80434386_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
