import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《娄底市户外广告和招牌设置管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d66f53beb326a
原文节选
第二条（节选）　本市行政区域内的城市、县城建成区以及市、县（市、区）人民政府确定实行城市化管理的其他区域的户外广告和招牌的设置管理活动，适用本规定。
地域与主事项核对
-/
def check_e8a57e1c866d_2 : Rule := ⟨"本市行政区域内", "的城市、县城建成区以及市、县（市、区）人民政府确定实行城市化管理的其他区域的户外广告和招牌的设置管理活动", none⟩
theorem rule_e8a57e1c866d_2 (e : Evidence) :
    matched (review check_e8a57e1c866d_2 e) ↔ (e check_e8a57e1c866d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e8a57e1c866d_2).excluded = .no ∧
      ((e check_e8a57e1c866d_2).primary "的城市、县城建成区以及市、县（市、区）人民政府确定实行城市化管理的其他区域的户外广告和招牌的设置管理活动" = .yes ∨ extensionFact check_e8a57e1c866d_2 (e check_e8a57e1c866d_2) = .yes) :=
  review_iff check_e8a57e1c866d_2 e
example : tests check_e8a57e1c866d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《娄底市电动汽车充电设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301972026f44a1762
原文节选
第一条（节选）　本市行政区域内电动汽车充电设施（以下简称充电设施）的规划建设、运营服务等相关管理活动适用本规定。
地域与主事项核对
-/
def check_45a106cf7647_1 : Rule := ⟨"本市行政区域内", "电动汽车充电设施（以下简称充电设施）的规划建设、运营服务等相关管理活动", none⟩
theorem rule_45a106cf7647_1 (e : Evidence) :
    matched (review check_45a106cf7647_1 e) ↔ (e check_45a106cf7647_1).withinArea "本市行政区域内" = .yes ∧
      (e check_45a106cf7647_1).excluded = .no ∧
      ((e check_45a106cf7647_1).primary "电动汽车充电设施（以下简称充电设施）的规划建设、运营服务等相关管理活动" = .yes ∨ extensionFact check_45a106cf7647_1 (e check_45a106cf7647_1) = .yes) :=
  review_iff check_45a106cf7647_1 e
example : tests check_45a106cf7647_1 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
