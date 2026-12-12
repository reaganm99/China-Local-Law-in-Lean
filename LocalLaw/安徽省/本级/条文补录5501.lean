import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第四十六条（节选）　专利标识标注不当，构成假冒专利行为的，由县级以上人民政府管理专利工作的部门依法处罚。
依法办理主体核对
-/
def check_f5980266d9bc_46 : Rule := ⟨"专利标识标注不当，构成假冒专利行为的，", "县级以上人民政府管理专利工作的部门", .assigned, "处罚"⟩
theorem rule_f5980266d9bc_46 (e : Evidence) :
    review check_f5980266d9bc_46 e = .confirmed ↔ verified check_f5980266d9bc_46 e :=
  verified_iff check_f5980266d9bc_46 e
example : tests check_f5980266d9bc_46 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第四条（节选）　有关行政主管部门、司法机关应当依法行政、公正司法、文明服务，维护企业生产经营秩序，保护企业和企业经营管理者的合法权益。
依法履行事项核对
-/
def check_7a3bfb0c86f2_4 : Rule := ⟨"", "有关行政主管部门、司法机关", .duty, "行政、公正司法、文明服务，维护企业生产经营秩序，保护企业和企业经营管理者的合法权益"⟩
theorem rule_7a3bfb0c86f2_4 (e : Evidence) :
    review check_7a3bfb0c86f2_4 e = .confirmed ↔ verified check_7a3bfb0c86f2_4 e :=
  verified_iff check_7a3bfb0c86f2_4 e
example : tests check_7a3bfb0c86f2_4 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第二十条（节选）　债务人不履行债务时，抵押权人有权依法以抵押的房地产拍卖、变卖（含折价）所得的价款优先受偿。
依法行权事项核对
-/
def check_3134aba95732_20 : Rule := ⟨"债务人不履行债务时，", "抵押权人", .right, "以抵押的房地产拍卖、变卖（含折价）所得的价款优先受偿"⟩
theorem rule_3134aba95732_20 (e : Evidence) :
    review check_3134aba95732_20 e = .confirmed ↔ verified check_3134aba95732_20 e :=
  verified_iff check_3134aba95732_20 e
example : tests check_3134aba95732_20 =
    [.confirmed, .deviation, .pending, .unexercisedRight, .unexercisedRight, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五十三条（节选）　筹备成立宗教团体期间开展筹备以外的活动，或者未经登记擅自以宗教团体名义进行活动，以及被撤销登记的宗教团体继续以宗教团体名义进行活动的，由登记管理机关依法予以取缔，没收非法财产。
依法办理主体核对
-/
def check_761811f510b9_53 : Rule := ⟨"筹备成立宗教团体期间开展筹备以外的活动，或者未经登记擅自以宗教团体名义进行活动，以及被撤销登记的宗教团体继续以宗教团体名义进行活动的，", "登记管理机关", .assigned, "予以取缔，没收非法财产"⟩
theorem rule_761811f510b9_53 (e : Evidence) :
    review check_761811f510b9_53 e = .confirmed ↔ verified check_761811f510b9_53 e :=
  verified_iff check_761811f510b9_53 e
example : tests check_761811f510b9_53 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第十九条（节选）　各级人民政府及有关部门可以依法通过购买服务等方式，选择符合条件的企业事业单位、社会组织提供家庭教育指导服务。
依法许可事项核对
-/
def check_129b2d25c469_19 : Rule := ⟨"", "各级人民政府及有关部门", .permission, "通过购买服务等方式，选择符合条件的企业事业单位、社会组织提供家庭教育指导服务"⟩
theorem rule_129b2d25c469_19 (e : Evidence) :
    review check_129b2d25c469_19 e = .confirmed ↔ verified check_129b2d25c469_19 e :=
  verified_iff check_129b2d25c469_19 e
example : tests check_129b2d25c469_19 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第四十一条（节选）　对以志愿服务名义进行营利性活动的组织和个人，由民政、市场监管等部门依法查处。
依法办理主体核对
-/
def check_66b8747fe55b_41 : Rule := ⟨"对以志愿服务名义进行营利性活动的组织和个人，", "民政、市场监管等部门", .assigned, "查处"⟩
theorem rule_66b8747fe55b_41 (e : Evidence) :
    review check_66b8747fe55b_41 e = .confirmed ↔ verified check_66b8747fe55b_41 e :=
  verified_iff check_66b8747fe55b_41 e
example : tests check_66b8747fe55b_41 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十七条（节选）　相关部门、企业事业单位、人民团体、社会组织应当依法为长三角一卡通应用管理提供信息系统对接和业务数据支持。
依法履行事项核对
-/
def check_8762c8b02065_17 : Rule := ⟨"", "相关部门、企业事业单位、人民团体、社会组织", .duty, "为长三角一卡通应用管理提供信息系统对接和业务数据支持"⟩
theorem rule_8762c8b02065_17 (e : Evidence) :
    review check_8762c8b02065_17 e = .confirmed ↔ verified check_8762c8b02065_17 e :=
  verified_iff check_8762c8b02065_17 e
example : tests check_8762c8b02065_17 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第四十七条（节选）　逾期未除害的，由林检机构依法组织代为除害，费用由林业生产经营者承担。
依法办理主体核对
-/
def check_60c97001bf12_47 : Rule := ⟨"逾期未除害的，", "林检机构", .assigned, "组织代为除害，费用由林业生产经营者承担"⟩
theorem rule_60c97001bf12_47 (e : Evidence) :
    review check_60c97001bf12_47 e = .confirmed ↔ verified check_60c97001bf12_47 e :=
  verified_iff check_60c97001bf12_47 e
example : tests check_60c97001bf12_47 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
