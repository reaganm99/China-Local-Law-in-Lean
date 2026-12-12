import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第三十七条（节选）　县级以上人民政府司法行政部门、乡镇人民政府、街道办事处、基层司法所及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法行为的，由上级人民政府或者有关部门责令改正，
机关承办候选逐项核对
-/
def check_78e0ec4873ab_37 : Rule :=
  ⟨"县级以上人民政府司法行政部门、乡镇人民政府、街道办事处、基层司法所及其工作人员不履行人民调解工作指导职责，或者在指导人民调解工作中存在违法行为的，", "上级人民政府", "有关部门", "责令改正"⟩
theorem rule_78e0ec4873ab_37 (e : Evidence) :
    review check_78e0ec4873ab_37 e = .found ↔ (e check_78e0ec4873ab_37).applicable = .yes ∧
      (documented check_78e0ec4873ab_37 e check_78e0ec4873ab_37.first ∨ documented check_78e0ec4873ab_37 e check_78e0ec4873ab_37.second) :=
  found_iff check_78e0ec4873ab_37 e
example : tests check_78e0ec4873ab_37 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十七条（节选）　人大常委会受上一级人大常委会委托进行的执法检查，由有关专门委员会或者人大常委会有关工作机构组织实施。
机关承办候选逐项核对
-/
def check_2bb9efee1002_27 : Rule :=
  ⟨"人大常委会受上一级人大常委会委托进行的执法检查，", "有关专门委员会", "人大常委会有关工作机构", "组织实施"⟩
theorem rule_2bb9efee1002_27 (e : Evidence) :
    review check_2bb9efee1002_27 e = .found ↔ (e check_2bb9efee1002_27).applicable = .yes ∧
      (documented check_2bb9efee1002_27 e check_2bb9efee1002_27.first ∨ documented check_2bb9efee1002_27 e check_2bb9efee1002_27.second) :=
  found_iff check_2bb9efee1002_27 e
example : tests check_2bb9efee1002_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第三十条（节选）　学校或者其他教育机构违反《教师法》，聘任不具备教师资格的人员担任教师的，由教育行政部门或者有关办学单位责令解聘，
机关承办候选逐项核对
-/
def check_bc78baa2e6bb_30 : Rule :=
  ⟨"学校或者其他教育机构违反《教师法》，聘任不具备教师资格的人员担任教师的，", "教育行政部门", "有关办学单位", "责令解聘"⟩
theorem rule_bc78baa2e6bb_30 (e : Evidence) :
    review check_bc78baa2e6bb_30 e = .found ↔ (e check_bc78baa2e6bb_30).applicable = .yes ∧
      (documented check_bc78baa2e6bb_30 e check_bc78baa2e6bb_30.first ∨ documented check_bc78baa2e6bb_30 e check_bc78baa2e6bb_30.second) :=
  found_iff check_bc78baa2e6bb_30 e
example : tests check_bc78baa2e6bb_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第二十九条（节选）　违反本条例第十六条第三款规定，旅游景区的出入口、游客中心等未设置无障碍通道的，由旅游和文化广电体育部门或者有关部门予以警告，
机关承办候选逐项核对
-/
def check_a5a87b670d7f_29 : Rule :=
  ⟨"违反本条例第十六条第三款规定，旅游景区的出入口、游客中心等未设置无障碍通道的，", "旅游和文化广电体育部门", "有关部门", "予以警告"⟩
theorem rule_a5a87b670d7f_29 (e : Evidence) :
    review check_a5a87b670d7f_29 e = .found ↔ (e check_a5a87b670d7f_29).applicable = .yes ∧
      (documented check_a5a87b670d7f_29 e check_a5a87b670d7f_29.first ∨ documented check_a5a87b670d7f_29 e check_a5a87b670d7f_29.second) :=
  found_iff check_a5a87b670d7f_29 e
example : tests check_a5a87b670d7f_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第五十二条（节选）　跨越市、县、自治县行政区域森林火灾信息由省人民政府森林防火指挥机构或者林业主管部门发布。
机关承办候选逐项核对
-/
def check_e9152350f818_52 : Rule :=
  ⟨"跨越市、县、自治县行政区域森林火灾信息", "省人民政府森林防火指挥机构", "林业主管部门", "发布"⟩
theorem rule_e9152350f818_52 (e : Evidence) :
    review check_e9152350f818_52 e = .found ↔ (e check_e9152350f818_52).applicable = .yes ∧
      (documented check_e9152350f818_52 e check_e9152350f818_52.first ∨ documented check_e9152350f818_52 e check_e9152350f818_52.second) :=
  found_iff check_e9152350f818_52 e
example : tests check_e9152350f818_52 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第二十二条（节选）　县级以上人民政府有关部门未按照规定向政府统计机构提供基本单位行政登记等相关信息的，由本级人民政府或者上级人民政府统计机构责令改正，
机关承办候选逐项核对
-/
def check_e80af3bbafce_22 : Rule :=
  ⟨"县级以上人民政府有关部门未按照规定向政府统计机构提供基本单位行政登记等相关信息的，", "本级人民政府", "上级人民政府统计机构", "责令改正"⟩
theorem rule_e80af3bbafce_22 (e : Evidence) :
    review check_e80af3bbafce_22 e = .found ↔ (e check_e80af3bbafce_22).applicable = .yes ∧
      (documented check_e80af3bbafce_22 e check_e80af3bbafce_22.first ∨ documented check_e80af3bbafce_22 e check_e80af3bbafce_22.second) :=
  found_iff check_e80af3bbafce_22 e
example : tests check_e80af3bbafce_22 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第二十四条（节选）　违反本规定第九条规定，在铁路线路安全保护区内实施危及铁路安全行为的，由铁路监督管理机构或者县级以上人民政府有关部门依照有关法律、法规的规定处罚。
机关承办候选逐项核对
-/
def check_bdadb3aadfc6_24 : Rule :=
  ⟨"违反本规定第九条规定，在铁路线路安全保护区内实施危及铁路安全行为的，", "铁路监督管理机构", "县级以上人民政府有关部门", "依照有关法律、法规的规定处罚"⟩
theorem rule_bdadb3aadfc6_24 (e : Evidence) :
    review check_bdadb3aadfc6_24 e = .found ↔ (e check_bdadb3aadfc6_24).applicable = .yes ∧
      (documented check_bdadb3aadfc6_24 e check_bdadb3aadfc6_24.first ∨ documented check_bdadb3aadfc6_24 e check_bdadb3aadfc6_24.second) :=
  found_iff check_bdadb3aadfc6_24 e
example : tests check_bdadb3aadfc6_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
