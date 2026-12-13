import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第十八条（节选）　常务委员会会议应当运用现代信息技术，推进会议文件资料电子化，并可以采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。
同句分段核对义务与可选行为
-/
def check_f49b044c4245_18 : Rule :=
  ⟨⟨"常务委员会会议", .duty, "运用现代信息技术，推进会议文件资料电子化"⟩, ⟨"并", .option, "采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务"⟩⟩
theorem rule_f49b044c4245_18 (a b : Evidence) :
    review check_f49b044c4245_18 a b =
      (interpret check_f49b044c4245_18.first.mode .yes, interpret check_f49b044c4245_18.second.mode .yes) ↔
      (a.applies check_f49b044c4245_18.first = .yes ∧ a.occurrence check_f49b044c4245_18.first = .yes) ∧
      (b.applies check_f49b044c4245_18.second = .yes ∧ b.occurrence check_f49b044c4245_18.second = .yes) :=
  review_iff check_f49b044c4245_18 a b
example : tests check_f49b044c4245_18 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十四条（节选）　常务委员会讨论自治州行政区域内有关工作的重大事项和项目，可以作出决定或者决议，也可以将有关意见、建议由常务委员会办事机构送交有关部门或者单位研究办理。
同句分段核对可选行为与可选行为
-/
def check_f49b044c4245_34 : Rule :=
  ⟨⟨"常务委员会讨论自治州行政区域内有关工作的重大事项和项目，", .option, "作出决定或者决议"⟩, ⟨"也", .option, "将有关意见、建议由常务委员会办事机构送交有关部门或者单位研究办理"⟩⟩
theorem rule_f49b044c4245_34 (a b : Evidence) :
    review check_f49b044c4245_34 a b =
      (interpret check_f49b044c4245_34.first.mode .yes, interpret check_f49b044c4245_34.second.mode .yes) ↔
      (a.applies check_f49b044c4245_34.first = .yes ∧ a.occurrence check_f49b044c4245_34.first = .yes) ∧
      (b.applies check_f49b044c4245_34.second = .yes ∧ b.occurrence check_f49b044c4245_34.second = .yes) :=
  review_iff check_f49b044c4245_34 a b
example : tests check_f49b044c4245_34 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第三十五条（节选）　询问可以口头提出，也可以书面提出。
同句分段核对可选行为与可选行为
-/
def check_f49b044c4245_35 : Rule :=
  ⟨⟨"询问", .option, "口头提出"⟩, ⟨"也", .option, "书面提出"⟩⟩
theorem rule_f49b044c4245_35 (a b : Evidence) :
    review check_f49b044c4245_35 a b =
      (interpret check_f49b044c4245_35.first.mode .yes, interpret check_f49b044c4245_35.second.mode .yes) ↔
      (a.applies check_f49b044c4245_35.first = .yes ∧ a.occurrence check_f49b044c4245_35.first = .yes) ∧
      (b.applies check_f49b044c4245_35.second = .yes ∧ b.occurrence check_f49b044c4245_35.second = .yes) :=
  review_iff check_f49b044c4245_35 a b
example : tests check_f49b044c4245_35 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91
原文节选
第四十三条（节选）　在自治州人民代表大会闭会期间，常务委员会可以接受自治州人民代表大会选举的自治区人民代表大会代表提出的辞职请求，可以补选出缺的自治州出席自治区人民代表大会的代表。
同句分段核对可选行为与可选行为
-/
def check_f49b044c4245_43 : Rule :=
  ⟨⟨"在自治州人民代表大会闭会期间，常务委员会", .option, "接受自治州人民代表大会选举的自治区人民代表大会代表提出的辞职请求"⟩, ⟨"", .option, "补选出缺的自治州出席自治区人民代表大会的代表"⟩⟩
theorem rule_f49b044c4245_43 (a b : Evidence) :
    review check_f49b044c4245_43 a b =
      (interpret check_f49b044c4245_43.first.mode .yes, interpret check_f49b044c4245_43.second.mode .yes) ↔
      (a.applies check_f49b044c4245_43.first = .yes ∧ a.occurrence check_f49b044c4245_43.first = .yes) ∧
      (b.applies check_f49b044c4245_43.second = .yes ∧ b.occurrence check_f49b044c4245_43.second = .yes) :=
  review_iff check_f49b044c4245_43 a b
example : tests check_f49b044c4245_43 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第二十八条（节选）　污水处理设施应当规范运营，不得擅自关停。
同句分段核对义务与禁止
-/
def check_eb6ce32262eb_28 : Rule :=
  ⟨⟨"污水处理设施", .duty, "规范运营"⟩, ⟨"", .ban, "擅自关停"⟩⟩
theorem rule_eb6ce32262eb_28 (a b : Evidence) :
    review check_eb6ce32262eb_28 a b =
      (interpret check_eb6ce32262eb_28.first.mode .yes, interpret check_eb6ce32262eb_28.second.mode .yes) ↔
      (a.applies check_eb6ce32262eb_28.first = .yes ∧ a.occurrence check_eb6ce32262eb_28.first = .yes) ∧
      (b.applies check_eb6ce32262eb_28.second = .yes ∧ b.occurrence check_eb6ce32262eb_28.second = .yes) :=
  review_iff check_eb6ce32262eb_28 a b
example : tests check_eb6ce32262eb_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十六条（节选）　赛里木湖范围内的雪山、森林、草原、湿地、水系等自然资源的利用，应当采取措施保护自然生态系统，不得破坏生态环境。
同句分段核对义务与禁止
-/
def check_3f5eb158991d_26 : Rule :=
  ⟨⟨"赛里木湖范围内的雪山、森林、草原、湿地、水系等自然资源的利用，", .duty, "采取措施保护自然生态系统"⟩, ⟨"", .ban, "破坏生态环境"⟩⟩
theorem rule_3f5eb158991d_26 (a b : Evidence) :
    review check_3f5eb158991d_26 a b =
      (interpret check_3f5eb158991d_26.first.mode .yes, interpret check_3f5eb158991d_26.second.mode .yes) ↔
      (a.applies check_3f5eb158991d_26.first = .yes ∧ a.occurrence check_3f5eb158991d_26.first = .yes) ∧
      (b.applies check_3f5eb158991d_26.second = .yes ∧ b.occurrence check_3f5eb158991d_26.second = .yes) :=
  review_iff check_3f5eb158991d_26 a b
example : tests check_3f5eb158991d_26 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十七条（节选）　在赛里木湖范围内实施建设项目，应当依法进行环境影响评价；建设项目的设计、布局、造型、风格应当与周边自然环境、自然景观、历史文化、民族风情相协调。
同句分段核对义务与义务
-/
def check_3f5eb158991d_27 : Rule :=
  ⟨⟨"在赛里木湖范围内实施建设项目，", .duty, "依法进行环境影响评价"⟩, ⟨"建设项目的设计、布局、造型、风格", .duty, "与周边自然环境、自然景观、历史文化、民族风情相协调"⟩⟩
theorem rule_3f5eb158991d_27 (a b : Evidence) :
    review check_3f5eb158991d_27 a b =
      (interpret check_3f5eb158991d_27.first.mode .yes, interpret check_3f5eb158991d_27.second.mode .yes) ↔
      (a.applies check_3f5eb158991d_27.first = .yes ∧ a.occurrence check_3f5eb158991d_27.first = .yes) ∧
      (b.applies check_3f5eb158991d_27.second = .yes ∧ b.occurrence check_3f5eb158991d_27.second = .yes) :=
  review_iff check_3f5eb158991d_27 a b
example : tests check_3f5eb158991d_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《博尔塔拉蒙古自治州赛里木湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d
原文节选
第二十八条（节选）　经批准在赛里木湖范围内从事道路、水利、电力、通讯等工程作业的，应当采取措施保护自然资源、人文景观和历史文物，不得造成环境污染和破坏。
同句分段核对义务与禁止
-/
def check_3f5eb158991d_28 : Rule :=
  ⟨⟨"经批准在赛里木湖范围内从事道路、水利、电力、通讯等工程作业的，", .duty, "采取措施保护自然资源、人文景观和历史文物"⟩, ⟨"", .ban, "造成环境污染和破坏"⟩⟩
theorem rule_3f5eb158991d_28 (a b : Evidence) :
    review check_3f5eb158991d_28 a b =
      (interpret check_3f5eb158991d_28.first.mode .yes, interpret check_3f5eb158991d_28.second.mode .yes) ↔
      (a.applies check_3f5eb158991d_28.first = .yes ∧ a.occurrence check_3f5eb158991d_28.first = .yes) ∧
      (b.applies check_3f5eb158991d_28.second = .yes ∧ b.occurrence check_3f5eb158991d_28.second = .yes) :=
  review_iff check_3f5eb158991d_28 a b
example : tests check_3f5eb158991d_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第七条（节选）　博乐市人民政府应当将达勒特古城遗址保护规划中涉及的空间管控要求纳入本级国土空间规划，制定的其他相关专项规划应当与古城遗址保护规划相衔接。
同句分段核对义务与义务
-/
def check_3c7bcf4807aa_7 : Rule :=
  ⟨⟨"博乐市人民政府", .duty, "将达勒特古城遗址保护规划中涉及的空间管控要求纳入本级国土空间规划"⟩, ⟨"制定的其他相关专项规划", .duty, "与古城遗址保护规划相衔接"⟩⟩
theorem rule_3c7bcf4807aa_7 (a b : Evidence) :
    review check_3c7bcf4807aa_7 a b =
      (interpret check_3c7bcf4807aa_7.first.mode .yes, interpret check_3c7bcf4807aa_7.second.mode .yes) ↔
      (a.applies check_3c7bcf4807aa_7.first = .yes ∧ a.occurrence check_3c7bcf4807aa_7.first = .yes) ∧
      (b.applies check_3c7bcf4807aa_7.second = .yes ∧ b.occurrence check_3c7bcf4807aa_7.second = .yes) :=
  review_iff check_3c7bcf4807aa_7 a b
example : tests check_3c7bcf4807aa_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
