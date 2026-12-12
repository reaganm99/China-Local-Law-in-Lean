import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二十一条（节选）　自治区、设区的市（地）、县设置在本行政区域的机关、学校、厂矿、企事业单位和中直机关，可以按照系统、行业单独划分选区，也可以与邻近的单位联合划分选区。
两条可选路径核对
-/
def check_758e72528b0c_21 : Rule := ⟨"自治区、设区的市（地）、县设置在本行政区域的机关、学校、厂矿、企事业单位和中直机关，", "按照系统、行业单独划分选区", "与邻近的单位联合划分选区"⟩
theorem rule_758e72528b0c_21 (e : Evidence) (choice : Selection) :
    review check_758e72528b0c_21 e choice = .available ↔ fitsOption check_758e72528b0c_21 e choice :=
  review_iff check_758e72528b0c_21 e choice
example : tests check_758e72528b0c_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第十二条（节选）　建设单位发包建筑工程，可以将建筑工程项目发包给一个单位总承包，也可以依法将建筑工程的勘察、设计、施工、设备采购分别发包。
两条可选路径核对
-/
def check_06ac4c5cfcec_12 : Rule := ⟨"建设单位发包建筑工程，", "将建筑工程项目发包给一个单位总承包", "依法将建筑工程的勘察、设计、施工、设备采购分别发包"⟩
theorem rule_06ac4c5cfcec_12 (e : Evidence) (choice : Selection) :
    review check_06ac4c5cfcec_12 e choice = .available ↔ fitsOption check_06ac4c5cfcec_12 e choice :=
  review_iff check_06ac4c5cfcec_12 e choice
example : tests check_06ac4c5cfcec_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第二十二条（节选）　教育督导机构可以根据需要联合有关部门实施专项督导或者综合督导，也可以聘请相关专业人员参加专项督导或者综合督导。
两条可选路径核对
-/
def check_23ef6a56e9fa_22 : Rule := ⟨"教育督导机构", "根据需要联合有关部门实施专项督导或者综合督导", "聘请相关专业人员参加专项督导或者综合督导"⟩
theorem rule_23ef6a56e9fa_22 (e : Evidence) (choice : Selection) :
    review check_23ef6a56e9fa_22 e choice = .available ↔ fitsOption check_23ef6a56e9fa_22 e choice :=
  review_iff check_23ef6a56e9fa_22 e choice
example : tests check_23ef6a56e9fa_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第十八条（节选）　选民可以单独提名候选人，也可以联名提名候选人。
两条可选路径核对
-/
def check_86caae73d734_18 : Rule := ⟨"选民", "单独提名候选人", "联名提名候选人"⟩
theorem rule_86caae73d734_18 (e : Evidence) (choice : Selection) :
    review check_86caae73d734_18 e choice = .available ↔ fitsOption check_86caae73d734_18 e choice :=
  review_iff check_86caae73d734_18 e choice
example : tests check_86caae73d734_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第二十四条（节选）　村民委员会主任、副主任和委员可以分次投票选举，也可以一次投票选举。
两条可选路径核对
-/
def check_86caae73d734_24 : Rule := ⟨"村民委员会主任、副主任和委员", "分次投票选举", "一次投票选举"⟩
theorem rule_86caae73d734_24 (e : Evidence) (choice : Selection) :
    review check_86caae73d734_24 e choice = .available ↔ fitsOption check_86caae73d734_24 e choice :=
  review_iff check_86caae73d734_24 e choice
example : tests check_86caae73d734_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第四十二条（节选）　当事人对处理决定不服的，可以向有关部门进行申诉，也可以依法申请行政复议或者提起诉讼。
两条可选路径核对
-/
def check_86caae73d734_42 : Rule := ⟨"当事人对处理决定不服的，", "向有关部门进行申诉", "依法申请行政复议或者提起诉讼"⟩
theorem rule_86caae73d734_42 (e : Evidence) (choice : Selection) :
    review check_86caae73d734_42 e choice = .available ↔ fitsOption check_86caae73d734_42 e choice :=
  review_iff check_86caae73d734_42 e choice
example : tests check_86caae73d734_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
