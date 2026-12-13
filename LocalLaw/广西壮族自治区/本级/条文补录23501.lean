import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十四条（节选）　县级以上人民政府公安机关应当对警务辅助人员进行岗前培训、年度培训和专项培训，开展思想政治、职业道德、法律知识、业务技能、安全防护、纪律作风等教育，提高警务辅助人员的职业素养和专业水平。
同一事项的主体范围与履行义务
-/
def check_0725ff15442c_24 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "县级以上人民政府公安机关", "", "对警务辅助人员进行岗前培训、年度培训和专项培训，开展思想政治、职业道德、法律知识、业务技能、安全防护、纪律作风等教育，提高警务辅助人员的职业素养和专业水平", .duty⟩
theorem rule_0725ff15442c_24 (e : Evidence) :
    review check_0725ff15442c_24 e = outcome check_0725ff15442c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0725ff15442c_24.context = .yes ∧ e.party check_0725ff15442c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0725ff15442c_24.action = .yes ∧ qualification check_0725ff15442c_24 e = .yes :=
  review_iff check_0725ff15442c_24 e
example : tests check_0725ff15442c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十二条（节选）　公共数据应当以共享为原则，不共享为例外。
同一事项的主体范围与履行义务
-/
def check_78b8edc354ce_32 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "公共数据", "", "以共享为原则，不共享为例外", .duty⟩
theorem rule_78b8edc354ce_32 (e : Evidence) :
    review check_78b8edc354ce_32 e = outcome check_78b8edc354ce_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_78b8edc354ce_32.context = .yes ∧ e.party check_78b8edc354ce_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78b8edc354ce_32.action = .yes ∧ qualification check_78b8edc354ce_32 e = .yes :=
  review_iff check_78b8edc354ce_32 e
example : tests check_78b8edc354ce_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十三条（节选）　建筑物的建设、使用单位或者受委托管理的物业服务人应当在建筑物的安全出口、疏散通道、消防车通道和消防设施的醒目位置，设置符合标准的消防安全标识，提示安全疏散的注意事项和消防设施的使用方法。
同一事项的主体范围与履行义务
-/
def check_c72ecc48ed37_23 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "建筑物的建设、使用单位或者受委托管理的物业服务人", "", "在建筑物的安全出口、疏散通道、消防车通道和消防设施的醒目位置，设置符合标准的消防安全标识，提示安全疏散的注意事项和消防设施的使用方法", .duty⟩
theorem rule_c72ecc48ed37_23 (e : Evidence) :
    review check_c72ecc48ed37_23 e = outcome check_c72ecc48ed37_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c72ecc48ed37_23.context = .yes ∧ e.party check_c72ecc48ed37_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c72ecc48ed37_23.action = .yes ∧ qualification check_c72ecc48ed37_23 e = .yes :=
  review_iff check_c72ecc48ed37_23 e
example : tests check_c72ecc48ed37_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6102e1235b7
原文节选
第十七条（节选）　（二）不得利用不符合养殖用水标准的水体进行养殖生产；
同一事项的主体范围与禁止行为
-/
def check_c58b2087891c_17 : Rule :=
  ⟨"（二）", "依原条核实的行为主体或事项", "", "利用不符合养殖用水标准的水体进行养殖生产", .ban⟩
theorem rule_c58b2087891c_17 (e : Evidence) :
    review check_c58b2087891c_17 e = outcome check_c58b2087891c_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c58b2087891c_17.context = .yes ∧ e.party check_c58b2087891c_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c58b2087891c_17.action = .yes ∧ qualification check_c58b2087891c_17 e = .yes :=
  review_iff check_c58b2087891c_17 e
example : tests check_c58b2087891c_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e273a12161
原文节选
第三十五条（节选）　（二）调集应急救援所需物资、设备、工具，准备应急设施和避难场所，并确保其处于良好状态、随时可以投入正常使用；
同一事项的主体范围与选择办理
-/
def check_1f21668d2bba_35 : Rule :=
  ⟨"（二）调集应急救援所需物资、设备、工具，准备应急设施和避难场所，并确保其处于良好状态、随时", "依原条核实的行为主体或事项", "", "投入正常使用", .choice⟩
theorem rule_1f21668d2bba_35 (e : Evidence) :
    review check_1f21668d2bba_35 e = outcome check_1f21668d2bba_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f21668d2bba_35.context = .yes ∧ e.party check_1f21668d2bba_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f21668d2bba_35.action = .yes ∧ qualification check_1f21668d2bba_35 e = .yes :=
  review_iff check_1f21668d2bba_35 e
example : tests check_1f21668d2bba_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979ac269de6952
原文节选
第二十五条（节选）　律师事务所、基层法律服务所应当自收到指派通知之日起一日内，安排符合条件的律师、基层法律服务工作者承办案件，并告知作出指派的法律援助机构。
同一事项的主体范围与履行义务
-/
def check_0418f6275e43_25 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "律师事务所、基层法律服务所", "", "自收到指派通知之日起一日内，安排符合条件的律师、基层法律服务工作者承办案件，并告知作出指派的法律援助机构", .duty⟩
theorem rule_0418f6275e43_25 (e : Evidence) :
    review check_0418f6275e43_25 e = outcome check_0418f6275e43_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_0418f6275e43_25.context = .yes ∧ e.party check_0418f6275e43_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0418f6275e43_25.action = .yes ∧ qualification check_0418f6275e43_25 e = .yes :=
  review_iff check_0418f6275e43_25 e
example : tests check_0418f6275e43_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a443d692b019c
原文节选
第十条（节选）　（六）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即告知使用管理单位,停止生产、及时主动召回，并向特种设备安全监督管理部门报告。
同一事项的主体范围与履行义务
-/
def check_aa9480b84d91_10 : Rule :=
  ⟨"（六）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的", "依原条核实的行为主体或事项", "立即", "告知使用管理单位,停止生产、及时主动召回，并向特种设备安全监督管理部门报告", .duty⟩
theorem rule_aa9480b84d91_10 (e : Evidence) :
    review check_aa9480b84d91_10 e = outcome check_aa9480b84d91_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa9480b84d91_10.context = .yes ∧ e.party check_aa9480b84d91_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa9480b84d91_10.action = .yes ∧ qualification check_aa9480b84d91_10 e = .yes :=
  review_iff check_aa9480b84d91_10 e
example : tests check_aa9480b84d91_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十一条（节选）　人工繁育自治区重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的，应当向县级人民政府野生动物保护主管部门备案。
同一事项的主体范围与履行义务
-/
def check_f0b12360e673_21 : Rule :=
  ⟨"人工繁育自治区重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物的", "依原条核实的行为主体或事项", "", "向县级人民政府野生动物保护主管部门备案", .duty⟩
theorem rule_f0b12360e673_21 (e : Evidence) :
    review check_f0b12360e673_21 e = outcome check_f0b12360e673_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_21.context = .yes ∧ e.party check_f0b12360e673_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_21.action = .yes ∧ qualification check_f0b12360e673_21 e = .yes :=
  review_iff check_f0b12360e673_21 e
example : tests check_f0b12360e673_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a8db40b612154
原文节选
第二十二条（节选）　对列入名录的野生动物及其制品，可以凭人工繁育备案，按照自治区人民政府野生动物保护主管部门或者其授权的部门核验的年度生产数量直接取得专用标识，凭专用标识出售和利用，保证可追溯。
同一事项的主体范围与选择办理
-/
def check_f0b12360e673_22 : Rule :=
  ⟨"对列入名录的野生动物及其制品", "依原条核实的行为主体或事项", "", "凭人工繁育备案，按照自治区人民政府野生动物保护主管部门或者其授权的部门核验的年度生产数量直接取得专用标识，凭专用标识出售和利用，保证可追溯", .choice⟩
theorem rule_f0b12360e673_22 (e : Evidence) :
    review check_f0b12360e673_22 e = outcome check_f0b12360e673_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0b12360e673_22.context = .yes ∧ e.party check_f0b12360e673_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0b12360e673_22.action = .yes ∧ qualification check_f0b12360e673_22 e = .yes :=
  review_iff check_f0b12360e673_22 e
example : tests check_f0b12360e673_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十三条（节选）　地震灾区县级以上人民政府抗震救灾指挥机构应当部署并保障地震灾害紧急救援队伍、医疗救治队伍、志愿者以及其他救援力量开展紧急救援活动。
同一事项的主体范围与履行义务
-/
def check_1bc0869c33b6_43 : Rule :=
  ⟨"依原条确定的共同前提与适用范围", "地震灾区县级以上人民政府抗震救灾指挥机构", "", "部署并保障地震灾害紧急救援队伍、医疗救治队伍、志愿者以及其他救援力量开展紧急救援活动", .duty⟩
theorem rule_1bc0869c33b6_43 (e : Evidence) :
    review check_1bc0869c33b6_43 e = outcome check_1bc0869c33b6_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_43.context = .yes ∧ e.party check_1bc0869c33b6_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_43.action = .yes ∧ qualification check_1bc0869c33b6_43 e = .yes :=
  review_iff check_1bc0869c33b6_43 e
example : tests check_1bc0869c33b6_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
