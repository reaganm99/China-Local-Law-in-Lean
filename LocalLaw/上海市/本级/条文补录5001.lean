import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第二条（节选）　本条例适用于本市行政区域内公共汽车和电车客运的经营及其相关的管理活动。
地域与主事项核对
-/
def check_af824487afce_2 : Rule := ⟨"本市行政区域内", "公共汽车和电车客运的经营及其相关的管理活动", none⟩
theorem rule_af824487afce_2 (e : Evidence) :
    matched (review check_af824487afce_2 e) ↔ (e check_af824487afce_2).withinArea "本市行政区域内" = .yes ∧
      (e check_af824487afce_2).excluded = .no ∧
      ((e check_af824487afce_2).primary "公共汽车和电车客运的经营及其相关的管理活动" = .yes ∨ extensionFact check_af824487afce_2 (e check_af824487afce_2) = .yes) :=
  review_iff check_af824487afce_2 e
example : tests check_af824487afce_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二条（节选）　本市行政区域内历史文化风貌区、风貌保护街坊、风貌保护道路、风貌保护河道（以下统称历史风貌区）和优秀历史建筑等保护对象的确定及其保护管理，适用本条例。
地域与主事项核对
-/
def check_2fb566997ab1_2 : Rule := ⟨"本市行政区域内", "历史文化风貌区、风貌保护街坊、风貌保护道路、风貌保护河道（以下统称历史风貌区）和优秀历史建筑等保护对象的确定及其保护管理", none⟩
theorem rule_2fb566997ab1_2 (e : Evidence) :
    matched (review check_2fb566997ab1_2 e) ↔ (e check_2fb566997ab1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2fb566997ab1_2).excluded = .no ∧
      ((e check_2fb566997ab1_2).primary "历史文化风貌区、风貌保护街坊、风貌保护道路、风貌保护河道（以下统称历史风貌区）和优秀历史建筑等保护对象的确定及其保护管理" = .yes ∨ extensionFact check_2fb566997ab1_2 (e check_2fb566997ab1_2) = .yes) :=
  review_iff check_2fb566997ab1_2 e
example : tests check_2fb566997ab1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第二条（节选）　本市行政区域内对文物的保护、利用及其相关管理，适用本条例。
地域和管理活动扩展核对
-/
def check_016c7267f7f9_2 : Rule := ⟨"本市行政区域内", "对文物的保护、利用", (some "及其相关管理")⟩
theorem rule_016c7267f7f9_2 (e : Evidence) :
    matched (review check_016c7267f7f9_2 e) ↔ (e check_016c7267f7f9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_016c7267f7f9_2).excluded = .no ∧
      ((e check_016c7267f7f9_2).primary "对文物的保护、利用" = .yes ∨ extensionFact check_016c7267f7f9_2 (e check_016c7267f7f9_2) = .yes) :=
  review_iff check_016c7267f7f9_2 e
example : tests check_016c7267f7f9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第二条（节选）　在本市行政区域内的单位和个人适用本条例。
地域与主事项核对
-/
def check_467b73f31d73_2 : Rule := ⟨"本市行政区域内", "的单位和个人", none⟩
theorem rule_467b73f31d73_2 (e : Evidence) :
    matched (review check_467b73f31d73_2 e) ↔ (e check_467b73f31d73_2).withinArea "本市行政区域内" = .yes ∧
      (e check_467b73f31d73_2).excluded = .no ∧
      ((e check_467b73f31d73_2).primary "的单位和个人" = .yes ∨ extensionFact check_467b73f31d73_2 (e check_467b73f31d73_2) = .yes) :=
  review_iff check_467b73f31d73_2 e
example : tests check_467b73f31d73_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二条（节选）　本条例适用于本市行政区域内的环境保护及其相关的管理活动。
地域与主事项核对
-/
def check_5065a928fc91_2 : Rule := ⟨"本市行政区域内", "的环境保护及其相关的管理活动", none⟩
theorem rule_5065a928fc91_2 (e : Evidence) :
    matched (review check_5065a928fc91_2 e) ↔ (e check_5065a928fc91_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5065a928fc91_2).excluded = .no ∧
      ((e check_5065a928fc91_2).primary "的环境保护及其相关的管理活动" = .yes ∨ extensionFact check_5065a928fc91_2 (e check_5065a928fc91_2) = .yes) :=
  review_iff check_5065a928fc91_2 e
example : tests check_5065a928fc91_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第二条（节选）　本条例适用于本市行政区域内种植和养护树木花草等绿化的规划、建设、保护和管理。
地域和管理活动扩展核对
-/
def check_56ed3d6c96c9_2 : Rule := ⟨"本市行政区域内", "种植和养护树木花草等绿化的规划、建设、保护", (some "和管理")⟩
theorem rule_56ed3d6c96c9_2 (e : Evidence) :
    matched (review check_56ed3d6c96c9_2 e) ↔ (e check_56ed3d6c96c9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_56ed3d6c96c9_2).excluded = .no ∧
      ((e check_56ed3d6c96c9_2).primary "种植和养护树木花草等绿化的规划、建设、保护" = .yes ∨ extensionFact check_56ed3d6c96c9_2 (e check_56ed3d6c96c9_2) = .yes) :=
  review_iff check_56ed3d6c96c9_2 e
example : tests check_56ed3d6c96c9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第二条（节选）　本市行政区域内职业学校教育、职业培训及其相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_e2b9ecad8a81_2 : Rule := ⟨"本市行政区域内", "职业学校教育、职业培训", (some "及其相关管理活动")⟩
theorem rule_e2b9ecad8a81_2 (e : Evidence) :
    matched (review check_e2b9ecad8a81_2 e) ↔ (e check_e2b9ecad8a81_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e2b9ecad8a81_2).excluded = .no ∧
      ((e check_e2b9ecad8a81_2).primary "职业学校教育、职业培训" = .yes ∨ extensionFact check_e2b9ecad8a81_2 (e check_e2b9ecad8a81_2) = .yes) :=
  review_iff check_e2b9ecad8a81_2 e
example : tests check_e2b9ecad8a81_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
