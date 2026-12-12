import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第二条（节选）　本市行政区域内公园的规划、建设、保护、管理适用本条例。
地域与主事项核对
-/
def check_136b1c01fea5_2 : Rule := ⟨"本市行政区域内", "公园的规划、建设、保护、管理", none⟩
theorem rule_136b1c01fea5_2 (e : Evidence) :
    matched (review check_136b1c01fea5_2 e) ↔ (e check_136b1c01fea5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_136b1c01fea5_2).excluded = .no ∧
      ((e check_136b1c01fea5_2).primary "公园的规划、建设、保护、管理" = .yes ∨ extensionFact check_136b1c01fea5_2 (e check_136b1c01fea5_2) = .yes) :=
  review_iff check_136b1c01fea5_2 e
example : tests check_136b1c01fea5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
原文节选
第二条（节选）　本条例适用于本市行政区域内县级以上人民政府人力资源和社会保障主管部门对与劳动者形成劳动关系的企业、民办非企业单位、个体经济组织、国家机关、事业单位、社会团体（以下简称用人单位）及社会职业介绍、职业培训、职业技能鉴定机构（以下简称劳动中介与服务机构）的劳动保障监察。
地域与主事项核对
-/
def check_c4e0bfa237bb_2 : Rule := ⟨"本市行政区域内", "县级以上人民政府人力资源和社会保障主管部门对与劳动者形成劳动关系的企业、民办非企业单位、个体经济组织、国家机关、事业单位、社会团体（以下简称用人单位）及社会职业介绍、职业培训、职业技能鉴定机构（以下简称劳动中介与服务机构）的劳动保障监察", none⟩
theorem rule_c4e0bfa237bb_2 (e : Evidence) :
    matched (review check_c4e0bfa237bb_2 e) ↔ (e check_c4e0bfa237bb_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c4e0bfa237bb_2).excluded = .no ∧
      ((e check_c4e0bfa237bb_2).primary "县级以上人民政府人力资源和社会保障主管部门对与劳动者形成劳动关系的企业、民办非企业单位、个体经济组织、国家机关、事业单位、社会团体（以下简称用人单位）及社会职业介绍、职业培训、职业技能鉴定机构（以下简称劳动中介与服务机构）的劳动保障监察" = .yes ∨ extensionFact check_c4e0bfa237bb_2 (e check_c4e0bfa237bb_2) = .yes) :=
  review_iff check_c4e0bfa237bb_2 e
example : tests check_c4e0bfa237bb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第二条（节选）　本条例适用于本市行政区域内噪声污染的防治。
地域与主事项核对
-/
def check_7ce56fcc2d7c_2 : Rule := ⟨"本市行政区域内", "噪声污染的防治", none⟩
theorem rule_7ce56fcc2d7c_2 (e : Evidence) :
    matched (review check_7ce56fcc2d7c_2 e) ↔ (e check_7ce56fcc2d7c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7ce56fcc2d7c_2).excluded = .no ∧
      ((e check_7ce56fcc2d7c_2).primary "噪声污染的防治" = .yes ∨ extensionFact check_7ce56fcc2d7c_2 (e check_7ce56fcc2d7c_2) = .yes) :=
  review_iff check_7ce56fcc2d7c_2 e
example : tests check_7ce56fcc2d7c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第二条（节选）　本市行政区域内学生校外就餐休息场所的卫生管理、食品安全适用本条例。
地域与主事项核对
-/
def check_d3559e3e08d8_2 : Rule := ⟨"本市行政区域内", "学生校外就餐休息场所的卫生管理、食品安全", none⟩
theorem rule_d3559e3e08d8_2 (e : Evidence) :
    matched (review check_d3559e3e08d8_2 e) ↔ (e check_d3559e3e08d8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d3559e3e08d8_2).excluded = .no ∧
      ((e check_d3559e3e08d8_2).primary "学生校外就餐休息场所的卫生管理、食品安全" = .yes ∨ extensionFact check_d3559e3e08d8_2 (e check_d3559e3e08d8_2) = .yes) :=
  review_iff check_d3559e3e08d8_2 e
example : tests check_d3559e3e08d8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第二条（节选）　本市行政区域内的智慧城市建设及其管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_92b08fe211a7_2 : Rule := ⟨"本市行政区域内", "的智慧城市建设", (some "及其管理活动")⟩
theorem rule_92b08fe211a7_2 (e : Evidence) :
    matched (review check_92b08fe211a7_2 e) ↔ (e check_92b08fe211a7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_92b08fe211a7_2).excluded = .no ∧
      ((e check_92b08fe211a7_2).primary "的智慧城市建设" = .yes ∨ extensionFact check_92b08fe211a7_2 (e check_92b08fe211a7_2) = .yes) :=
  review_iff check_92b08fe211a7_2 e
example : tests check_92b08fe211a7_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
原文节选
第二条（节选）　本市行政区域内治理乱涂写、乱刻画、乱张贴适用本办法。
地域与主事项核对
-/
def check_c15825dd3461_2 : Rule := ⟨"本市行政区域内", "治理乱涂写、乱刻画、乱张贴", none⟩
theorem rule_c15825dd3461_2 (e : Evidence) :
    matched (review check_c15825dd3461_2 e) ↔ (e check_c15825dd3461_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c15825dd3461_2).excluded = .no ∧
      ((e check_c15825dd3461_2).primary "治理乱涂写、乱刻画、乱张贴" = .yes ∨ extensionFact check_c15825dd3461_2 (e check_c15825dd3461_2) = .yes) :=
  review_iff check_c15825dd3461_2 e
example : tests check_c15825dd3461_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
