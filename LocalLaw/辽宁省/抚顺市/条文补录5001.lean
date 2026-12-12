import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《抚顺市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097
原文节选
第二条（节选）　本市行政区域内由市人民政府管理的铁路、专用铁路、铁路专用线（统称地方铁路）的规划、建设、运营管理和安全保护适用本条例。
地域与主事项核对
-/
def check_970e82d344b8_2 : Rule := ⟨"本市行政区域内", "由市人民政府管理的铁路、专用铁路、铁路专用线（统称地方铁路）的规划、建设、运营管理和安全保护", none⟩
theorem rule_970e82d344b8_2 (e : Evidence) :
    matched (review check_970e82d344b8_2 e) ↔ (e check_970e82d344b8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_970e82d344b8_2).excluded = .no ∧
      ((e check_970e82d344b8_2).primary "由市人民政府管理的铁路、专用铁路、铁路专用线（统称地方铁路）的规划、建设、运营管理和安全保护" = .yes ∨ extensionFact check_970e82d344b8_2 (e check_970e82d344b8_2) = .yes) :=
  review_iff check_970e82d344b8_2 e
example : tests check_970e82d344b8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第二条（节选）　本市行政区域内的志愿服务组织和志愿者及其服务活动适用本条例。
地域与主事项核对
-/
def check_50f6d1ab0b4c_2 : Rule := ⟨"本市行政区域内", "的志愿服务组织和志愿者及其服务活动", none⟩
theorem rule_50f6d1ab0b4c_2 (e : Evidence) :
    matched (review check_50f6d1ab0b4c_2 e) ↔ (e check_50f6d1ab0b4c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_50f6d1ab0b4c_2).excluded = .no ∧
      ((e check_50f6d1ab0b4c_2).primary "的志愿服务组织和志愿者及其服务活动" = .yes ∨ extensionFact check_50f6d1ab0b4c_2 (e check_50f6d1ab0b4c_2) = .yes) :=
  review_iff check_50f6d1ab0b4c_2 e
example : tests check_50f6d1ab0b4c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第二条（节选）　本条例适用于本市行政区域内红色资源的发掘、调查认定、保护管理、传承利用及其他相关工作。
地域与主事项核对
-/
def check_b828ce1a951d_2 : Rule := ⟨"本市行政区域内", "红色资源的发掘、调查认定、保护管理、传承利用及其他相关工作", none⟩
theorem rule_b828ce1a951d_2 (e : Evidence) :
    matched (review check_b828ce1a951d_2 e) ↔ (e check_b828ce1a951d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b828ce1a951d_2).excluded = .no ∧
      ((e check_b828ce1a951d_2).primary "红色资源的发掘、调查认定、保护管理、传承利用及其他相关工作" = .yes ∨ extensionFact check_b828ce1a951d_2 (e check_b828ce1a951d_2) = .yes) :=
  review_iff check_b828ce1a951d_2 e
example : tests check_b828ce1a951d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第二条（节选）　本市行政区域内自主创新的促进行为适用本条例。
地域与主事项核对
-/
def check_a3d245287a44_2 : Rule := ⟨"本市行政区域内", "自主创新的促进行为", none⟩
theorem rule_a3d245287a44_2 (e : Evidence) :
    matched (review check_a3d245287a44_2 e) ↔ (e check_a3d245287a44_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a3d245287a44_2).excluded = .no ∧
      ((e check_a3d245287a44_2).primary "自主创新的促进行为" = .yes ∨ extensionFact check_a3d245287a44_2 (e check_a3d245287a44_2) = .yes) :=
  review_iff check_a3d245287a44_2 e
example : tests check_a3d245287a44_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
