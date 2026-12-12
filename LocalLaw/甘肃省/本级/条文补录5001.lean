import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《甘肃省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d40f2e12017c
原文节选
第二条（节选）　本省行政区域内的国家机关、企业、事业单位以及社会团体等组织（以下简称用人单位）的专业技术人员继续教育，适用本条例。
地域与主事项核对
-/
def check_01d800fe30f9_2 : Rule := ⟨"本省行政区域内", "的国家机关、企业、事业单位以及社会团体等组织（以下简称用人单位）的专业技术人员继续教育", none⟩
theorem rule_01d800fe30f9_2 (e : Evidence) :
    matched (review check_01d800fe30f9_2 e) ↔ (e check_01d800fe30f9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_01d800fe30f9_2).excluded = .no ∧
      ((e check_01d800fe30f9_2).primary "的国家机关、企业、事业单位以及社会团体等组织（以下简称用人单位）的专业技术人员继续教育" = .yes ∨ extensionFact check_01d800fe30f9_2 (e check_01d800fe30f9_2) = .yes) :=
  review_iff check_01d800fe30f9_2 e
example : tests check_01d800fe30f9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第二条（节选）　本省行政区域内从事专利创造、运用、保护、管理、服务及其相关活动，适用本条例。
地域与主事项核对
-/
def check_a8fc664d59d5_2 : Rule := ⟨"本省行政区域内", "从事专利创造、运用、保护、管理、服务及其相关活动", none⟩
theorem rule_a8fc664d59d5_2 (e : Evidence) :
    matched (review check_a8fc664d59d5_2 e) ↔ (e check_a8fc664d59d5_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a8fc664d59d5_2).excluded = .no ∧
      ((e check_a8fc664d59d5_2).primary "从事专利创造、运用、保护、管理、服务及其相关活动" = .yes ∨ extensionFact check_a8fc664d59d5_2 (e check_a8fc664d59d5_2) = .yes) :=
  review_iff check_a8fc664d59d5_2 e
example : tests check_a8fc664d59d5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第二条（节选）　本条例适用于本省行政区域内中小学校（以下简称学校）的安全保障、学校以及周边安全管理、安全事故处置等相关工作。
地域与主事项核对
-/
def check_a5c6ea98f137_2 : Rule := ⟨"本省行政区域内", "中小学校（以下简称学校）的安全保障、学校以及周边安全管理、安全事故处置等相关工作", none⟩
theorem rule_a5c6ea98f137_2 (e : Evidence) :
    matched (review check_a5c6ea98f137_2 e) ↔ (e check_a5c6ea98f137_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a5c6ea98f137_2).excluded = .no ∧
      ((e check_a5c6ea98f137_2).primary "中小学校（以下简称学校）的安全保障、学校以及周边安全管理、安全事故处置等相关工作" = .yes ∨ extensionFact check_a5c6ea98f137_2 (e check_a5c6ea98f137_2) = .yes) :=
  review_iff check_a5c6ea98f137_2 e
example : tests check_a5c6ea98f137_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第二条（节选）　本省行政区域内义务教育的实施和管理，适用本条例。
地域和管理活动扩展核对
-/
def check_94d3dd12bdde_2 : Rule := ⟨"本省行政区域内", "义务教育的实施", (some "和管理")⟩
theorem rule_94d3dd12bdde_2 (e : Evidence) :
    matched (review check_94d3dd12bdde_2 e) ↔ (e check_94d3dd12bdde_2).withinArea "本省行政区域内" = .yes ∧
      (e check_94d3dd12bdde_2).excluded = .no ∧
      ((e check_94d3dd12bdde_2).primary "义务教育的实施" = .yes ∨ extensionFact check_94d3dd12bdde_2 (e check_94d3dd12bdde_2) = .yes) :=
  review_iff check_94d3dd12bdde_2 e
example : tests check_94d3dd12bdde_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第二条（节选）　本省行政区域内的交通运输综合行政执法及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_62c94517d1d2_2 : Rule := ⟨"本省行政区域内", "的交通运输综合行政执法及其监督管理等活动", none⟩
theorem rule_62c94517d1d2_2 (e : Evidence) :
    matched (review check_62c94517d1d2_2 e) ↔ (e check_62c94517d1d2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_62c94517d1d2_2).excluded = .no ∧
      ((e check_62c94517d1d2_2).primary "的交通运输综合行政执法及其监督管理等活动" = .yes ∨ extensionFact check_62c94517d1d2_2 (e check_62c94517d1d2_2) = .yes) :=
  review_iff check_62c94517d1d2_2 e
example : tests check_62c94517d1d2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第二条（节选）　本省行政区域内优化营商环境工作适用本条例。
地域与主事项核对
-/
def check_b04f1925291a_2 : Rule := ⟨"本省行政区域内", "优化营商环境工作", none⟩
theorem rule_b04f1925291a_2 (e : Evidence) :
    matched (review check_b04f1925291a_2 e) ↔ (e check_b04f1925291a_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b04f1925291a_2).excluded = .no ∧
      ((e check_b04f1925291a_2).primary "优化营商环境工作" = .yes ∨ extensionFact check_b04f1925291a_2 (e check_b04f1925291a_2) = .yes) :=
  review_iff check_b04f1925291a_2 e
example : tests check_b04f1925291a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d50d0187a1ac5fad73c3
原文节选
第二条（节选）　本省行政区域内的电力供应与使用以及相关的监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_ceb74e470c72_2 : Rule := ⟨"本省行政区域内", "的电力供应与使用", (some "以及相关的监督管理活动")⟩
theorem rule_ceb74e470c72_2 (e : Evidence) :
    matched (review check_ceb74e470c72_2 e) ↔ (e check_ceb74e470c72_2).withinArea "本省行政区域内" = .yes ∧
      (e check_ceb74e470c72_2).excluded = .no ∧
      ((e check_ceb74e470c72_2).primary "的电力供应与使用" = .yes ∨ extensionFact check_ceb74e470c72_2 (e check_ceb74e470c72_2) = .yes) :=
  review_iff check_ceb74e470c72_2 e
example : tests check_ceb74e470c72_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第二条（节选）　本条例适用于本省行政区域内促进中小企业发展的活动。
地域与主事项核对
-/
def check_8feb23118829_2 : Rule := ⟨"本省行政区域内", "促进中小企业发展的活动", none⟩
theorem rule_8feb23118829_2 (e : Evidence) :
    matched (review check_8feb23118829_2 e) ↔ (e check_8feb23118829_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8feb23118829_2).excluded = .no ∧
      ((e check_8feb23118829_2).primary "促进中小企业发展的活动" = .yes ∨ extensionFact check_8feb23118829_2 (e check_8feb23118829_2) = .yes) :=
  review_iff check_8feb23118829_2 e
example : tests check_8feb23118829_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第二条（节选）　本省行政区域内公共图书馆的设立、运行与服务等活动，适用本条例。
地域与主事项核对
-/
def check_096982c4a34c_2 : Rule := ⟨"本省行政区域内", "公共图书馆的设立、运行与服务等活动", none⟩
theorem rule_096982c4a34c_2 (e : Evidence) :
    matched (review check_096982c4a34c_2 e) ↔ (e check_096982c4a34c_2).withinArea "本省行政区域内" = .yes ∧
      (e check_096982c4a34c_2).excluded = .no ∧
      ((e check_096982c4a34c_2).primary "公共图书馆的设立、运行与服务等活动" = .yes ∨ extensionFact check_096982c4a34c_2 (e check_096982c4a34c_2) = .yes) :=
  review_iff check_096982c4a34c_2 e
example : tests check_096982c4a34c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第二条（节选）　本省行政区域内公共文化设施的建设与管理、公共文化服务的提供、群众性文化活动的开展以及相应的保障与监管等活动，适用本条例。
地域与主事项核对
-/
def check_099eb5788a1e_2 : Rule := ⟨"本省行政区域内", "公共文化设施的建设与管理、公共文化服务的提供、群众性文化活动的开展以及相应的保障与监管等活动", none⟩
theorem rule_099eb5788a1e_2 (e : Evidence) :
    matched (review check_099eb5788a1e_2 e) ↔ (e check_099eb5788a1e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_099eb5788a1e_2).excluded = .no ∧
      ((e check_099eb5788a1e_2).primary "公共文化设施的建设与管理、公共文化服务的提供、群众性文化活动的开展以及相应的保障与监管等活动" = .yes ∨ extensionFact check_099eb5788a1e_2 (e check_099eb5788a1e_2) = .yes) :=
  review_iff check_099eb5788a1e_2 e
example : tests check_099eb5788a1e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第二条（节选）　本省行政区域内公路的规划、建设、养护、利用、经营、管理及其相关活动，适用本条例。
地域与主事项核对
-/
def check_85b302223cfa_2 : Rule := ⟨"本省行政区域内", "公路的规划、建设、养护、利用、经营、管理及其相关活动", none⟩
theorem rule_85b302223cfa_2 (e : Evidence) :
    matched (review check_85b302223cfa_2 e) ↔ (e check_85b302223cfa_2).withinArea "本省行政区域内" = .yes ∧
      (e check_85b302223cfa_2).excluded = .no ∧
      ((e check_85b302223cfa_2).primary "公路的规划、建设、养护、利用、经营、管理及其相关活动" = .yes ∨ extensionFact check_85b302223cfa_2 (e check_85b302223cfa_2) = .yes) :=
  review_iff check_85b302223cfa_2 e
example : tests check_85b302223cfa_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第二条（节选）　本省行政区域内农村生活垃圾的清扫、分类、投放、收集、运输、处理及监督管理等活动适用本条例。
地域与主事项核对
-/
def check_fb350007d8fa_2 : Rule := ⟨"本省行政区域内", "农村生活垃圾的清扫、分类、投放、收集、运输、处理及监督管理等活动", none⟩
theorem rule_fb350007d8fa_2 (e : Evidence) :
    matched (review check_fb350007d8fa_2 e) ↔ (e check_fb350007d8fa_2).withinArea "本省行政区域内" = .yes ∧
      (e check_fb350007d8fa_2).excluded = .no ∧
      ((e check_fb350007d8fa_2).primary "农村生活垃圾的清扫、分类、投放、收集、运输、处理及监督管理等活动" = .yes ∨ extensionFact check_fb350007d8fa_2 (e check_fb350007d8fa_2) = .yes) :=
  review_iff check_fb350007d8fa_2 e
example : tests check_fb350007d8fa_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第二条（节选）　本省行政区域内农村集体财产管理活动适用本条例。
地域与主事项核对
-/
def check_2af2d57af4c8_2 : Rule := ⟨"本省行政区域内", "农村集体财产管理活动", none⟩
theorem rule_2af2d57af4c8_2 (e : Evidence) :
    matched (review check_2af2d57af4c8_2 e) ↔ (e check_2af2d57af4c8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2af2d57af4c8_2).excluded = .no ∧
      ((e check_2af2d57af4c8_2).primary "农村集体财产管理活动" = .yes ∨ extensionFact check_2af2d57af4c8_2 (e check_2af2d57af4c8_2) = .yes) :=
  review_iff check_2af2d57af4c8_2 e
example : tests check_2af2d57af4c8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第二条（节选）　本省行政区域内从事农村饮用水供水工程规划、投资融资、建设管理、运行管护、水源保护、水质检测监测及用水计量收费等活动，适用本条例。
地域与主事项核对
-/
def check_8a8a1fd97796_2 : Rule := ⟨"本省行政区域内", "从事农村饮用水供水工程规划、投资融资、建设管理、运行管护、水源保护、水质检测监测及用水计量收费等活动", none⟩
theorem rule_8a8a1fd97796_2 (e : Evidence) :
    matched (review check_8a8a1fd97796_2 e) ↔ (e check_8a8a1fd97796_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8a8a1fd97796_2).excluded = .no ∧
      ((e check_8a8a1fd97796_2).primary "从事农村饮用水供水工程规划、投资融资、建设管理、运行管护、水源保护、水质检测监测及用水计量收费等活动" = .yes ∨ extensionFact check_8a8a1fd97796_2 (e check_8a8a1fd97796_2) = .yes) :=
  review_iff check_8a8a1fd97796_2 e
example : tests check_8a8a1fd97796_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第二条（节选）　本条例适用于本省行政区域内家庭暴力的预防、处置和受害人救助等相关工作。
地域与主事项核对
-/
def check_861fa29a8974_2 : Rule := ⟨"本省行政区域内", "家庭暴力的预防、处置和受害人救助等相关工作", none⟩
theorem rule_861fa29a8974_2 (e : Evidence) :
    matched (review check_861fa29a8974_2 e) ↔ (e check_861fa29a8974_2).withinArea "本省行政区域内" = .yes ∧
      (e check_861fa29a8974_2).excluded = .no ∧
      ((e check_861fa29a8974_2).primary "家庭暴力的预防、处置和受害人救助等相关工作" = .yes ∨ extensionFact check_861fa29a8974_2 (e check_861fa29a8974_2) = .yes) :=
  review_iff check_861fa29a8974_2 e
example : tests check_861fa29a8974_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二条（节选）　本条例适用于本省行政区域内的预防和制止餐饮浪费及其监督管理活动。
地域和管理活动扩展核对
-/
def check_6576b4bf35c6_2 : Rule := ⟨"本省行政区域内", "的预防和制止餐饮浪费", (some "及其监督管理活动")⟩
theorem rule_6576b4bf35c6_2 (e : Evidence) :
    matched (review check_6576b4bf35c6_2 e) ↔ (e check_6576b4bf35c6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6576b4bf35c6_2).excluded = .no ∧
      ((e check_6576b4bf35c6_2).primary "的预防和制止餐饮浪费" = .yes ∨ extensionFact check_6576b4bf35c6_2 (e check_6576b4bf35c6_2) = .yes) :=
  review_iff check_6576b4bf35c6_2 e
example : tests check_6576b4bf35c6_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第二条（节选）　本省行政区域内噪声污染的防治，适用本规定。
地域与主事项核对
-/
def check_cf53ef22d39b_2 : Rule := ⟨"本省行政区域内", "噪声污染的防治", none⟩
theorem rule_cf53ef22d39b_2 (e : Evidence) :
    matched (review check_cf53ef22d39b_2 e) ↔ (e check_cf53ef22d39b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_cf53ef22d39b_2).excluded = .no ∧
      ((e check_cf53ef22d39b_2).primary "噪声污染的防治" = .yes ∨ extensionFact check_cf53ef22d39b_2 (e check_cf53ef22d39b_2) = .yes) :=
  review_iff check_cf53ef22d39b_2 e
example : tests check_cf53ef22d39b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第二条（节选）　在本省行政区域内从事地震安全性评价活动，适用本条例。
地域与主事项核对
-/
def check_d934c067feff_2 : Rule := ⟨"本省行政区域内", "从事地震安全性评价活动", none⟩
theorem rule_d934c067feff_2 (e : Evidence) :
    matched (review check_d934c067feff_2 e) ↔ (e check_d934c067feff_2).withinArea "本省行政区域内" = .yes ∧
      (e check_d934c067feff_2).excluded = .no ∧
      ((e check_d934c067feff_2).primary "从事地震安全性评价活动" = .yes ∨ extensionFact check_d934c067feff_2 (e check_d934c067feff_2) = .yes) :=
  review_iff check_d934c067feff_2 e
example : tests check_d934c067feff_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三条（节选）　本省行政区域内见义勇为人员的认定、奖励和保障，适用本条例。
地域与主事项核对
-/
def check_17d1838a5481_3 : Rule := ⟨"本省行政区域内", "见义勇为人员的认定、奖励和保障", none⟩
theorem rule_17d1838a5481_3 (e : Evidence) :
    matched (review check_17d1838a5481_3 e) ↔ (e check_17d1838a5481_3).withinArea "本省行政区域内" = .yes ∧
      (e check_17d1838a5481_3).excluded = .no ∧
      ((e check_17d1838a5481_3).primary "见义勇为人员的认定、奖励和保障" = .yes ∨ extensionFact check_17d1838a5481_3 (e check_17d1838a5481_3) = .yes) :=
  review_iff check_17d1838a5481_3 e
example : tests check_17d1838a5481_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第二条（节选）　本条例适用于本省行政区域内的宗教事务及其管理活动。
地域和管理活动扩展核对
-/
def check_4bc68c1b298e_2 : Rule := ⟨"本省行政区域内", "的宗教事务", (some "及其管理活动")⟩
theorem rule_4bc68c1b298e_2 (e : Evidence) :
    matched (review check_4bc68c1b298e_2 e) ↔ (e check_4bc68c1b298e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4bc68c1b298e_2).excluded = .no ∧
      ((e check_4bc68c1b298e_2).primary "的宗教事务" = .yes ∨ extensionFact check_4bc68c1b298e_2 (e check_4bc68c1b298e_2) = .yes) :=
  review_iff check_4bc68c1b298e_2 e
example : tests check_4bc68c1b298e_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184644bb0095a64
原文节选
第二条（节选）　在本省行政区域内开展体育活动，适用本办法。
地域与主事项核对
-/
def check_a6347e270ec6_2 : Rule := ⟨"本省行政区域内", "开展体育活动", none⟩
theorem rule_a6347e270ec6_2 (e : Evidence) :
    matched (review check_a6347e270ec6_2 e) ↔ (e check_a6347e270ec6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a6347e270ec6_2).excluded = .no ∧
      ((e check_a6347e270ec6_2).primary "开展体育活动" = .yes ∨ extensionFact check_a6347e270ec6_2 (e check_a6347e270ec6_2) = .yes) :=
  review_iff check_a6347e270ec6_2 e
example : tests check_a6347e270ec6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第二条（节选）　本办法适用于本省行政区域内土地管理及其相关活动。
地域与主事项核对
-/
def check_b31370d62281_2 : Rule := ⟨"本省行政区域内", "土地管理及其相关活动", none⟩
theorem rule_b31370d62281_2 (e : Evidence) :
    matched (review check_b31370d62281_2 e) ↔ (e check_b31370d62281_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b31370d62281_2).excluded = .no ∧
      ((e check_b31370d62281_2).primary "土地管理及其相关活动" = .yes ∨ extensionFact check_b31370d62281_2 (e check_b31370d62281_2) = .yes) :=
  review_iff check_b31370d62281_2 e
example : tests check_b31370d62281_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第二条（节选）　本省行政区域内从事土地沙化的预防、沙化土地的治理和开发利用活动，适用本办法。
地域与主事项核对
-/
def check_1355fee6d584_2 : Rule := ⟨"本省行政区域内", "从事土地沙化的预防、沙化土地的治理和开发利用活动", none⟩
theorem rule_1355fee6d584_2 (e : Evidence) :
    matched (review check_1355fee6d584_2 e) ↔ (e check_1355fee6d584_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1355fee6d584_2).excluded = .no ∧
      ((e check_1355fee6d584_2).primary "从事土地沙化的预防、沙化土地的治理和开发利用活动" = .yes ∨ extensionFact check_1355fee6d584_2 (e check_1355fee6d584_2) = .yes) :=
  review_iff check_1355fee6d584_2 e
example : tests check_1355fee6d584_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二条（节选）　本省行政区域内从事防洪以及与防洪有关的活动适用本办法。
地域与主事项核对
-/
def check_1f2c3ed51a00_2 : Rule := ⟨"本省行政区域内", "从事防洪以及与防洪有关的活动", none⟩
theorem rule_1f2c3ed51a00_2 (e : Evidence) :
    matched (review check_1f2c3ed51a00_2 e) ↔ (e check_1f2c3ed51a00_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1f2c3ed51a00_2).excluded = .no ∧
      ((e check_1f2c3ed51a00_2).primary "从事防洪以及与防洪有关的活动" = .yes ∨ extensionFact check_1f2c3ed51a00_2 (e check_1f2c3ed51a00_2) = .yes) :=
  review_iff check_1f2c3ed51a00_2 e
example : tests check_1f2c3ed51a00_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第二条（节选）　本省行政区域内从事与促进就业有关的活动，适用本条例。
地域与主事项核对
-/
def check_dfe0c77d9a1e_2 : Rule := ⟨"本省行政区域内", "从事与促进就业有关的活动", none⟩
theorem rule_dfe0c77d9a1e_2 (e : Evidence) :
    matched (review check_dfe0c77d9a1e_2 e) ↔ (e check_dfe0c77d9a1e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_dfe0c77d9a1e_2).excluded = .no ∧
      ((e check_dfe0c77d9a1e_2).primary "从事与促进就业有关的活动" = .yes ∨ extensionFact check_dfe0c77d9a1e_2 (e check_dfe0c77d9a1e_2) = .yes) :=
  review_iff check_dfe0c77d9a1e_2 e
example : tests check_dfe0c77d9a1e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第二条（节选）　本省行政区域内居民委员会的选举工作适用本办法。
地域与主事项核对
-/
def check_844369fb9bf6_2 : Rule := ⟨"本省行政区域内", "居民委员会的选举工作", none⟩
theorem rule_844369fb9bf6_2 (e : Evidence) :
    matched (review check_844369fb9bf6_2 e) ↔ (e check_844369fb9bf6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_844369fb9bf6_2).excluded = .no ∧
      ((e check_844369fb9bf6_2).primary "居民委员会的选举工作" = .yes ∨ extensionFact check_844369fb9bf6_2 (e check_844369fb9bf6_2) = .yes) :=
  review_iff check_844369fb9bf6_2 e
example : tests check_844369fb9bf6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二条（节选）　在本省行政区域内从事建设工程勘察、设计活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_87475d177329_2 : Rule := ⟨"本省行政区域内", "从事建设工程勘察、设计活动", (some "及其监督管理")⟩
theorem rule_87475d177329_2 (e : Evidence) :
    matched (review check_87475d177329_2 e) ↔ (e check_87475d177329_2).withinArea "本省行政区域内" = .yes ∧
      (e check_87475d177329_2).excluded = .no ∧
      ((e check_87475d177329_2).primary "从事建设工程勘察、设计活动" = .yes ∨ extensionFact check_87475d177329_2 (e check_87475d177329_2) = .yes) :=
  review_iff check_87475d177329_2 e
example : tests check_87475d177329_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第二条（节选）　在本省行政区域内生产、流通和消费等过程中进行的减量化、再利用、资源化等循环经济活动以及相关管理与服务，适用本条例。
地域与主事项核对
-/
def check_4a43c0af6082_2 : Rule := ⟨"本省行政区域内", "生产、流通和消费等过程中进行的减量化、再利用、资源化等循环经济活动以及相关管理与服务", none⟩
theorem rule_4a43c0af6082_2 (e : Evidence) :
    matched (review check_4a43c0af6082_2 e) ↔ (e check_4a43c0af6082_2).withinArea "本省行政区域内" = .yes ∧
      (e check_4a43c0af6082_2).excluded = .no ∧
      ((e check_4a43c0af6082_2).primary "生产、流通和消费等过程中进行的减量化、再利用、资源化等循环经济活动以及相关管理与服务" = .yes ∨ extensionFact check_4a43c0af6082_2 (e check_4a43c0af6082_2) = .yes) :=
  review_iff check_4a43c0af6082_2 e
example : tests check_4a43c0af6082_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第二条（节选）　本省行政区域内的数据权益保护、资源管理、流通交易、发展应用、安全和保障等活动，适用本条例。
地域与主事项核对
-/
def check_178da1c14f8d_2 : Rule := ⟨"本省行政区域内", "的数据权益保护、资源管理、流通交易、发展应用、安全和保障等活动", none⟩
theorem rule_178da1c14f8d_2 (e : Evidence) :
    matched (review check_178da1c14f8d_2 e) ↔ (e check_178da1c14f8d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_178da1c14f8d_2).excluded = .no ∧
      ((e check_178da1c14f8d_2).primary "的数据权益保护、资源管理、流通交易、发展应用、安全和保障等活动" = .yes ∨ extensionFact check_178da1c14f8d_2 (e check_178da1c14f8d_2) = .yes) :=
  review_iff check_178da1c14f8d_2 e
example : tests check_178da1c14f8d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161d8fc012d94
原文节选
第二条（节选）　本省行政区域内文物的保护、研究、利用、监督管理及其相关活动，适用本条例。
地域与主事项核对
-/
def check_a7cee6142817_2 : Rule := ⟨"本省行政区域内", "文物的保护、研究、利用、监督管理及其相关活动", none⟩
theorem rule_a7cee6142817_2 (e : Evidence) :
    matched (review check_a7cee6142817_2 e) ↔ (e check_a7cee6142817_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a7cee6142817_2).excluded = .no ∧
      ((e check_a7cee6142817_2).primary "文物的保护、研究、利用、监督管理及其相关活动" = .yes ∨ extensionFact check_a7cee6142817_2 (e check_a7cee6142817_2) = .yes) :=
  review_iff check_a7cee6142817_2 e
example : tests check_a7cee6142817_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第二条（节选）　本省行政区域内的旅游规划编制、旅游资源保护与利用、旅游经营与服务、旅游者的旅游活动、旅游安全及相关的管理与监督，适用本条例。
地域与主事项核对
-/
def check_00a1e21648f1_2 : Rule := ⟨"本省行政区域内", "的旅游规划编制、旅游资源保护与利用、旅游经营与服务、旅游者的旅游活动、旅游安全及相关的管理与监督", none⟩
theorem rule_00a1e21648f1_2 (e : Evidence) :
    matched (review check_00a1e21648f1_2 e) ↔ (e check_00a1e21648f1_2).withinArea "本省行政区域内" = .yes ∧
      (e check_00a1e21648f1_2).excluded = .no ∧
      ((e check_00a1e21648f1_2).primary "的旅游规划编制、旅游资源保护与利用、旅游经营与服务、旅游者的旅游活动、旅游安全及相关的管理与监督" = .yes ∨ extensionFact check_00a1e21648f1_2 (e check_00a1e21648f1_2) = .yes) :=
  review_iff check_00a1e21648f1_2 e
example : tests check_00a1e21648f1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第二条（节选）　本省行政区域内村民委员会的选举工作适用本办法。
地域与主事项核对
-/
def check_6171613955d9_2 : Rule := ⟨"本省行政区域内", "村民委员会的选举工作", none⟩
theorem rule_6171613955d9_2 (e : Evidence) :
    matched (review check_6171613955d9_2 e) ↔ (e check_6171613955d9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6171613955d9_2).excluded = .no ∧
      ((e check_6171613955d9_2).primary "村民委员会的选举工作" = .yes ∨ extensionFact check_6171613955d9_2 (e check_6171613955d9_2) = .yes) :=
  review_iff check_6171613955d9_2 e
example : tests check_6171613955d9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二条（节选）　本条例适用于本省行政区域内从事档案收集、整理、保护、利用及其监督管理活动。
地域和管理活动扩展核对
-/
def check_bc9a48e43f00_2 : Rule := ⟨"本省行政区域内", "从事档案收集、整理、保护、利用", (some "及其监督管理活动")⟩
theorem rule_bc9a48e43f00_2 (e : Evidence) :
    matched (review check_bc9a48e43f00_2 e) ↔ (e check_bc9a48e43f00_2).withinArea "本省行政区域内" = .yes ∧
      (e check_bc9a48e43f00_2).excluded = .no ∧
      ((e check_bc9a48e43f00_2).primary "从事档案收集、整理、保护、利用" = .yes ∨ extensionFact check_bc9a48e43f00_2 (e check_bc9a48e43f00_2) = .yes) :=
  review_iff check_bc9a48e43f00_2 e
example : tests check_bc9a48e43f00_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第二条（节选）　在本省行政区域内从事与残疾人保障有关工作，适用本条例。
地域与主事项核对
-/
def check_f9605f80d088_2 : Rule := ⟨"本省行政区域内", "从事与残疾人保障有关工作", none⟩
theorem rule_f9605f80d088_2 (e : Evidence) :
    matched (review check_f9605f80d088_2 e) ↔ (e check_f9605f80d088_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f9605f80d088_2).excluded = .no ∧
      ((e check_f9605f80d088_2).primary "从事与残疾人保障有关工作" = .yes ∨ extensionFact check_f9605f80d088_2 (e check_f9605f80d088_2) = .yes) :=
  review_iff check_f9605f80d088_2 e
example : tests check_f9605f80d088_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第二条（节选）　本省行政区域内与民兵、预备役工作相关的活动适用本条例。
地域与主事项核对
-/
def check_42a50e4b00ba_2 : Rule := ⟨"本省行政区域内", "与民兵、预备役工作相关的活动", none⟩
theorem rule_42a50e4b00ba_2 (e : Evidence) :
    matched (review check_42a50e4b00ba_2 e) ↔ (e check_42a50e4b00ba_2).withinArea "本省行政区域内" = .yes ∧
      (e check_42a50e4b00ba_2).excluded = .no ∧
      ((e check_42a50e4b00ba_2).primary "与民兵、预备役工作相关的活动" = .yes ∨ extensionFact check_42a50e4b00ba_2 (e check_42a50e4b00ba_2) = .yes) :=
  review_iff check_42a50e4b00ba_2 e
example : tests check_42a50e4b00ba_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第二条（节选）　本省行政区域内从事气象灾害防御活动，适用本条例。
地域与主事项核对
-/
def check_fbe069d32dbf_2 : Rule := ⟨"本省行政区域内", "从事气象灾害防御活动", none⟩
theorem rule_fbe069d32dbf_2 (e : Evidence) :
    matched (review check_fbe069d32dbf_2 e) ↔ (e check_fbe069d32dbf_2).withinArea "本省行政区域内" = .yes ∧
      (e check_fbe069d32dbf_2).excluded = .no ∧
      ((e check_fbe069d32dbf_2).primary "从事气象灾害防御活动" = .yes ∨ extensionFact check_fbe069d32dbf_2 (e check_fbe069d32dbf_2) = .yes) :=
  review_iff check_fbe069d32dbf_2 e
example : tests check_fbe069d32dbf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第二条（节选）　本省行政区域内水利工程设施的管理、保护和利用，适用本条例。
地域与主事项核对
-/
def check_a3309b8c371f_2 : Rule := ⟨"本省行政区域内", "水利工程设施的管理、保护和利用", none⟩
theorem rule_a3309b8c371f_2 (e : Evidence) :
    matched (review check_a3309b8c371f_2 e) ↔ (e check_a3309b8c371f_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a3309b8c371f_2).excluded = .no ∧
      ((e check_a3309b8c371f_2).primary "水利工程设施的管理、保护和利用" = .yes ∨ extensionFact check_a3309b8c371f_2 (e check_a3309b8c371f_2) = .yes) :=
  review_iff check_a3309b8c371f_2 e
example : tests check_a3309b8c371f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二条（节选）　本省行政区域内河道的保护、治理、利用和管理等相关活动，适用本条例。
地域与主事项核对
-/
def check_e2029201b2bb_2 : Rule := ⟨"本省行政区域内", "河道的保护、治理、利用和管理等相关活动", none⟩
theorem rule_e2029201b2bb_2 (e : Evidence) :
    matched (review check_e2029201b2bb_2 e) ↔ (e check_e2029201b2bb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e2029201b2bb_2).excluded = .no ∧
      ((e check_e2029201b2bb_2).primary "河道的保护、治理、利用和管理等相关活动" = .yes ∨ extensionFact check_e2029201b2bb_2 (e check_e2029201b2bb_2) = .yes) :=
  review_iff check_e2029201b2bb_2 e
example : tests check_e2029201b2bb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a190a2c6140b
原文节选
第二条（节选）　本省行政区域内的法律援助工作及其监督管理，适用本条例。
地域和管理活动扩展核对
-/
def check_a6b504e9dcdb_2 : Rule := ⟨"本省行政区域内", "的法律援助工作", (some "及其监督管理")⟩
theorem rule_a6b504e9dcdb_2 (e : Evidence) :
    matched (review check_a6b504e9dcdb_2 e) ↔ (e check_a6b504e9dcdb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a6b504e9dcdb_2).excluded = .no ∧
      ((e check_a6b504e9dcdb_2).primary "的法律援助工作" = .yes ∨ extensionFact check_a6b504e9dcdb_2 (e check_a6b504e9dcdb_2) = .yes) :=
  review_iff check_a6b504e9dcdb_2 e
example : tests check_a6b504e9dcdb_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第二条（节选）　本省行政区域内的测绘及其相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_7426b1d4b6c0_2 : Rule := ⟨"本省行政区域内", "的测绘", (some "及其相关管理活动")⟩
theorem rule_7426b1d4b6c0_2 (e : Evidence) :
    matched (review check_7426b1d4b6c0_2 e) ↔ (e check_7426b1d4b6c0_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7426b1d4b6c0_2).excluded = .no ∧
      ((e check_7426b1d4b6c0_2).primary "的测绘" = .yes ∨ extensionFact check_7426b1d4b6c0_2 (e check_7426b1d4b6c0_2) = .yes) :=
  review_iff check_7426b1d4b6c0_2 e
example : tests check_7426b1d4b6c0_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第二条（节选）　本省行政区域内的消防工作，适用本条例。
地域与主事项核对
-/
def check_94c68ecf1065_2 : Rule := ⟨"本省行政区域内", "的消防工作", none⟩
theorem rule_94c68ecf1065_2 (e : Evidence) :
    matched (review check_94c68ecf1065_2 e) ↔ (e check_94c68ecf1065_2).withinArea "本省行政区域内" = .yes ∧
      (e check_94c68ecf1065_2).excluded = .no ∧
      ((e check_94c68ecf1065_2).primary "的消防工作" = .yes ∨ extensionFact check_94c68ecf1065_2 (e check_94c68ecf1065_2) = .yes) :=
  review_iff check_94c68ecf1065_2 e
example : tests check_94c68ecf1065_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第二条（节选）　本省行政区域内涉案财物的价格认定，适用本条例。
地域与主事项核对
-/
def check_1aced5cf45ae_2 : Rule := ⟨"本省行政区域内", "涉案财物的价格认定", none⟩
theorem rule_1aced5cf45ae_2 (e : Evidence) :
    matched (review check_1aced5cf45ae_2 e) ↔ (e check_1aced5cf45ae_2).withinArea "本省行政区域内" = .yes ∧
      (e check_1aced5cf45ae_2).excluded = .no ∧
      ((e check_1aced5cf45ae_2).primary "涉案财物的价格认定" = .yes ∨ extensionFact check_1aced5cf45ae_2 (e check_1aced5cf45ae_2) = .yes) :=
  review_iff check_1aced5cf45ae_2 e
example : tests check_1aced5cf45ae_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省甘味农产品品牌培育管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b73a910e298f
原文节选
第二条（节选）　本省行政区域内甘味农产品品牌的培育、认定、推广、保护及其监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_8507c6f5107d_2 : Rule := ⟨"本省行政区域内", "甘味农产品品牌的培育、认定、推广、保护及其监督管理等活动", none⟩
theorem rule_8507c6f5107d_2 (e : Evidence) :
    matched (review check_8507c6f5107d_2 e) ↔ (e check_8507c6f5107d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8507c6f5107d_2).excluded = .no ∧
      ((e check_8507c6f5107d_2).primary "甘味农产品品牌的培育、认定、推广、保护及其监督管理等活动" = .yes ∨ extensionFact check_8507c6f5107d_2 (e check_8507c6f5107d_2) = .yes) :=
  review_iff check_8507c6f5107d_2 e
example : tests check_8507c6f5107d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二条（节选）　本省行政区域内集中式供水、二次供水、管道分质供水、现制现售饮用水以及涉及饮用水卫生安全的产品的卫生监督管理活动，适用本条例。
地域与主事项核对
-/
def check_793aa82f8cb6_2 : Rule := ⟨"本省行政区域内", "集中式供水、二次供水、管道分质供水、现制现售饮用水以及涉及饮用水卫生安全的产品的卫生监督管理活动", none⟩
theorem rule_793aa82f8cb6_2 (e : Evidence) :
    matched (review check_793aa82f8cb6_2 e) ↔ (e check_793aa82f8cb6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_793aa82f8cb6_2).excluded = .no ∧
      ((e check_793aa82f8cb6_2).primary "集中式供水、二次供水、管道分质供水、现制现售饮用水以及涉及饮用水卫生安全的产品的卫生监督管理活动" = .yes ∨ extensionFact check_793aa82f8cb6_2 (e check_793aa82f8cb6_2) = .yes) :=
  review_iff check_793aa82f8cb6_2 e
example : tests check_793aa82f8cb6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第二条（节选）　本省行政区域内开展的科学技术进步活动以及相关的管理和服务工作，适用本条例。
地域与主事项核对
-/
def check_f2dfcc3c08bb_2 : Rule := ⟨"本省行政区域内", "开展的科学技术进步活动以及相关的管理和服务工作", none⟩
theorem rule_f2dfcc3c08bb_2 (e : Evidence) :
    matched (review check_f2dfcc3c08bb_2 e) ↔ (e check_f2dfcc3c08bb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f2dfcc3c08bb_2).excluded = .no ∧
      ((e check_f2dfcc3c08bb_2).primary "开展的科学技术进步活动以及相关的管理和服务工作" = .yes ∨ extensionFact check_f2dfcc3c08bb_2 (e check_f2dfcc3c08bb_2) = .yes) :=
  review_iff check_f2dfcc3c08bb_2 e
example : tests check_f2dfcc3c08bb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第二条（节选）　本省行政区域内红色资源的调查认定、保护管理、传承利用及其相关活动，适用本条例。
地域与主事项核对
-/
def check_746700117999_2 : Rule := ⟨"本省行政区域内", "红色资源的调查认定、保护管理、传承利用及其相关活动", none⟩
theorem rule_746700117999_2 (e : Evidence) :
    matched (review check_746700117999_2 e) ↔ (e check_746700117999_2).withinArea "本省行政区域内" = .yes ∧
      (e check_746700117999_2).excluded = .no ∧
      ((e check_746700117999_2).primary "红色资源的调查认定、保护管理、传承利用及其相关活动" = .yes ∨ extensionFact check_746700117999_2 (e check_746700117999_2) = .yes) :=
  review_iff check_746700117999_2 e
example : tests check_746700117999_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第二条（节选）　本省行政区域内的企业、事业单位、社会组织建立和实行职工代表大会制度，适用本条例。
地域与主事项核对
-/
def check_90463e8bf2b2_2 : Rule := ⟨"本省行政区域内", "的企业、事业单位、社会组织建立和实行职工代表大会制度", none⟩
theorem rule_90463e8bf2b2_2 (e : Evidence) :
    matched (review check_90463e8bf2b2_2 e) ↔ (e check_90463e8bf2b2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_90463e8bf2b2_2).excluded = .no ∧
      ((e check_90463e8bf2b2_2).primary "的企业、事业单位、社会组织建立和实行职工代表大会制度" = .yes ∨ extensionFact check_90463e8bf2b2_2 (e check_90463e8bf2b2_2) = .yes) :=
  review_iff check_90463e8bf2b2_2 e
example : tests check_90463e8bf2b2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第二条（节选）　本省行政区域内节约用水（以下简称节水）及其监督管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_6a8723e49c97_2 : Rule := ⟨"本省行政区域内", "节约用水（以下简称节水）", (some "及其监督管理活动")⟩
theorem rule_6a8723e49c97_2 (e : Evidence) :
    matched (review check_6a8723e49c97_2 e) ↔ (e check_6a8723e49c97_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6a8723e49c97_2).excluded = .no ∧
      ((e check_6a8723e49c97_2).primary "节约用水（以下简称节水）" = .yes ∨ extensionFact check_6a8723e49c97_2 (e check_6a8723e49c97_2) = .yes) :=
  review_iff check_6a8723e49c97_2 e
example : tests check_6a8723e49c97_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第二条（节选）　在本省行政区域内从事草原规划、保护、建设、利用和管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_5b8b8f54d7cc_2 : Rule := ⟨"本省行政区域内", "从事草原规划、保护、建设、利用", (some "和管理活动")⟩
theorem rule_5b8b8f54d7cc_2 (e : Evidence) :
    matched (review check_5b8b8f54d7cc_2 e) ↔ (e check_5b8b8f54d7cc_2).withinArea "本省行政区域内" = .yes ∧
      (e check_5b8b8f54d7cc_2).excluded = .no ∧
      ((e check_5b8b8f54d7cc_2).primary "从事草原规划、保护、建设、利用" = .yes ∨ extensionFact check_5b8b8f54d7cc_2 (e check_5b8b8f54d7cc_2) = .yes) :=
  review_iff check_5b8b8f54d7cc_2 e
example : tests check_5b8b8f54d7cc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第二条（节选）　在本省行政区域内从事地震监测预报预警、地震灾害预防、地震应急救援、地震灾后恢复重建等防震减灾活动，适用本条例。
地域与主事项核对
-/
def check_6f8d478bc6cb_2 : Rule := ⟨"本省行政区域内", "从事地震监测预报预警、地震灾害预防、地震应急救援、地震灾后恢复重建等防震减灾活动", none⟩
theorem rule_6f8d478bc6cb_2 (e : Evidence) :
    matched (review check_6f8d478bc6cb_2 e) ↔ (e check_6f8d478bc6cb_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6f8d478bc6cb_2).excluded = .no ∧
      ((e check_6f8d478bc6cb_2).primary "从事地震监测预报预警、地震灾害预防、地震应急救援、地震灾后恢复重建等防震减灾活动" = .yes ∨ extensionFact check_6f8d478bc6cb_2 (e check_6f8d478bc6cb_2) = .yes) :=
  review_iff check_6f8d478bc6cb_2 e
example : tests check_6f8d478bc6cb_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第二条（节选）　本省行政区域内非物质文化遗产的保护、保存活动，适用本条例。
地域与主事项核对
-/
def check_3ff8b573fae6_2 : Rule := ⟨"本省行政区域内", "非物质文化遗产的保护、保存活动", none⟩
theorem rule_3ff8b573fae6_2 (e : Evidence) :
    matched (review check_3ff8b573fae6_2 e) ↔ (e check_3ff8b573fae6_2).withinArea "本省行政区域内" = .yes ∧
      (e check_3ff8b573fae6_2).excluded = .no ∧
      ((e check_3ff8b573fae6_2).primary "非物质文化遗产的保护、保存活动" = .yes ∨ extensionFact check_3ff8b573fae6_2 (e check_3ff8b573fae6_2) = .yes) :=
  review_iff check_3ff8b573fae6_2 e
example : tests check_3ff8b573fae6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第二条（节选）　本条例适用于本省行政区域内高标准农田规划、建设、管护等活动。
地域与主事项核对
-/
def check_49d6357abb60_2 : Rule := ⟨"本省行政区域内", "高标准农田规划、建设、管护等活动", none⟩
theorem rule_49d6357abb60_2 (e : Evidence) :
    matched (review check_49d6357abb60_2 e) ↔ (e check_49d6357abb60_2).withinArea "本省行政区域内" = .yes ∧
      (e check_49d6357abb60_2).excluded = .no ∧
      ((e check_49d6357abb60_2).primary "高标准农田规划、建设、管护等活动" = .yes ∨ extensionFact check_49d6357abb60_2 (e check_49d6357abb60_2) = .yes) :=
  review_iff check_49d6357abb60_2 e
example : tests check_49d6357abb60_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第二条（节选）　本省行政区域内黄河流域生态保护和高质量发展各类活动，适用本条例。
地域与主事项核对
-/
def check_480693c61ae8_2 : Rule := ⟨"本省行政区域内", "黄河流域生态保护和高质量发展各类活动", none⟩
theorem rule_480693c61ae8_2 (e : Evidence) :
    matched (review check_480693c61ae8_2 e) ↔ (e check_480693c61ae8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_480693c61ae8_2).excluded = .no ∧
      ((e check_480693c61ae8_2).primary "黄河流域生态保护和高质量发展各类活动" = .yes ∨ extensionFact check_480693c61ae8_2 (e check_480693c61ae8_2) = .yes) :=
  review_iff check_480693c61ae8_2 e
example : tests check_480693c61ae8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
