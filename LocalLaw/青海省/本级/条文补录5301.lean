import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第四十七条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_e2000a668a9f_47 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_e2000a668a9f_47 (e : Evidence) (choice : Selection) :
    review check_e2000a668a9f_47 e choice = .available ↔ fitsOption check_e2000a668a9f_47 e choice :=
  review_iff check_e2000a668a9f_47 e choice
example : tests check_e2000a668a9f_47 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第四十二条（节选）　利用财政性资金资助的项目形成的科技成果，省人民政府为了国家安全、国家利益和重大社会公共利益的需要，可以无偿实施，也可以许可他人有偿实施或者无偿实施。
两条可选路径核对
-/
def check_ea0b539ec18d_42 : Rule := ⟨"利用财政性资金资助的项目形成的科技成果，省人民政府为了国家安全、国家利益和重大社会公共利益的需要，", "无偿实施", "许可他人有偿实施或者无偿实施"⟩
theorem rule_ea0b539ec18d_42 (e : Evidence) (choice : Selection) :
    review check_ea0b539ec18d_42 e choice = .available ↔ fitsOption check_ea0b539ec18d_42 e choice :=
  review_iff check_ea0b539ec18d_42 e choice
example : tests check_ea0b539ec18d_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第二十六条（节选）　在多民族共同居住的地区，按照当地的民族关系和居住状况划分选区，各少数民族选民可以单独选举，也可以联合选举。
两条可选路径核对
-/
def check_3f133be2ef77_26 : Rule := ⟨"在多民族共同居住的地区，按照当地的民族关系和居住状况划分选区，各少数民族选民", "单独选举", "联合选举"⟩
theorem rule_3f133be2ef77_26 (e : Evidence) (choice : Selection) :
    review check_3f133be2ef77_26 e choice = .available ↔ fitsOption check_3f133be2ef77_26 e choice :=
  review_iff check_3f133be2ef77_26 e choice
example : tests check_3f133be2ef77_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第二十九条（节选）　土地承包经营权流转的受让方可以是承包农牧户，也可以是其他依法从事农牧业生产经营的单位或者个人。
两条可选路径核对
-/
def check_3f743455ffc4_29 : Rule := ⟨"土地承包经营权流转的受让方", "是承包农牧户", "是其他依法从事农牧业生产经营的单位或者个人"⟩
theorem rule_3f743455ffc4_29 (e : Evidence) (choice : Selection) :
    review check_3f743455ffc4_29 e choice = .available ↔ fitsOption check_3f743455ffc4_29 e choice :=
  review_iff check_3f743455ffc4_29 e choice
example : tests check_3f743455ffc4_29 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十条（节选）　全民所有制单位固定使用的草原可以由单位统一经营，也可以由职工承包经营。
两条可选路径核对
-/
def check_d4ff5d87c899_10 : Rule := ⟨"全民所有制单位固定使用的草原", "由单位统一经营", "由职工承包经营"⟩
theorem rule_d4ff5d87c899_10 (e : Evidence) (choice : Selection) :
    review check_d4ff5d87c899_10 e choice = .available ↔ fitsOption check_d4ff5d87c899_10 e choice :=
  review_iff check_d4ff5d87c899_10 e choice
example : tests check_d4ff5d87c899_10 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第十二条（节选）　地方生态环境质量标准、地方生态环境风险管控标准和地方污染物排放标准可以对国家相应标准中未规定的项目作出补充规定，也可以对国家相应标准中已规定的项目作出更加严格的规定。
两条可选路径核对
-/
def check_d11045ed66cf_12 : Rule := ⟨"地方生态环境质量标准、地方生态环境风险管控标准和地方污染物排放标准", "对国家相应标准中未规定的项目作出补充规定", "对国家相应标准中已规定的项目作出更加严格的规定"⟩
theorem rule_d11045ed66cf_12 (e : Evidence) (choice : Selection) :
    review check_d11045ed66cf_12 e choice = .available ↔ fitsOption check_d11045ed66cf_12 e choice :=
  review_iff check_d11045ed66cf_12 e choice
example : tests check_d11045ed66cf_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
