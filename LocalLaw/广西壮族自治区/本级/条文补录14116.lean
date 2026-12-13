import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《中国—马来西亚钦州产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
原文节选
第五十二条（节选）　公民、法人和其他组织对园区管委会在行使行政职权时作出的行政行为不服的，可以依法申请行政复议或者向人民法院提起行政诉讼。
并列主体的可选行为
-/
def check_d28d182bb973_52 : Rule :=
  ⟨"公民、法人和其他组织对园区管委会在行使行政职权时作出的行政行为不服的，", [.citizen, .legalPerson, .otherOrganization], .option, "依法申请行政复议或者向人民法院提起行政诉讼"⟩
theorem rule_d28d182bb973_52 (e : Evidence) :
    assess check_d28d182bb973_52 e = judge check_d28d182bb973_52.mode .yes ↔ e.applied check_d28d182bb973_52.context = .yes ∧
      (∃ c ∈ check_d28d182bb973_52.categories, e.identity c = .yes) ∧ e.observed check_d28d182bb973_52.action = .yes :=
  observed_iff check_d28d182bb973_52 e
example : tests check_d28d182bb973_52 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

/- 《广西壮族自治区农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855cba019993319f091ca7
原文节选
第六条（节选）　任何单位和个人不得侵占农业科研院所、高等学校、职业学校和农业良种场的土地、房屋。
并列主体的禁止行为
-/
def check_d4664004c6ae_6 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "侵占农业科研院所、高等学校、职业学校和农业良种场的土地、房屋"⟩
theorem rule_d4664004c6ae_6 (e : Evidence) :
    assess check_d4664004c6ae_6 e = judge check_d4664004c6ae_6.mode .yes ↔ e.applied check_d4664004c6ae_6.context = .yes ∧
      (∃ c ∈ check_d4664004c6ae_6.categories, e.identity c = .yes) ∧ e.observed check_d4664004c6ae_6.action = .yes :=
  observed_iff check_d4664004c6ae_6 e
example : tests check_d4664004c6ae_6 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b4f580a28
原文节选
第五条（节选）　任何单位和个人不得非法干涉承包合同的签订和履行。
并列主体的禁止行为
-/
def check_3b4bc875ad85_5 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "非法干涉承包合同的签订和履行"⟩
theorem rule_3b4bc875ad85_5 (e : Evidence) :
    assess check_3b4bc875ad85_5 e = judge check_3b4bc875ad85_5.mode .yes ↔ e.applied check_3b4bc875ad85_5.context = .yes ∧
      (∃ c ∈ check_3b4bc875ad85_5.categories, e.identity c = .yes) ∧ e.observed check_3b4bc875ad85_5.action = .yes :=
  observed_iff check_3b4bc875ad85_5 e
example : tests check_3b4bc875ad85_5 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区北海银滩保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
原文节选
第十八条（节选）　任何单位和个人不得毁坏或者擅自砍伐北海银滩保护范围内的林木。
并列主体的禁止行为
-/
def check_a758dd9a3a8e_18 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "毁坏或者擅自砍伐北海银滩保护范围内的林木"⟩
theorem rule_a758dd9a3a8e_18 (e : Evidence) :
    assess check_a758dd9a3a8e_18 e = judge check_a758dd9a3a8e_18.mode .yes ↔ e.applied check_a758dd9a3a8e_18.context = .yes ∧
      (∃ c ∈ check_a758dd9a3a8e_18.categories, e.identity c = .yes) ∧ e.observed check_a758dd9a3a8e_18.action = .yes :=
  observed_iff check_a758dd9a3a8e_18 e
example : tests check_a758dd9a3a8e_18 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十九条（节选）　任何组织和个人不得以未婚、结婚、离婚、丧偶等为由，侵害农村村民的宅基地相关合法权益。
并列主体的禁止行为
-/
def check_0cca74435909_49 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "以未婚、结婚、离婚、丧偶等为由，侵害农村村民的宅基地相关合法权益"⟩
theorem rule_0cca74435909_49 (e : Evidence) :
    assess check_0cca74435909_49 e = judge check_0cca74435909_49.mode .yes ↔ e.applied check_0cca74435909_49.context = .yes ∧
      (∃ c ∈ check_0cca74435909_49.categories, e.identity c = .yes) ∧ e.observed check_0cca74435909_49.action = .yes :=
  observed_iff check_0cca74435909_49 e
example : tests check_0cca74435909_49 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四条（节选）　任何组织和个人应当履行保护土壤环境、防止土壤污染的义务，并享有参与和监督土壤污染防治的权利。
并列主体的行为义务
-/
def check_47c7ed41ecfb_4 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .duty, "履行保护土壤环境、防止土壤污染的义务，并享有参与和监督土壤污染防治的权利"⟩
theorem rule_47c7ed41ecfb_4 (e : Evidence) :
    assess check_47c7ed41ecfb_4 e = judge check_47c7ed41ecfb_4.mode .yes ↔ e.applied check_47c7ed41ecfb_4.context = .yes ∧
      (∃ c ∈ check_47c7ed41ecfb_4.categories, e.identity c = .yes) ∧ e.observed check_47c7ed41ecfb_4.action = .yes :=
  observed_iff check_47c7ed41ecfb_4 e
example : tests check_47c7ed41ecfb_4 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第三条（节选）　任何单位和个人有权对破坏地质环境的行为进行检举和控告。
并列主体的权利行使
-/
def check_092116ffa523_3 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对破坏地质环境的行为进行检举和控告"⟩
theorem rule_092116ffa523_3 (e : Evidence) :
    assess check_092116ffa523_3 e = judge check_092116ffa523_3.mode .yes ↔ e.applied check_092116ffa523_3.context = .yes ∧
      (∃ c ∈ check_092116ffa523_3.categories, e.identity c = .yes) ∧ e.observed check_092116ffa523_3.action = .yes :=
  observed_iff check_092116ffa523_3 e
example : tests check_092116ffa523_3 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十九条（节选）　参加房地产开发项目验收的单位和个人，必须对其出具的工程质量鉴定意见和竣工验收结论负责。
并列主体的行为义务
-/
def check_9dd09d1d19e5_19 : Rule :=
  ⟨"参加房地产开发项目验收的单位和个人，", [.unit, .individual], .duty, "对其出具的工程质量鉴定意见和竣工验收结论负责"⟩
theorem rule_9dd09d1d19e5_19 (e : Evidence) :
    assess check_9dd09d1d19e5_19 e = judge check_9dd09d1d19e5_19.mode .yes ↔ e.applied check_9dd09d1d19e5_19.context = .yes ∧
      (∃ c ∈ check_9dd09d1d19e5_19.categories, e.identity c = .yes) ∧ e.observed check_9dd09d1d19e5_19.action = .yes :=
  observed_iff check_9dd09d1d19e5_19 e
example : tests check_9dd09d1d19e5_19 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第七条（节选）　其他组织和个人不得随意撤销工会组织、合并或归属其他工作部门。
并列主体的禁止行为
-/
def check_56290dbb403d_7 : Rule :=
  ⟨"其他组织和个人", [.organization, .individual], .ban, "随意撤销工会组织、合并或归属其他工作部门"⟩
theorem rule_56290dbb403d_7 (e : Evidence) :
    assess check_56290dbb403d_7 e = judge check_56290dbb403d_7.mode .yes ↔ e.applied check_56290dbb403d_7.context = .yes ∧
      (∃ c ∈ check_56290dbb403d_7.categories, e.identity c = .yes) ∧ e.observed check_56290dbb403d_7.action = .yes :=
  observed_iff check_56290dbb403d_7 e
example : tests check_56290dbb403d_7 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5fa508f340e
原文节选
第二十八条（节选）　一切组织和个人必须尊重代表的权利，支持代表执行职务。
并列主体的行为义务
-/
def check_ffa403c61c12_28 : Rule :=
  ⟨"一切组织和个人", [.organization, .individual], .duty, "尊重代表的权利，支持代表执行职务"⟩
theorem rule_ffa403c61c12_28 (e : Evidence) :
    assess check_ffa403c61c12_28 e = judge check_ffa403c61c12_28.mode .yes ↔ e.applied check_ffa403c61c12_28.context = .yes ∧
      (∃ c ∈ check_ffa403c61c12_28.categories, e.identity c = .yes) ∧ e.observed check_ffa403c61c12_28.action = .yes :=
  observed_iff check_ffa403c61c12_28 e
example : tests check_ffa403c61c12_28 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第七条（节选）　任何组织和个人在处理涉及未成年人事务时，应当了解和听取未成年人及其监护人的意见。
并列主体的行为义务
-/
def check_8874921c0d76_7 : Rule :=
  ⟨"任何组织和个人在处理涉及未成年人事务时，", [.organization, .individual], .duty, "了解和听取未成年人及其监护人的意见"⟩
theorem rule_8874921c0d76_7 (e : Evidence) :
    assess check_8874921c0d76_7 e = judge check_8874921c0d76_7.mode .yes ↔ e.applied check_8874921c0d76_7.context = .yes ∧
      (∃ c ∈ check_8874921c0d76_7.categories, e.identity c = .yes) ∧ e.observed check_8874921c0d76_7.action = .yes :=
  observed_iff check_8874921c0d76_7 e
example : tests check_8874921c0d76_7 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第三十七条（节选）　任何组织和个人不得在网络或者即时通讯工具上恶意披露未成年人身份信息。
并列主体的禁止行为
-/
def check_8874921c0d76_37 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "在网络或者即时通讯工具上恶意披露未成年人身份信息"⟩
theorem rule_8874921c0d76_37 (e : Evidence) :
    assess check_8874921c0d76_37 e = judge check_8874921c0d76_37.mode .yes ↔ e.applied check_8874921c0d76_37.context = .yes ∧
      (∃ c ∈ check_8874921c0d76_37.categories, e.identity c = .yes) ∧ e.observed check_8874921c0d76_37.action = .yes :=
  observed_iff check_8874921c0d76_37 e
example : tests check_8874921c0d76_37 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第四十条（节选）　任何组织和个人不得侵占和破坏未成年人活动场所及设施。
并列主体的禁止行为
-/
def check_8874921c0d76_40 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .ban, "侵占和破坏未成年人活动场所及设施"⟩
theorem rule_8874921c0d76_40 (e : Evidence) :
    assess check_8874921c0d76_40 e = judge check_8874921c0d76_40.mode .yes ↔ e.applied check_8874921c0d76_40.context = .yes ∧
      (∃ c ∈ check_8874921c0d76_40.categories, e.identity c = .yes) ∧ e.observed check_8874921c0d76_40.action = .yes :=
  observed_iff check_8874921c0d76_40 e
example : tests check_8874921c0d76_40 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第十二条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
并列主体的禁止行为
-/
def check_3eb5c590b56d_12 : Rule :=
  ⟨"任何组织或者个人", [.organization, .individual], .ban, "指定、委派或者撤换村民委员会成员"⟩
theorem rule_3eb5c590b56d_12 (e : Evidence) :
    assess check_3eb5c590b56d_12 e = judge check_3eb5c590b56d_12.mode .yes ↔ e.applied check_3eb5c590b56d_12.context = .yes ∧
      (∃ c ∈ check_3eb5c590b56d_12.categories, e.identity c = .yes) ∧ e.observed check_3eb5c590b56d_12.action = .yes :=
  observed_iff check_3eb5c590b56d_12 e
example : tests check_3eb5c590b56d_12 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5cc67b5305d
原文节选
第三十三条（节选）　经营（加工）木材的单位或者个人，不得经营（加工）无合法来源的木材，并接受林业主管部门的监督检查。
并列主体的禁止行为
-/
def check_62b6d113b4d1_33 : Rule :=
  ⟨"经营（加工）木材的单位或者个人，", [.unit, .individual], .ban, "经营（加工）无合法来源的木材，并接受林业主管部门的监督检查"⟩
theorem rule_62b6d113b4d1_33 (e : Evidence) :
    assess check_62b6d113b4d1_33 e = judge check_62b6d113b4d1_33.mode .yes ↔ e.applied check_62b6d113b4d1_33.context = .yes ∧
      (∃ c ∈ check_62b6d113b4d1_33.categories, e.identity c = .yes) ∧ e.observed check_62b6d113b4d1_33.action = .yes :=
  observed_iff check_62b6d113b4d1_33 e
example : tests check_62b6d113b4d1_33 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第三十五条（节选）　任何单位和个人不得损毁、侵占无障碍设施或者擅自改变无障碍设施的用途。
并列主体的禁止行为
-/
def check_aabcd80cb4c1_35 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "损毁、侵占无障碍设施或者擅自改变无障碍设施的用途"⟩
theorem rule_aabcd80cb4c1_35 (e : Evidence) :
    assess check_aabcd80cb4c1_35 e = judge check_aabcd80cb4c1_35.mode .yes ↔ e.applied check_aabcd80cb4c1_35.context = .yes ∧
      (∃ c ∈ check_aabcd80cb4c1_35.categories, e.identity c = .yes) ∧ e.observed check_aabcd80cb4c1_35.action = .yes :=
  observed_iff check_aabcd80cb4c1_35 e
example : tests check_aabcd80cb4c1_35 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177ceb330f90
原文节选
第三条（节选）　任何单位和个人都有权对违反本办法的行为进行检举或者控告。
并列主体的权利行使
-/
def check_1082d7ebd9a5_3 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "对违反本办法的行为进行检举或者控告"⟩
theorem rule_1082d7ebd9a5_3 (e : Evidence) :
    assess check_1082d7ebd9a5_3 e = judge check_1082d7ebd9a5_3.mode .yes ↔ e.applied check_1082d7ebd9a5_3.context = .yes ∧
      (∃ c ∈ check_1082d7ebd9a5_3.categories, e.identity c = .yes) ∧ e.observed check_1082d7ebd9a5_3.action = .yes :=
  observed_iff check_1082d7ebd9a5_3 e
example : tests check_1082d7ebd9a5_3 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第二十二条（节选）　从事捕捞作业的单位和个人，应当按照捕捞许可证关于作业类型、场所、时限、渔具数量和捕捞限额的规定进行作业。
并列主体的行为义务
-/
def check_c58b2087891c_22 : Rule :=
  ⟨"从事捕捞作业的单位和个人，", [.unit, .individual], .duty, "按照捕捞许可证关于作业类型、场所、时限、渔具数量和捕捞限额的规定进行作业"⟩
theorem rule_c58b2087891c_22 (e : Evidence) :
    assess check_c58b2087891c_22 e = judge check_c58b2087891c_22.mode .yes ↔ e.applied check_c58b2087891c_22.context = .yes ∧
      (∃ c ∈ check_c58b2087891c_22.categories, e.identity c = .yes) ∧ e.observed check_c58b2087891c_22.action = .yes :=
  observed_iff check_c58b2087891c_22 e
example : tests check_c58b2087891c_22 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第二十一条（节选）　任何单位和个人不得侵占、哄抢、损毁、破坏广播电视设施。
并列主体的禁止行为
-/
def check_8980488282e3_21 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "侵占、哄抢、损毁、破坏广播电视设施"⟩
theorem rule_8980488282e3_21 (e : Evidence) :
    assess check_8980488282e3_21 e = judge check_8980488282e3_21.mode .yes ↔ e.applied check_8980488282e3_21.context = .yes ∧
      (∃ c ∈ check_8980488282e3_21.categories, e.identity c = .yes) ∧ e.observed check_8980488282e3_21.action = .yes :=
  observed_iff check_8980488282e3_21 e
example : tests check_8980488282e3_21 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第十五条（节选）　承办技术商品广告的单位和个人，必须是经市场监督管理部门核准登记的广告经营者和广告发布者，并遵守有关法律、法规和本条例。
并列主体的行为义务
-/
def check_c787f8783220_15 : Rule :=
  ⟨"承办技术商品广告的单位和个人，", [.unit, .individual], .duty, "是经市场监督管理部门核准登记的广告经营者和广告发布者，并遵守有关法律、法规和本条例"⟩
theorem rule_c787f8783220_15 (e : Evidence) :
    assess check_c787f8783220_15 e = judge check_c787f8783220_15.mode .yes ↔ e.applied check_c787f8783220_15.context = .yes ∧
      (∃ c ∈ check_c787f8783220_15.categories, e.identity c = .yes) ∧ e.observed check_c787f8783220_15.action = .yes :=
  observed_iff check_c787f8783220_15 e
example : tests check_c787f8783220_15 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第八条（节选）　单位和个人应当结合自身实际积极参与、支持文明行为促进工作。
并列主体的行为义务
-/
def check_641e3d33b94c_8 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .duty, "结合自身实际积极参与、支持文明行为促进工作"⟩
theorem rule_641e3d33b94c_8 (e : Evidence) :
    assess check_641e3d33b94c_8 e = judge check_641e3d33b94c_8.mode .yes ↔ e.applied check_641e3d33b94c_8.context = .yes ∧
      (∃ c ∈ check_641e3d33b94c_8.categories, e.identity c = .yes) ∧ e.observed check_641e3d33b94c_8.action = .yes :=
  observed_iff check_641e3d33b94c_8 e
example : tests check_641e3d33b94c_8 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第十一条（节选）　单位和个人应当践行社会主义核心价值观，积极参与社会公德、职业道德、家庭美德和个人品德建设，遵守法律法规、公序良俗及其他文明行为规范。
并列主体的行为义务
-/
def check_641e3d33b94c_11 : Rule :=
  ⟨"单位和个人", [.unit, .individual], .duty, "践行社会主义核心价值观，积极参与社会公德、职业道德、家庭美德和个人品德建设，遵守法律法规、公序良俗及其他文明行为规范"⟩
theorem rule_641e3d33b94c_11 (e : Evidence) :
    assess check_641e3d33b94c_11 e = judge check_641e3d33b94c_11.mode .yes ↔ e.applied check_641e3d33b94c_11.context = .yes ∧
      (∃ c ∈ check_641e3d33b94c_11.categories, e.identity c = .yes) ∧ e.observed check_641e3d33b94c_11.action = .yes :=
  observed_iff check_641e3d33b94c_11 e
example : tests check_641e3d33b94c_11 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十七条（节选）　任何单位和个人不得阻挠、妨碍考古发掘单位依法进行考古调查、勘探和发掘活动。
并列主体的禁止行为
-/
def check_9a7551d8aa07_17 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "阻挠、妨碍考古发掘单位依法进行考古调查、勘探和发掘活动"⟩
theorem rule_9a7551d8aa07_17 (e : Evidence) :
    assess check_9a7551d8aa07_17 e = judge check_9a7551d8aa07_17.mode .yes ↔ e.applied check_9a7551d8aa07_17.context = .yes ∧
      (∃ c ∈ check_9a7551d8aa07_17.categories, e.identity c = .yes) ∧ e.observed check_9a7551d8aa07_17.action = .yes :=
  observed_iff check_9a7551d8aa07_17 e
example : tests check_9a7551d8aa07_17 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十条（节选）　任何单位和个人不得限制、阻碍本行政区域外的旅行社、导游和旅游车辆、游船等在本地开展合法旅游经营活动。
并列主体的禁止行为
-/
def check_568236a136d9_20 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "限制、阻碍本行政区域外的旅行社、导游和旅游车辆、游船等在本地开展合法旅游经营活动"⟩
theorem rule_568236a136d9_20 (e : Evidence) :
    assess check_568236a136d9_20 e = judge check_568236a136d9_20.mode .yes ↔ e.applied check_568236a136d9_20.context = .yes ∧
      (∃ c ∈ check_568236a136d9_20.categories, e.identity c = .yes) ∧ e.observed check_568236a136d9_20.action = .yes :=
  observed_iff check_568236a136d9_20 e
example : tests check_568236a136d9_20 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第九条（节选）　因树木生长等自然环境变化对气象探测环境或者设施造成不利影响的，有关组织或者个人应当及时采取措施协助气象主管机构消除不利影响。
并列主体的行为义务
-/
def check_9444dac13ef7_9 : Rule :=
  ⟨"因树木生长等自然环境变化对气象探测环境或者设施造成不利影响的，有关组织或者个人", [.organization, .individual], .duty, "及时采取措施协助气象主管机构消除不利影响"⟩
theorem rule_9444dac13ef7_9 (e : Evidence) :
    assess check_9444dac13ef7_9 e = judge check_9444dac13ef7_9.mode .yes ↔ e.applied check_9444dac13ef7_9.context = .yes ∧
      (∃ c ∈ check_9444dac13ef7_9.categories, e.identity c = .yes) ∧ e.observed check_9444dac13ef7_9.action = .yes :=
  observed_iff check_9444dac13ef7_9 e
example : tests check_9444dac13ef7_9 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0743321844a5
原文节选
第二十九条（节选）　未经批准，任何单位和个人不得采伐。
并列主体的禁止行为
-/
def check_2a70b631d5a6_29 : Rule :=
  ⟨"未经批准，任何单位和个人", [.unit, .individual], .ban, "采伐"⟩
theorem rule_2a70b631d5a6_29 (e : Evidence) :
    assess check_2a70b631d5a6_29 e = judge check_2a70b631d5a6_29.mode .yes ↔ e.applied check_2a70b631d5a6_29.context = .yes ∧
      (∃ c ∈ check_2a70b631d5a6_29.categories, e.identity c = .yes) ∧ e.observed check_2a70b631d5a6_29.action = .yes :=
  observed_iff check_2a70b631d5a6_29 e
example : tests check_2a70b631d5a6_29 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第九条（节选）　任何单位和个人不得侵占、砍伐或者破坏护堤护岸林木。
并列主体的禁止行为
-/
def check_43bbf5a33ccd_9 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "侵占、砍伐或者破坏护堤护岸林木"⟩
theorem rule_43bbf5a33ccd_9 (e : Evidence) :
    assess check_43bbf5a33ccd_9 e = judge check_43bbf5a33ccd_9.mode .yes ↔ e.applied check_43bbf5a33ccd_9.context = .yes ∧
      (∃ c ∈ check_43bbf5a33ccd_9.categories, e.identity c = .yes) ∧ e.observed check_43bbf5a33ccd_9.action = .yes :=
  observed_iff check_43bbf5a33ccd_9 e
example : tests check_43bbf5a33ccd_9 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第三十条（节选）　任何单位和个人不得截留、挪用水利建设基金、河道工程修建维护管理费。
并列主体的禁止行为
-/
def check_43bbf5a33ccd_30 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "截留、挪用水利建设基金、河道工程修建维护管理费"⟩
theorem rule_43bbf5a33ccd_30 (e : Evidence) :
    assess check_43bbf5a33ccd_30 e = judge check_43bbf5a33ccd_30.mode .yes ↔ e.applied check_43bbf5a33ccd_30.context = .yes ∧
      (∃ c ∈ check_43bbf5a33ccd_30.categories, e.identity c = .yes) ∧ e.observed check_43bbf5a33ccd_30.action = .yes :=
  observed_iff check_43bbf5a33ccd_30 e
example : tests check_43bbf5a33ccd_30 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十一条（节选）　任何单位和个人不得伪造、涂改、倒卖、出租、出借或者以其他形式非法转让河道采砂许可证。
并列主体的禁止行为
-/
def check_ef0837f3a3ad_21 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "伪造、涂改、倒卖、出租、出借或者以其他形式非法转让河道采砂许可证"⟩
theorem rule_ef0837f3a3ad_21 (e : Evidence) :
    assess check_ef0837f3a3ad_21 e = judge check_ef0837f3a3ad_21.mode .yes ↔ e.applied check_ef0837f3a3ad_21.context = .yes ∧
      (∃ c ∈ check_ef0837f3a3ad_21.categories, e.identity c = .yes) ∧ e.observed check_ef0837f3a3ad_21.action = .yes :=
  observed_iff check_ef0837f3a3ad_21 e
example : tests check_ef0837f3a3ad_21 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十五条（节选）　从事河道采砂的单位和个人在河道管理范围内设置堆砂场存放砂石，应当报经有管辖权的设区的市、县级人民政府水行政主管部门批准。
并列主体的行为义务
-/
def check_ef0837f3a3ad_25 : Rule :=
  ⟨"从事河道采砂的单位和个人在河道管理范围内设置堆砂场存放砂石，", [.unit, .individual], .duty, "报经有管辖权的设区的市、县级人民政府水行政主管部门批准"⟩
theorem rule_ef0837f3a3ad_25 (e : Evidence) :
    assess check_ef0837f3a3ad_25 e = judge check_ef0837f3a3ad_25.mode .yes ↔ e.applied check_ef0837f3a3ad_25.context = .yes ∧
      (∃ c ∈ check_ef0837f3a3ad_25.categories, e.identity c = .yes) ∧ e.observed check_ef0837f3a3ad_25.action = .yes :=
  observed_iff check_ef0837f3a3ad_25 e
example : tests check_ef0837f3a3ad_25 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第十三条（节选）　任何单位或者个人不得谎报险情或者夸大险情。
并列主体的禁止行为
-/
def check_2042e8c3318b_13 : Rule :=
  ⟨"任何单位或者个人", [.unit, .individual], .ban, "谎报险情或者夸大险情"⟩
theorem rule_2042e8c3318b_13 (e : Evidence) :
    assess check_2042e8c3318b_13 e = judge check_2042e8c3318b_13.mode .yes ↔ e.applied check_2042e8c3318b_13.context = .yes ∧
      (∃ c ∈ check_2042e8c3318b_13.categories, e.identity c = .yes) ∧ e.observed check_2042e8c3318b_13.action = .yes :=
  observed_iff check_2042e8c3318b_13 e
example : tests check_2042e8c3318b_13 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
原文节选
第三十三条（节选）　使用海域的单位和个人应当及时清除用海范围内的垃圾和废弃物。
并列主体的行为义务
-/
def check_14f0bb271a82_33 : Rule :=
  ⟨"使用海域的单位和个人", [.unit, .individual], .duty, "及时清除用海范围内的垃圾和废弃物"⟩
theorem rule_14f0bb271a82_33 (e : Evidence) :
    assess check_14f0bb271a82_33 e = judge check_14f0bb271a82_33.mode .yes ↔ e.applied check_14f0bb271a82_33.context = .yes ∧
      (∃ c ∈ check_14f0bb271a82_33.categories, e.identity c = .yes) ∧ e.observed check_14f0bb271a82_33.action = .yes :=
  observed_iff check_14f0bb271a82_33 e
example : tests check_14f0bb271a82_33 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五条（节选）　任何组织和个人有权对损害消费者合法权益的行为进行监督。
并列主体的权利行使
-/
def check_806d2f66e240_5 : Rule :=
  ⟨"任何组织和个人", [.organization, .individual], .right, "对损害消费者合法权益的行为进行监督"⟩
theorem rule_806d2f66e240_5 (e : Evidence) :
    assess check_806d2f66e240_5 e = judge check_806d2f66e240_5.mode .yes ↔ e.applied check_806d2f66e240_5.context = .yes ∧
      (∃ c ∈ check_806d2f66e240_5.categories, e.identity c = .yes) ∧ e.observed check_806d2f66e240_5.action = .yes :=
  observed_iff check_806d2f66e240_5 e
example : tests check_806d2f66e240_5 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《广西壮族自治区渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e7bd8b4721
原文节选
第九条（节选）　任何单位和个人不得擅自改变经批准生效的渔港总体规划。
并列主体的禁止行为
-/
def check_ea0fab5e7bb2_9 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自改变经批准生效的渔港总体规划"⟩
theorem rule_ea0fab5e7bb2_9 (e : Evidence) :
    assess check_ea0fab5e7bb2_9 e = judge check_ea0fab5e7bb2_9.mode .yes ↔ e.applied check_ea0fab5e7bb2_9.context = .yes ∧
      (∃ c ∈ check_ea0fab5e7bb2_9.categories, e.identity c = .yes) ∧ e.observed check_ea0fab5e7bb2_9.action = .yes :=
  observed_iff check_ea0fab5e7bb2_9 e
example : tests check_ea0fab5e7bb2_9 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb61534513633
原文节选
第十五条（节选）　从事烟草制品零售业务的单位和个人，应当经当地市、县烟草专卖行政主管部门批准，领取烟草专卖零售许可证。
并列主体的行为义务
-/
def check_4d61dcf6cbba_15 : Rule :=
  ⟨"从事烟草制品零售业务的单位和个人，", [.unit, .individual], .duty, "经当地市、县烟草专卖行政主管部门批准，领取烟草专卖零售许可证"⟩
theorem rule_4d61dcf6cbba_15 (e : Evidence) :
    assess check_4d61dcf6cbba_15 e = judge check_4d61dcf6cbba_15.mode .yes ↔ e.applied check_4d61dcf6cbba_15.context = .yes ∧
      (∃ c ∈ check_4d61dcf6cbba_15.categories, e.identity c = .yes) ∧ e.observed check_4d61dcf6cbba_15.action = .yes :=
  observed_iff check_4d61dcf6cbba_15 e
example : tests check_4d61dcf6cbba_15 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区红树林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961348c27e4893
原文节选
第十八条（节选）　任何单位和个人不得破坏、擅自移动自然保护地界桩、标识牌和其他保护设施。
并列主体的禁止行为
-/
def check_22f85990662f_18 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "破坏、擅自移动自然保护地界桩、标识牌和其他保护设施"⟩
theorem rule_22f85990662f_18 (e : Evidence) :
    assess check_22f85990662f_18 e = judge check_22f85990662f_18.mode .yes ↔ e.applied check_22f85990662f_18.context = .yes ∧
      (∃ c ∈ check_22f85990662f_18.categories, e.identity c = .yes) ∧ e.observed check_22f85990662f_18.action = .yes :=
  observed_iff check_22f85990662f_18 e
example : tests check_22f85990662f_18 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第十一条（节选）　任何单位和个人均可以向红色资源管理部门提出列入红色资源名录的建议。
并列主体的可选行为
-/
def check_0e52eec342f2_11 : Rule :=
  ⟨"任何单位和个人均", [.unit, .individual], .option, "向红色资源管理部门提出列入红色资源名录的建议"⟩
theorem rule_0e52eec342f2_11 (e : Evidence) :
    assess check_0e52eec342f2_11 e = judge check_0e52eec342f2_11.mode .yes ↔ e.applied check_0e52eec342f2_11.context = .yes ∧
      (∃ c ∈ check_0e52eec342f2_11.categories, e.identity c = .yes) ∧ e.observed check_0e52eec342f2_11.action = .yes :=
  observed_iff check_0e52eec342f2_11 e
example : tests check_0e52eec342f2_11 =
    [.chosen, .chosen, .chosen, .otherCase, .unknown, .otherCase, .unknown, .notChosen, .unknown] := by rfl

/- 《广西壮族自治区红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c32399650f8c
原文节选
第十八条（节选）　任何单位和个人不得擅自设置、移动、涂污、损毁保护标志和纪念标志。
并列主体的禁止行为
-/
def check_0e52eec342f2_18 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自设置、移动、涂污、损毁保护标志和纪念标志"⟩
theorem rule_0e52eec342f2_18 (e : Evidence) :
    assess check_0e52eec342f2_18 e = judge check_0e52eec342f2_18.mode .yes ↔ e.applied check_0e52eec342f2_18.context = .yes ∧
      (∃ c ∈ check_0e52eec342f2_18.categories, e.identity c = .yes) ∧ e.observed check_0e52eec342f2_18.action = .yes :=
  observed_iff check_0e52eec342f2_18 e
example : tests check_0e52eec342f2_18 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第十条（节选）　任何单位和个人不得干涉、阻挠、抗拒统计检查机构和统计检查员依法行使职权。
并列主体的禁止行为
-/
def check_a95482820f0a_10 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "干涉、阻挠、抗拒统计检查机构和统计检查员依法行使职权"⟩
theorem rule_a95482820f0a_10 (e : Evidence) :
    assess check_a95482820f0a_10 e = judge check_a95482820f0a_10.mode .yes ↔ e.applied check_a95482820f0a_10.context = .yes ∧
      (∃ c ∈ check_a95482820f0a_10.categories, e.identity c = .yes) ∧ e.observed check_a95482820f0a_10.action = .yes :=
  observed_iff check_a95482820f0a_10 e
example : tests check_a95482820f0a_10 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第十八条（节选）　对故意上报虚假统计资料骗取荣誉称号、奖金、奖品的单位和个人，应当撤销其荣誉称号，追回奖金、奖品。
并列主体的行为义务
-/
def check_a95482820f0a_18 : Rule :=
  ⟨"对故意上报虚假统计资料骗取荣誉称号、奖金、奖品的单位和个人，", [.unit, .individual], .duty, "撤销其荣誉称号，追回奖金、奖品"⟩
theorem rule_a95482820f0a_18 (e : Evidence) :
    assess check_a95482820f0a_18 e = judge check_a95482820f0a_18.mode .yes ↔ e.applied check_a95482820f0a_18.context = .yes ∧
      (∃ c ∈ check_a95482820f0a_18.categories, e.identity c = .yes) ∧ e.observed check_a95482820f0a_18.action = .yes :=
  observed_iff check_a95482820f0a_18 e
example : tests check_a95482820f0a_18 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第六条（节选）　从事出版、复制、经营与著作权有关的作品的单位和个人，应当依法接受著作权行政管理部门的监督管理。
并列主体的行为义务
-/
def check_efda952372af_6 : Rule :=
  ⟨"从事出版、复制、经营与著作权有关的作品的单位和个人，", [.unit, .individual], .duty, "依法接受著作权行政管理部门的监督管理"⟩
theorem rule_efda952372af_6 (e : Evidence) :
    assess check_efda952372af_6 e = judge check_efda952372af_6.mode .yes ↔ e.applied check_efda952372af_6.context = .yes ∧
      (∃ c ∈ check_efda952372af_6.categories, e.identity c = .yes) ∧ e.observed check_efda952372af_6.action = .yes :=
  observed_iff check_efda952372af_6 e
example : tests check_efda952372af_6 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第八条（节选）　未经著作权人授权，任何单位和个人不得擅自将该作品进行上述版权贸易。
并列主体的禁止行为
-/
def check_efda952372af_8 : Rule :=
  ⟨"未经著作权人授权，任何单位和个人", [.unit, .individual], .ban, "擅自将该作品进行上述版权贸易"⟩
theorem rule_efda952372af_8 (e : Evidence) :
    assess check_efda952372af_8 e = judge check_efda952372af_8.mode .yes ↔ e.applied check_efda952372af_8.context = .yes ∧
      (∃ c ∈ check_efda952372af_8.categories, e.identity c = .yes) ∧ e.observed check_efda952372af_8.action = .yes :=
  observed_iff check_efda952372af_8 e
example : tests check_efda952372af_8 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十一条（节选）　从事蚕种生产经营的单位和个人，应当取得蚕种生产、经营许可证。
并列主体的行为义务
-/
def check_8917d8171631_11 : Rule :=
  ⟨"从事蚕种生产经营的单位和个人，", [.unit, .individual], .duty, "取得蚕种生产、经营许可证"⟩
theorem rule_8917d8171631_11 (e : Evidence) :
    assess check_8917d8171631_11 e = judge check_8917d8171631_11.mode .yes ↔ e.applied check_8917d8171631_11.context = .yes ∧
      (∃ c ∈ check_8917d8171631_11.categories, e.identity c = .yes) ∧ e.observed check_8917d8171631_11.action = .yes :=
  observed_iff check_8917d8171631_11 e
example : tests check_8917d8171631_11 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef59be0057969
原文节选
第十八条（节选）　公民、法人和其他组织对不符合本条例规定的行政事业性收费，均有权检举、控告。
并列主体的权利行使
-/
def check_78251c3ff5b0_18 : Rule :=
  ⟨"公民、法人和其他组织对不符合本条例规定的行政事业性收费，均", [.citizen, .legalPerson, .otherOrganization], .right, "检举、控告"⟩
theorem rule_78251c3ff5b0_18 (e : Evidence) :
    assess check_78251c3ff5b0_18 e = judge check_78251c3ff5b0_18.mode .yes ↔ e.applied check_78251c3ff5b0_18.context = .yes ∧
      (∃ c ∈ check_78251c3ff5b0_18.categories, e.identity c = .yes) ∧ e.observed check_78251c3ff5b0_18.action = .yes :=
  observed_iff check_78251c3ff5b0_18 e
example : tests check_78251c3ff5b0_18 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第六条（节选）　从事制造、修理计量器具的单位和个人，应当依法取得《制造计量器具许可证》、《修理计量器具许可证》。
并列主体的行为义务
-/
def check_0e9ac936dafa_6 : Rule :=
  ⟨"从事制造、修理计量器具的单位和个人，", [.unit, .individual], .duty, "依法取得《制造计量器具许可证》、《修理计量器具许可证》"⟩
theorem rule_0e9ac936dafa_6 (e : Evidence) :
    assess check_0e9ac936dafa_6 e = judge check_0e9ac936dafa_6.mode .yes ↔ e.applied check_0e9ac936dafa_6.context = .yes ∧
      (∃ c ∈ check_0e9ac936dafa_6.categories, e.identity c = .yes) ∧ e.observed check_0e9ac936dafa_6.action = .yes :=
  observed_iff check_0e9ac936dafa_6 e
example : tests check_0e9ac936dafa_6 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第十五条（节选）　任何单位和个人不得伪造、盗用、倒卖计量检定合格印、证。
并列主体的禁止行为
-/
def check_0e9ac936dafa_15 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "伪造、盗用、倒卖计量检定合格印、证"⟩
theorem rule_0e9ac936dafa_15 (e : Evidence) :
    assess check_0e9ac936dafa_15 e = judge check_0e9ac936dafa_15.mode .yes ↔ e.applied check_0e9ac936dafa_15.context = .yes ∧
      (∃ c ∈ check_0e9ac936dafa_15.categories, e.identity c = .yes) ∧ e.observed check_0e9ac936dafa_15.action = .yes :=
  observed_iff check_0e9ac936dafa_15 e
example : tests check_0e9ac936dafa_15 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二十二条（节选）　任何单位或者个人不得使用异物增大商品的量值。
并列主体的禁止行为
-/
def check_0e9ac936dafa_22 : Rule :=
  ⟨"任何单位或者个人", [.unit, .individual], .ban, "使用异物增大商品的量值"⟩
theorem rule_0e9ac936dafa_22 (e : Evidence) :
    assess check_0e9ac936dafa_22 e = judge check_0e9ac936dafa_22.mode .yes ↔ e.applied check_0e9ac936dafa_22.context = .yes ∧
      (∃ c ∈ check_0e9ac936dafa_22.categories, e.identity c = .yes) ∧ e.observed check_0e9ac936dafa_22.action = .yes :=
  observed_iff check_0e9ac936dafa_22 e
example : tests check_0e9ac936dafa_22 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十六条（节选）　从事地震安全性评价的单位和个人应当按照国家有关标准进行地震安全性评价，并对地震安全性评价工作和报告质量负责，实行建设工程地震安全性评价质量终身负责制。
并列主体的行为义务
-/
def check_1bc0869c33b6_26 : Rule :=
  ⟨"从事地震安全性评价的单位和个人", [.unit, .individual], .duty, "按照国家有关标准进行地震安全性评价，并对地震安全性评价工作和报告质量负责，实行建设工程地震安全性评价质量终身负责制"⟩
theorem rule_1bc0869c33b6_26 (e : Evidence) :
    assess check_1bc0869c33b6_26 e = judge check_1bc0869c33b6_26.mode .yes ↔ e.applied check_1bc0869c33b6_26.context = .yes ∧
      (∃ c ∈ check_1bc0869c33b6_26.categories, e.identity c = .yes) ∧ e.observed check_1bc0869c33b6_26.action = .yes :=
  observed_iff check_1bc0869c33b6_26 e
example : tests check_1bc0869c33b6_26 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十六条（节选）　任何单位和个人应当服从人民政府抗震救灾指挥机构发布的决定和命令。
并列主体的行为义务
-/
def check_1bc0869c33b6_36 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .duty, "服从人民政府抗震救灾指挥机构发布的决定和命令"⟩
theorem rule_1bc0869c33b6_36 (e : Evidence) :
    assess check_1bc0869c33b6_36 e = judge check_1bc0869c33b6_36.mode .yes ↔ e.applied check_1bc0869c33b6_36.context = .yes ∧
      (∃ c ∈ check_1bc0869c33b6_36.categories, e.identity c = .yes) ∧ e.observed check_1bc0869c33b6_36.action = .yes :=
  observed_iff check_1bc0869c33b6_36 e
example : tests check_1bc0869c33b6_36 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第八条（节选）　任何单位和个人不得侵占、买卖或者以其他形式非法转让风景名胜资源。
并列主体的禁止行为
-/
def check_ad85c9b891b0_8 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "侵占、买卖或者以其他形式非法转让风景名胜资源"⟩
theorem rule_ad85c9b891b0_8 (e : Evidence) :
    assess check_ad85c9b891b0_8 e = judge check_ad85c9b891b0_8.mode .yes ↔ e.applied check_ad85c9b891b0_8.context = .yes ∧
      (∃ c ∈ check_ad85c9b891b0_8.categories, e.identity c = .yes) ∧ e.observed check_ad85c9b891b0_8.action = .yes :=
  observed_iff check_ad85c9b891b0_8 e
example : tests check_ad85c9b891b0_8 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十条（节选）　任何单位和个人不得擅自改变经批准生效的风景名胜区规划。
并列主体的禁止行为
-/
def check_ad85c9b891b0_20 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "擅自改变经批准生效的风景名胜区规划"⟩
theorem rule_ad85c9b891b0_20 (e : Evidence) :
    assess check_ad85c9b891b0_20 e = judge check_ad85c9b891b0_20.mode .yes ↔ e.applied check_ad85c9b891b0_20.context = .yes ∧
      (∃ c ∈ check_ad85c9b891b0_20.categories, e.identity c = .yes) ∧ e.observed check_ad85c9b891b0_20.action = .yes :=
  observed_iff check_ad85c9b891b0_20 e
example : tests check_ad85c9b891b0_20 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

end LocalLaw.Supplement
