import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第十二条（节选）　办事指南列明的申请材料应当为办理该事项的全部材料，不得有模糊性表述和兜底条款。
并列分句核对义务与禁止
-/
def check_cd4ddf46377b_12 : Rule :=
  ⟨⟨"办事指南列明的申请材料", .duty, "为办理该事项的全部材料"⟩, ⟨"", .ban, "有模糊性表述和兜底条款"⟩⟩
theorem rule_cd4ddf46377b_12 (a b : Evidence) :
    review check_cd4ddf46377b_12 a b =
      (interpret check_cd4ddf46377b_12.first.mode .yes, interpret check_cd4ddf46377b_12.second.mode .yes) ↔
      (a.applies check_cd4ddf46377b_12.first = .yes ∧ a.occurrence check_cd4ddf46377b_12.first = .yes) ∧
      (b.applies check_cd4ddf46377b_12.second = .yes ∧ b.occurrence check_cd4ddf46377b_12.second = .yes) :=
  review_iff check_cd4ddf46377b_12 a b
example : tests check_cd4ddf46377b_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十三条（节选）　县级以上人民政府自然资源主管部门应当根据国家要求和本地区经济社会发展和生态保护的需要，会同本级人民政府有关部门开展地理国情监测，有关部门和单位应当予以协助并及时提供相关资料。
并列分句核对义务与义务
-/
def check_4b95d4548d2d_13 : Rule :=
  ⟨⟨"县级以上人民政府自然资源主管部门", .duty, "根据国家要求和本地区经济社会发展和生态保护的需要，会同本级人民政府有关部门开展地理国情监测"⟩, ⟨"有关部门和单位", .duty, "予以协助并及时提供相关资料"⟩⟩
theorem rule_4b95d4548d2d_13 (a b : Evidence) :
    review check_4b95d4548d2d_13 a b =
      (interpret check_4b95d4548d2d_13.first.mode .yes, interpret check_4b95d4548d2d_13.second.mode .yes) ↔
      (a.applies check_4b95d4548d2d_13.first = .yes ∧ a.occurrence check_4b95d4548d2d_13.first = .yes) ∧
      (b.applies check_4b95d4548d2d_13.second = .yes ∧ b.occurrence check_4b95d4548d2d_13.second = .yes) :=
  review_iff check_4b95d4548d2d_13 a b
example : tests check_4b95d4548d2d_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第二十五条（节选）　建筑工程造价应当依照国家和自治区制定的计价依据和计价方法执行，建设行政主管部门应当定期发布人工、材料、机械台班等价格参考信息，公布工程造价调整指数和方法，建立价格风险预警监测机制，指导发包、承包双方确定工程估算、概算、预算、结算和决算，并监督执行。
并列分句核对义务与义务
-/
def check_3ed6fe051900_25 : Rule :=
  ⟨⟨"建筑工程造价", .duty, "依照国家和自治区制定的计价依据和计价方法执行"⟩, ⟨"建设行政主管部门", .duty, "定期发布人工、材料、机械台班等价格参考信息，公布工程造价调整指数和方法，建立价格风险预警监测机制，指导发包、承包双方确定工程估算、概算、预算、结算和决算，并监督执行"⟩⟩
theorem rule_3ed6fe051900_25 (a b : Evidence) :
    review check_3ed6fe051900_25 a b =
      (interpret check_3ed6fe051900_25.first.mode .yes, interpret check_3ed6fe051900_25.second.mode .yes) ↔
      (a.applies check_3ed6fe051900_25.first = .yes ∧ a.occurrence check_3ed6fe051900_25.first = .yes) ∧
      (b.applies check_3ed6fe051900_25.second = .yes ∧ b.occurrence check_3ed6fe051900_25.second = .yes) :=
  review_iff check_3ed6fe051900_25 a b
example : tests check_3ed6fe051900_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四十六条（节选）　任何单位和个人有权对粮食安全保障监督管理工作提出意见建议，检举危害粮食安全保障的行为，有关部门应当依法处理，并为检举人保密。
并列分句核对权利与义务
-/
def check_66cf3fe83bc4_46 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对粮食安全保障监督管理工作提出意见建议，检举危害粮食安全保障的行为"⟩, ⟨"有关部门", .duty, "依法处理，并为检举人保密"⟩⟩
theorem rule_66cf3fe83bc4_46 (a b : Evidence) :
    review check_66cf3fe83bc4_46 a b =
      (interpret check_66cf3fe83bc4_46.first.mode .yes, interpret check_66cf3fe83bc4_46.second.mode .yes) ↔
      (a.applies check_66cf3fe83bc4_46.first = .yes ∧ a.occurrence check_66cf3fe83bc4_46.first = .yes) ∧
      (b.applies check_66cf3fe83bc4_46.second = .yes ∧ b.occurrence check_66cf3fe83bc4_46.second = .yes) :=
  review_iff check_66cf3fe83bc4_46 a b
example : tests check_66cf3fe83bc4_46 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

end LocalLaw.Supplement
