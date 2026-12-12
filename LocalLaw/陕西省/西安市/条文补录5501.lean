import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第十三条（节选）　学生的父母或者其他监护人应当依法履行监护职责，配合学校做好学生的安全教育、管理和保护工作。
依法履行事项核对
-/
def check_143a44566586_13 : Rule := ⟨"", "学生的父母或者其他监护人", .duty, "履行监护职责，配合学校做好学生的安全教育、管理和保护工作"⟩
theorem rule_143a44566586_13 (e : Evidence) :
    review check_143a44566586_13 e = .confirmed ↔ verified check_143a44566586_13 e :=
  verified_iff check_143a44566586_13 e
example : tests check_143a44566586_13 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第十九条（节选）　企业违反集体合同，侵犯职工劳动权益的，工会可以依法要求企业承担责任；
依法许可事项核对
-/
def check_8c883f548e4a_19 : Rule := ⟨"企业违反集体合同，侵犯职工劳动权益的，", "工会", .permission, "要求企业承担责任"⟩
theorem rule_8c883f548e4a_19 (e : Evidence) :
    review check_8c883f548e4a_19 e = .confirmed ↔ verified check_8c883f548e4a_19 e :=
  verified_iff check_8c883f548e4a_19 e
example : tests check_8c883f548e4a_19 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第五十条（节选）　停车人应当依法停车、规范停车，自觉维护良好的停车秩序。
依法履行事项核对
-/
def check_e298ba20766e_50 : Rule := ⟨"", "停车人", .duty, "停车、规范停车，自觉维护良好的停车秩序"⟩
theorem rule_e298ba20766e_50 (e : Evidence) :
    review check_e298ba20766e_50 e = .confirmed ↔ verified check_e298ba20766e_50 e :=
  verified_iff check_e298ba20766e_50 e
example : tests check_e298ba20766e_50 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第三十一条（节选）　拒不改正或者造成严重后果的，由该联合监测网成员单位对直接负责的主管人员和其他直接责任人员依法给予行政处分。
依法办理主体核对
-/
def check_d54a50f9525d_31 : Rule := ⟨"拒不改正或者造成严重后果的，", "该联合监测网成员单位对直接负责的主管人员和其他直接责任人员", .assigned, "给予行政处分"⟩
theorem rule_d54a50f9525d_31 (e : Evidence) :
    review check_d54a50f9525d_31 e = .confirmed ↔ verified check_d54a50f9525d_31 e :=
  verified_iff check_d54a50f9525d_31 e
example : tests check_d54a50f9525d_31 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第五十九条（节选）　饲养犬只影响他人生活、造成他人损害的，被侵权人可以依法向调解组织申请调解或者向人民法院提起诉讼。
依法许可事项核对
-/
def check_763c0c26e42b_59 : Rule := ⟨"饲养犬只影响他人生活、造成他人损害的，", "被侵权人", .permission, "向调解组织申请调解或者向人民法院提起诉讼"⟩
theorem rule_763c0c26e42b_59 (e : Evidence) :
    review check_763c0c26e42b_59 e = .confirmed ↔ verified check_763c0c26e42b_59 e :=
  verified_iff check_763c0c26e42b_59 e
example : tests check_763c0c26e42b_59 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
