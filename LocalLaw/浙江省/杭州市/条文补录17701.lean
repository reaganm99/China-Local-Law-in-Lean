import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第五条（节选）　行业组织应当充分发挥自律作用，鼓励会员申请和实施专利，督促会员尊重他人专利权，提高会员依法运用专利制度维权的能力，并为会员提供专利维权和专利咨询服务，对在专利申请公告或者公告之前的发明创造内容，应当履行保密义务。
相邻行为分别核对义务与义务
-/
def check_515045575a24_5 : Rule :=
  ⟨⟨"行业组织", .duty, "充分发挥自律作用，鼓励会员申请和实施专利，督促会员尊重他人专利权，提高会员依法运用专利制度维权的能力，并为会员提供专利维权和专利咨询服务，对在专利申请公告或者公告之前的发明创造内容"⟩, ⟨"", .duty, "履行保密义务"⟩⟩
theorem rule_515045575a24_5 (a b : Evidence) :
    review check_515045575a24_5 a b =
      (interpret check_515045575a24_5.first.mode .yes, interpret check_515045575a24_5.second.mode .yes) ↔
      (a.applies check_515045575a24_5.first = .yes ∧ a.occurrence check_515045575a24_5.first = .yes) ∧
      (b.applies check_515045575a24_5.second = .yes ∧ b.occurrence check_515045575a24_5.second = .yes) :=
  review_iff check_515045575a24_5 a b
example : tests check_515045575a24_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当做好滨水绿道、栈桥、亲水平台等建设，推进无障碍设施建设、改造，但是不得影响防洪和水上交通安全、供水安全、生态安全、水利工程设施安全。
相邻行为分别核对义务与禁止
-/
def check_c5fc6d525c75_24 : Rule :=
  ⟨⟨"市和区、县（市）人民政府", .duty, "做好滨水绿道、栈桥、亲水平台等建设，推进无障碍设施建设、改造"⟩, ⟨"但是", .ban, "影响防洪和水上交通安全、供水安全、生态安全、水利工程设施安全"⟩⟩
theorem rule_c5fc6d525c75_24 (a b : Evidence) :
    review check_c5fc6d525c75_24 a b =
      (interpret check_c5fc6d525c75_24.first.mode .yes, interpret check_c5fc6d525c75_24.second.mode .yes) ↔
      (a.applies check_c5fc6d525c75_24.first = .yes ∧ a.occurrence check_c5fc6d525c75_24.first = .yes) ∧
      (b.applies check_c5fc6d525c75_24.second = .yes ∧ b.occurrence check_c5fc6d525c75_24.second = .yes) :=
  review_iff check_c5fc6d525c75_24 a b
example : tests check_c5fc6d525c75_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第八十一条（节选）　任何单位或者个人都有权通过“12345”市长公开电话等方式举报、投诉违反本条例的行为，相关部门应当按照规定及时处理。
相邻行为分别核对权利与义务
-/
def check_2b7f3803d975_81 : Rule :=
  ⟨⟨"任何单位或者个人都", .right, "通过“12345”市长公开电话等方式举报、投诉违反本条例的行为"⟩, ⟨"相关部门", .duty, "按照规定及时处理"⟩⟩
theorem rule_2b7f3803d975_81 (a b : Evidence) :
    review check_2b7f3803d975_81 a b =
      (interpret check_2b7f3803d975_81.first.mode .yes, interpret check_2b7f3803d975_81.second.mode .yes) ↔
      (a.applies check_2b7f3803d975_81.first = .yes ∧ a.occurrence check_2b7f3803d975_81.first = .yes) ∧
      (b.applies check_2b7f3803d975_81.second = .yes ∧ b.occurrence check_2b7f3803d975_81.second = .yes) :=
  review_iff check_2b7f3803d975_81 a b
example : tests check_2b7f3803d975_81 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第九条（节选）　单位和个人应当增强生态环境保护意识，自觉遵守生活垃圾分类与减量的规定，减少生活垃圾产生，分类投放生活垃圾，按照产生者付费的原则，履行生活垃圾产生者的义务，并有权对违反生活垃圾管理规定的行为进行劝阻、投诉和举报。
相邻行为分别核对义务与权利
-/
def check_29d522835563_9 : Rule :=
  ⟨⟨"单位和个人", .duty, "增强生态环境保护意识，自觉遵守生活垃圾分类与减量的规定，减少生活垃圾产生，分类投放生活垃圾，按照产生者付费的原则，履行生活垃圾产生者的义务"⟩, ⟨"并", .right, "对违反生活垃圾管理规定的行为进行劝阻、投诉和举报"⟩⟩
theorem rule_29d522835563_9 (a b : Evidence) :
    review check_29d522835563_9 a b =
      (interpret check_29d522835563_9.first.mode .yes, interpret check_29d522835563_9.second.mode .yes) ↔
      (a.applies check_29d522835563_9.first = .yes ∧ a.occurrence check_29d522835563_9.first = .yes) ∧
      (b.applies check_29d522835563_9.second = .yes ∧ b.occurrence check_29d522835563_9.second = .yes) :=
  review_iff check_29d522835563_9 a b
example : tests check_29d522835563_9 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

end LocalLaw.Supplement
