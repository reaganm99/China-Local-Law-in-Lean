import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十七条（节选）　代表资格审查委员会组成人员出现缺额时应当及时补充。
履行时间限定核对
-/
def check_9b97a36c3f65_37 : Rule :=
  ⟨"代表资格审查委员会组成人员出现缺额时应当", "补充", .timely, none⟩
theorem rule_9b97a36c3f65_37 (e : Evidence) :
    review check_9b97a36c3f65_37 e = .met ↔ fulfilled check_9b97a36c3f65_37 e :=
  met_iff check_9b97a36c3f65_37 e
example : tests check_9b97a36c3f65_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第八条（节选）　对有关方面提出的工作意见建议，常委会办公厅应当及时归纳梳理，
履行时间限定核对
-/
def check_9617f1cc44be_8 : Rule :=
  ⟨"对有关方面提出的工作意见建议，常委会办公厅应当", "归纳梳理", .timely, none⟩
theorem rule_9617f1cc44be_8 (e : Evidence) :
    review check_9617f1cc44be_8 e = .met ↔ fulfilled check_9617f1cc44be_8 e :=
  met_iff check_9617f1cc44be_8 e
example : tests check_9617f1cc44be_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第三十二条（节选）　其他事项应当及时公开，
履行时间限定核对
-/
def check_33061315807e_32 : Rule :=
  ⟨"其他事项应当", "公开", .timely, none⟩
theorem rule_33061315807e_32 (e : Evidence) :
    review check_33061315807e_32 e = .met ↔ fulfilled check_33061315807e_32 e :=
  met_iff check_33061315807e_32 e
example : tests check_33061315807e_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第十条（节选）　编制可可西里自然遗产地规划，应当公开征求有关部门、专家学者和公众的意见。
履行方式限定核对
-/
def check_a5cdea476cfb_10 : Rule :=
  ⟨"编制可可西里自然遗产地规划，应当", "征求有关部门、专家学者和公众的意见", .publicly, none⟩
theorem rule_a5cdea476cfb_10 (e : Evidence) :
    review check_a5cdea476cfb_10 e = .met ↔ fulfilled check_a5cdea476cfb_10 e :=
  met_iff check_a5cdea476cfb_10 e
example : tests check_a5cdea476cfb_10 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第三十一条（节选）　学校对学生欺凌行为应当立即制止，
履行时间限定核对
-/
def check_640598eb8fb8_31 : Rule :=
  ⟨"学校对学生欺凌行为应当", "制止", .immediate, none⟩
theorem rule_640598eb8fb8_31 (e : Evidence) :
    review check_640598eb8fb8_31 e = .met ↔ fulfilled check_640598eb8fb8_31 e :=
  met_iff check_640598eb8fb8_31 e
example : tests check_640598eb8fb8_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第六条（节选）　任何单位和个人对建筑经营活动和建筑市场监督管理工作中的违法行为都有权举报，建设行政管理部门和有关行政管理部门应当及时予以查处。
履行时间限定核对
-/
def check_37664d9b87a1_6 : Rule :=
  ⟨"任何单位和个人对建筑经营活动和建筑市场监督管理工作中的违法行为都有权举报，建设行政管理部门和有关行政管理部门应当", "予以查处", .timely, none⟩
theorem rule_37664d9b87a1_6 (e : Evidence) :
    review check_37664d9b87a1_6 e = .met ↔ fulfilled check_37664d9b87a1_6 e :=
  met_iff check_37664d9b87a1_6 e
example : tests check_37664d9b87a1_6 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第四十条（节选）　罢免村民委员会成员，须有选民过半数投票，经参加投票的选民过半数通过，表决结果应当当场公布。
履行时间限定核对
-/
def check_a93a589f7836_40 : Rule :=
  ⟨"罢免村民委员会成员，须有选民过半数投票，经参加投票的选民过半数通过，表决结果应当", "公布", .onSite, none⟩
theorem rule_a93a589f7836_40 (e : Evidence) :
    review check_a93a589f7836_40 e = .met ↔ fulfilled check_a93a589f7836_40 e :=
  met_iff check_a93a589f7836_40 e
example : tests check_a93a589f7836_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第二十二条（节选）　对应急分队、担负脱产执勤任务的民兵、预备役人员，结合政治教育，建立考察制度，对不合格人员必须及时清退，
履行时间限定核对
-/
def check_36f94840e319_22 : Rule :=
  ⟨"对应急分队、担负脱产执勤任务的民兵、预备役人员，结合政治教育，建立考察制度，对不合格人员必须", "清退", .timely, none⟩
theorem rule_36f94840e319_22 (e : Evidence) :
    review check_36f94840e319_22 e = .met ↔ fulfilled check_36f94840e319_22 e :=
  met_iff check_36f94840e319_22 e
example : tests check_36f94840e319_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第六十二条（节选）　业主针对收支情况提出的询问，业主委员会、管理负责人应当及时答复。
履行时间限定核对
-/
def check_e5747f0801cf_62 : Rule :=
  ⟨"业主针对收支情况提出的询问，业主委员会、管理负责人应当", "答复", .timely, none⟩
theorem rule_e5747f0801cf_62 (e : Evidence) :
    review check_e5747f0801cf_62 e = .met ↔ fulfilled check_e5747f0801cf_62 e :=
  met_iff check_e5747f0801cf_62 e
example : tests check_e5747f0801cf_62 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第六条（节选）　公民、法人和其他组织有权向行政许可实施机关及其上级主管部门、监察机关、行政许可服务平台管理机构举报、投诉行政许可违纪违法行为，接到举报、投诉的单位，应当及时核实处理。
履行时间限定核对
-/
def check_3b67ee5ada2f_6 : Rule :=
  ⟨"公民、法人和其他组织有权向行政许可实施机关及其上级主管部门、监察机关、行政许可服务平台管理机构举报、投诉行政许可违纪违法行为，接到举报、投诉的单位，应当", "核实处理", .timely, none⟩
theorem rule_3b67ee5ada2f_6 (e : Evidence) :
    review check_3b67ee5ada2f_6 e = .met ↔ fulfilled check_3b67ee5ada2f_6 e :=
  met_iff check_3b67ee5ada2f_6 e
example : tests check_3b67ee5ada2f_6 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
