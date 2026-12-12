import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第十九条（节选）　部分修改的法规案和废止法规案，审议意见比较一致的，由法制委员会提请主任会议决定，
明示承办与办理环节
-/
def check_abeffa6fad7c_19 : Rule :=
  ⟨"部分修改的法规案和废止法规案，审议意见比较一致的，", false, .committee, "法制委员会", .submission, "提请主任会议决定"⟩
theorem rule_abeffa6fad7c_19 (e : Evidence) :
    review check_abeffa6fad7c_19 e = .matched ↔ confirmed check_abeffa6fad7c_19 e :=
  matched_iff check_abeffa6fad7c_19 e
example : tests check_abeffa6fad7c_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第二十条（节选）　城市公共设施及其他设施的保持整洁工作由其管理单位负责组织实施。
明示承办与办理环节
-/
def check_48202f8019e7_20 : Rule :=
  ⟨"城市公共设施及其他设施的保持整洁工作", false, .unit, "其管理单位", .operation, "负责组织实施"⟩
theorem rule_48202f8019e7_20 (e : Evidence) :
    review check_48202f8019e7_20 e = .matched ↔ confirmed check_48202f8019e7_20 e :=
  matched_iff check_48202f8019e7_20 e
example : tests check_48202f8019e7_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《宣城市敬亭山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cf30b55f074b
原文节选
第二十条（节选）　风景区内未列入文物保护单位而又具有一定历史、科学、艺术价值的建（构）筑物、遗迹（址）等，由文物部门公示名录，
明示承办与办理环节
-/
def check_44669932dc69_20 : Rule :=
  ⟨"风景区内未列入文物保护单位而又具有一定历史、科学、艺术价值的建（构）筑物、遗迹（址）等，", false, .department, "文物部门", .publication, "公示名录"⟩
theorem rule_44669932dc69_20 (e : Evidence) :
    review check_44669932dc69_20 e = .matched ↔ confirmed check_44669932dc69_20 e :=
  matched_iff check_44669932dc69_20 e
example : tests check_44669932dc69_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《宣城市青弋江灌区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282180936347
原文节选
第三十条（节选）　其中在市管理处管理的水利工程范围内发生的违反本条例的行为，由市管理处作出行政处罚决定。
明示承办与办理环节
-/
def check_0ce4f9a2b610_30 : Rule :=
  ⟨"其中在市管理处管理的水利工程范围内发生的违反本条例的行为，", false, .office, "市管理处", .decision, "作出行政处罚决定"⟩
theorem rule_0ce4f9a2b610_30 (e : Evidence) :
    review check_0ce4f9a2b610_30 e = .matched ↔ confirmed check_0ce4f9a2b610_30 e :=
  matched_iff check_0ce4f9a2b610_30 e
example : tests check_0ce4f9a2b610_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第三十八条（节选）　违反本条例规定，在申报宣纸及其主要生产工具代表性项目的过程中弄虚作假的，由认定机关撤销已认定的代表性项目，
明示承办与办理环节
-/
def check_408092141103_38 : Rule :=
  ⟨"违反本条例规定，在申报宣纸及其主要生产工具代表性项目的过程中弄虚作假的，", false, .body, "认定机关", .response, "撤销已认定的代表性项目"⟩
theorem rule_408092141103_38 (e : Evidence) :
    review check_408092141103_38 e = .matched ↔ confirmed check_408092141103_38 e :=
  matched_iff check_408092141103_38 e
example : tests check_408092141103_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第三十九条（节选）　违反本条例规定，在申报宣纸及其主要生产工具制作技艺代表性传承人、宣纸工匠过程中弄虚作假，由认定机关撤销认定，
明示承办与办理环节
-/
def check_408092141103_39 : Rule :=
  ⟨"违反本条例规定，在申报宣纸及其主要生产工具制作技艺代表性传承人、宣纸工匠过程中弄虚作假，", false, .body, "认定机关", .response, "撤销认定"⟩
theorem rule_408092141103_39 (e : Evidence) :
    review check_408092141103_39 e = .matched ↔ confirmed check_408092141103_39 e :=
  matched_iff check_408092141103_39 e
example : tests check_408092141103_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
