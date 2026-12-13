import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第十条（节选）　县级以上人民政府应当扩大企业投资项目承诺制实施范围，逐步增加政府统一服务事项和企业承诺事项，减少审批事项，但是不得与法律、行政法规相抵触。
相邻行为分别核对义务与禁止
-/
def check_1d01b2bea735_10 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "扩大企业投资项目承诺制实施范围，逐步增加政府统一服务事项和企业承诺事项，减少审批事项"⟩, ⟨"但是", .ban, "与法律、行政法规相抵触"⟩⟩
theorem rule_1d01b2bea735_10 (a b : Evidence) :
    review check_1d01b2bea735_10 a b =
      (interpret check_1d01b2bea735_10.first.mode .yes, interpret check_1d01b2bea735_10.second.mode .yes) ↔
      (a.applies check_1d01b2bea735_10.first = .yes ∧ a.occurrence check_1d01b2bea735_10.first = .yes) ∧
      (b.applies check_1d01b2bea735_10.second = .yes ∧ b.occurrence check_1d01b2bea735_10.second = .yes) :=
  review_iff check_1d01b2bea735_10 a b
example : tests check_1d01b2bea735_10 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《山西省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21
原文节选
第十三条（节选）　劳动者与用人单位尚未解除或者终止劳动关系的，经与用人单位协商，可以与其他用人单位订立劳动合同，新用人单位应当履行为劳动者缴纳社会保险费的义务;
相邻行为分别核对可选行为与义务
-/
def check_7eb5d47f2ead_13 : Rule :=
  ⟨⟨"劳动者与用人单位尚未解除或者终止劳动关系的，经与用人单位协商，", .option, "与其他用人单位订立劳动合同"⟩, ⟨"新用人单位", .duty, "履行为劳动者缴纳社会保险费的义务"⟩⟩
theorem rule_7eb5d47f2ead_13 (a b : Evidence) :
    review check_7eb5d47f2ead_13 a b =
      (interpret check_7eb5d47f2ead_13.first.mode .yes, interpret check_7eb5d47f2ead_13.second.mode .yes) ↔
      (a.applies check_7eb5d47f2ead_13.first = .yes ∧ a.occurrence check_7eb5d47f2ead_13.first = .yes) ∧
      (b.applies check_7eb5d47f2ead_13.second = .yes ∧ b.occurrence check_7eb5d47f2ead_13.second = .yes) :=
  review_iff check_7eb5d47f2ead_13 a b
example : tests check_7eb5d47f2ead_13 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第八条（节选）　单位和个人应当增强生态环境保护意识，自觉遵守城乡垃圾管理规定，依法履行城乡垃圾源头减量和分类投放义务，并有权对违反城乡垃圾管理规定的行为进行举报和投诉。
相邻行为分别核对义务与权利
-/
def check_87fdbc05e6f0_8 : Rule :=
  ⟨⟨"单位和个人", .duty, "增强生态环境保护意识，自觉遵守城乡垃圾管理规定，依法履行城乡垃圾源头减量和分类投放义务"⟩, ⟨"并", .right, "对违反城乡垃圾管理规定的行为进行举报和投诉"⟩⟩
theorem rule_87fdbc05e6f0_8 (a b : Evidence) :
    review check_87fdbc05e6f0_8 a b =
      (interpret check_87fdbc05e6f0_8.first.mode .yes, interpret check_87fdbc05e6f0_8.second.mode .yes) ↔
      (a.applies check_87fdbc05e6f0_8.first = .yes ∧ a.occurrence check_87fdbc05e6f0_8.first = .yes) ∧
      (b.applies check_87fdbc05e6f0_8.second = .yes ∧ b.occurrence check_87fdbc05e6f0_8.second = .yes) :=
  review_iff check_87fdbc05e6f0_8 a b
example : tests check_87fdbc05e6f0_8 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第四十三条（节选）　县级以上人民政府自然资源主管部门以及其他有关部门在土地监督检查工作中发现涉嫌违法犯罪的，应当将案件依法向有关机关移送，有关机关应当依法处理；
相邻行为分别核对义务与义务
-/
def check_d2a70db78af1_43 : Rule :=
  ⟨⟨"县级以上人民政府自然资源主管部门以及其他有关部门在土地监督检查工作中发现涉嫌违法犯罪的，", .duty, "将案件依法向有关机关移送"⟩, ⟨"有关机关", .duty, "依法处理"⟩⟩
theorem rule_d2a70db78af1_43 (a b : Evidence) :
    review check_d2a70db78af1_43 a b =
      (interpret check_d2a70db78af1_43.first.mode .yes, interpret check_d2a70db78af1_43.second.mode .yes) ↔
      (a.applies check_d2a70db78af1_43.first = .yes ∧ a.occurrence check_d2a70db78af1_43.first = .yes) ∧
      (b.applies check_d2a70db78af1_43.second = .yes ∧ b.occurrence check_d2a70db78af1_43.second = .yes) :=
  review_iff check_d2a70db78af1_43 a b
example : tests check_d2a70db78af1_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《山西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
原文节选
第三十条（节选）　对违反法律、法规和本办法，侵犯教师合法权益的，教师有权举报、控告、申诉，有关部门应当受理并及时处理。
相邻行为分别核对权利与义务
-/
def check_5f6d882f3b18_30 : Rule :=
  ⟨⟨"对违反法律、法规和本办法，侵犯教师合法权益的，教师", .right, "举报、控告、申诉"⟩, ⟨"有关部门", .duty, "受理并及时处理"⟩⟩
theorem rule_5f6d882f3b18_30 (a b : Evidence) :
    review check_5f6d882f3b18_30 a b =
      (interpret check_5f6d882f3b18_30.first.mode .yes, interpret check_5f6d882f3b18_30.second.mode .yes) ↔
      (a.applies check_5f6d882f3b18_30.first = .yes ∧ a.occurrence check_5f6d882f3b18_30.first = .yes) ∧
      (b.applies check_5f6d882f3b18_30.second = .yes ∧ b.occurrence check_5f6d882f3b18_30.second = .yes) :=
  review_iff check_5f6d882f3b18_30 a b
example : tests check_5f6d882f3b18_30 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第六十二条（节选）　道路交通安全协管员可以协助交通警察维护道路交通秩序，对道路交通安全违法行为进行劝阻，但不得行使交通警察的行政执法权。
相邻行为分别核对可选行为与禁止
-/
def check_4729a5747ba5_62 : Rule :=
  ⟨⟨"道路交通安全协管员", .option, "协助交通警察维护道路交通秩序，对道路交通安全违法行为进行劝阻"⟩, ⟨"但", .ban, "行使交通警察的行政执法权"⟩⟩
theorem rule_4729a5747ba5_62 (a b : Evidence) :
    review check_4729a5747ba5_62 a b =
      (interpret check_4729a5747ba5_62.first.mode .yes, interpret check_4729a5747ba5_62.second.mode .yes) ↔
      (a.applies check_4729a5747ba5_62.first = .yes ∧ a.occurrence check_4729a5747ba5_62.first = .yes) ∧
      (b.applies check_4729a5747ba5_62.second = .yes ∧ b.occurrence check_4729a5747ba5_62.second = .yes) :=
  review_iff check_4729a5747ba5_62 a b
example : tests check_4729a5747ba5_62 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《山西省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1
原文节选
第二十八条（节选）　县级以上生态环境主管部门和其他有关部门在依法查处污染环境、破坏生态等违法行为过程中，发现涉嫌犯罪的，应当依法及时向公安机关移送，公安机关应当依法进行处理。
相邻行为分别核对义务与义务
-/
def check_56943767deaf_28 : Rule :=
  ⟨⟨"县级以上生态环境主管部门和其他有关部门在依法查处污染环境、破坏生态等违法行为过程中，发现涉嫌犯罪的，", .duty, "依法及时向公安机关移送"⟩, ⟨"公安机关", .duty, "依法进行处理"⟩⟩
theorem rule_56943767deaf_28 (a b : Evidence) :
    review check_56943767deaf_28 a b =
      (interpret check_56943767deaf_28.first.mode .yes, interpret check_56943767deaf_28.second.mode .yes) ↔
      (a.applies check_56943767deaf_28.first = .yes ∧ a.occurrence check_56943767deaf_28.first = .yes) ∧
      (b.applies check_56943767deaf_28.second = .yes ∧ b.occurrence check_56943767deaf_28.second = .yes) :=
  review_iff check_56943767deaf_28 a b
example : tests check_56943767deaf_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
