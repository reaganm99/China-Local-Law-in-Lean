import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第二条（节选）　本条例适用于本省行政区域内促进中小企业发展的活动。
地域与主事项核对
-/
def check_8d41e432a84e_2 : Rule := ⟨"本省行政区域内", "促进中小企业发展的活动", none⟩
theorem rule_8d41e432a84e_2 (e : Evidence) :
    matched (review check_8d41e432a84e_2 e) ↔ (e check_8d41e432a84e_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8d41e432a84e_2).excluded = .no ∧
      ((e check_8d41e432a84e_2).primary "促进中小企业发展的活动" = .yes ∨ extensionFact check_8d41e432a84e_2 (e check_8d41e432a84e_2) = .yes) :=
  review_iff check_8d41e432a84e_2 e
example : tests check_8d41e432a84e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第二条（节选）　本决定适用于本省行政区域内的扬尘污染防治。
地域与主事项核对
-/
def check_0f9c5f9df0f8_2 : Rule := ⟨"本省行政区域内", "的扬尘污染防治", none⟩
theorem rule_0f9c5f9df0f8_2 (e : Evidence) :
    matched (review check_0f9c5f9df0f8_2 e) ↔ (e check_0f9c5f9df0f8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0f9c5f9df0f8_2).excluded = .no ∧
      ((e check_0f9c5f9df0f8_2).primary "的扬尘污染防治" = .yes ∨ extensionFact check_0f9c5f9df0f8_2 (e check_0f9c5f9df0f8_2) = .yes) :=
  review_iff check_0f9c5f9df0f8_2 e
example : tests check_0f9c5f9df0f8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第二条（节选）　在本省行政区域内组织和开展全民健身活动适用本条例。
地域与主事项核对
-/
def check_0ddd2fef7141_2 : Rule := ⟨"本省行政区域内", "组织和开展全民健身活动", none⟩
theorem rule_0ddd2fef7141_2 (e : Evidence) :
    matched (review check_0ddd2fef7141_2 e) ↔ (e check_0ddd2fef7141_2).withinArea "本省行政区域内" = .yes ∧
      (e check_0ddd2fef7141_2).excluded = .no ∧
      ((e check_0ddd2fef7141_2).primary "组织和开展全民健身活动" = .yes ∨ extensionFact check_0ddd2fef7141_2 (e check_0ddd2fef7141_2) = .yes) :=
  review_iff check_0ddd2fef7141_2 e
example : tests check_0ddd2fef7141_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第二条（节选）　本省行政区域内地方铁路的规划建设、运输营业和安全管理，适用本条例。
地域与主事项核对
-/
def check_7f664a7cd69b_2 : Rule := ⟨"本省行政区域内", "地方铁路的规划建设、运输营业和安全管理", none⟩
theorem rule_7f664a7cd69b_2 (e : Evidence) :
    matched (review check_7f664a7cd69b_2 e) ↔ (e check_7f664a7cd69b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7f664a7cd69b_2).excluded = .no ∧
      ((e check_7f664a7cd69b_2).primary "地方铁路的规划建设、运输营业和安全管理" = .yes ∨ extensionFact check_7f664a7cd69b_2 (e check_7f664a7cd69b_2) = .yes) :=
  review_iff check_7f664a7cd69b_2 e
example : tests check_7f664a7cd69b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二条（节选）　本省行政区域内生活垃圾的源头减量、投放、收集、运输、处理、资源化利用及其管理、服务、监督等活动适用本条例。
地域与主事项核对
-/
def check_8b9a2175b1ed_2 : Rule := ⟨"本省行政区域内", "生活垃圾的源头减量、投放、收集、运输、处理、资源化利用及其管理、服务、监督等活动", none⟩
theorem rule_8b9a2175b1ed_2 (e : Evidence) :
    matched (review check_8b9a2175b1ed_2 e) ↔ (e check_8b9a2175b1ed_2).withinArea "本省行政区域内" = .yes ∧
      (e check_8b9a2175b1ed_2).excluded = .no ∧
      ((e check_8b9a2175b1ed_2).primary "生活垃圾的源头减量、投放、收集、运输、处理、资源化利用及其管理、服务、监督等活动" = .yes ∨ extensionFact check_8b9a2175b1ed_2 (e check_8b9a2175b1ed_2) = .yes) :=
  review_iff check_8b9a2175b1ed_2 e
example : tests check_8b9a2175b1ed_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二条（节选）　本省行政区域内的化解纠纷工作适用本条例。
地域与主事项核对
-/
def check_e8c1c5396bf2_2 : Rule := ⟨"本省行政区域内", "的化解纠纷工作", none⟩
theorem rule_e8c1c5396bf2_2 (e : Evidence) :
    matched (review check_e8c1c5396bf2_2 e) ↔ (e check_e8c1c5396bf2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_e8c1c5396bf2_2).excluded = .no ∧
      ((e check_e8c1c5396bf2_2).primary "的化解纠纷工作" = .yes ∨ extensionFact check_e8c1c5396bf2_2 (e check_e8c1c5396bf2_2) = .yes) :=
  review_iff check_e8c1c5396bf2_2 e
example : tests check_e8c1c5396bf2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第二条（节选）　本省行政区域内大运河文化遗产的保护利用适用本条例。
地域与主事项核对
-/
def check_c9a2d7f9d701_2 : Rule := ⟨"本省行政区域内", "大运河文化遗产的保护利用", none⟩
theorem rule_c9a2d7f9d701_2 (e : Evidence) :
    matched (review check_c9a2d7f9d701_2 e) ↔ (e check_c9a2d7f9d701_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c9a2d7f9d701_2).excluded = .no ∧
      ((e check_c9a2d7f9d701_2).primary "大运河文化遗产的保护利用" = .yes ∨ extensionFact check_c9a2d7f9d701_2 (e check_c9a2d7f9d701_2) = .yes) :=
  review_iff check_c9a2d7f9d701_2 e
example : tests check_c9a2d7f9d701_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二条（节选）　本省行政区域内的宗教事务及其管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_111af4b3a8ea_2 : Rule := ⟨"本省行政区域内", "的宗教事务", (some "及其管理活动")⟩
theorem rule_111af4b3a8ea_2 (e : Evidence) :
    matched (review check_111af4b3a8ea_2 e) ↔ (e check_111af4b3a8ea_2).withinArea "本省行政区域内" = .yes ∧
      (e check_111af4b3a8ea_2).excluded = .no ∧
      ((e check_111af4b3a8ea_2).primary "的宗教事务" = .yes ∨ extensionFact check_111af4b3a8ea_2 (e check_111af4b3a8ea_2) = .yes) :=
  review_iff check_111af4b3a8ea_2 e
example : tests check_111af4b3a8ea_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第二十四条（节选）　本省行政区域内的乡、民族乡、镇的人民政府驻地设立的居民委员会亦适用本办法。
地域与主事项核对
-/
def check_a2f8cfbacd3c_24 : Rule := ⟨"本省行政区域内", "的乡、民族乡、镇的人民政府驻地设立的居民委员会亦", none⟩
theorem rule_a2f8cfbacd3c_24 (e : Evidence) :
    matched (review check_a2f8cfbacd3c_24 e) ↔ (e check_a2f8cfbacd3c_24).withinArea "本省行政区域内" = .yes ∧
      (e check_a2f8cfbacd3c_24).excluded = .no ∧
      ((e check_a2f8cfbacd3c_24).primary "的乡、民族乡、镇的人民政府驻地设立的居民委员会亦" = .yes ∨ extensionFact check_a2f8cfbacd3c_24 (e check_a2f8cfbacd3c_24) = .yes) :=
  review_iff check_a2f8cfbacd3c_24 e
example : tests check_a2f8cfbacd3c_24 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第二条（节选）　本省行政区域内文物的保护、利用和管理，适用本办法。
地域和管理活动扩展核对
-/
def check_b2b559d2d279_2 : Rule := ⟨"本省行政区域内", "文物的保护、利用", (some "和管理")⟩
theorem rule_b2b559d2d279_2 (e : Evidence) :
    matched (review check_b2b559d2d279_2 e) ↔ (e check_b2b559d2d279_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b2b559d2d279_2).excluded = .no ∧
      ((e check_b2b559d2d279_2).primary "文物的保护、利用" = .yes ∨ extensionFact check_b2b559d2d279_2 (e check_b2b559d2d279_2) = .yes) :=
  review_iff check_b2b559d2d279_2 e
example : tests check_b2b559d2d279_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第二条（节选）　本省行政区域内平安建设及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_64f30e7d3c81_2 : Rule := ⟨"本省行政区域内", "平安建设", (some "及其监督管理活动")⟩
theorem rule_64f30e7d3c81_2 (e : Evidence) :
    matched (review check_64f30e7d3c81_2 e) ↔ (e check_64f30e7d3c81_2).withinArea "本省行政区域内" = .yes ∧
      (e check_64f30e7d3c81_2).excluded = .no ∧
      ((e check_64f30e7d3c81_2).primary "平安建设" = .yes ∨ extensionFact check_64f30e7d3c81_2 (e check_64f30e7d3c81_2) = .yes) :=
  review_iff check_64f30e7d3c81_2 e
example : tests check_64f30e7d3c81_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二条（节选）　本省行政区域内律师执业保障和规范适用本条例。
地域与主事项核对
-/
def check_bc4e25ffa328_2 : Rule := ⟨"本省行政区域内", "律师执业保障和规范", none⟩
theorem rule_bc4e25ffa328_2 (e : Evidence) :
    matched (review check_bc4e25ffa328_2 e) ↔ (e check_bc4e25ffa328_2).withinArea "本省行政区域内" = .yes ∧
      (e check_bc4e25ffa328_2).excluded = .no ∧
      ((e check_bc4e25ffa328_2).primary "律师执业保障和规范" = .yes ∨ extensionFact check_bc4e25ffa328_2 (e check_bc4e25ffa328_2) = .yes) :=
  review_iff check_bc4e25ffa328_2 e
example : tests check_bc4e25ffa328_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二条（节选）　本省行政区域内的志愿服务活动适用本条例。
地域与主事项核对
-/
def check_7e0768fe959d_2 : Rule := ⟨"本省行政区域内", "的志愿服务活动", none⟩
theorem rule_7e0768fe959d_2 (e : Evidence) :
    matched (review check_7e0768fe959d_2 e) ↔ (e check_7e0768fe959d_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7e0768fe959d_2).excluded = .no ∧
      ((e check_7e0768fe959d_2).primary "的志愿服务活动" = .yes ∨ extensionFact check_7e0768fe959d_2 (e check_7e0768fe959d_2) = .yes) :=
  review_iff check_7e0768fe959d_2 e
example : tests check_7e0768fe959d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第二条（节选）　本省行政区域内促进数字经济发展相关活动,适用本条例。
地域与主事项核对
-/
def check_85c95cf21135_2 : Rule := ⟨"本省行政区域内", "促进数字经济发展相关活动,", none⟩
theorem rule_85c95cf21135_2 (e : Evidence) :
    matched (review check_85c95cf21135_2 e) ↔ (e check_85c95cf21135_2).withinArea "本省行政区域内" = .yes ∧
      (e check_85c95cf21135_2).excluded = .no ∧
      ((e check_85c95cf21135_2).primary "促进数字经济发展相关活动," = .yes ∨ extensionFact check_85c95cf21135_2 (e check_85c95cf21135_2) = .yes) :=
  review_iff check_85c95cf21135_2 e
example : tests check_85c95cf21135_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第二条（节选）　在本省行政区域内新建民用建筑节能、既有民用建筑的节能改造、可再生能源在民用建筑中的利用、民用建筑的用能系统运行管理以及民用建筑节能监督管理等活动，适用本条例。
地域与主事项核对
-/
def check_b8f215997880_2 : Rule := ⟨"本省行政区域内", "新建民用建筑节能、既有民用建筑的节能改造、可再生能源在民用建筑中的利用、民用建筑的用能系统运行管理以及民用建筑节能监督管理等活动", none⟩
theorem rule_b8f215997880_2 (e : Evidence) :
    matched (review check_b8f215997880_2 e) ↔ (e check_b8f215997880_2).withinArea "本省行政区域内" = .yes ∧
      (e check_b8f215997880_2).excluded = .no ∧
      ((e check_b8f215997880_2).primary "新建民用建筑节能、既有民用建筑的节能改造、可再生能源在民用建筑中的利用、民用建筑的用能系统运行管理以及民用建筑节能监督管理等活动" = .yes ∨ extensionFact check_b8f215997880_2 (e check_b8f215997880_2) = .yes) :=
  review_iff check_b8f215997880_2 e
example : tests check_b8f215997880_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省民用机场条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90620eff6800
原文节选
第二条（节选）　本省行政区域内民用机场的规划与建设、安全环境保护、公共秩序管理、保障与服务以及相关活动，适用本条例。
地域与主事项核对
-/
def check_31b9e74b77e8_2 : Rule := ⟨"本省行政区域内", "民用机场的规划与建设、安全环境保护、公共秩序管理、保障与服务以及相关活动", none⟩
theorem rule_31b9e74b77e8_2 (e : Evidence) :
    matched (review check_31b9e74b77e8_2 e) ↔ (e check_31b9e74b77e8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_31b9e74b77e8_2).excluded = .no ∧
      ((e check_31b9e74b77e8_2).primary "民用机场的规划与建设、安全环境保护、公共秩序管理、保障与服务以及相关活动" = .yes ∨ extensionFact check_31b9e74b77e8_2 (e check_31b9e74b77e8_2) = .yes) :=
  review_iff check_31b9e74b77e8_2 e
example : tests check_31b9e74b77e8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第二条（节选）　本条例适用于本省行政区域内的河流、湖泊、运河、渠道、湿地、洼地、坑塘、淀库、蓄滞洪区等地表水体以及地下水体的污染防治。
地域与主事项核对
-/
def check_2fc163dd2369_2 : Rule := ⟨"本省行政区域内", "的河流、湖泊、运河、渠道、湿地、洼地、坑塘、淀库、蓄滞洪区等地表水体以及地下水体的污染防治", none⟩
theorem rule_2fc163dd2369_2 (e : Evidence) :
    matched (review check_2fc163dd2369_2 e) ↔ (e check_2fc163dd2369_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2fc163dd2369_2).excluded = .no ∧
      ((e check_2fc163dd2369_2).primary "的河流、湖泊、运河、渠道、湿地、洼地、坑塘、淀库、蓄滞洪区等地表水体以及地下水体的污染防治" = .yes ∨ extensionFact check_2fc163dd2369_2 (e check_2fc163dd2369_2) = .yes) :=
  review_iff check_2fc163dd2369_2 e
example : tests check_2fc163dd2369_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第二条（节选）　本条例适用于本省行政区域内永定河流域防洪减灾、水资源保护利用、生态保护修复、文化遗产保护与文旅融合发展以及相关监督管理活动。
地域和管理活动扩展核对
-/
def check_6f3c9167d9fc_2 : Rule := ⟨"本省行政区域内", "永定河流域防洪减灾、水资源保护利用、生态保护修复、文化遗产保护与文旅融合发展", (some "以及相关监督管理活动")⟩
theorem rule_6f3c9167d9fc_2 (e : Evidence) :
    matched (review check_6f3c9167d9fc_2 e) ↔ (e check_6f3c9167d9fc_2).withinArea "本省行政区域内" = .yes ∧
      (e check_6f3c9167d9fc_2).excluded = .no ∧
      ((e check_6f3c9167d9fc_2).primary "永定河流域防洪减灾、水资源保护利用、生态保护修复、文化遗产保护与文旅融合发展" = .yes ∨ extensionFact check_6f3c9167d9fc_2 (e check_6f3c9167d9fc_2) = .yes) :=
  review_iff check_6f3c9167d9fc_2 e
example : tests check_6f3c9167d9fc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第二条（节选）　本省行政区域内河湖保护和治理活动适用本条例。
地域与主事项核对
-/
def check_35e914854612_2 : Rule := ⟨"本省行政区域内", "河湖保护和治理活动", none⟩
theorem rule_35e914854612_2 (e : Evidence) :
    matched (review check_35e914854612_2 e) ↔ (e check_35e914854612_2).withinArea "本省行政区域内" = .yes ∧
      (e check_35e914854612_2).excluded = .no ∧
      ((e check_35e914854612_2).primary "河湖保护和治理活动" = .yes ∨ extensionFact check_35e914854612_2 (e check_35e914854612_2) = .yes) :=
  review_iff check_35e914854612_2 e
example : tests check_35e914854612_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第二条（节选）　本条例适用于本省行政区域内行政执法监督工作。
地域与主事项核对
-/
def check_a9b7f9daf9b9_2 : Rule := ⟨"本省行政区域内", "行政执法监督工作", none⟩
theorem rule_a9b7f9daf9b9_2 (e : Evidence) :
    matched (review check_a9b7f9daf9b9_2 e) ↔ (e check_a9b7f9daf9b9_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a9b7f9daf9b9_2).excluded = .no ∧
      ((e check_a9b7f9daf9b9_2).primary "行政执法监督工作" = .yes ∨ extensionFact check_a9b7f9daf9b9_2 (e check_a9b7f9daf9b9_2) = .yes) :=
  review_iff check_a9b7f9daf9b9_2 e
example : tests check_a9b7f9daf9b9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第二条（节选）　本省行政区域内非煤矿山的综合治理活动适用本条例。
地域与主事项核对
-/
def check_7508e01623e8_2 : Rule := ⟨"本省行政区域内", "非煤矿山的综合治理活动", none⟩
theorem rule_7508e01623e8_2 (e : Evidence) :
    matched (review check_7508e01623e8_2 e) ↔ (e check_7508e01623e8_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7508e01623e8_2).excluded = .no ∧
      ((e check_7508e01623e8_2).primary "非煤矿山的综合治理活动" = .yes ∨ extensionFact check_7508e01623e8_2 (e check_7508e01623e8_2) = .yes) :=
  review_iff check_7508e01623e8_2 e
example : tests check_7508e01623e8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
