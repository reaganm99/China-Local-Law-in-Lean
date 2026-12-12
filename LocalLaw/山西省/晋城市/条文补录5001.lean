import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第二条（节选）　本市行政区域内沁河流域的流域协同与规划、水环境保护与治理、生态涵养与修复以及监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_597826c4111f_2 : Rule := ⟨"本市行政区域内", "沁河流域的流域协同与规划、水环境保护与治理、生态涵养与修复以及监督管理等活动", none⟩
theorem rule_597826c4111f_2 (e : Evidence) :
    matched (review check_597826c4111f_2 e) ↔ (e check_597826c4111f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_597826c4111f_2).excluded = .no ∧
      ((e check_597826c4111f_2).primary "沁河流域的流域协同与规划、水环境保护与治理、生态涵养与修复以及监督管理等活动" = .yes ∨ extensionFact check_597826c4111f_2 (e check_597826c4111f_2) = .yes) :=
  review_iff check_597826c4111f_2 e
example : tests check_597826c4111f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第二条（节选）　本市行政区域内电动汽车充电基础设施的规划建设、运营管理和保障促进等适用本条例。
地域与主事项核对
-/
def check_9fda3f706ca9_2 : Rule := ⟨"本市行政区域内", "电动汽车充电基础设施的规划建设、运营管理和保障促进等", none⟩
theorem rule_9fda3f706ca9_2 (e : Evidence) :
    matched (review check_9fda3f706ca9_2 e) ↔ (e check_9fda3f706ca9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9fda3f706ca9_2).excluded = .no ∧
      ((e check_9fda3f706ca9_2).primary "电动汽车充电基础设施的规划建设、运营管理和保障促进等" = .yes ∨ extensionFact check_9fda3f706ca9_2 (e check_9fda3f706ca9_2) = .yes) :=
  review_iff check_9fda3f706ca9_2 e
example : tests check_9fda3f706ca9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第二条（节选）　本市行政区域内电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置和监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_902c95b2f951_2 : Rule := ⟨"本市行政区域内", "电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置", (some "和监督管理")⟩
theorem rule_902c95b2f951_2 (e : Evidence) :
    matched (review check_902c95b2f951_2 e) ↔ (e check_902c95b2f951_2).withinArea "本市行政区域内" = .yes ∧
      (e check_902c95b2f951_2).excluded = .no ∧
      ((e check_902c95b2f951_2).primary "电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测、应急处置" = .yes ∨ extensionFact check_902c95b2f951_2 (e check_902c95b2f951_2) = .yes) :=
  review_iff check_902c95b2f951_2 e
example : tests check_902c95b2f951_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
