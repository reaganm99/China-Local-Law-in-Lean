import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二条（节选）　在本市行政区域内促进中小企业发展工作适用本条例。
地域与主事项核对
-/
def check_0463d0d9bf6c_2 : Rule := ⟨"本市行政区域内", "促进中小企业发展工作", none⟩
theorem rule_0463d0d9bf6c_2 (e : Evidence) :
    matched (review check_0463d0d9bf6c_2 e) ↔ (e check_0463d0d9bf6c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0463d0d9bf6c_2).excluded = .no ∧
      ((e check_0463d0d9bf6c_2).primary "促进中小企业发展工作" = .yes ∨ extensionFact check_0463d0d9bf6c_2 (e check_0463d0d9bf6c_2) = .yes) :=
  review_iff check_0463d0d9bf6c_2 e
example : tests check_0463d0d9bf6c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第二条（节选）　本市行政区域内古树名木的保护适用本条例。
地域与主事项核对
-/
def check_9f8125b16bc6_2 : Rule := ⟨"本市行政区域内", "古树名木的保护", none⟩
theorem rule_9f8125b16bc6_2 (e : Evidence) :
    matched (review check_9f8125b16bc6_2 e) ↔ (e check_9f8125b16bc6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9f8125b16bc6_2).excluded = .no ∧
      ((e check_9f8125b16bc6_2).primary "古树名木的保护" = .yes ∨ extensionFact check_9f8125b16bc6_2 (e check_9f8125b16bc6_2) = .yes) :=
  review_iff check_9f8125b16bc6_2 e
example : tests check_9f8125b16bc6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第二条（节选）　本市行政区域内由市人民政府管理的铁路、专用铁路、铁路专用线（简称地方铁路）的规划、建设、运营管理和安全保护适用本条例。
地域与主事项核对
-/
def check_cb0a7a86f671_2 : Rule := ⟨"本市行政区域内", "由市人民政府管理的铁路、专用铁路、铁路专用线（简称地方铁路）的规划、建设、运营管理和安全保护", none⟩
theorem rule_cb0a7a86f671_2 (e : Evidence) :
    matched (review check_cb0a7a86f671_2 e) ↔ (e check_cb0a7a86f671_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cb0a7a86f671_2).excluded = .no ∧
      ((e check_cb0a7a86f671_2).primary "由市人民政府管理的铁路、专用铁路、铁路专用线（简称地方铁路）的规划、建设、运营管理和安全保护" = .yes ∨ extensionFact check_cb0a7a86f671_2 (e check_cb0a7a86f671_2) = .yes) :=
  review_iff check_cb0a7a86f671_2 e
example : tests check_cb0a7a86f671_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二条（节选）　本市行政区域内工业遗产的调查、认定、保护、利用及其监督管理活动,适用本条例。
地域与主事项核对
-/
def check_217b2e9e0490_2 : Rule := ⟨"本市行政区域内", "工业遗产的调查、认定、保护、利用及其监督管理活动,", none⟩
theorem rule_217b2e9e0490_2 (e : Evidence) :
    matched (review check_217b2e9e0490_2 e) ↔ (e check_217b2e9e0490_2).withinArea "本市行政区域内" = .yes ∧
      (e check_217b2e9e0490_2).excluded = .no ∧
      ((e check_217b2e9e0490_2).primary "工业遗产的调查、认定、保护、利用及其监督管理活动," = .yes ∨ extensionFact check_217b2e9e0490_2 (e check_217b2e9e0490_2) = .yes) :=
  review_iff check_217b2e9e0490_2 e
example : tests check_217b2e9e0490_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二条（节选）　本市行政区域内开展的志愿服务和与志愿服务有关的活动，以及对志愿服务活动的支持与保障适用本条例。
地域与主事项核对
-/
def check_984b0df7da74_2 : Rule := ⟨"本市行政区域内", "开展的志愿服务和与志愿服务有关的活动，以及对志愿服务活动的支持与保障", none⟩
theorem rule_984b0df7da74_2 (e : Evidence) :
    matched (review check_984b0df7da74_2 e) ↔ (e check_984b0df7da74_2).withinArea "本市行政区域内" = .yes ∧
      (e check_984b0df7da74_2).excluded = .no ∧
      ((e check_984b0df7da74_2).primary "开展的志愿服务和与志愿服务有关的活动，以及对志愿服务活动的支持与保障" = .yes ∨ extensionFact check_984b0df7da74_2 (e check_984b0df7da74_2) = .yes) :=
  review_iff check_984b0df7da74_2 e
example : tests check_984b0df7da74_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
