import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《深圳市人民代表大会审查和批准国民经济和社会发展计划及预算规定国民经济和社会发展计划及预算规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163968acb9b443f
原文节选
第六条（节选）　市人民代表大会会议举行前，人民代表大会计划预算委员会（以下简称计划预算委员会）应当对计划、预算进行初步审查。
事项发生阶段核对
-/
def check_4900fe93bf39_6 : Rule :=
  ⟨"市人民代表大会会议举行", .before, "人民代表大会计划预算委员会（以下简称计划预算委员会）", .duty, "对计划、预算进行初步审查"⟩
theorem rule_4900fe93bf39_6 (e : Evidence) :
    (review check_4900fe93bf39_6 e = .missing ∨ review check_4900fe93bf39_6 e = .prohibited) ↔
    conflict check_4900fe93bf39_6 e := conflict_iff check_4900fe93bf39_6 e
example : tests check_4900fe93bf39_6 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十九条（节选）　本条例规定由市人民政府或者市主管部门制定具体办法、轮候规则以及相关标准的，市人民政府或者市主管部门应当自本条例施行之日起一年内制定。
条件与规范方向核对
-/
def check_7257f4aa1490_59 : Rule :=
  ⟨"本条例规定由市人民政府或者市主管部门制定具体办法、轮候规则以及相关标准", .condition, "市人民政府或者市主管部门", .duty, "自本条例施行之日起一年内制定"⟩
theorem rule_7257f4aa1490_59 (e : Evidence) :
    (review check_7257f4aa1490_59 e = .missing ∨ review check_7257f4aa1490_59 e = .prohibited) ↔
    conflict check_7257f4aa1490_59 e := conflict_iff check_7257f4aa1490_59 e
example : tests check_7257f4aa1490_59 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第三十三条（节选）　以深圳经济特区法规形式提出法规案的，提案人应当说明先行先试的内容或者对法律、行政法规、广东省地方性法规作出变通的情况。
条件与规范方向核对
-/
def check_eed50226ea34_33 : Rule :=
  ⟨"以深圳经济特区法规形式提出法规案", .condition, "提案人", .duty, "说明先行先试的内容或者对法律、行政法规、广东省地方性法规作出变通的情况"⟩
theorem rule_eed50226ea34_33 (e : Evidence) :
    (review check_eed50226ea34_33 e = .missing ∨ review check_eed50226ea34_33 e = .prohibited) ↔
    conflict check_eed50226ea34_33 e := conflict_iff check_eed50226ea34_33 e
example : tests check_eed50226ea34_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第四十八条（节选）　用人单位克扣、无故拖欠员工工资或者低于最低工资标准支付工资的，人力资源主管部门可以视情节轻重向社会公布。
条件与规范方向核对
-/
def check_6ddc9235b69d_48 : Rule :=
  ⟨"用人单位克扣、无故拖欠员工工资或者低于最低工资标准支付工资", .condition, "人力资源主管部门", .option, "视情节轻重向社会公布"⟩
theorem rule_6ddc9235b69d_48 (e : Evidence) :
    (review check_6ddc9235b69d_48 e = .missing ∨ review check_6ddc9235b69d_48 e = .prohibited) ↔
    conflict check_6ddc9235b69d_48 e := conflict_iff check_6ddc9235b69d_48 e
example : tests check_6ddc9235b69d_48 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三十一条（节选）　校车在按照交通规则掉头、转弯或者停泊时，其他车辆应当礼让。
事项发生阶段核对
-/
def check_63f3a9233628_31 : Rule :=
  ⟨"校车在按照交通规则掉头、转弯或者停泊", .during, "其他车辆", .duty, "礼让"⟩
theorem rule_63f3a9233628_31 (e : Evidence) :
    (review check_63f3a9233628_31 e = .missing ∨ review check_63f3a9233628_31 e = .prohibited) ↔
    conflict check_63f3a9233628_31 e := conflict_iff check_63f3a9233628_31 e
example : tests check_63f3a9233628_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第三十七条（节选）　学生需要提前离校的，应当说明理由，经监护人同意，并有班主任或者校长指定人员的签名。
条件与规范方向核对
-/
def check_63f3a9233628_37 : Rule :=
  ⟨"学生需要提前离校", .condition, "", .duty, "说明理由，经监护人同意，并有班主任或者校长指定人员的签名"⟩
theorem rule_63f3a9233628_37 (e : Evidence) :
    (review check_63f3a9233628_37 e = .missing ∨ review check_63f3a9233628_37 e = .prohibited) ↔
    conflict check_63f3a9233628_37 e := conflict_iff check_63f3a9233628_37 e
example : tests check_63f3a9233628_37 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第二十一条（节选）　本办法所称民间纠纷，是指在自然人、法人以及其他组织之间发生的，可以由当事人依法自行处分的争议。
条件与规范方向核对
-/
def check_121760d8b423_21 : Rule :=
  ⟨"本办法所称民间纠纷，是指在自然人、法人以及其他组织之间发生", .condition, "", .option, "由当事人依法自行处分的争议"⟩
theorem rule_121760d8b423_21 (e : Evidence) :
    (review check_121760d8b423_21 e = .missing ∨ review check_121760d8b423_21 e = .prohibited) ↔
    conflict check_121760d8b423_21 e := conflict_iff check_121760d8b423_21 e
example : tests check_121760d8b423_21 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第六十八条（节选）　对存在严重安全隐患的建设工程，在鉴定结论作出前，有关部门应当责令暂停使用。
事项发生阶段核对
-/
def check_0fff5969e256_68 : Rule :=
  ⟨"对存在严重安全隐患的建设工程，在鉴定结论作出", .before, "有关部门", .duty, "责令暂停使用"⟩
theorem rule_0fff5969e256_68 (e : Evidence) :
    (review check_0fff5969e256_68 e = .missing ∨ review check_0fff5969e256_68 e = .prohibited) ↔
    conflict check_0fff5969e256_68 e := conflict_iff check_0fff5969e256_68 e
example : tests check_0fff5969e256_68 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .fulfilled, .wrongPhase, .wrongPhase] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第五十八条（节选）　本条例规定由市人民政府和有关部门另行制定具体办法及标准的，市人民政府和有关部门应当在本条例施行之日起六个月内制定。
条件与规范方向核对
-/
def check_f5ff2b8418a7_58 : Rule :=
  ⟨"本条例规定由市人民政府和有关部门另行制定具体办法及标准", .condition, "市人民政府和有关部门", .duty, "在本条例施行之日起六个月内制定"⟩
theorem rule_f5ff2b8418a7_58 (e : Evidence) :
    (review check_f5ff2b8418a7_58 e = .missing ∨ review check_f5ff2b8418a7_58 e = .prohibited) ↔
    conflict check_f5ff2b8418a7_58 e := conflict_iff check_f5ff2b8418a7_58 e
example : tests check_f5ff2b8418a7_58 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
