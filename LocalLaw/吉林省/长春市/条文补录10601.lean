import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第五条（节选）　决定市人大常委会主任的代理人选，由市人大常委会主任会议在副主任中提名。
明列事项的承办核对
-/
def check_ca8334b4bb06_5 : Rule :=
  ⟨"决定市人大常委会主任的代理人选", .matter, "市人大常委会主任会议在副主任中提名"⟩
theorem rule_ca8334b4bb06_5 (e : Evidence) :
    review check_ca8334b4bb06_5 e = .recorded ↔ e.scope check_ca8334b4bb06_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ca8334b4bb06_5 e = .yes ∧ e.office check_ca8334b4bb06_5.handling = .yes ∧
      e.action check_ca8334b4bb06_5.handling = .yes :=
  recorded_iff check_ca8334b4bb06_5 e
example : tests check_ca8334b4bb06_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188245484285e71
原文节选
第二十六条（节选）　经市人大常委会任命的市人民政府组成人员，市监察委员会副主任、委员，市中级人民法院副院长、市人民检察院副检察长的任命书，由市人大常委会主任或者委托副主任在常委会会议上颁发。
明列事项的承办核对
-/
def check_ca8334b4bb06_26 : Rule :=
  ⟨"经市人大常委会任命的市人民政府组成人员，市监察委员会副主任、委员，市中级人民法院副院长、市人民检察院副检察长的任命书", .matter, "市人大常委会主任或者委托副主任在常委会会议上颁发"⟩
theorem rule_ca8334b4bb06_26 (e : Evidence) :
    review check_ca8334b4bb06_26 e = .recorded ↔ e.scope check_ca8334b4bb06_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ca8334b4bb06_26 e = .yes ∧ e.office check_ca8334b4bb06_26.handling = .yes ∧
      e.action check_ca8334b4bb06_26.handling = .yes :=
  recorded_iff check_ca8334b4bb06_26 e
example : tests check_ca8334b4bb06_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第四十七条（节选）　市人民代表大会专门委员会组成人员的人选，由主席团在代表中提名。
明列事项的承办核对
-/
def check_ba56b5dabdff_47 : Rule :=
  ⟨"市人民代表大会专门委员会组成人员的人选", .matter, "主席团在代表中提名"⟩
theorem rule_ba56b5dabdff_47 (e : Evidence) :
    review check_ba56b5dabdff_47 e = .recorded ↔ e.scope check_ba56b5dabdff_47.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ba56b5dabdff_47 e = .yes ∧ e.office check_ba56b5dabdff_47.handling = .yes ∧
      e.action check_ba56b5dabdff_47.handling = .yes :=
  recorded_iff check_ba56b5dabdff_47 e
example : tests check_ba56b5dabdff_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第二十二条（节选）　经代表大会通过、省人大常委会批准的法规，由常务委员会在《长春日报》上发布公告予以公布。
明列事项的承办核对
-/
def check_3808b0159140_22 : Rule :=
  ⟨"经代表大会通过、省人大常委会批准的法规", .matter, "常务委员会在《长春日报》上发布公告予以公布"⟩
theorem rule_3808b0159140_22 (e : Evidence) :
    review check_3808b0159140_22 e = .recorded ↔ e.scope check_3808b0159140_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3808b0159140_22 e = .yes ∧ e.office check_3808b0159140_22.handling = .yes ∧
      e.action check_3808b0159140_22.handling = .yes :=
  recorded_iff check_3808b0159140_22 e
example : tests check_3808b0159140_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四十一条（节选）　经常务委员会通过、省人大常委会批准的法规，由常务委员会在《长春日报》上发布公告予以公布。
明列事项的承办核对
-/
def check_3808b0159140_41 : Rule :=
  ⟨"经常务委员会通过、省人大常委会批准的法规", .matter, "常务委员会在《长春日报》上发布公告予以公布"⟩
theorem rule_3808b0159140_41 (e : Evidence) :
    review check_3808b0159140_41 e = .recorded ↔ e.scope check_3808b0159140_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3808b0159140_41 e = .yes ∧ e.office check_3808b0159140_41.handling = .yes ∧
      e.action check_3808b0159140_41.handling = .yes :=
  recorded_iff check_3808b0159140_41 e
example : tests check_3808b0159140_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第二十条（节选）　地名标志的制作、设置和管理所需费用，由市、县（市）区人民政府根据具体情况安排。
明列事项的承办核对
-/
def check_9a81fb0719e0_20 : Rule :=
  ⟨"地名标志的制作、设置和管理所需费用", .matter, "市、县（市）区人民政府根据具体情况安排"⟩
theorem rule_9a81fb0719e0_20 (e : Evidence) :
    review check_9a81fb0719e0_20 e = .recorded ↔ e.scope check_9a81fb0719e0_20.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9a81fb0719e0_20 e = .yes ∧ e.office check_9a81fb0719e0_20.handling = .yes ∧
      e.action check_9a81fb0719e0_20.handling = .yes :=
  recorded_iff check_9a81fb0719e0_20 e
example : tests check_9a81fb0719e0_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第十七条（节选）　取水工程竣工后，由原批准的水行政主管部门进行验收，并核定其实际取水量。
所列节点之后的承办核对
-/
def check_16ca5008cc00_17 : Rule :=
  ⟨"取水工程竣工后", .later, "原批准的水行政主管部门进行验收，并核定其实际取水量"⟩
theorem rule_16ca5008cc00_17 (e : Evidence) :
    review check_16ca5008cc00_17 e = .recorded ↔ e.scope check_16ca5008cc00_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_16ca5008cc00_17 e = .yes ∧ e.office check_16ca5008cc00_17.handling = .yes ∧
      e.action check_16ca5008cc00_17.handling = .yes :=
  recorded_iff check_16ca5008cc00_17 e
example : tests check_16ca5008cc00_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

end LocalLaw.Supplement
