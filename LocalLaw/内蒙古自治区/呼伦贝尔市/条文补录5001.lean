import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《呼伦贝尔市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45
原文节选
第二条（节选）　本条例适用于本市行政区域内的建成区、开发区、国家重点镇等实行城市管理的地区。
地域与主事项核对
-/
def check_9b3e344dd748_2 : Rule := ⟨"本市行政区域内", "的建成区、开发区、国家重点镇等实行城市管理的地区", none⟩
theorem rule_9b3e344dd748_2 (e : Evidence) :
    matched (review check_9b3e344dd748_2 e) ↔ (e check_9b3e344dd748_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9b3e344dd748_2).excluded = .no ∧
      ((e check_9b3e344dd748_2).primary "的建成区、开发区、国家重点镇等实行城市管理的地区" = .yes ∨ extensionFact check_9b3e344dd748_2 (e check_9b3e344dd748_2) = .yes) :=
  review_iff check_9b3e344dd748_2 e
example : tests check_9b3e344dd748_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第二条（节选）　本条例适用于本市行政区域内市、旗（市、区）人民政府所在地城镇开发边界内绿化的规划、建设、保护及管理等工作。
地域与主事项核对
-/
def check_716b915a4f5e_2 : Rule := ⟨"本市行政区域内", "市、旗（市、区）人民政府所在地城镇开发边界内绿化的规划、建设、保护及管理等工作", none⟩
theorem rule_716b915a4f5e_2 (e : Evidence) :
    matched (review check_716b915a4f5e_2 e) ↔ (e check_716b915a4f5e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_716b915a4f5e_2).excluded = .no ∧
      ((e check_716b915a4f5e_2).primary "市、旗（市、区）人民政府所在地城镇开发边界内绿化的规划、建设、保护及管理等工作" = .yes ∨ extensionFact check_716b915a4f5e_2 (e check_716b915a4f5e_2) = .yes) :=
  review_iff check_716b915a4f5e_2 e
example : tests check_716b915a4f5e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第二条（节选）　本市行政区域内的祭祀活动适用本条例。
地域与主事项核对
-/
def check_d0747b4b4e1d_2 : Rule := ⟨"本市行政区域内", "的祭祀活动", none⟩
theorem rule_d0747b4b4e1d_2 (e : Evidence) :
    matched (review check_d0747b4b4e1d_2 e) ↔ (e check_d0747b4b4e1d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d0747b4b4e1d_2).excluded = .no ∧
      ((e check_d0747b4b4e1d_2).primary "的祭祀活动" = .yes ∨ extensionFact check_d0747b4b4e1d_2 (e check_d0747b4b4e1d_2) = .yes) :=
  review_iff check_d0747b4b4e1d_2 e
example : tests check_d0747b4b4e1d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
