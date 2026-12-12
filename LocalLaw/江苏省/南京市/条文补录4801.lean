import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第九条（节选）　鼓励单位和个人以捐赠、资助、志愿服务等方式参与南京历史文化名城保护利用工作，对在南京历史文化名城保护工作中做出突出贡献的单位和个人，按照国家和省有关规定，给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_9c6f3c48c5e0_9 : Rule :=
  ⟨"鼓励单位和个人以捐赠、资助、志愿服务等方式参与南京历史文化名城保护利用工作，对", "在南京历史文化名城保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定，给予", .listed⟩
theorem rule_9c6f3c48c5e0_9 (e : Evidence) :
    review check_9c6f3c48c5e0_9 e = .listed ↔ ready check_9c6f3c48c5e0_9 e :=
  ready_iff check_9c6f3c48c5e0_9 e
example : tests check_9c6f3c48c5e0_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第七条（节选）　对在供节水工作中做出显著成绩的单位和个人依法给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_489c86034bc0_7 : Rule :=
  ⟨"对", "在供节水工作中做出显著成绩的", true, true, "依法给予", .both⟩
theorem rule_489c86034bc0_7 (e : Evidence) :
    review check_489c86034bc0_7 e = .both ↔ ready check_489c86034bc0_7 e :=
  ready_iff check_489c86034bc0_7 e
example : tests check_489c86034bc0_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第七条（节选）　对在技术转移活动中有突出贡献的单位和个人，由市、区人民政府予以奖励。
奖励适用对象核对
-/
def check_69fd8b4c0f87_7 : Rule :=
  ⟨"对", "在技术转移活动中有突出贡献的", true, true, "，由市、区人民政府予以", .reward⟩
theorem rule_69fd8b4c0f87_7 (e : Evidence) :
    review check_69fd8b4c0f87_7 e = .reward ↔ ready check_69fd8b4c0f87_7 e :=
  ready_iff check_69fd8b4c0f87_7 e
example : tests check_69fd8b4c0f87_7 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第九条（节选）　鼓励社会各界开展南京大屠杀史料搜集与研究，参与国家公祭设施保护等与国家公祭保障有关的工作，对于有突出贡献的单位和个人应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b818cb4a569f_9 : Rule :=
  ⟨"鼓励社会各界开展南京大屠杀史料搜集与研究，参与国家公祭设施保护等与国家公祭保障有关的工作，对", "于有突出贡献的", true, true, "应当给予", .both⟩
theorem rule_b818cb4a569f_9 (e : Evidence) :
    review check_b818cb4a569f_9 e = .both ↔ ready check_b818cb4a569f_9 e :=
  ready_iff check_b818cb4a569f_9 e
example : tests check_b818cb4a569f_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第八条（节选）　对在防治大气污染方面做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7be9f2a3a457_8 : Rule :=
  ⟨"对", "在防治大气污染方面做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_7be9f2a3a457_8 (e : Evidence) :
    review check_7be9f2a3a457_8 e = .listed ↔ ready check_7be9f2a3a457_8 e :=
  ready_iff check_7be9f2a3a457_8 e
example : tests check_7be9f2a3a457_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第七条（节选）　市、区人民政府对在未成年人保护工作中做出突出成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5e2eff7eb2ce_7 : Rule :=
  ⟨"市、区人民政府对", "在未成年人保护工作中做出突出成绩的", true, true, "，给予", .both⟩
theorem rule_5e2eff7eb2ce_7 (e : Evidence) :
    review check_5e2eff7eb2ce_7 e = .both ↔ ready check_5e2eff7eb2ce_7 e :=
  ready_iff check_5e2eff7eb2ce_7 e
example : tests check_5e2eff7eb2ce_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第九条（节选）　市、区人民政府和江北新区管理机构应当对在本地区经济社会发展中作出突出贡献的流动人口，以及在流动人口服务管理工作中成绩突出的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7554387f4172_9 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构应当对", "在本地区经济社会发展中作出突出贡献的流动人口，以及在流动人口服务管理工作中成绩突出的", true, true, "，给予", .both⟩
theorem rule_7554387f4172_9 (e : Evidence) :
    review check_7554387f4172_9 e = .both ↔ ready check_7554387f4172_9 e :=
  ready_iff check_7554387f4172_9 e
example : tests check_7554387f4172_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第八条（节选）　对在献血事业中做出显著贡献的单位和个人，按照国家、省和市有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_64ce80d6b047_8 : Rule :=
  ⟨"对", "在献血事业中做出显著贡献的", true, true, "，按照国家、省和市有关规定给予", .both⟩
theorem rule_64ce80d6b047_8 (e : Evidence) :
    review check_64ce80d6b047_8 e = .both ↔ ready check_64ce80d6b047_8 e :=
  ready_iff check_64ce80d6b047_8 e
example : tests check_64ce80d6b047_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
