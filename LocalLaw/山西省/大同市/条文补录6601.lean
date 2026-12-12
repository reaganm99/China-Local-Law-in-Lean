import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第三十三条（节选）　市人民代表大会常务委员会执法检查工作由本级人民代表大会有关专门委员会或者常务委员会有关工作机构具体组织实施。
机关承办候选逐项核对
-/
def check_d204bd00ac2f_33 : Rule :=
  ⟨"市人民代表大会常务委员会执法检查工作", "本级人民代表大会有关专门委员会", "常务委员会有关工作机构具体组织", "实施"⟩
theorem rule_d204bd00ac2f_33 (e : Evidence) :
    review check_d204bd00ac2f_33 e = .found ↔ (e check_d204bd00ac2f_33).applicable = .yes ∧
      (documented check_d204bd00ac2f_33 e check_d204bd00ac2f_33.first ∨ documented check_d204bd00ac2f_33 e check_d204bd00ac2f_33.second) :=
  found_iff check_d204bd00ac2f_33 e
example : tests check_d204bd00ac2f_33 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第六十八条（节选）　人民群众提出的申诉和意见，一般由市人民代表大会有关专门委员会或者常务委员会有关工作机构转交有关机关处理。
机关承办候选逐项核对
-/
def check_d204bd00ac2f_68 : Rule :=
  ⟨"人民群众提出的申诉和意见，一般", "市人民代表大会有关专门委员会", "常务委员会有关工作机构", "转交有关机关处理"⟩
theorem rule_d204bd00ac2f_68 (e : Evidence) :
    review check_d204bd00ac2f_68 e = .found ↔ (e check_d204bd00ac2f_68).applicable = .yes ∧
      (documented check_d204bd00ac2f_68 e check_d204bd00ac2f_68.first ∨ documented check_d204bd00ac2f_68 e check_d204bd00ac2f_68.second) :=
  found_iff check_d204bd00ac2f_68 e
example : tests check_d204bd00ac2f_68 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十一条（节选）　代表职务被罢免或者终止的，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_c1021ec9d121_51 : Rule :=
  ⟨"代表职务被罢免或者终止的，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_c1021ec9d121_51 (e : Evidence) :
    review check_c1021ec9d121_51 e = .found ↔ (e check_c1021ec9d121_51).applicable = .yes ∧
      (documented check_c1021ec9d121_51 e check_c1021ec9d121_51.first ∨ documented check_c1021ec9d121_51 e check_c1021ec9d121_51.second) :=
  found_iff check_c1021ec9d121_51 e
example : tests check_c1021ec9d121_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第三十九条（节选）　市人民代表大会常务委员会负责办理的代表建议、批评和意见，一般由市人民代表大会有关专门委员会或者市人民代表大会常务委员会有关工作机构办理。
机关承办候选逐项核对
-/
def check_d7a4c312e6e7_39 : Rule :=
  ⟨"市人民代表大会常务委员会负责办理的代表建议、批评和意见，一般", "市人民代表大会有关专门委员会", "市人民代表大会常务委员会有关工作机构", "办理"⟩
theorem rule_d7a4c312e6e7_39 (e : Evidence) :
    review check_d7a4c312e6e7_39 e = .found ↔ (e check_d7a4c312e6e7_39).applicable = .yes ∧
      (documented check_d7a4c312e6e7_39 e check_d7a4c312e6e7_39.first ∨ documented check_d7a4c312e6e7_39 e check_d7a4c312e6e7_39.second) :=
  found_iff check_d7a4c312e6e7_39 e
example : tests check_d7a4c312e6e7_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
