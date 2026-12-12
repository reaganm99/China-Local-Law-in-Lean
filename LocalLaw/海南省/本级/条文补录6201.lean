import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第五条（节选）　质询案应当书面提出，
履行方式限定核对
-/
def check_f3291d371061_5 : Rule :=
  ⟨"质询案应当", "提出", .written, none⟩
theorem rule_f3291d371061_5 (e : Evidence) :
    review check_f3291d371061_5 e = .met ↔ fulfilled check_f3291d371061_5 e :=
  met_iff check_f3291d371061_5 e
example : tests check_f3291d371061_5 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十一条（节选）　华侨因境外近亲属病危、死亡或者处理境外财产等特殊情况急需出境，需要在本省办理出入境证件的，出入境管理有关部门应当优先办理。
履行方式限定核对
-/
def check_ce186ae79d0c_11 : Rule :=
  ⟨"华侨因境外近亲属病危、死亡或者处理境外财产等特殊情况急需出境，需要在本省办理出入境证件的，出入境管理有关部门应当", "办理", .priority, none⟩
theorem rule_ce186ae79d0c_11 (e : Evidence) :
    review check_ce186ae79d0c_11 e = .met ↔ fulfilled check_ce186ae79d0c_11 e :=
  met_iff check_ce186ae79d0c_11 e
example : tests check_ce186ae79d0c_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十五条（节选）　建设用地已被占用，无法退回，归侨、华侨申请另外安排用地的，农村集体经济组织应当优先予以安排。
履行方式限定核对
-/
def check_21ef2179a007_25 : Rule :=
  ⟨"建设用地已被占用，无法退回，归侨、华侨申请另外安排用地的，农村集体经济组织应当", "予以安排", .priority, none⟩
theorem rule_21ef2179a007_25 (e : Evidence) :
    review check_21ef2179a007_25 e = .met ↔ fulfilled check_21ef2179a007_25 e :=
  met_iff check_21ef2179a007_25 e
example : tests check_21ef2179a007_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第三十五条（节选）　在城市道路管理范围内维修、清疏排水管道、沟渠，栽培、修剪树木花卉，或者维修、更换路灯、电线杆及其他公共设施所产生的废弃物，作业单位应当及时清理。
履行时间限定核对
-/
def check_062b51c15ee9_35 : Rule :=
  ⟨"在城市道路管理范围内维修、清疏排水管道、沟渠，栽培、修剪树木花卉，或者维修、更换路灯、电线杆及其他公共设施所产生的废弃物，作业单位应当", "清理", .timely, none⟩
theorem rule_062b51c15ee9_35 (e : Evidence) :
    review check_062b51c15ee9_35 e = .met ↔ fulfilled check_062b51c15ee9_35 e :=
  met_iff check_062b51c15ee9_35 e
example : tests check_062b51c15ee9_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第三十七条（节选）　任何公民、法人和其他组织对政府采购活动中的违法行为，有权向财政、监察、检察等部门和机关控告和检举，有关部门和机关应当及时处理，
履行时间限定核对
-/
def check_fcd4a79e07d1_37 : Rule :=
  ⟨"任何公民、法人和其他组织对政府采购活动中的违法行为，有权向财政、监察、检察等部门和机关控告和检举，有关部门和机关应当", "处理", .timely, none⟩
theorem rule_fcd4a79e07d1_37 (e : Evidence) :
    review check_fcd4a79e07d1_37 e = .met ↔ fulfilled check_fcd4a79e07d1_37 e :=
  met_iff check_fcd4a79e07d1_37 e
example : tests check_fcd4a79e07d1_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec95c1dfb
原文节选
第二十条（节选）　乡镇人民政府和土地管理部门应当优先为符合申请条件的农村残疾人家庭办理宅基地审批手续，
履行方式限定核对
-/
def check_557cbf929148_20 : Rule :=
  ⟨"乡镇人民政府和土地管理部门应当", "为符合申请条件的农村残疾人家庭办理宅基地审批手续", .priority, none⟩
theorem rule_557cbf929148_20 (e : Evidence) :
    review check_557cbf929148_20 e = .met ↔ fulfilled check_557cbf929148_20 e :=
  met_iff check_557cbf929148_20 e
example : tests check_557cbf929148_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
原文节选
第二条（节选）　本省各级人民代表大会及县级以上人民代表大会常务委员会选举或者任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_facf029d0343_2 : Rule :=
  ⟨"本省各级人民代表大会及县级以上人民代表大会常务委员会选举或者任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_facf029d0343_2 (e : Evidence) :
    review check_facf029d0343_2 e = .met ↔ fulfilled check_facf029d0343_2 e :=
  met_iff check_facf029d0343_2 e
example : tests check_facf029d0343_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第十条（节选）　按照规定应向有关档案馆移交的档案，有关单位和个人应当按时移交。
履行时间限定核对
-/
def check_68bc4ca3ed03_10 : Rule :=
  ⟨"按照规定应向有关档案馆移交的档案，有关单位和个人应当", "移交", .onTime, none⟩
theorem rule_68bc4ca3ed03_10 (e : Evidence) :
    review check_68bc4ca3ed03_10 e = .met ↔ fulfilled check_68bc4ca3ed03_10 e :=
  met_iff check_68bc4ca3ed03_10 e
example : tests check_68bc4ca3ed03_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第十九条（节选）　生态保护补偿资金应当优先用于自然资源保护、生态环境修复、生态环境基础设施和监管能力建设等事项和合理保障有劳动能力的低收入人群就地从事生态保护工作等改善民生事项。
履行方式限定核对
-/
def check_edc8d98f497f_19 : Rule :=
  ⟨"生态保护补偿资金应当", "用于自然资源保护、生态环境修复、生态环境基础设施和监管能力建设等事项和合理保障有劳动能力的低收入人群就地从事生态保护工作等改善民生事项", .priority, none⟩
theorem rule_edc8d98f497f_19 (e : Evidence) :
    review check_edc8d98f497f_19 e = .met ↔ fulfilled check_edc8d98f497f_19 e :=
  met_iff check_edc8d98f497f_19 e
example : tests check_edc8d98f497f_19 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第二十五条（节选）　政府和国有资本投资的项目应当优先采用装配式内装修。
履行方式限定核对
-/
def check_6f95e019e52d_25 : Rule :=
  ⟨"政府和国有资本投资的项目应当", "采用装配式内装修", .priority, none⟩
theorem rule_6f95e019e52d_25 (e : Evidence) :
    review check_6f95e019e52d_25 e = .met ↔ fulfilled check_6f95e019e52d_25 e :=
  met_iff check_6f95e019e52d_25 e
example : tests check_6f95e019e52d_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第二十六条（节选）　政府和国有资本投资建设的城市道路、桥梁、隧道、轨道交通、综合管廊、园林绿化、环卫等工程，具备条件的应当优先采用装配式部品部件建造。
履行方式限定核对
-/
def check_6f95e019e52d_26 : Rule :=
  ⟨"政府和国有资本投资建设的城市道路、桥梁、隧道、轨道交通、综合管廊、园林绿化、环卫等工程，具备条件的应当", "采用装配式部品部件建造", .priority, none⟩
theorem rule_6f95e019e52d_26 (e : Evidence) :
    review check_6f95e019e52d_26 e = .met ↔ fulfilled check_6f95e019e52d_26 e :=
  met_iff check_6f95e019e52d_26 e
example : tests check_6f95e019e52d_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
