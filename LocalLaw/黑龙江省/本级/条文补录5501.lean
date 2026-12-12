import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第九条（节选）　农民专业合作社应当依法建立健全农产品生产记录、检测以及包装、附加标识等质量安全管理制度。
依法履行事项核对
-/
def check_6d6745983cbc_9 : Rule := ⟨"", "农民专业合作社", .duty, "建立健全农产品生产记录、检测以及包装、附加标识等质量安全管理制度"⟩
theorem rule_6d6745983cbc_9 (e : Evidence) :
    review check_6d6745983cbc_9 e = .confirmed ↔ verified check_6d6745983cbc_9 e :=
  verified_iff check_6d6745983cbc_9 e
example : tests check_6d6745983cbc_9 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第五十条（节选）　各级政府及其有关部门和工作人员非法干预或者阻挠劳动保障监察工作的，由有关部门依法给予行政处分。
依法办理主体核对
-/
def check_87247e0a3ac6_50 : Rule := ⟨"各级政府及其有关部门和工作人员非法干预或者阻挠劳动保障监察工作的，", "有关部门", .assigned, "给予行政处分"⟩
theorem rule_87247e0a3ac6_50 (e : Evidence) :
    review check_87247e0a3ac6_50 e = .confirmed ↔ verified check_87247e0a3ac6_50 e :=
  verified_iff check_87247e0a3ac6_50 e
example : tests check_87247e0a3ac6_50 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第十八条（节选）　防洪工程设施的管理范围和保护范围由县级以上人民政府依法划定，并报省人民政府水行政主管部门备案。
依法办理主体核对
-/
def check_d2e42380659c_18 : Rule := ⟨"防洪工程设施的管理范围和保护范围", "县级以上人民政府", .assigned, "划定，并报省人民政府水行政主管部门备案"⟩
theorem rule_d2e42380659c_18 (e : Evidence) :
    review check_d2e42380659c_18 e = .confirmed ↔ verified check_d2e42380659c_18 e :=
  verified_iff check_d2e42380659c_18 e
example : tests check_d2e42380659c_18 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《黑龙江省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6
原文节选
第五十三条（节选）　对侵害消费者合法权益的行为，县级以上消费者协会工作人员可以依法接受消费者委托向人民法院提起诉讼。
依法许可事项核对
-/
def check_5f56872ff003_53 : Rule := ⟨"对侵害消费者合法权益的行为，", "县级以上消费者协会工作人员", .permission, "接受消费者委托向人民法院提起诉讼"⟩
theorem rule_5f56872ff003_53 (e : Evidence) :
    review check_5f56872ff003_53 e = .confirmed ↔ verified check_5f56872ff003_53 e :=
  verified_iff check_5f56872ff003_53 e
example : tests check_5f56872ff003_53 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
