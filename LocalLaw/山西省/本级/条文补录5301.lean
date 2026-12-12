import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
原文节选
第九条（节选）　人大街道工委举行会议时，根据会议议题和工作需要，可以通知街道办事处和不设区的市、市辖区人民政府有关部门、司法机关派驻街道工作机构（以下简称派驻工作机构）的负责人列席，也可以邀请代表列席。
两条可选路径核对
-/
def check_0a8363e350aa_9 : Rule := ⟨"人大街道工委举行会议时，根据会议议题和工作需要，", "通知街道办事处和不设区的市、市辖区人民政府有关部门、司法机关派驻街道工作机构（以下简称派驻工作机构）的负责人列席", "邀请代表列席"⟩
theorem rule_0a8363e350aa_9 (e : Evidence) (choice : Selection) :
    review check_0a8363e350aa_9 e choice = .available ↔ fitsOption check_0a8363e350aa_9 e choice :=
  review_iff check_0a8363e350aa_9 e choice
example : tests check_0a8363e350aa_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第二十五条（节选）　乡镇人民代表大会补选主席、副主席，乡长、副乡长，镇长、副镇长时，候选人数可以多于应选人数，也可以同应选人数相等。
两条可选路径核对
-/
def check_adb3eff7335a_25 : Rule := ⟨"乡镇人民代表大会补选主席、副主席，乡长、副乡长，镇长、副镇长时，候选人数", "多于应选人数", "同应选人数相等"⟩
theorem rule_adb3eff7335a_25 (e : Evidence) (choice : Selection) :
    review check_adb3eff7335a_25 e choice = .available ↔ fitsOption check_adb3eff7335a_25 e choice :=
  review_iff check_adb3eff7335a_25 e choice
example : tests check_adb3eff7335a_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第二条（节选）　代表建议、批评和意见可以由代表一人提出，也可以由代表联名提出或者以代表团名义提出。
两条可选路径核对
-/
def check_3cdd77cc9c63_2 : Rule := ⟨"代表建议、批评和意见", "由代表一人提出", "由代表联名提出或者以代表团名义提出"⟩
theorem rule_3cdd77cc9c63_2 (e : Evidence) (choice : Selection) :
    review check_3cdd77cc9c63_2 e choice = .available ↔ fitsOption check_3cdd77cc9c63_2 e choice :=
  review_iff check_3cdd77cc9c63_2 e choice
example : tests check_3cdd77cc9c63_2 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第四十四条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本规则规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_0e2a86c0d302_44 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本规则规定的程序另行提名、确定候选人"⟩
theorem rule_0e2a86c0d302_44 (e : Evidence) (choice : Selection) :
    review check_0e2a86c0d302_44 e choice = .available ↔ fitsOption check_0e2a86c0d302_44 e choice :=
  review_iff check_0e2a86c0d302_44 e choice
example : tests check_0e2a86c0d302_44 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第十六条（节选）　划分选区应从便于选民参加选举活动，便于代表联系选民，便于选民监督代表出发，可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
两条可选路径核对
-/
def check_4d4f4eb0ccae_16 : Rule := ⟨"划分选区应从便于选民参加选举活动，便于代表联系选民，便于选民监督代表出发，", "按居住状况划分", "按生产单位、事业单位、工作单位划分"⟩
theorem rule_4d4f4eb0ccae_16 (e : Evidence) (choice : Selection) :
    review check_4d4f4eb0ccae_16 e choice = .available ↔ fitsOption check_4d4f4eb0ccae_16 e choice :=
  review_iff check_4d4f4eb0ccae_16 e choice
example : tests check_4d4f4eb0ccae_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第二十九条（节选）　因农村土地承包经营发生纠纷的，双方当事人可以通过协商解决，也可以请求村民委员会、乡镇人民政府等调解解决。
两条可选路径核对
-/
def check_75338733373c_29 : Rule := ⟨"因农村土地承包经营发生纠纷的，双方当事人", "通过协商解决", "请求村民委员会、乡镇人民政府等调解解决"⟩
theorem rule_75338733373c_29 (e : Evidence) (choice : Selection) :
    review check_75338733373c_29 e choice = .available ↔ fitsOption check_75338733373c_29 e choice :=
  review_iff check_75338733373c_29 e choice
example : tests check_75338733373c_29 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
原文节选
第十一条（节选）　在承包期内，经发包方同意，承包方可以转包所承包的养殖水域，也可以将承包合同的权利和义务转让给第三者。
两条可选路径核对
-/
def check_5926530a6f55_11 : Rule := ⟨"在承包期内，经发包方同意，承包方", "转包所承包的养殖水域", "将承包合同的权利和义务转让给第三者"⟩
theorem rule_5926530a6f55_11 (e : Evidence) (choice : Selection) :
    review check_5926530a6f55_11 e choice = .available ↔ fitsOption check_5926530a6f55_11 e choice :=
  review_iff check_5926530a6f55_11 e choice
example : tests check_5926530a6f55_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二十条（节选）　村民委员会的选举，可以采取确定候选人的选举方式，也可以采取不确定候选人的选举方式。
两条可选路径核对
-/
def check_f0dd1ae32a6b_20 : Rule := ⟨"村民委员会的选举，", "采取确定候选人的选举方式", "采取不确定候选人的选举方式"⟩
theorem rule_f0dd1ae32a6b_20 (e : Evidence) (choice : Selection) :
    review check_f0dd1ae32a6b_20 e choice = .available ↔ fitsOption check_f0dd1ae32a6b_20 e choice :=
  review_iff check_f0dd1ae32a6b_20 e choice
example : tests check_f0dd1ae32a6b_20 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二十六条（节选）　采取确定候选人的选举方式选举的，可以由有选举权的村民一次投票选举，也可以分次投票选举。
两条可选路径核对
-/
def check_f0dd1ae32a6b_26 : Rule := ⟨"采取确定候选人的选举方式选举的，", "由有选举权的村民一次投票选举", "分次投票选举"⟩
theorem rule_f0dd1ae32a6b_26 (e : Evidence) (choice : Selection) :
    review check_f0dd1ae32a6b_26 e choice = .available ↔ fitsOption check_f0dd1ae32a6b_26 e choice :=
  review_iff check_f0dd1ae32a6b_26 e choice
example : tests check_f0dd1ae32a6b_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
