import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第四十九条（节选）　专利中介服务机构及其执业人员违反本条例第四十四条规定的，由市市场监督管理部门依法予以查处。
明列经办方与办理记录
-/
def check_a8bf81800eda_49 : Rule :=
  ⟨"专利中介服务机构及其执业人员违反本条例第四十四条规定的，", "市市场监督管理部门", .listed, "依法予以查处"⟩
theorem rule_a8bf81800eda_49 (e : Evidence) :
    recorded check_a8bf81800eda_49 e = true ↔ e.inScope check_a8bf81800eda_49.context = true ∧
      e.sameMatter = true ∧ required check_a8bf81800eda_49 e :=
  recorded_iff check_a8bf81800eda_49 e
example : tests check_a8bf81800eda_49 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第十九条（节选）　本市设立的研发机构、高等院校以科技成果对外投资实施转化活动，已经履行勤勉尽责义务且没有牟取非法利益仍发生投资亏损的，经单位主管部门审核后，不纳入单位国有资产对外投资保值增值考核范围，由财政部门按照相关规定予以资产处理。
明列经办方与办理记录
-/
def check_832c2986d018_19 : Rule :=
  ⟨"本市设立的研发机构、高等院校以科技成果对外投资实施转化活动，已经履行勤勉尽责义务且没有牟取非法利益仍发生投资亏损的，经单位主管部门审核后，不纳入单位国有资产对外投资保值增值考核范围，", "财政部门", .listed, "按照相关规定予以资产处理"⟩
theorem rule_832c2986d018_19 (e : Evidence) :
    recorded check_832c2986d018_19 e = true ↔ e.inScope check_832c2986d018_19.context = true ∧
      e.sameMatter = true ∧ required check_832c2986d018_19 e :=
  recorded_iff check_832c2986d018_19 e
example : tests check_832c2986d018_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第七十四条（节选）　违反本条例规定，未按照规划许可配套建设社区养老服务设施，或者未按照规定移交配建养老服务设施，由区规划和自然资源、住房城乡建设等有关部门按照职责分工依法查处。
明列经办方与办理记录
-/
def check_a5d1e412c3da_74 : Rule :=
  ⟨"违反本条例规定，未按照规划许可配套建设社区养老服务设施，或者未按照规定移交配建养老服务设施，", "区规划和自然资源、住房城乡建设等有关部门", .listed, "按照职责分工依法查处"⟩
theorem rule_a5d1e412c3da_74 (e : Evidence) :
    recorded check_a5d1e412c3da_74 e = true ↔ e.inScope check_a5d1e412c3da_74.context = true ∧
      e.sameMatter = true ∧ required check_a5d1e412c3da_74 e :=
  recorded_iff check_a5d1e412c3da_74 e
example : tests check_a5d1e412c3da_74 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第二十条（节选）　本市各级人民代表大会常务委员会对规范性文件审查发现可能存在不符合宪法规定、宪法原则或者宪法精神情形的，由市人民代表大会常务委员会及时向全国人民代表大会常务委员会书面提出合宪性审查请求。
明列经办方与办理记录
-/
def check_7b82e8237dfb_20 : Rule :=
  ⟨"本市各级人民代表大会常务委员会对规范性文件审查发现可能存在不符合宪法规定、宪法原则或者宪法精神情形的，", "市人民代表大会常务委员会", .listed, "及时向全国人民代表大会常务委员会书面提出合宪性审查请求"⟩
theorem rule_7b82e8237dfb_20 (e : Evidence) :
    recorded check_7b82e8237dfb_20 e = true ↔ e.inScope check_7b82e8237dfb_20.context = true ∧
      e.sameMatter = true ∧ required check_7b82e8237dfb_20 e :=
  recorded_iff check_7b82e8237dfb_20 e
example : tests check_7b82e8237dfb_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第二十一条（节选）　居民委员会成员可以书面向居民委员会提出辞职申请，由居民委员会召集居民会议或者居民代表会议讨论决定。
明列经办方与办理记录
-/
def check_d951e40849cc_21 : Rule :=
  ⟨"居民委员会成员可以书面向居民委员会提出辞职申请，", "居民委员会", .listed, "召集居民会议或者居民代表会议讨论决定"⟩
theorem rule_d951e40849cc_21 (e : Evidence) :
    recorded check_d951e40849cc_21 e = true ↔ e.inScope check_d951e40849cc_21.context = true ∧
      e.sameMatter = true ∧ required check_d951e40849cc_21 e :=
  recorded_iff check_d951e40849cc_21 e
example : tests check_d951e40849cc_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第二十条（节选）　村民委员会成员可以书面向村民委员会提出辞职申请，由村民委员会召集村民会议或者村民代表会议讨论决定。
明列经办方与办理记录
-/
def check_7a1c3c943ebe_20 : Rule :=
  ⟨"村民委员会成员可以书面向村民委员会提出辞职申请，", "村民委员会", .listed, "召集村民会议或者村民代表会议讨论决定"⟩
theorem rule_7a1c3c943ebe_20 (e : Evidence) :
    recorded check_7a1c3c943ebe_20 e = true ↔ e.inScope check_7a1c3c943ebe_20.context = true ∧
      e.sameMatter = true ∧ required check_7a1c3c943ebe_20 e :=
  recorded_iff check_7a1c3c943ebe_20 e
example : tests check_7a1c3c943ebe_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第四十条（节选）　民办学校违反本办法其他规定的，由教育、劳动和社会保障、工商、民政等行政部门按照有关法律、法规的规定处理。
明列经办方与办理记录
-/
def check_637859406bb9_40 : Rule :=
  ⟨"民办学校违反本办法其他规定的，", "教育、劳动和社会保障、工商、民政等行政部门", .listed, "按照有关法律、法规的规定处理"⟩
theorem rule_637859406bb9_40 (e : Evidence) :
    recorded check_637859406bb9_40 e = true ↔ e.inScope check_637859406bb9_40.context = true ∧
      e.sameMatter = true ∧ required check_637859406bb9_40 e :=
  recorded_iff check_637859406bb9_40 e
example : tests check_637859406bb9_40 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第四十二条（节选）　水资源费由水务部门统一征收，上缴财政，用于水资源的开发、利用、节约、保护及相关科学技术的研究。
明列经办方与办理记录
-/
def check_2799126a165f_42 : Rule :=
  ⟨"水资源费", "水务部门", .listed, "统一征收，上缴财政，用于水资源的开发、利用、节约、保护及相关科学技术的研究"⟩
theorem rule_2799126a165f_42 (e : Evidence) :
    recorded check_2799126a165f_42 e = true ↔ e.inScope check_2799126a165f_42.context = true ∧
      e.sameMatter = true ∧ required check_2799126a165f_42 e :=
  recorded_iff check_2799126a165f_42 e
example : tests check_2799126a165f_42 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第六十四条（节选）　违反本条例第十八条第三款、第十九条第一款、第二十条、第二十一条第三款规定的，由城市管理综合行政执法部门依照有关防洪、河湖保护管理等法律法规的规定处理。
明列经办方与办理记录
-/
def check_a1d28a3cc3d7_64 : Rule :=
  ⟨"违反本条例第十八条第三款、第十九条第一款、第二十条、第二十一条第三款规定的，", "城市管理综合行政执法部门", .listed, "依照有关防洪、河湖保护管理等法律法规的规定处理"⟩
theorem rule_a1d28a3cc3d7_64 (e : Evidence) :
    recorded check_a1d28a3cc3d7_64 e = true ↔ e.inScope check_a1d28a3cc3d7_64.context = true ∧
      e.sameMatter = true ∧ required check_a1d28a3cc3d7_64 e :=
  recorded_iff check_a1d28a3cc3d7_64 e
example : tests check_a1d28a3cc3d7_64 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第六十五条（节选）　违反本条例第三十八条第四款、第三十九条第三款、第四十条第一款、第四十二条第一款规定的，由生态环境部门依照有关水污染防治等法律法规的规定处理。
明列经办方与办理记录
-/
def check_a1d28a3cc3d7_65 : Rule :=
  ⟨"违反本条例第三十八条第四款、第三十九条第三款、第四十条第一款、第四十二条第一款规定的，", "生态环境部门", .listed, "依照有关水污染防治等法律法规的规定处理"⟩
theorem rule_a1d28a3cc3d7_65 (e : Evidence) :
    recorded check_a1d28a3cc3d7_65 e = true ↔ e.inScope check_a1d28a3cc3d7_65.context = true ∧
      e.sameMatter = true ∧ required check_a1d28a3cc3d7_65 e :=
  recorded_iff check_a1d28a3cc3d7_65 e
example : tests check_a1d28a3cc3d7_65 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第十八条（节选）　对禁止赌博有显著成绩的单位和个人，由各级人民政府给予表彰或者奖励。
明列经办方与办理记录
-/
def check_2b21dabd7d8d_18 : Rule :=
  ⟨"对禁止赌博有显著成绩的单位和个人，", "各级人民政府", .listed, "给予表彰或者奖励"⟩
theorem rule_2b21dabd7d8d_18 (e : Evidence) :
    recorded check_2b21dabd7d8d_18 e = true ↔ e.inScope check_2b21dabd7d8d_18.context = true ∧
      e.sameMatter = true ∧ required check_2b21dabd7d8d_18 e :=
  recorded_iff check_2b21dabd7d8d_18 e
example : tests check_2b21dabd7d8d_18 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
