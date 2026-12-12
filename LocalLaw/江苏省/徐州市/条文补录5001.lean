import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
原文节选
第二条（节选）　本市行政区域内城市和镇规划区内停车场规划、建设、使用和管理适用本条例。
地域和管理活动扩展核对
-/
def check_afc6089e8fc8_2 : Rule := ⟨"本市行政区域内", "城市和镇规划区内停车场规划、建设、使用", (some "和管理")⟩
theorem rule_afc6089e8fc8_2 (e : Evidence) :
    matched (review check_afc6089e8fc8_2 e) ↔ (e check_afc6089e8fc8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_afc6089e8fc8_2).excluded = .no ∧
      ((e check_afc6089e8fc8_2).primary "城市和镇规划区内停车场规划、建设、使用" = .yes ∨ extensionFact check_afc6089e8fc8_2 (e check_afc6089e8fc8_2) = .yes) :=
  review_iff check_afc6089e8fc8_2 e
example : tests check_afc6089e8fc8_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
原文节选
第二条（节选）　本市行政区域内城市和县人民政府所在地的城市化建成区的市容和环境卫生管理活动适用本条例。
地域与主事项核对
-/
def check_8f2932b79cb1_2 : Rule := ⟨"本市行政区域内", "城市和县人民政府所在地的城市化建成区的市容和环境卫生管理活动", none⟩
theorem rule_8f2932b79cb1_2 (e : Evidence) :
    matched (review check_8f2932b79cb1_2 e) ↔ (e check_8f2932b79cb1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8f2932b79cb1_2).excluded = .no ∧
      ((e check_8f2932b79cb1_2).primary "城市和县人民政府所在地的城市化建成区的市容和环境卫生管理活动" = .yes ∨ extensionFact check_8f2932b79cb1_2 (e check_8f2932b79cb1_2) = .yes) :=
  review_iff check_8f2932b79cb1_2 e
example : tests check_8f2932b79cb1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第二条（节选）　在本市行政区域内无偿献血活动适用本条例。
地域与主事项核对
-/
def check_5990905d99be_2 : Rule := ⟨"本市行政区域内", "无偿献血活动", none⟩
theorem rule_5990905d99be_2 (e : Evidence) :
    matched (review check_5990905d99be_2 e) ↔ (e check_5990905d99be_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5990905d99be_2).excluded = .no ∧
      ((e check_5990905d99be_2).primary "无偿献血活动" = .yes ∨ extensionFact check_5990905d99be_2 (e check_5990905d99be_2) = .yes) :=
  review_iff check_5990905d99be_2 e
example : tests check_5990905d99be_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第三条（节选）　本条例适用于本市行政区域内村集体经济组织的财务管理活动。
地域与主事项核对
-/
def check_430f518651dd_3 : Rule := ⟨"本市行政区域内", "村集体经济组织的财务管理活动", none⟩
theorem rule_430f518651dd_3 (e : Evidence) :
    matched (review check_430f518651dd_3 e) ↔ (e check_430f518651dd_3).withinArea "本市行政区域内" = .yes ∧
      (e check_430f518651dd_3).excluded = .no ∧
      ((e check_430f518651dd_3).primary "村集体经济组织的财务管理活动" = .yes ∨ extensionFact check_430f518651dd_3 (e check_430f518651dd_3) = .yes) :=
  review_iff check_430f518651dd_3 e
example : tests check_430f518651dd_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二条（节选）　本市行政区域内河湖的规划、整治、管理、保护和利用，适用本条例。
地域与主事项核对
-/
def check_1e49854159e3_2 : Rule := ⟨"本市行政区域内", "河湖的规划、整治、管理、保护和利用", none⟩
theorem rule_1e49854159e3_2 (e : Evidence) :
    matched (review check_1e49854159e3_2 e) ↔ (e check_1e49854159e3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1e49854159e3_2).excluded = .no ∧
      ((e check_1e49854159e3_2).primary "河湖的规划、整治、管理、保护和利用" = .yes ∨ extensionFact check_1e49854159e3_2 (e check_1e49854159e3_2) = .yes) :=
  review_iff check_1e49854159e3_2 e
example : tests check_1e49854159e3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第二条（节选）　本市行政区域内矛盾纠纷预防化解工作和相关活动适用本条例。
地域与主事项核对
-/
def check_a94ebaa7eec6_2 : Rule := ⟨"本市行政区域内", "矛盾纠纷预防化解工作和相关活动", none⟩
theorem rule_a94ebaa7eec6_2 (e : Evidence) :
    matched (review check_a94ebaa7eec6_2 e) ↔ (e check_a94ebaa7eec6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a94ebaa7eec6_2).excluded = .no ∧
      ((e check_a94ebaa7eec6_2).primary "矛盾纠纷预防化解工作和相关活动" = .yes ∨ extensionFact check_a94ebaa7eec6_2 (e check_a94ebaa7eec6_2) = .yes) :=
  review_iff check_a94ebaa7eec6_2 e
example : tests check_a94ebaa7eec6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
原文节选
第二条（节选）　本市行政区域内产品质量、工程质量、服务质量的促进适用本条例。
地域与主事项核对
-/
def check_aa4c9ac8c224_2 : Rule := ⟨"本市行政区域内", "产品质量、工程质量、服务质量的促进", none⟩
theorem rule_aa4c9ac8c224_2 (e : Evidence) :
    matched (review check_aa4c9ac8c224_2 e) ↔ (e check_aa4c9ac8c224_2).withinArea "本市行政区域内" = .yes ∧
      (e check_aa4c9ac8c224_2).excluded = .no ∧
      ((e check_aa4c9ac8c224_2).primary "产品质量、工程质量、服务质量的促进" = .yes ∨ extensionFact check_aa4c9ac8c224_2 (e check_aa4c9ac8c224_2) = .yes) :=
  review_iff check_aa4c9ac8c224_2 e
example : tests check_aa4c9ac8c224_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
