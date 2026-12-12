import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第十五条（节选）　不愿协商或者协商不成的，专利权人或者利害关系人可以向人民法院起诉，也可以请求专利管理部门处理。
两条可选路径核对
-/
def check_5798946539f6_15 : Rule := ⟨"不愿协商或者协商不成的，专利权人或者利害关系人", "向人民法院起诉", "请求专利管理部门处理"⟩
theorem rule_5798946539f6_15 (e : Evidence) (choice : Selection) :
    review check_5798946539f6_15 e choice = .available ↔ fitsOption check_5798946539f6_15 e choice :=
  review_iff check_5798946539f6_15 e choice
example : tests check_5798946539f6_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《黑龙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2
原文节选
第三十七条（节选）　补选出缺的代表时，代表候选人的名额可以多于应选代表的名额，也可以同应选代表名额相等。
两条可选路径核对
-/
def check_a5e50f10c443_37 : Rule := ⟨"补选出缺的代表时，代表候选人的名额", "多于应选代表的名额", "同应选代表名额相等"⟩
theorem rule_a5e50f10c443_37 (e : Evidence) (choice : Selection) :
    review check_a5e50f10c443_37 e choice = .available ↔ fitsOption check_a5e50f10c443_37 e choice :=
  review_iff check_a5e50f10c443_37 e choice
example : tests check_a5e50f10c443_37 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第二十八条（节选）　乡所在地的企业事业单位和机关、学校可以联合划分，也可以同所在地村民委员会联合划分。
两条可选路径核对
-/
def check_187968d4aeae_28 : Rule := ⟨"乡所在地的企业事业单位和机关、学校", "联合划分", "同所在地村民委员会联合划分"⟩
theorem rule_187968d4aeae_28 (e : Evidence) (choice : Selection) :
    review check_187968d4aeae_28 e choice = .available ↔ fitsOption check_187968d4aeae_28 e choice :=
  review_iff check_187968d4aeae_28 e choice
example : tests check_187968d4aeae_28 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第五十二条（节选）　志愿者、志愿服务组织与志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解等途径解决，也可以依法申请仲裁或者向人民法院提起诉讼。
两条可选路径核对
-/
def check_73d48fc7b4ed_52 : Rule := ⟨"志愿者、志愿服务组织与志愿服务对象在志愿服务活动中发生争议的，", "通过协商、调解等途径解决", "依法申请仲裁或者向人民法院提起诉讼"⟩
theorem rule_73d48fc7b4ed_52 (e : Evidence) (choice : Selection) :
    review check_73d48fc7b4ed_52 e choice = .available ↔ fitsOption check_73d48fc7b4ed_52 e choice :=
  review_iff check_73d48fc7b4ed_52 e choice
example : tests check_73d48fc7b4ed_52 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第六十二条（节选）　当事人对行政处罚决定不服的，可以依法申请复议，也可以依法直接向人民法院起诉。
两条可选路径核对
-/
def check_0ec45ceee83f_62 : Rule := ⟨"当事人对行政处罚决定不服的，", "依法申请复议", "依法直接向人民法院起诉"⟩
theorem rule_0ec45ceee83f_62 (e : Evidence) (choice : Selection) :
    review check_0ec45ceee83f_62 e choice = .available ↔ fitsOption check_0ec45ceee83f_62 e choice :=
  review_iff check_0ec45ceee83f_62 e choice
example : tests check_0ec45ceee83f_62 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二十六条（节选）　企业、事业单位与职工发生的劳动、人事争议可以通过本单位具有调解职能的组织进行调解，也可以到用人单位所在地的劳动人事争议调解组织或者人民调解组织进行调解。
两条可选路径核对
-/
def check_982cf178c284_26 : Rule := ⟨"企业、事业单位与职工发生的劳动、人事争议", "通过本单位具有调解职能的组织进行调解", "到用人单位所在地的劳动人事争议调解组织或者人民调解组织进行调解"⟩
theorem rule_982cf178c284_26 (e : Evidence) (choice : Selection) :
    review check_982cf178c284_26 e choice = .available ↔ fitsOption check_982cf178c284_26 e choice :=
  review_iff check_982cf178c284_26 e choice
example : tests check_982cf178c284_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
