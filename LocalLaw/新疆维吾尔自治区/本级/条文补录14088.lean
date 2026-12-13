import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第十八条（节选）　其他源流的水工程由有关水行政主管部门或者流域管理机构负责监督管理。
机关承办候选逐项核对
-/
def check_8786994bacf9_18 : Rule :=
  ⟨"其他源流的水工程", "有关水行政主管部门", "流域管理机构", "负责监督管理"⟩
theorem rule_8786994bacf9_18 (e : Evidence) :
    review check_8786994bacf9_18 e = .found ↔ (e check_8786994bacf9_18).applicable = .yes ∧
      (documented check_8786994bacf9_18 e check_8786994bacf9_18.first ∨ documented check_8786994bacf9_18 e check_8786994bacf9_18.second) :=
  found_iff check_8786994bacf9_18 e
example : tests check_8786994bacf9_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第三十五条（节选）　其他源流河道，由有关水行政主管部门或者流域管理机构负责管理。
机关承办候选逐项核对
-/
def check_8786994bacf9_35 : Rule :=
  ⟨"其他源流河道，", "有关水行政主管部门", "流域管理机构", "负责管理"⟩
theorem rule_8786994bacf9_35 (e : Evidence) :
    review check_8786994bacf9_35 e = .found ↔ (e check_8786994bacf9_35).applicable = .yes ∧
      (documented check_8786994bacf9_35 e check_8786994bacf9_35.first ∨ documented check_8786994bacf9_35 e check_8786994bacf9_35.second) :=
  found_iff check_8786994bacf9_35 e
example : tests check_8786994bacf9_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第七十二条（节选）　人民政府、监察委员会、人民法院或者人民检察院关于审议意见的研究处理情况报告或者执行决议情况的报告，由本级人民代表大会有关专门委员会或者常务委员会有关工作机构提出审查意见，
机关承办候选逐项核对
-/
def check_6b08f83b555a_72 : Rule :=
  ⟨"人民政府、监察委员会、人民法院或者人民检察院关于审议意见的研究处理情况报告或者执行决议情况的报告，", "本级人民代表大会有关专门委员会", "常务委员会有关工作机构", "提出审查意见"⟩
theorem rule_6b08f83b555a_72 (e : Evidence) :
    review check_6b08f83b555a_72 e = .found ↔ (e check_6b08f83b555a_72).applicable = .yes ∧
      (documented check_6b08f83b555a_72 e check_6b08f83b555a_72.first ∨ documented check_6b08f83b555a_72 e check_6b08f83b555a_72.second) :=
  found_iff check_6b08f83b555a_72 e
example : tests check_6b08f83b555a_72 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d69de161c7
原文节选
第二十九条（节选）　学校或者其他教育机构任用不具备教师资格的人员从事教育教学工作的，由教育行政部门或者学校主管部门责令限期改正；
机关承办候选逐项核对
-/
def check_9ed8dc006024_29 : Rule :=
  ⟨"学校或者其他教育机构任用不具备教师资格的人员从事教育教学工作的，", "教育行政部门", "学校主管部门", "责令限期改正"⟩
theorem rule_9ed8dc006024_29 (e : Evidence) :
    review check_9ed8dc006024_29 e = .found ↔ (e check_9ed8dc006024_29).applicable = .yes ∧
      (documented check_9ed8dc006024_29 e check_9ed8dc006024_29.first ∨ documented check_9ed8dc006024_29 e check_9ed8dc006024_29.second) :=
  found_iff check_9ed8dc006024_29 e
example : tests check_9ed8dc006024_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第三十五条（节选）　违反本办法第二十条规定，超出规定水域从事旅游开发和养殖等经营活动的，由县级以上人民政府水行政主管部门或者流域管理机构依据职权，
机关承办候选逐项核对
-/
def check_c4b4ccb13a8e_35 : Rule :=
  ⟨"违反本办法第二十条规定，超出规定水域从事旅游开发和养殖等经营活动的，", "县级以上人民政府水行政主管部门", "流域管理机构", "依据职权"⟩
theorem rule_c4b4ccb13a8e_35 (e : Evidence) :
    review check_c4b4ccb13a8e_35 e = .found ↔ (e check_c4b4ccb13a8e_35).applicable = .yes ∧
      (documented check_c4b4ccb13a8e_35 e check_c4b4ccb13a8e_35.first ∨ documented check_c4b4ccb13a8e_35 e check_c4b4ccb13a8e_35.second) :=
  found_iff check_c4b4ccb13a8e_35 e
example : tests check_c4b4ccb13a8e_35 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c9765534b4
原文节选
第二十九条（节选）　违反本条例规定，出售、收购自治区重点保护野生植物的，由野生植物行政主管部门或者工商行政管理部门按照职责分工责令其停止出售或收购，
机关承办候选逐项核对
-/
def check_e2f21b789202_29 : Rule :=
  ⟨"违反本条例规定，出售、收购自治区重点保护野生植物的，", "野生植物行政主管部门", "工商行政管理部门", "按照职责分工责令其停止出售或收购"⟩
theorem rule_e2f21b789202_29 (e : Evidence) :
    review check_e2f21b789202_29 e = .found ↔ (e check_e2f21b789202_29).applicable = .yes ∧
      (documented check_e2f21b789202_29 e check_e2f21b789202_29.first ∨ documented check_e2f21b789202_29 e check_e2f21b789202_29.second) :=
  found_iff check_e2f21b789202_29 e
example : tests check_e2f21b789202_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
