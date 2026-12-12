import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会通过的地方性法规，经自治区人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布，
明示承办与办理环节
-/
def check_84393de6381b_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过的地方性法规，经自治区人民代表大会常务委员会批准后，", false, .standing, "市人民代表大会常务委员会", .publication, "发布公告予以公布"⟩
theorem rule_84393de6381b_49 (e : Evidence) :
    review check_84393de6381b_49 e = .matched ↔ confirmed check_84393de6381b_49 e :=
  matched_iff check_84393de6381b_49 e
example : tests check_84393de6381b_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第五十三条（节选）　地方性法规规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，由常务委员会主任会议决定列入常务委员会会议议程。
明示承办与办理环节
-/
def check_84393de6381b_53 : Rule :=
  ⟨"地方性法规规定需要进一步明确具体含义或者制定后出现新情况需要明确适用依据的，有关的专门委员会或者常务委员会有关工作机构研究拟订地方性法规解释草案，", false, .meeting, "常务委员会主任会议", .decision, "决定列入常务委员会会议议程"⟩
theorem rule_84393de6381b_53 (e : Evidence) :
    review check_84393de6381b_53 e = .matched ↔ confirmed check_84393de6381b_53 e :=
  matched_iff check_84393de6381b_53 e
example : tests check_84393de6381b_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第十七条（节选）　对影响和危害樟子松生长的生产、生活设施，由市人民政府林业和草原主管部门责令有关单位或者个人限期采取措施，
明示承办与办理环节
-/
def check_4df1c9f4b6f0_17 : Rule :=
  ⟨"对影响和危害樟子松生长的生产、生活设施，", false, .department, "市人民政府林业和草原主管部门", .order, "责令有关单位或者个人限期采取措施"⟩
theorem rule_4df1c9f4b6f0_17 (e : Evidence) :
    review check_4df1c9f4b6f0_17 e = .matched ↔ confirmed check_4df1c9f4b6f0_17 e :=
  matched_iff check_4df1c9f4b6f0_17 e
example : tests check_4df1c9f4b6f0_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
