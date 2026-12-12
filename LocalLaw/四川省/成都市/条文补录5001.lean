import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第三条（节选）　本市行政区域内公园的规划、建设、管理适用本条例。
地域与主事项核对
-/
def check_150ddaea0c1c_3 : Rule := ⟨"本市行政区域内", "公园的规划、建设、管理", none⟩
theorem rule_150ddaea0c1c_3 (e : Evidence) :
    matched (review check_150ddaea0c1c_3 e) ↔ (e check_150ddaea0c1c_3).withinArea "本市行政区域内" = .yes ∧
      (e check_150ddaea0c1c_3).excluded = .no ∧
      ((e check_150ddaea0c1c_3).primary "公园的规划、建设、管理" = .yes ∨ extensionFact check_150ddaea0c1c_3 (e check_150ddaea0c1c_3) = .yes) :=
  review_iff check_150ddaea0c1c_3 e
example : tests check_150ddaea0c1c_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第二条（节选）　本市行政区域内的养老服务及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_f429f881d0e9_2 : Rule := ⟨"本市行政区域内", "的养老服务", (some "及其监督管理")⟩
theorem rule_f429f881d0e9_2 (e : Evidence) :
    matched (review check_f429f881d0e9_2 e) ↔ (e check_f429f881d0e9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f429f881d0e9_2).excluded = .no ∧
      ((e check_f429f881d0e9_2).primary "的养老服务" = .yes ∨ extensionFact check_f429f881d0e9_2 (e check_f429f881d0e9_2) = .yes) :=
  review_iff check_f429f881d0e9_2 e
example : tests check_f429f881d0e9_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二条（节选）　本条例适用于本市行政区域内历史建筑和历史文化街区的认定、保护及其监督管理活动。
地域和管理活动扩展核对
-/
def check_25e98c4a04dc_2 : Rule := ⟨"本市行政区域内", "历史建筑和历史文化街区的认定、保护", (some "及其监督管理活动")⟩
theorem rule_25e98c4a04dc_2 (e : Evidence) :
    matched (review check_25e98c4a04dc_2 e) ↔ (e check_25e98c4a04dc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_25e98c4a04dc_2).excluded = .no ∧
      ((e check_25e98c4a04dc_2).primary "历史建筑和历史文化街区的认定、保护" = .yes ∨ extensionFact check_25e98c4a04dc_2 (e check_25e98c4a04dc_2) = .yes) :=
  review_iff check_25e98c4a04dc_2 e
example : tests check_25e98c4a04dc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第二条（节选）　本条例适用于本市行政区域内城镇排水与污水处理的规划和城镇排水与污水处理设施的建设、维护、保护及其相关监督管理活动。
地域和管理活动扩展核对
-/
def check_c61c57343173_2 : Rule := ⟨"本市行政区域内", "城镇排水与污水处理的规划和城镇排水与污水处理设施的建设、维护、保护", (some "及其相关监督管理活动")⟩
theorem rule_c61c57343173_2 (e : Evidence) :
    matched (review check_c61c57343173_2 e) ↔ (e check_c61c57343173_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c61c57343173_2).excluded = .no ∧
      ((e check_c61c57343173_2).primary "城镇排水与污水处理的规划和城镇排水与污水处理设施的建设、维护、保护" = .yes ∨ extensionFact check_c61c57343173_2 (e check_c61c57343173_2) = .yes) :=
  review_iff check_c61c57343173_2 e
example : tests check_c61c57343173_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《成都市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
原文节选
第二条（节选）　本市行政区域内的志愿服务、志愿者组织、志愿者适用本条例。
地域与主事项核对
-/
def check_f8cb3d6c8e7b_2 : Rule := ⟨"本市行政区域内", "的志愿服务、志愿者组织、志愿者", none⟩
theorem rule_f8cb3d6c8e7b_2 (e : Evidence) :
    matched (review check_f8cb3d6c8e7b_2 e) ↔ (e check_f8cb3d6c8e7b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f8cb3d6c8e7b_2).excluded = .no ∧
      ((e check_f8cb3d6c8e7b_2).primary "的志愿服务、志愿者组织、志愿者" = .yes ∨ extensionFact check_f8cb3d6c8e7b_2 (e check_f8cb3d6c8e7b_2) = .yes) :=
  review_iff check_f8cb3d6c8e7b_2 e
example : tests check_f8cb3d6c8e7b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第二条（节选）　本规定适用于本市行政区域内摩托车的生产、销售、登记、维修、行驶等管理。
地域与主事项核对
-/
def check_e4e65d7c4a9f_2 : Rule := ⟨"本市行政区域内", "摩托车的生产、销售、登记、维修、行驶等管理", none⟩
theorem rule_e4e65d7c4a9f_2 (e : Evidence) :
    matched (review check_e4e65d7c4a9f_2 e) ↔ (e check_e4e65d7c4a9f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e4e65d7c4a9f_2).excluded = .no ∧
      ((e check_e4e65d7c4a9f_2).primary "摩托车的生产、销售、登记、维修、行驶等管理" = .yes ∨ extensionFact check_e4e65d7c4a9f_2 (e check_e4e65d7c4a9f_2) = .yes) :=
  review_iff check_e4e65d7c4a9f_2 e
example : tests check_e4e65d7c4a9f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
