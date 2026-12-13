import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第二十三条（节选）　慈善组织接收或者使用捐赠财产而产生的合理支出和管理费用，可以根据捐赠协议的约定在捐赠财产中列支。
可选行为记录
-/
def check_b7594f51f245_23 : Rule :=
  ⟨"慈善组织接收或者使用捐赠财产而产生的合理支出和管理费用，", "根据捐赠协议的约定在捐赠财产中列支", .ordinary⟩
theorem rule_b7594f51f245_23 (e : Evidence) :
    (review check_b7594f51f245_23 e = success check_b7594f51f245_23.mode ↔
      e.scope check_b7594f51f245_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b7594f51f245_23 e = .yes ∧ e.actionRecord check_b7594f51f245_23.action = .yes) ∧
    (review check_b7594f51f245_23 e = .unused ↔
      e.scope check_b7594f51f245_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b7594f51f245_23 e, unused_iff check_b7594f51f245_23 e⟩
example : tests check_b7594f51f245_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第十六条（节选）　城市城区繁华地段、车站、广场、码头、居民区等公共场所，可以设置公共广告栏。
可选行为记录
-/
def check_c1007b3c4dc5_16 : Rule :=
  ⟨"城市城区繁华地段、车站、广场、码头、居民区等公共场所，", "设置公共广告栏", .ordinary⟩
theorem rule_c1007b3c4dc5_16 (e : Evidence) :
    (review check_c1007b3c4dc5_16 e = success check_c1007b3c4dc5_16.mode ↔
      e.scope check_c1007b3c4dc5_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c1007b3c4dc5_16 e = .yes ∧ e.actionRecord check_c1007b3c4dc5_16.action = .yes) ∧
    (review check_c1007b3c4dc5_16 e = .unused ↔
      e.scope check_c1007b3c4dc5_16.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c1007b3c4dc5_16 e, unused_iff check_c1007b3c4dc5_16 e⟩
example : tests check_c1007b3c4dc5_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第四条（节选）　一切有助于开发新技术、新产品、新工艺、新品种、新材料和有利于促进生产发展并能够取得良好的经济效益和社会效益的技术，都可以进入技术市场交易。
可选行为记录
-/
def check_36dcc2842532_4 : Rule :=
  ⟨"一切有助于开发新技术、新产品、新工艺、新品种、新材料和有利于促进生产发展并能够取得良好的经济效益和社会效益的技术，都", "进入技术市场交易", .ordinary⟩
theorem rule_36dcc2842532_4 (e : Evidence) :
    (review check_36dcc2842532_4 e = success check_36dcc2842532_4.mode ↔
      e.scope check_36dcc2842532_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_36dcc2842532_4 e = .yes ∧ e.actionRecord check_36dcc2842532_4.action = .yes) ∧
    (review check_36dcc2842532_4 e = .unused ↔
      e.scope check_36dcc2842532_4.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_36dcc2842532_4 e, unused_iff check_36dcc2842532_4 e⟩
example : tests check_36dcc2842532_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
