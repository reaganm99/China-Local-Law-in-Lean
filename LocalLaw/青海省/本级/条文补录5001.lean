import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第二条（节选）　本省行政区域内企业工资集体协商，适用本条例。
地域与主事项核对
-/
def check_2e4dd505878b_2 : Rule := ⟨"本省行政区域内", "企业工资集体协商", none⟩
theorem rule_2e4dd505878b_2 (e : Evidence) :
    matched (review check_2e4dd505878b_2 e) ↔ (e check_2e4dd505878b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2e4dd505878b_2).excluded = .no ∧
      ((e check_2e4dd505878b_2).primary "企业工资集体协商" = .yes ∨ extensionFact check_2e4dd505878b_2 (e check_2e4dd505878b_2) = .yes) :=
  review_iff check_2e4dd505878b_2 e
example : tests check_2e4dd505878b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第二条（节选）　本省行政区域内促进民族团结进步的各项工作,适用本条例。
地域与主事项核对
-/
def check_6692b44af5fb_2 : Rule := ⟨"本省行政区域内", "促进民族团结进步的各项工作,", none⟩
theorem rule_6692b44af5fb_2 (e : Evidence) :
    matched (review check_6692b44af5fb_2 e) ↔ (e check_6692b44af5fb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6692b44af5fb_2).excluded = .no ∧
      ((e check_6692b44af5fb_2).primary "促进民族团结进步的各项工作," = .yes ∨ extensionFact check_6692b44af5fb_2 (e check_6692b44af5fb_2) = .yes) :=
  review_iff check_6692b44af5fb_2 e
example : tests check_6692b44af5fb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二条（节选）　本省行政区域内国道、省道、县道、乡道的公路路政管理及相关活动适用本条例。
地域与主事项核对
-/
def check_15f3f914075c_2 : Rule := ⟨"本省行政区域内", "国道、省道、县道、乡道的公路路政管理及相关活动", none⟩
theorem rule_15f3f914075c_2 (e : Evidence) :
    matched (review check_15f3f914075c_2 e) ↔ (e check_15f3f914075c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_15f3f914075c_2).excluded = .no ∧
      ((e check_15f3f914075c_2).primary "国道、省道、县道、乡道的公路路政管理及相关活动" = .yes ∨ extensionFact check_15f3f914075c_2 (e check_15f3f914075c_2) = .yes) :=
  review_iff check_15f3f914075c_2 e
example : tests check_15f3f914075c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二条（节选）　本省行政区域内对家庭暴力的预防、处置、受害人救助等活动适用本条例。
地域与主事项核对
-/
def check_a22419e101fd_2 : Rule := ⟨"本省行政区域内", "对家庭暴力的预防、处置、受害人救助等活动", none⟩
theorem rule_a22419e101fd_2 (e : Evidence) :
    matched (review check_a22419e101fd_2 e) ↔ (e check_a22419e101fd_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a22419e101fd_2).excluded = .no ∧
      ((e check_a22419e101fd_2).primary "对家庭暴力的预防、处置、受害人救助等活动" = .yes ∨ extensionFact check_a22419e101fd_2 (e check_a22419e101fd_2) = .yes) :=
  review_iff check_a22419e101fd_2 e
example : tests check_a22419e101fd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第二条（节选）　本条例适用于本省行政区域内的宗教事务及其管理活动。
地域和管理活动扩展核对
-/
def check_f3c20823b84a_2 : Rule := ⟨"本省行政区域内", "的宗教事务", (some "及其管理活动")⟩
theorem rule_f3c20823b84a_2 (e : Evidence) :
    matched (review check_f3c20823b84a_2 e) ↔ (e check_f3c20823b84a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f3c20823b84a_2).excluded = .no ∧
      ((e check_f3c20823b84a_2).primary "的宗教事务" = .yes ∨ extensionFact check_f3c20823b84a_2 (e check_f3c20823b84a_2) = .yes) :=
  review_iff check_f3c20823b84a_2 e
example : tests check_f3c20823b84a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第二条（节选）　本省行政区域内民用机场的规划与建设、安全运营与服务、净空与电磁环境保护及其相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_a87929740bc3_2 : Rule := ⟨"本省行政区域内", "民用机场的规划与建设、安全运营与服务、净空与电磁环境保护", (some "及其相关管理活动")⟩
theorem rule_a87929740bc3_2 (e : Evidence) :
    matched (review check_a87929740bc3_2 e) ↔ (e check_a87929740bc3_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a87929740bc3_2).excluded = .no ∧
      ((e check_a87929740bc3_2).primary "民用机场的规划与建设、安全运营与服务、净空与电磁环境保护" = .yes ∨ extensionFact check_a87929740bc3_2 (e check_a87929740bc3_2) = .yes) :=
  review_iff check_a87929740bc3_2 e
example : tests check_a87929740bc3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第二条（节选）　本条例适用于本省行政区域内湟水流域地表水体、地下水体的污染防治。
地域与主事项核对
-/
def check_886bc59cec07_2 : Rule := ⟨"本省行政区域内", "湟水流域地表水体、地下水体的污染防治", none⟩
theorem rule_886bc59cec07_2 (e : Evidence) :
    matched (review check_886bc59cec07_2 e) ↔ (e check_886bc59cec07_2).withinArea "本省行政区域内" = .yes ∧
      (e check_886bc59cec07_2).excluded = .no ∧
      ((e check_886bc59cec07_2).primary "湟水流域地表水体、地下水体的污染防治" = .yes ∨ extensionFact check_886bc59cec07_2 (e check_886bc59cec07_2) = .yes) :=
  review_iff check_886bc59cec07_2 e
example : tests check_886bc59cec07_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第二条（节选）　本省行政区域内物业管理及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_e5747f0801cf_2 : Rule := ⟨"本省行政区域内", "物业管理", (some "及其监督管理活动")⟩
theorem rule_e5747f0801cf_2 (e : Evidence) :
    matched (review check_e5747f0801cf_2 e) ↔ (e check_e5747f0801cf_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e5747f0801cf_2).excluded = .no ∧
      ((e check_e5747f0801cf_2).primary "物业管理" = .yes ∨ extensionFact check_e5747f0801cf_2 (e check_e5747f0801cf_2) = .yes) :=
  review_iff check_e5747f0801cf_2 e
example : tests check_e5747f0801cf_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第二条（节选）　本省行政区域内县级以上人民政府依法对本级人民政府所属部门、派出机关和下级人民政府以及法律法规授权的具有管理公共事务职能的组织（以下统称行政执法机关）的行政执法工作开展的行政系统内部监督适用本条例。
地域与主事项核对
-/
def check_5b672b06cc6b_2 : Rule := ⟨"本省行政区域内", "县级以上人民政府依法对本级人民政府所属部门、派出机关和下级人民政府以及法律法规授权的具有管理公共事务职能的组织（以下统称行政执法机关）的行政执法工作开展的行政系统内部监督", none⟩
theorem rule_5b672b06cc6b_2 (e : Evidence) :
    matched (review check_5b672b06cc6b_2 e) ↔ (e check_5b672b06cc6b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5b672b06cc6b_2).excluded = .no ∧
      ((e check_5b672b06cc6b_2).primary "县级以上人民政府依法对本级人民政府所属部门、派出机关和下级人民政府以及法律法规授权的具有管理公共事务职能的组织（以下统称行政执法机关）的行政执法工作开展的行政系统内部监督" = .yes ∨ extensionFact check_5b672b06cc6b_2 (e check_5b672b06cc6b_2) = .yes) :=
  review_iff check_5b672b06cc6b_2 e
example : tests check_5b672b06cc6b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
