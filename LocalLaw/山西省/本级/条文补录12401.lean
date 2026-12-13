import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十条（节选）　在常务委员会会议上通过任命的专门委员会副主任委员、委员，常务委员会副秘书长，工作机构主任、副主任，办事机构主任、副主任和局长、副局长，副省长，省人民政府秘书长、厅长、委员会主任等，省监察委员会副主任、委员，省高级人民法院副院长，省人民检察院副检察长，由常务委员会颁发任命书。
明列经办方与办理记录
-/
def check_8e9e37f1adf5_20 : Rule :=
  ⟨"在常务委员会会议上通过任命的专门委员会副主任委员、委员，常务委员会副秘书长，工作机构主任、副主任，办事机构主任、副主任和局长、副局长，副省长，省人民政府秘书长、厅长、委员会主任等，省监察委员会副主任、委员，省高级人民法院副院长，省人民检察院副检察长，", "常务委员会", .listed, "颁发任命书"⟩
theorem rule_8e9e37f1adf5_20 (e : Evidence) :
    recorded check_8e9e37f1adf5_20 e = true ↔ e.inScope check_8e9e37f1adf5_20.context = true ∧
      e.sameMatter = true ∧ required check_8e9e37f1adf5_20 e :=
  recorded_iff check_8e9e37f1adf5_20 e
example : tests check_8e9e37f1adf5_20 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395
原文节选
第十二条（节选）　职工代表由工人、技术人员、管理人员、企业领导人员和其他方面的职工组成。
明列经办方与办理记录
-/
def check_eae9ad3893a9_12 : Rule :=
  ⟨"职工代表", "工人、技术人员、管理人员、企业", .listed, "领导人员和其他方面的职工组成"⟩
theorem rule_eae9ad3893a9_12 (e : Evidence) :
    recorded check_eae9ad3893a9_12 e = true ↔ e.inScope check_eae9ad3893a9_12.context = true ∧
      e.sameMatter = true ∧ required check_eae9ad3893a9_12 e :=
  recorded_iff check_eae9ad3893a9_12 e
example : tests check_eae9ad3893a9_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
原文节选
第二十五条（节选）　违反本条例规定，体育设施未达到国家安全技术标准的，由县级以上人民政府质量技术监督管理部门依法查处。
明列经办方与办理记录
-/
def check_abbdf6758f1d_25 : Rule :=
  ⟨"违反本条例规定，体育设施未达到国家安全技术标准的，", "县级以上人民政府质量技术监督管理部门", .listed, "依法查处"⟩
theorem rule_abbdf6758f1d_25 (e : Evidence) :
    recorded check_abbdf6758f1d_25 e = true ↔ e.inScope check_abbdf6758f1d_25.context = true ∧
      e.sameMatter = true ∧ required check_abbdf6758f1d_25 e :=
  recorded_iff check_abbdf6758f1d_25 e
example : tests check_abbdf6758f1d_25 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第六条（节选）　房屋征收实施单位开展房屋征收与补偿工作所需经费由设区的市、县（市、区）人民政府予以保障。
明列经办方与办理记录
-/
def check_26b4a3b2de48_6 : Rule :=
  ⟨"房屋征收实施单位开展房屋征收与补偿工作所需经费", "设区的市、县（市、区）人民政府", .listed, "予以保障"⟩
theorem rule_26b4a3b2de48_6 (e : Evidence) :
    recorded check_26b4a3b2de48_6 e = true ↔ e.inScope check_26b4a3b2de48_6.context = true ∧
      e.sameMatter = true ∧ required check_26b4a3b2de48_6 e :=
  recorded_iff check_26b4a3b2de48_6 e
example : tests check_26b4a3b2de48_6 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第九十条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和县级以上人民代表大会常务委员会，认为设区的市的法规同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的法规相抵触，或者不适当的，可以向省人民代表大会常务委员会书面提出进行审查的要求，由省人民代表大会法制委员会进行审查，并提出意见。
明列经办方与办理记录
-/
def check_5801dd930fe3_90 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院、省人民检察院和县级以上人民代表大会常务委员会，认为设区的市的法规同宪法、法律、行政法规、省人民代表大会及其常务委员会制定的法规相抵触，或者不适当的，可以向省人民代表大会常务委员会书面提出进行审查的要求，", "省人民代表大会法制委员会", .listed, "进行审查，并提出意见"⟩
theorem rule_5801dd930fe3_90 (e : Evidence) :
    recorded check_5801dd930fe3_90 e = true ↔ e.inScope check_5801dd930fe3_90.context = true ∧
      e.sameMatter = true ∧ required check_5801dd930fe3_90 e :=
  recorded_iff check_5801dd930fe3_90 e
example : tests check_5801dd930fe3_90 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第八条（节选）　使用集体所有的森林、林木和林地的单位和个人，应当向所在地的不动产登记机构提出登记申请，由不动产登记机构核发证书，确认森林、林木和林地使用权。
明列经办方与办理记录
-/
def check_06e6f8ea9e51_8 : Rule :=
  ⟨"使用集体所有的森林、林木和林地的单位和个人，应当向所在地的不动产登记机构提出登记申请，", "不动产登记机构", .listed, "核发证书，确认森林、林木和林地使用权"⟩
theorem rule_06e6f8ea9e51_8 (e : Evidence) :
    recorded check_06e6f8ea9e51_8 e = true ↔ e.inScope check_06e6f8ea9e51_8.context = true ∧
      e.sameMatter = true ∧ required check_06e6f8ea9e51_8 e :=
  recorded_iff check_06e6f8ea9e51_8 e
example : tests check_06e6f8ea9e51_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第五十条（节选）　村民委员会成员要求辞职的，应当提出书面申请，由村民会议或者村民代表会议讨论通过，并向村民公告。
备选经办方的同案记录
-/
def check_f0dd1ae32a6b_50 : Rule :=
  ⟨"村民委员会成员要求辞职的，应当提出书面申请，", "村民会议", .either "村民代表会议", "讨论通过，并向村民公告"⟩
theorem rule_f0dd1ae32a6b_50 (e : Evidence) :
    recorded check_f0dd1ae32a6b_50 e = true ↔ e.inScope check_f0dd1ae32a6b_50.context = true ∧
      e.sameMatter = true ∧ required check_f0dd1ae32a6b_50 e :=
  recorded_iff check_f0dd1ae32a6b_50 e
example : tests check_f0dd1ae32a6b_50 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《山西省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc
原文节选
第十条（节选）　执行委员会是理事会的常设执行机构，其人员组成由理事会决定，向理事会负责并报告工作。
明列经办方与办理记录
-/
def check_ff18f64d3188_10 : Rule :=
  ⟨"执行委员会是理事会的常设执行机构，其人员组成", "理事会", .listed, "决定，向理事会负责并报告工作"⟩
theorem rule_ff18f64d3188_10 (e : Evidence) :
    recorded check_ff18f64d3188_10 e = true ↔ e.inScope check_ff18f64d3188_10.context = true ∧
      e.sameMatter = true ∧ required check_ff18f64d3188_10 e :=
  recorded_iff check_ff18f64d3188_10 e
example : tests check_ff18f64d3188_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第四十三条（节选）　典型地震遗址、遗迹，由地震工作主管部门报经同级人民政府批准后进行特殊保护。
明列经办方与办理记录
-/
def check_b45f786b6136_43 : Rule :=
  ⟨"典型地震遗址、遗迹，", "地震工作主管部门", .listed, "报经同级人民政府批准后进行特殊保护"⟩
theorem rule_b45f786b6136_43 (e : Evidence) :
    recorded check_b45f786b6136_43 e = true ↔ e.inScope check_b45f786b6136_43.context = true ∧
      e.sameMatter = true ∧ required check_b45f786b6136_43 e :=
  recorded_iff check_b45f786b6136_43 e
example : tests check_b45f786b6136_43 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
