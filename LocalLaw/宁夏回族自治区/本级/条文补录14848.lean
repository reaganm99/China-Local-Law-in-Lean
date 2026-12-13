import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第七条（节选）　企业根据自愿原则，可以申请企业质量体系认证和产品质量认证。
可选行为记录
-/
def check_1b117e7da3da_7 : Rule :=
  ⟨"企业根据自愿原则，", "申请企业质量体系认证和产品质量认证", .ordinary⟩
theorem rule_1b117e7da3da_7 (e : Evidence) :
    (review check_1b117e7da3da_7 e = success check_1b117e7da3da_7.mode ↔
      e.scope check_1b117e7da3da_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1b117e7da3da_7 e = .yes ∧ e.actionRecord check_1b117e7da3da_7.action = .yes) ∧
    (review check_1b117e7da3da_7 e = .unused ↔
      e.scope check_1b117e7da3da_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1b117e7da3da_7 e, unused_iff check_1b117e7da3da_7 e⟩
example : tests check_1b117e7da3da_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区劳动合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163910cb5113c93
原文节选
第十九条（节选）　劳动合同期限届满，经双方当事人协商同意，可以续订劳动合同。
可选行为记录
-/
def check_99e644f36e45_19 : Rule :=
  ⟨"劳动合同期限届满，经双方当事人协商同意，", "续订劳动合同", .ordinary⟩
theorem rule_99e644f36e45_19 (e : Evidence) :
    (review check_99e644f36e45_19 e = success check_99e644f36e45_19.mode ↔
      e.scope check_99e644f36e45_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_99e644f36e45_19 e = .yes ∧ e.actionRecord check_99e644f36e45_19.action = .yes) ∧
    (review check_99e644f36e45_19 e = .unused ↔
      e.scope check_99e644f36e45_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_99e644f36e45_19 e, unused_iff check_99e644f36e45_19 e⟩
example : tests check_99e644f36e45_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第二十五条（节选）　县级以上人民政府根据实际情况，可以要求占用基本农田的单位将所占基本农田耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良。
可选行为记录
-/
def check_8cc958491582_25 : Rule :=
  ⟨"县级以上人民政府根据实际情况，", "要求占用基本农田的单位将所占基本农田耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良", .ordinary⟩
theorem rule_8cc958491582_25 (e : Evidence) :
    (review check_8cc958491582_25 e = success check_8cc958491582_25.mode ↔
      e.scope check_8cc958491582_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8cc958491582_25 e = .yes ∧ e.actionRecord check_8cc958491582_25.action = .yes) ∧
    (review check_8cc958491582_25 e = .unused ↔
      e.scope check_8cc958491582_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8cc958491582_25 e, unused_iff check_8cc958491582_25 e⟩
example : tests check_8cc958491582_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第二十四条（节选）　教师对学校或者其他教育机构侵犯其合法权益的行为，可以向教育行政部门提出申诉。
可选行为记录
-/
def check_0b1039559448_24 : Rule :=
  ⟨"教师对学校或者其他教育机构侵犯其合法权益的行为，", "向教育行政部门提出申诉", .ordinary⟩
theorem rule_0b1039559448_24 (e : Evidence) :
    (review check_0b1039559448_24 e = success check_0b1039559448_24.mode ↔
      e.scope check_0b1039559448_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_0b1039559448_24 e = .yes ∧ e.actionRecord check_0b1039559448_24.action = .yes) ∧
    (review check_0b1039559448_24 e = .unused ↔
      e.scope check_0b1039559448_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_0b1039559448_24 e, unused_iff check_0b1039559448_24 e⟩
example : tests check_0b1039559448_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a16bde17f9f
原文节选
第四十三条（节选）　物业管理区域内，可以召开物业管理联席会议。
可选行为记录
-/
def check_165598f092ac_43 : Rule :=
  ⟨"物业管理区域内，", "召开物业管理联席会议", .ordinary⟩
theorem rule_165598f092ac_43 (e : Evidence) :
    (review check_165598f092ac_43 e = success check_165598f092ac_43.mode ↔
      e.scope check_165598f092ac_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_165598f092ac_43 e = .yes ∧ e.actionRecord check_165598f092ac_43.action = .yes) ∧
    (review check_165598f092ac_43 e = .unused ↔
      e.scope check_165598f092ac_43.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_165598f092ac_43 e, unused_iff check_165598f092ac_43 e⟩
example : tests check_165598f092ac_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第十八条（节选）　科协依据当地人民政府的委托，可以成为自然科学类、技术科学类、工程技术类及其相关科学类的社会团体的业务主管单位。
可选行为记录
-/
def check_ae48ca3e0447_18 : Rule :=
  ⟨"科协依据当地人民政府的委托，", "成为自然科学类、技术科学类、工程技术类及其相关科学类的社会团体的业务主管单位", .ordinary⟩
theorem rule_ae48ca3e0447_18 (e : Evidence) :
    (review check_ae48ca3e0447_18 e = success check_ae48ca3e0447_18.mode ↔
      e.scope check_ae48ca3e0447_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ae48ca3e0447_18 e = .yes ∧ e.actionRecord check_ae48ca3e0447_18.action = .yes) ∧
    (review check_ae48ca3e0447_18 e = .unused ↔
      e.scope check_ae48ca3e0447_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ae48ca3e0447_18 e, unused_iff check_ae48ca3e0447_18 e⟩
example : tests check_ae48ca3e0447_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
