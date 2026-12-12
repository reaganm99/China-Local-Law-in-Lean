import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第二条（节选）　本市行政区域内的专利申请权和专利权管理、专利实施与许可、专利信息传播利用、专利服务机构管理、专利行政保护及其他与专利管理有关的活动适用本条例。
地域与主事项核对
-/
def check_fdfd0380d46d_2 : Rule := ⟨"本市行政区域内", "的专利申请权和专利权管理、专利实施与许可、专利信息传播利用、专利服务机构管理、专利行政保护及其他与专利管理有关的活动", none⟩
theorem rule_fdfd0380d46d_2 (e : Evidence) :
    matched (review check_fdfd0380d46d_2 e) ↔ (e check_fdfd0380d46d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_fdfd0380d46d_2).excluded = .no ∧
      ((e check_fdfd0380d46d_2).primary "的专利申请权和专利权管理、专利实施与许可、专利信息传播利用、专利服务机构管理、专利行政保护及其他与专利管理有关的活动" = .yes ∨ extensionFact check_fdfd0380d46d_2 (e check_fdfd0380d46d_2) = .yes) :=
  review_iff check_fdfd0380d46d_2 e
example : tests check_fdfd0380d46d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第二条（节选）　本市行政区域内中小学校安全工作适用本条例。
地域与主事项核对
-/
def check_7833e3d77cd0_2 : Rule := ⟨"本市行政区域内", "中小学校安全工作", none⟩
theorem rule_7833e3d77cd0_2 (e : Evidence) :
    matched (review check_7833e3d77cd0_2 e) ↔ (e check_7833e3d77cd0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7833e3d77cd0_2).excluded = .no ∧
      ((e check_7833e3d77cd0_2).primary "中小学校安全工作" = .yes ∨ extensionFact check_7833e3d77cd0_2 (e check_7833e3d77cd0_2) = .yes) :=
  review_iff check_7833e3d77cd0_2 e
example : tests check_7833e3d77cd0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二条（节选）　本市行政区域内基本生态控制线的管理适用本条例。
地域与主事项核对
-/
def check_2d0221cc7fc0_2 : Rule := ⟨"本市行政区域内", "基本生态控制线的管理", none⟩
theorem rule_2d0221cc7fc0_2 (e : Evidence) :
    matched (review check_2d0221cc7fc0_2 e) ↔ (e check_2d0221cc7fc0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2d0221cc7fc0_2).excluded = .no ∧
      ((e check_2d0221cc7fc0_2).primary "基本生态控制线的管理" = .yes ∨ extensionFact check_2d0221cc7fc0_2 (e check_2d0221cc7fc0_2) = .yes) :=
  review_iff check_2d0221cc7fc0_2 e
example : tests check_2d0221cc7fc0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第二条（节选）　本条例适用于本市行政区域内府澴河流域的水资源保护与利用、水污染防治、生态保护与修复及其监督管理活动。
地域和管理活动扩展核对
-/
def check_adeab8e113c9_2 : Rule := ⟨"本市行政区域内", "府澴河流域的水资源保护与利用、水污染防治、生态保护与修复", (some "及其监督管理活动")⟩
theorem rule_adeab8e113c9_2 (e : Evidence) :
    matched (review check_adeab8e113c9_2 e) ↔ (e check_adeab8e113c9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_adeab8e113c9_2).excluded = .no ∧
      ((e check_adeab8e113c9_2).primary "府澴河流域的水资源保护与利用、水污染防治、生态保护与修复" = .yes ∨ extensionFact check_adeab8e113c9_2 (e check_adeab8e113c9_2) = .yes) :=
  review_iff check_adeab8e113c9_2 e
example : tests check_adeab8e113c9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第二条（节选）　本条例适用于本市行政区域内智能网联汽车产业发展、技术创新、基础设施建设、推广应用、安全保障与服务保障等相关活动。
地域与主事项核对
-/
def check_b436d893e56e_2 : Rule := ⟨"本市行政区域内", "智能网联汽车产业发展、技术创新、基础设施建设、推广应用、安全保障与服务保障等相关活动", none⟩
theorem rule_b436d893e56e_2 (e : Evidence) :
    matched (review check_b436d893e56e_2 e) ↔ (e check_b436d893e56e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b436d893e56e_2).excluded = .no ∧
      ((e check_b436d893e56e_2).primary "智能网联汽车产业发展、技术创新、基础设施建设、推广应用、安全保障与服务保障等相关活动" = .yes ∨ extensionFact check_b436d893e56e_2 (e check_b436d893e56e_2) = .yes) :=
  review_iff check_b436d893e56e_2 e
example : tests check_b436d893e56e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第二条（节选）　本市行政区域内机动车和非道路移动机械排气污染的防治适用本条例。
地域与主事项核对
-/
def check_3e1c0df76e8c_2 : Rule := ⟨"本市行政区域内", "机动车和非道路移动机械排气污染的防治", none⟩
theorem rule_3e1c0df76e8c_2 (e : Evidence) :
    matched (review check_3e1c0df76e8c_2 e) ↔ (e check_3e1c0df76e8c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3e1c0df76e8c_2).excluded = .no ∧
      ((e check_3e1c0df76e8c_2).primary "机动车和非道路移动机械排气污染的防治" = .yes ∨ extensionFact check_3e1c0df76e8c_2 (e check_3e1c0df76e8c_2) = .yes) :=
  review_iff check_3e1c0df76e8c_2 e
example : tests check_3e1c0df76e8c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二条（节选）　本市行政区域内森林、林木、林地及野生动物、植物的保护和管理，适用本办法。
地域和管理活动扩展核对
-/
def check_5119c85ef7da_2 : Rule := ⟨"本市行政区域内", "森林、林木、林地及野生动物、植物的保护", (some "和管理")⟩
theorem rule_5119c85ef7da_2 (e : Evidence) :
    matched (review check_5119c85ef7da_2 e) ↔ (e check_5119c85ef7da_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5119c85ef7da_2).excluded = .no ∧
      ((e check_5119c85ef7da_2).primary "森林、林木、林地及野生动物、植物的保护" = .yes ∨ extensionFact check_5119c85ef7da_2 (e check_5119c85ef7da_2) = .yes) :=
  review_iff check_5119c85ef7da_2 e
example : tests check_5119c85ef7da_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
