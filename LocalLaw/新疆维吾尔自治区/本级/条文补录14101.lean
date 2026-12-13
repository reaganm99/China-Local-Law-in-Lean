import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《新疆维吾尔自治区专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f1fd2ba5
原文节选
第十三条（节选）　被授予专利权的单位应当依照国家和自治区有关规定对职务发明创造的发明人或者设计人给予奖励；自行实施专利、许可他人实施专利或者转让专利权的，应当依法对职务发明创造的发明人或者设计人给予报酬。
同句分段核对义务与义务
-/
def check_eed0a35e25bf_13 : Rule :=
  ⟨⟨"被授予专利权的单位", .duty, "依照国家和自治区有关规定对职务发明创造的发明人或者设计人给予奖励"⟩, ⟨"自行实施专利、许可他人实施专利或者转让专利权的，", .duty, "依法对职务发明创造的发明人或者设计人给予报酬"⟩⟩
theorem rule_eed0a35e25bf_13 (a b : Evidence) :
    review check_eed0a35e25bf_13 a b =
      (interpret check_eed0a35e25bf_13.first.mode .yes, interpret check_eed0a35e25bf_13.second.mode .yes) ↔
      (a.applies check_eed0a35e25bf_13.first = .yes ∧ a.occurrence check_eed0a35e25bf_13.first = .yes) ∧
      (b.applies check_eed0a35e25bf_13.second = .yes ∧ b.occurrence check_eed0a35e25bf_13.second = .yes) :=
  review_iff check_eed0a35e25bf_13 a b
example : tests check_eed0a35e25bf_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第八条（节选）　乡、民族乡、镇人民代表大会主席、副主席不得担任国家行政机关职务；担任国家行政机关职务的，应当向本级人民代表大会辞去主席、副主席职务。
同句分段核对禁止与义务
-/
def check_6407868738d0_8 : Rule :=
  ⟨⟨"乡、民族乡、镇人民代表大会主席、副主席", .ban, "担任国家行政机关职务"⟩, ⟨"担任国家行政机关职务的，", .duty, "向本级人民代表大会辞去主席、副主席职务"⟩⟩
theorem rule_6407868738d0_8 (a b : Evidence) :
    review check_6407868738d0_8 a b =
      (interpret check_6407868738d0_8.first.mode .yes, interpret check_6407868738d0_8.second.mode .yes) ↔
      (a.applies check_6407868738d0_8.first = .yes ∧ a.occurrence check_6407868738d0_8.first = .yes) ∧
      (b.applies check_6407868738d0_8.second = .yes ∧ b.occurrence check_6407868738d0_8.second = .yes) :=
  review_iff check_6407868738d0_8 a b
example : tests check_6407868738d0_8 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十二条（节选）　经五分之一以上代表提议，可以临时召集本级人民代表大会会议；乡、民族乡、镇人民代表大会主席团根据需要召集本级人民代表大会会议，会议应当有明确的议题。
同句分段核对可选行为与义务
-/
def check_6407868738d0_12 : Rule :=
  ⟨⟨"经五分之一以上代表提议，", .option, "临时召集本级人民代表大会会议"⟩, ⟨"乡、民族乡、镇人民代表大会主席团根据需要召集本级人民代表大会会议，会议", .duty, "有明确的议题"⟩⟩
theorem rule_6407868738d0_12 (a b : Evidence) :
    review check_6407868738d0_12 a b =
      (interpret check_6407868738d0_12.first.mode .yes, interpret check_6407868738d0_12.second.mode .yes) ↔
      (a.applies check_6407868738d0_12.first = .yes ∧ a.occurrence check_6407868738d0_12.first = .yes) ∧
      (b.applies check_6407868738d0_12.second = .yes ∧ b.occurrence check_6407868738d0_12.second = .yes) :=
  review_iff check_6407868738d0_12 a b
example : tests check_6407868738d0_12 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十三条（节选）　举行会议时，可以安排全体会议、联组会议或者分组会议审议列入议程的议案和报告；对重要或者专门性问题，也可以组织代表进行专题审议。
同句分段核对可选行为与可选行为
-/
def check_6407868738d0_13 : Rule :=
  ⟨⟨"举行会议时，", .option, "安排全体会议、联组会议或者分组会议审议列入议程的议案和报告"⟩, ⟨"对重要或者专门性问题，也", .option, "组织代表进行专题审议"⟩⟩
theorem rule_6407868738d0_13 (a b : Evidence) :
    review check_6407868738d0_13 a b =
      (interpret check_6407868738d0_13.first.mode .yes, interpret check_6407868738d0_13.second.mode .yes) ↔
      (a.applies check_6407868738d0_13.first = .yes ∧ a.occurrence check_6407868738d0_13.first = .yes) ∧
      (b.applies check_6407868738d0_13.second = .yes ∧ b.occurrence check_6407868738d0_13.second = .yes) :=
  review_iff check_6407868738d0_13 a b
example : tests check_6407868738d0_13 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第十八条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法定程序另行提名、确定候选人。
同句分段核对可选行为与可选行为
-/
def check_6407868738d0_18 : Rule :=
  ⟨⟨"另行选举时，", .option, "根据在第一次投票时得票多少的顺序确定候选人"⟩, ⟨"也", .option, "依照法定程序另行提名、确定候选人"⟩⟩
theorem rule_6407868738d0_18 (a b : Evidence) :
    review check_6407868738d0_18 a b =
      (interpret check_6407868738d0_18.first.mode .yes, interpret check_6407868738d0_18.second.mode .yes) ↔
      (a.applies check_6407868738d0_18.first = .yes ∧ a.occurrence check_6407868738d0_18.first = .yes) ∧
      (b.applies check_6407868738d0_18.second = .yes ∧ b.occurrence check_6407868738d0_18.second = .yes) :=
  review_iff check_6407868738d0_18 a b
example : tests check_6407868738d0_18 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第二十条（节选）　选举国家工作人员，应当组织被选举人选在会议投票表决前同代表见面；当选后，可以进行任职表态。
同句分段核对义务与可选行为
-/
def check_6407868738d0_20 : Rule :=
  ⟨⟨"选举国家工作人员，", .duty, "组织被选举人选在会议投票表决前同代表见面"⟩, ⟨"当选后，", .option, "进行任职表态"⟩⟩
theorem rule_6407868738d0_20 (a b : Evidence) :
    review check_6407868738d0_20 a b =
      (interpret check_6407868738d0_20.first.mode .yes, interpret check_6407868738d0_20.second.mode .yes) ↔
      (a.applies check_6407868738d0_20.first = .yes ∧ a.occurrence check_6407868738d0_20.first = .yes) ∧
      (b.applies check_6407868738d0_20.second = .yes ∧ b.occurrence check_6407868738d0_20.second = .yes) :=
  review_iff check_6407868738d0_20 a b
example : tests check_6407868738d0_20 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175c1258fff75cb
原文节选
第四十五条（节选）　乡、民族乡、镇人民代表大会主席团在每届任期内，应当对本级人大代表进行培训；在开展执法检查、视察调研等活动前，应当对代表有针对性培训。
同句分段核对义务与义务
-/
def check_6407868738d0_45 : Rule :=
  ⟨⟨"乡、民族乡、镇人民代表大会主席团在每届任期内，", .duty, "对本级人大代表进行培训"⟩, ⟨"在开展执法检查、视察调研等活动前，", .duty, "对代表有针对性培训"⟩⟩
theorem rule_6407868738d0_45 (a b : Evidence) :
    review check_6407868738d0_45 a b =
      (interpret check_6407868738d0_45.first.mode .yes, interpret check_6407868738d0_45.second.mode .yes) ↔
      (a.applies check_6407868738d0_45.first = .yes ∧ a.occurrence check_6407868738d0_45.first = .yes) ∧
      (b.applies check_6407868738d0_45.second = .yes ∧ b.occurrence check_6407868738d0_45.second = .yes) :=
  review_iff check_6407868738d0_45 a b
example : tests check_6407868738d0_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017297f1597c115b
原文节选
第十九条（节选）　采购人员不得采购本条例第十六条所列的产品，订立合同时应当有明确的质量标准、验收细则等内容。
同句分段核对禁止与义务
-/
def check_8cdc854803cc_19 : Rule :=
  ⟨⟨"采购人员", .ban, "采购本条例第十六条所列的产品"⟩, ⟨"订立合同时", .duty, "有明确的质量标准、验收细则等内容"⟩⟩
theorem rule_8cdc854803cc_19 (a b : Evidence) :
    review check_8cdc854803cc_19 a b =
      (interpret check_8cdc854803cc_19.first.mode .yes, interpret check_8cdc854803cc_19.second.mode .yes) ↔
      (a.applies check_8cdc854803cc_19.first = .yes ∧ a.occurrence check_8cdc854803cc_19.first = .yes) ∧
      (b.applies check_8cdc854803cc_19.second = .yes ∧ b.occurrence check_8cdc854803cc_19.second = .yes) :=
  review_iff check_8cdc854803cc_19 a b
example : tests check_8cdc854803cc_19 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第八条（节选）　代表建议可以由代表一人提出，也可以由代表联名提出。
同句分段核对可选行为与可选行为
-/
def check_2f7eb99c2b52_8 : Rule :=
  ⟨⟨"代表建议", .option, "由代表一人提出"⟩, ⟨"也", .option, "由代表联名提出"⟩⟩
theorem rule_2f7eb99c2b52_8 (a b : Evidence) :
    review check_2f7eb99c2b52_8 a b =
      (interpret check_2f7eb99c2b52_8.first.mode .yes, interpret check_2f7eb99c2b52_8.second.mode .yes) ↔
      (a.applies check_2f7eb99c2b52_8.first = .yes ∧ a.occurrence check_2f7eb99c2b52_8.first = .yes) ∧
      (b.applies check_2f7eb99c2b52_8.second = .yes ∧ b.occurrence check_2f7eb99c2b52_8.second = .yes) :=
  review_iff check_2f7eb99c2b52_8 a b
example : tests check_2f7eb99c2b52_8 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表建议、批评和意见办理规则》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b662f4a774bda
原文节选
第十六条（节选）　代表建议需由两个或者两个以上承办单位共同办理的，主办单位应当主动与协办单位协商，协办单位应当积极配合。
同句分段核对义务与义务
-/
def check_2f7eb99c2b52_16 : Rule :=
  ⟨⟨"代表建议需由两个或者两个以上承办单位共同办理的，主办单位", .duty, "主动与协办单位协商"⟩, ⟨"协办单位", .duty, "积极配合"⟩⟩
theorem rule_2f7eb99c2b52_16 (a b : Evidence) :
    review check_2f7eb99c2b52_16 a b =
      (interpret check_2f7eb99c2b52_16.first.mode .yes, interpret check_2f7eb99c2b52_16.second.mode .yes) ↔
      (a.applies check_2f7eb99c2b52_16.first = .yes ∧ a.occurrence check_2f7eb99c2b52_16.first = .yes) ∧
      (b.applies check_2f7eb99c2b52_16.second = .yes ∧ b.occurrence check_2f7eb99c2b52_16.second = .yes) :=
  review_iff check_2f7eb99c2b52_16 a b
example : tests check_2f7eb99c2b52_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016812bcb38201aa
原文节选
第十九条（节选）　对于切实可行的代表议案，应当建议列入自治区人民代表大会会议议程或者其常务委员会会议议程；对于暂时不能列入会议议程的议案，可以建议列入自治区人民代表大会常务委员会的立法规划或者相关工作计划。
同句分段核对义务与可选行为
-/
def check_3f47d77c3759_19 : Rule :=
  ⟨⟨"对于切实可行的代表议案，", .duty, "建议列入自治区人民代表大会会议议程或者其常务委员会会议议程"⟩, ⟨"对于暂时不能列入会议议程的议案，", .option, "建议列入自治区人民代表大会常务委员会的立法规划或者相关工作计划"⟩⟩
theorem rule_3f47d77c3759_19 (a b : Evidence) :
    review check_3f47d77c3759_19 a b =
      (interpret check_3f47d77c3759_19.first.mode .yes, interpret check_3f47d77c3759_19.second.mode .yes) ↔
      (a.applies check_3f47d77c3759_19.first = .yes ∧ a.occurrence check_3f47d77c3759_19.first = .yes) ∧
      (b.applies check_3f47d77c3759_19.second = .yes ∧ b.occurrence check_3f47d77c3759_19.second = .yes) :=
  review_iff check_3f47d77c3759_19 a b
example : tests check_3f47d77c3759_19 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十四条（节选）　常务委员会讨论自治区行政区域内有关工作的重大事项和项目，可以作出决定或者决议，也可以将有关意见、建议由常务委员会办事机构送交有关部门或者单位研究办理。
同句分段核对可选行为与可选行为
-/
def check_f9fdba8a2601_34 : Rule :=
  ⟨⟨"常务委员会讨论自治区行政区域内有关工作的重大事项和项目，", .option, "作出决定或者决议"⟩, ⟨"也", .option, "将有关意见、建议由常务委员会办事机构送交有关部门或者单位研究办理"⟩⟩
theorem rule_f9fdba8a2601_34 (a b : Evidence) :
    review check_f9fdba8a2601_34 a b =
      (interpret check_f9fdba8a2601_34.first.mode .yes, interpret check_f9fdba8a2601_34.second.mode .yes) ↔
      (a.applies check_f9fdba8a2601_34.first = .yes ∧ a.occurrence check_f9fdba8a2601_34.first = .yes) ∧
      (b.applies check_f9fdba8a2601_34.second = .yes ∧ b.occurrence check_f9fdba8a2601_34.second = .yes) :=
  review_iff check_f9fdba8a2601_34 a b
example : tests check_f9fdba8a2601_34 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第三十五条（节选）　询问可以口头提出，也可以书面提出。
同句分段核对可选行为与可选行为
-/
def check_f9fdba8a2601_35 : Rule :=
  ⟨⟨"询问", .option, "口头提出"⟩, ⟨"也", .option, "书面提出"⟩⟩
theorem rule_f9fdba8a2601_35 (a b : Evidence) :
    review check_f9fdba8a2601_35 a b =
      (interpret check_f9fdba8a2601_35.first.mode .yes, interpret check_f9fdba8a2601_35.second.mode .yes) ↔
      (a.applies check_f9fdba8a2601_35.first = .yes ∧ a.occurrence check_f9fdba8a2601_35.first = .yes) ∧
      (b.applies check_f9fdba8a2601_35.second = .yes ∧ b.occurrence check_f9fdba8a2601_35.second = .yes) :=
  review_iff check_f9fdba8a2601_35 a b
example : tests check_f9fdba8a2601_35 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十三条（节选）　在自治区人民代表大会闭会期间，常务委员会可以接受自治区人民代表大会选举的全国人民代表大会代表提出的辞职请求，可以补选出缺的自治区出席全国人民代表大会的代表。
同句分段核对可选行为与可选行为
-/
def check_f9fdba8a2601_43 : Rule :=
  ⟨⟨"在自治区人民代表大会闭会期间，常务委员会", .option, "接受自治区人民代表大会选举的全国人民代表大会代表提出的辞职请求"⟩, ⟨"", .option, "补选出缺的自治区出席全国人民代表大会的代表"⟩⟩
theorem rule_f9fdba8a2601_43 (a b : Evidence) :
    review check_f9fdba8a2601_43 a b =
      (interpret check_f9fdba8a2601_43.first.mode .yes, interpret check_f9fdba8a2601_43.second.mode .yes) ↔
      (a.applies check_f9fdba8a2601_43.first = .yes ∧ a.occurrence check_f9fdba8a2601_43.first = .yes) ∧
      (b.applies check_f9fdba8a2601_43.second = .yes ∧ b.occurrence check_f9fdba8a2601_43.second = .yes) :=
  review_iff check_f9fdba8a2601_43 a b
example : tests check_f9fdba8a2601_43 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186113af40c4d6f
原文节选
第四十四条（节选）　会议简报可以为纸质版，也可以为电子版。
同句分段核对可选行为与可选行为
-/
def check_f9fdba8a2601_44 : Rule :=
  ⟨⟨"会议简报", .option, "为纸质版"⟩, ⟨"也", .option, "为电子版"⟩⟩
theorem rule_f9fdba8a2601_44 (a b : Evidence) :
    review check_f9fdba8a2601_44 a b =
      (interpret check_f9fdba8a2601_44.first.mode .yes, interpret check_f9fdba8a2601_44.second.mode .yes) ↔
      (a.applies check_f9fdba8a2601_44.first = .yes ∧ a.occurrence check_f9fdba8a2601_44.first = .yes) ∧
      (b.applies check_f9fdba8a2601_44.second = .yes ∧ b.occurrence check_f9fdba8a2601_44.second = .yes) :=
  review_iff check_f9fdba8a2601_44 a b
example : tests check_f9fdba8a2601_44 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第十五条（节选）　村（社区）人民调解委员会委员应当依法由村民会议或者村民代表会议、居民会议或者居民代表会议推选产生，可以由村民委员会、居民委员会成员兼任。
同句分段核对义务与可选行为
-/
def check_9d83558788e6_15 : Rule :=
  ⟨⟨"村（社区）人民调解委员会委员", .duty, "依法由村民会议或者村民代表会议、居民会议或者居民代表会议推选产生"⟩, ⟨"", .option, "由村民委员会、居民委员会成员兼任"⟩⟩
theorem rule_9d83558788e6_15 (a b : Evidence) :
    review check_9d83558788e6_15 a b =
      (interpret check_9d83558788e6_15.first.mode .yes, interpret check_9d83558788e6_15.second.mode .yes) ↔
      (a.applies check_9d83558788e6_15.first = .yes ∧ a.occurrence check_9d83558788e6_15.first = .yes) ∧
      (b.applies check_9d83558788e6_15.second = .yes ∧ b.occurrence check_9d83558788e6_15.second = .yes) :=
  review_iff check_9d83558788e6_15 a b
example : tests check_9d83558788e6_15 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第四十二条（节选）　公民、法人或者其他组织对人民调解委员会或者人民调解活动提出意见、建议、咨询和投诉，可以向该人民调解委员会、人民调解委员会设立单位或者设立组织提出，也可以向该人民调解委员会所在地司法行政部门提出。
同句分段核对可选行为与可选行为
-/
def check_9d83558788e6_42 : Rule :=
  ⟨⟨"公民、法人或者其他组织对人民调解委员会或者人民调解活动提出意见、建议、咨询和投诉，", .option, "向该人民调解委员会、人民调解委员会设立单位或者设立组织提出"⟩, ⟨"也", .option, "向该人民调解委员会所在地司法行政部门提出"⟩⟩
theorem rule_9d83558788e6_42 (a b : Evidence) :
    review check_9d83558788e6_42 a b =
      (interpret check_9d83558788e6_42.first.mode .yes, interpret check_9d83558788e6_42.second.mode .yes) ↔
      (a.applies check_9d83558788e6_42.first = .yes ∧ a.occurrence check_9d83558788e6_42.first = .yes) ∧
      (b.applies check_9d83558788e6_42.second = .yes ∧ b.occurrence check_9d83558788e6_42.second = .yes) :=
  review_iff check_9d83558788e6_42 a b
example : tests check_9d83558788e6_42 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第二十五条（节选）　经营主体有权自主选择中介服务机构，行政机关不得为经营主体指定或者变相指定中介服务机构。
同句分段核对权利与禁止
-/
def check_a23cba3fdac8_25 : Rule :=
  ⟨⟨"经营主体", .right, "自主选择中介服务机构"⟩, ⟨"行政机关", .ban, "为经营主体指定或者变相指定中介服务机构"⟩⟩
theorem rule_a23cba3fdac8_25 (a b : Evidence) :
    review check_a23cba3fdac8_25 a b =
      (interpret check_a23cba3fdac8_25.first.mode .yes, interpret check_a23cba3fdac8_25.second.mode .yes) ↔
      (a.applies check_a23cba3fdac8_25.first = .yes ∧ a.occurrence check_a23cba3fdac8_25.first = .yes) ∧
      (b.applies check_a23cba3fdac8_25.second = .yes ∧ b.occurrence check_a23cba3fdac8_25.second = .yes) :=
  review_iff check_a23cba3fdac8_25 a b
example : tests check_a23cba3fdac8_25 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第三十五条（节选）　在授信中不得设置不合理条件，不得对民营企业、中小微企业设置歧视性要求。
同句分段核对禁止与禁止
-/
def check_a23cba3fdac8_35 : Rule :=
  ⟨⟨"在授信中", .ban, "设置不合理条件"⟩, ⟨"", .ban, "对民营企业、中小微企业设置歧视性要求"⟩⟩
theorem rule_a23cba3fdac8_35 (a b : Evidence) :
    review check_a23cba3fdac8_35 a b =
      (interpret check_a23cba3fdac8_35.first.mode .yes, interpret check_a23cba3fdac8_35.second.mode .yes) ↔
      (a.applies check_a23cba3fdac8_35.first = .yes ∧ a.occurrence check_a23cba3fdac8_35.first = .yes) ∧
      (b.applies check_a23cba3fdac8_35.second = .yes ∧ b.occurrence check_a23cba3fdac8_35.second = .yes) :=
  review_iff check_a23cba3fdac8_35 a b
example : tests check_a23cba3fdac8_35 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a689433e6488
原文节选
第四十九条（节选）　涉及经营主体的政策施行后应当保持合理的稳定性，非必要不得随意调整。
同句分段核对义务与禁止
-/
def check_a23cba3fdac8_49 : Rule :=
  ⟨⟨"涉及经营主体的政策施行后", .duty, "保持合理的稳定性"⟩, ⟨"非必要", .ban, "随意调整"⟩⟩
theorem rule_a23cba3fdac8_49 (a b : Evidence) :
    review check_a23cba3fdac8_49 a b =
      (interpret check_a23cba3fdac8_49.first.mode .yes, interpret check_a23cba3fdac8_49.second.mode .yes) ↔
      (a.applies check_a23cba3fdac8_49.first = .yes ∧ a.occurrence check_a23cba3fdac8_49.first = .yes) ∧
      (b.applies check_a23cba3fdac8_49.second = .yes ∧ b.occurrence check_a23cba3fdac8_49.second = .yes) :=
  review_iff check_a23cba3fdac8_49 a b
example : tests check_a23cba3fdac8_49 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十六条（节选）　任何单位和个人不得侵占、破坏公共体育设施，不得擅自改变公共体育设施的使用性质。
同句分段核对禁止与禁止
-/
def check_bd907d978046_36 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "侵占、破坏公共体育设施"⟩, ⟨"", .ban, "擅自改变公共体育设施的使用性质"⟩⟩
theorem rule_bd907d978046_36 (a b : Evidence) :
    review check_bd907d978046_36 a b =
      (interpret check_bd907d978046_36.first.mode .yes, interpret check_bd907d978046_36.second.mode .yes) ↔
      (a.applies check_bd907d978046_36.first = .yes ∧ a.occurrence check_bd907d978046_36.first = .yes) ∧
      (b.applies check_bd907d978046_36.second = .yes ∧ b.occurrence check_bd907d978046_36.second = .yes) :=
  review_iff check_bd907d978046_36 a b
example : tests check_bd907d978046_36 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c74675ff82281
原文节选
第十一条（节选）　行政机关应当按照办事指南的规定办理政务服务事项，不得对群众和企业提出办事指南规定以外的要求。
同句分段核对义务与禁止
-/
def check_cd4ddf46377b_11 : Rule :=
  ⟨⟨"行政机关", .duty, "按照办事指南的规定办理政务服务事项"⟩, ⟨"", .ban, "对群众和企业提出办事指南规定以外的要求"⟩⟩
theorem rule_cd4ddf46377b_11 (a b : Evidence) :
    review check_cd4ddf46377b_11 a b =
      (interpret check_cd4ddf46377b_11.first.mode .yes, interpret check_cd4ddf46377b_11.second.mode .yes) ↔
      (a.applies check_cd4ddf46377b_11.first = .yes ∧ a.occurrence check_cd4ddf46377b_11.first = .yes) ∧
      (b.applies check_cd4ddf46377b_11.second = .yes ∧ b.occurrence check_cd4ddf46377b_11.second = .yes) :=
  review_iff check_cd4ddf46377b_11 a b
example : tests check_cd4ddf46377b_11 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第二十条（节选）　行政机关和公共服务组织应当根据资源共享原则和信息交换制度向本级政务信息交换平台提供有关信息；涉及公共管理、重大政策和与公民利益密切相关的政务信息，应当依法及时发布、更新。
同句分段核对义务与义务
-/
def check_1ac8ba9c4060_20 : Rule :=
  ⟨⟨"行政机关和公共服务组织", .duty, "根据资源共享原则和信息交换制度向本级政务信息交换平台提供有关信息"⟩, ⟨"涉及公共管理、重大政策和与公民利益密切相关的政务信息，", .duty, "依法及时发布、更新"⟩⟩
theorem rule_1ac8ba9c4060_20 (a b : Evidence) :
    review check_1ac8ba9c4060_20 a b =
      (interpret check_1ac8ba9c4060_20.first.mode .yes, interpret check_1ac8ba9c4060_20.second.mode .yes) ↔
      (a.applies check_1ac8ba9c4060_20.first = .yes ∧ a.occurrence check_1ac8ba9c4060_20.first = .yes) ∧
      (b.applies check_1ac8ba9c4060_20.second = .yes ∧ b.occurrence check_1ac8ba9c4060_20.second = .yes) :=
  review_iff check_1ac8ba9c4060_20 a b
example : tests check_1ac8ba9c4060_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第四条（节选）　各级机关、单位应当设立信访接待场所或者联合接访场所，村民委员会、居民委员会应当设立信访调解室。
同句分段核对义务与义务
-/
def check_8e0f9d24a332_4 : Rule :=
  ⟨⟨"各级机关、单位", .duty, "设立信访接待场所或者联合接访场所"⟩, ⟨"村民委员会、居民委员会", .duty, "设立信访调解室"⟩⟩
theorem rule_8e0f9d24a332_4 (a b : Evidence) :
    review check_8e0f9d24a332_4 a b =
      (interpret check_8e0f9d24a332_4.first.mode .yes, interpret check_8e0f9d24a332_4.second.mode .yes) ↔
      (a.applies check_8e0f9d24a332_4.first = .yes ∧ a.occurrence check_8e0f9d24a332_4.first = .yes) ∧
      (b.applies check_8e0f9d24a332_4.second = .yes ∧ b.occurrence check_8e0f9d24a332_4.second = .yes) :=
  review_iff check_8e0f9d24a332_4 a b
example : tests check_8e0f9d24a332_4 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第三条（节选）　公共图书馆经费应当专款专用，不得挪作他用。
同句分段核对义务与禁止
-/
def check_31c23086a215_3 : Rule :=
  ⟨⟨"公共图书馆经费", .duty, "专款专用"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_31c23086a215_3 (a b : Evidence) :
    review check_31c23086a215_3 a b =
      (interpret check_31c23086a215_3.first.mode .yes, interpret check_31c23086a215_3.second.mode .yes) ↔
      (a.applies check_31c23086a215_3.first = .yes ∧ a.occurrence check_31c23086a215_3.first = .yes) ∧
      (b.applies check_31c23086a215_3.second = .yes ∧ b.occurrence check_31c23086a215_3.second = .yes) :=
  review_iff check_31c23086a215_3 a b
example : tests check_31c23086a215_3 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第十一条（节选）　建设单位应当按照国家有关规定办理工程质量监督手续，工程质量监督手续可以与施工许可证或者开工报告合并办理。
同句分段核对义务与可选行为
-/
def check_296239ff5565_11 : Rule :=
  ⟨⟨"建设单位", .duty, "按照国家有关规定办理工程质量监督手续"⟩, ⟨"工程质量监督手续", .option, "与施工许可证或者开工报告合并办理"⟩⟩
theorem rule_296239ff5565_11 (a b : Evidence) :
    review check_296239ff5565_11 a b =
      (interpret check_296239ff5565_11.first.mode .yes, interpret check_296239ff5565_11.second.mode .yes) ↔
      (a.applies check_296239ff5565_11.first = .yes ∧ a.occurrence check_296239ff5565_11.first = .yes) ∧
      (b.applies check_296239ff5565_11.second = .yes ∧ b.occurrence check_296239ff5565_11.second = .yes) :=
  review_iff check_296239ff5565_11 a b
example : tests check_296239ff5565_11 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第九条（节选）　农业机械化重点推广项目应当列入本级人民政府的农业科技发展规划，财政、科技等部门应当在资金安排、项目组织、创新奖励等方面予以支持。
同句分段核对义务与义务
-/
def check_1feeab2ab626_9 : Rule :=
  ⟨⟨"农业机械化重点推广项目", .duty, "列入本级人民政府的农业科技发展规划"⟩, ⟨"财政、科技等部门", .duty, "在资金安排、项目组织、创新奖励等方面予以支持"⟩⟩
theorem rule_1feeab2ab626_9 (a b : Evidence) :
    review check_1feeab2ab626_9 a b =
      (interpret check_1feeab2ab626_9.first.mode .yes, interpret check_1feeab2ab626_9.second.mode .yes) ↔
      (a.applies check_1feeab2ab626_9.first = .yes ∧ a.occurrence check_1feeab2ab626_9.first = .yes) ∧
      (b.applies check_1feeab2ab626_9.second = .yes ∧ b.occurrence check_1feeab2ab626_9.second = .yes) :=
  review_iff check_1feeab2ab626_9 a b
example : tests check_1feeab2ab626_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第二十四条（节选）　县级以上人民政府农业机械化主管部门应当建立健全农业机械质量投诉和监督制度，及时受理农业机械产品质量、维修质量、作业质量及售后服务方面的投诉，并进行调查处理；属于有关部门管理的事项，应当移送有关部门处理。
同句分段核对义务与义务
-/
def check_1feeab2ab626_24 : Rule :=
  ⟨⟨"县级以上人民政府农业机械化主管部门", .duty, "建立健全农业机械质量投诉和监督制度，及时受理农业机械产品质量、维修质量、作业质量及售后服务方面的投诉，并进行调查处理"⟩, ⟨"属于有关部门管理的事项，", .duty, "移送有关部门处理"⟩⟩
theorem rule_1feeab2ab626_24 (a b : Evidence) :
    review check_1feeab2ab626_24 a b =
      (interpret check_1feeab2ab626_24.first.mode .yes, interpret check_1feeab2ab626_24.second.mode .yes) ↔
      (a.applies check_1feeab2ab626_24.first = .yes ∧ a.occurrence check_1feeab2ab626_24.first = .yes) ∧
      (b.applies check_1feeab2ab626_24.second = .yes ∧ b.occurrence check_1feeab2ab626_24.second = .yes) :=
  review_iff check_1feeab2ab626_24 a b
example : tests check_1feeab2ab626_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第三十八条（节选）　各级人民政府应当加强机耕道路、农业机械存放场、库、棚等基础设施建设，并与农村基础设施建设规划项目同步实施，县乡道路建设资金每年应当安排一定比例用于机耕道建设和维护。
同句分段核对义务与义务
-/
def check_1feeab2ab626_38 : Rule :=
  ⟨⟨"各级人民政府", .duty, "加强机耕道路、农业机械存放场、库、棚等基础设施建设，并与农村基础设施建设规划项目同步实施"⟩, ⟨"县乡道路建设资金每年", .duty, "安排一定比例用于机耕道建设和维护"⟩⟩
theorem rule_1feeab2ab626_38 (a b : Evidence) :
    review check_1feeab2ab626_38 a b =
      (interpret check_1feeab2ab626_38.first.mode .yes, interpret check_1feeab2ab626_38.second.mode .yes) ↔
      (a.applies check_1feeab2ab626_38.first = .yes ∧ a.occurrence check_1feeab2ab626_38.first = .yes) ∧
      (b.applies check_1feeab2ab626_38.second = .yes ∧ b.occurrence check_1feeab2ab626_38.second = .yes) :=
  review_iff check_1feeab2ab626_38 a b
example : tests check_1feeab2ab626_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b4a1cdb870be
原文节选
第八条（节选）　任何单位和个人不得破坏、损坏或者非法占用农村公路、农村公路用地，不得非法干涉农村公路建设、养护、管理和运营工作。
同句分段核对禁止与禁止
-/
def check_2cee74f49287_8 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "破坏、损坏或者非法占用农村公路、农村公路用地"⟩, ⟨"", .ban, "非法干涉农村公路建设、养护、管理和运营工作"⟩⟩
theorem rule_2cee74f49287_8 (a b : Evidence) :
    review check_2cee74f49287_8 a b =
      (interpret check_2cee74f49287_8.first.mode .yes, interpret check_2cee74f49287_8.second.mode .yes) ↔
      (a.applies check_2cee74f49287_8.first = .yes ∧ a.occurrence check_2cee74f49287_8.first = .yes) ∧
      (b.applies check_2cee74f49287_8.second = .yes ∧ b.occurrence check_2cee74f49287_8.second = .yes) :=
  review_iff check_2cee74f49287_8 a b
example : tests check_2cee74f49287_8 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第七条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务，并不得担任本选区的选举工作人员。
同句分段核对义务与禁止
-/
def check_2661f2031802_7 : Rule :=
  ⟨⟨"选举委员会的组成人员为代表候选人的，", .duty, "辞去选举委员会的职务"⟩, ⟨"并", .ban, "担任本选区的选举工作人员"⟩⟩
theorem rule_2661f2031802_7 (a b : Evidence) :
    review check_2661f2031802_7 a b =
      (interpret check_2661f2031802_7.first.mode .yes, interpret check_2661f2031802_7.second.mode .yes) ↔
      (a.applies check_2661f2031802_7.first = .yes ∧ a.occurrence check_2661f2031802_7.first = .yes) ∧
      (b.applies check_2661f2031802_7.second = .yes ∧ b.occurrence check_2661f2031802_7.second = .yes) :=
  review_iff check_2661f2031802_7 a b
example : tests check_2661f2031802_7 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第四十一条（节选）　公民、法人和其他组织认为专项规划或者区域规划与总体规划、下级政府发展规划与上级政府发展规划，以及专项规划之间存在矛盾的，可以向发展和改革部门或者其他有关部门提出意见，发展和改革部门或者其他有关部门应当予以处理。
同句分段核对可选行为与义务
-/
def check_5d7268523e8a_41 : Rule :=
  ⟨⟨"公民、法人和其他组织认为专项规划或者区域规划与总体规划、下级政府发展规划与上级政府发展规划，以及专项规划之间存在矛盾的，", .option, "向发展和改革部门或者其他有关部门提出意见"⟩, ⟨"发展和改革部门或者其他有关部门", .duty, "予以处理"⟩⟩
theorem rule_5d7268523e8a_41 (a b : Evidence) :
    review check_5d7268523e8a_41 a b =
      (interpret check_5d7268523e8a_41.first.mode .yes, interpret check_5d7268523e8a_41.second.mode .yes) ↔
      (a.applies check_5d7268523e8a_41.first = .yes ∧ a.occurrence check_5d7268523e8a_41.first = .yes) ∧
      (b.applies check_5d7268523e8a_41.second = .yes ∧ b.occurrence check_5d7268523e8a_41.second = .yes) :=
  review_iff check_5d7268523e8a_41 a b
example : tests check_5d7268523e8a_41 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第二十四条（节选）　司法鉴定机构、司法鉴定人应当妥善保管司法鉴定许可证、司法鉴定人执业证，不得涂改、转让、出租、出借。
同句分段核对义务与禁止
-/
def check_4a59f2d6ac94_24 : Rule :=
  ⟨⟨"司法鉴定机构、司法鉴定人", .duty, "妥善保管司法鉴定许可证、司法鉴定人执业证"⟩, ⟨"", .ban, "涂改、转让、出租、出借"⟩⟩
theorem rule_4a59f2d6ac94_24 (a b : Evidence) :
    review check_4a59f2d6ac94_24 a b =
      (interpret check_4a59f2d6ac94_24.first.mode .yes, interpret check_4a59f2d6ac94_24.second.mode .yes) ↔
      (a.applies check_4a59f2d6ac94_24.first = .yes ∧ a.occurrence check_4a59f2d6ac94_24.first = .yes) ∧
      (b.applies check_4a59f2d6ac94_24.second = .yes ∧ b.occurrence check_4a59f2d6ac94_24.second = .yes) :=
  review_iff check_4a59f2d6ac94_24 a b
example : tests check_4a59f2d6ac94_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十四条（节选）　司法鉴定人完成鉴定后，司法鉴定机构应当指定具有相应资质的人员复核；涉及复杂、疑难、特殊技术问题或者重新鉴定的鉴定事项，可以组织三名以上专家进行复核。
同句分段核对义务与可选行为
-/
def check_4a59f2d6ac94_44 : Rule :=
  ⟨⟨"司法鉴定人完成鉴定后，司法鉴定机构", .duty, "指定具有相应资质的人员复核"⟩, ⟨"涉及复杂、疑难、特殊技术问题或者重新鉴定的鉴定事项，", .option, "组织三名以上专家进行复核"⟩⟩
theorem rule_4a59f2d6ac94_44 (a b : Evidence) :
    review check_4a59f2d6ac94_44 a b =
      (interpret check_4a59f2d6ac94_44.first.mode .yes, interpret check_4a59f2d6ac94_44.second.mode .yes) ↔
      (a.applies check_4a59f2d6ac94_44.first = .yes ∧ a.occurrence check_4a59f2d6ac94_44.first = .yes) ∧
      (b.applies check_4a59f2d6ac94_44.second = .yes ∧ b.occurrence check_4a59f2d6ac94_44.second = .yes) :=
  review_iff check_4a59f2d6ac94_44 a b
example : tests check_4a59f2d6ac94_44 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十八条（节选）　对无民事行为能力人或者限制民事行为能力人的身体进行检查，应当通知其监护人或者近亲属到场见证；必要时，可以通知委托人到场见证。
同句分段核对义务与可选行为
-/
def check_4a59f2d6ac94_48 : Rule :=
  ⟨⟨"对无民事行为能力人或者限制民事行为能力人的身体进行检查，", .duty, "通知其监护人或者近亲属到场见证"⟩, ⟨"必要时，", .option, "通知委托人到场见证"⟩⟩
theorem rule_4a59f2d6ac94_48 (a b : Evidence) :
    review check_4a59f2d6ac94_48 a b =
      (interpret check_4a59f2d6ac94_48.first.mode .yes, interpret check_4a59f2d6ac94_48.second.mode .yes) ↔
      (a.applies check_4a59f2d6ac94_48.first = .yes ∧ a.occurrence check_4a59f2d6ac94_48.first = .yes) ∧
      (b.applies check_4a59f2d6ac94_48.second = .yes ∧ b.occurrence check_4a59f2d6ac94_48.second = .yes) :=
  review_iff check_4a59f2d6ac94_48 a b
example : tests check_4a59f2d6ac94_48 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第四十九条（节选）　司法鉴定机构应当向委托人、当事人公开收费项目、收费标准，不得超标准收费、擅自扩大收费范围、分解收费项目、重复收费。
同句分段核对义务与禁止
-/
def check_4a59f2d6ac94_49 : Rule :=
  ⟨⟨"司法鉴定机构", .duty, "向委托人、当事人公开收费项目、收费标准"⟩, ⟨"", .ban, "超标准收费、擅自扩大收费范围、分解收费项目、重复收费"⟩⟩
theorem rule_4a59f2d6ac94_49 (a b : Evidence) :
    review check_4a59f2d6ac94_49 a b =
      (interpret check_4a59f2d6ac94_49.first.mode .yes, interpret check_4a59f2d6ac94_49.second.mode .yes) ↔
      (a.applies check_4a59f2d6ac94_49.first = .yes ∧ a.occurrence check_4a59f2d6ac94_49.first = .yes) ∧
      (b.applies check_4a59f2d6ac94_49.second = .yes ∧ b.occurrence check_4a59f2d6ac94_49.second = .yes) :=
  review_iff check_4a59f2d6ac94_49 a b
example : tests check_4a59f2d6ac94_49 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十六条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院认为属于本级人大常委会备案审查范围的规范性文件有本条例第二十一条所列情形之一的，可以书面提出审查要求；下一级人大常委会认为上一级人大常委会接受备案的规范性文件有本条例第二十一条所列情形之一的，可以向上一级人大常委会书面提出审查要求。
同句分段核对可选行为与可选行为
-/
def check_b10fe4d451d5_16 : Rule :=
  ⟨⟨"县级以上人民政府、监察委员会、人民法院、人民检察院认为属于本级人大常委会备案审查范围的规范性文件有本条例第二十一条所列情形之一的，", .option, "书面提出审查要求"⟩, ⟨"下一级人大常委会认为上一级人大常委会接受备案的规范性文件有本条例第二十一条所列情形之一的，", .option, "向上一级人大常委会书面提出审查要求"⟩⟩
theorem rule_b10fe4d451d5_16 (a b : Evidence) :
    review check_b10fe4d451d5_16 a b =
      (interpret check_b10fe4d451d5_16.first.mode .yes, interpret check_b10fe4d451d5_16.second.mode .yes) ↔
      (a.applies check_b10fe4d451d5_16.first = .yes ∧ a.occurrence check_b10fe4d451d5_16.first = .yes) ∧
      (b.applies check_b10fe4d451d5_16.second = .yes ∧ b.occurrence check_b10fe4d451d5_16.second = .yes) :=
  review_iff check_b10fe4d451d5_16 a b
example : tests check_b10fe4d451d5_16 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第七条（节选）　任何单位和个人不得侵占交河故城遗址保护范围内的文化遗存；不得擅自更换、移动、挪用、损毁文物保护设施、设备或者文物保护标识。
同句分段核对禁止与禁止
-/
def check_06d78f834f30_7 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "侵占交河故城遗址保护范围内的文化遗存"⟩, ⟨"", .ban, "擅自更换、移动、挪用、损毁文物保护设施、设备或者文物保护标识"⟩⟩
theorem rule_06d78f834f30_7 (a b : Evidence) :
    review check_06d78f834f30_7 a b =
      (interpret check_06d78f834f30_7.first.mode .yes, interpret check_06d78f834f30_7.second.mode .yes) ↔
      (a.applies check_06d78f834f30_7.first = .yes ∧ a.occurrence check_06d78f834f30_7.first = .yes) ∧
      (b.applies check_06d78f834f30_7.second = .yes ∧ b.occurrence check_06d78f834f30_7.second = .yes) :=
  review_iff check_06d78f834f30_7 a b
example : tests check_06d78f834f30_7 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第十一条（节选）　市场开办者应当向所在地的县（市）以上工商行政管理部门申请市场名称核准登记，工商行政管理部门应当在收到申请之日起三十日内作出是否准予登记的决定。
同句分段核对义务与义务
-/
def check_d1a373923578_11 : Rule :=
  ⟨⟨"市场开办者", .duty, "向所在地的县（市）以上工商行政管理部门申请市场名称核准登记"⟩, ⟨"工商行政管理部门", .duty, "在收到申请之日起三十日内作出是否准予登记的决定"⟩⟩
theorem rule_d1a373923578_11 (a b : Evidence) :
    review check_d1a373923578_11 a b =
      (interpret check_d1a373923578_11.first.mode .yes, interpret check_d1a373923578_11.second.mode .yes) ↔
      (a.applies check_d1a373923578_11.first = .yes ∧ a.occurrence check_d1a373923578_11.first = .yes) ∧
      (b.applies check_d1a373923578_11.second = .yes ∧ b.occurrence check_d1a373923578_11.second = .yes) :=
  review_iff check_d1a373923578_11 a b
example : tests check_d1a373923578_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第七条（节选）　上级审计机关可以将其管辖的国家建设项目授权下级审计机关负责审计，也可以直接审计下级审计机关管辖的国家建设项目。
同句分段核对可选行为与可选行为
-/
def check_4d7b8990ed61_7 : Rule :=
  ⟨⟨"上级审计机关", .option, "将其管辖的国家建设项目授权下级审计机关负责审计"⟩, ⟨"也", .option, "直接审计下级审计机关管辖的国家建设项目"⟩⟩
theorem rule_4d7b8990ed61_7 (a b : Evidence) :
    review check_4d7b8990ed61_7 a b =
      (interpret check_4d7b8990ed61_7.first.mode .yes, interpret check_4d7b8990ed61_7.second.mode .yes) ↔
      (a.applies check_4d7b8990ed61_7.first = .yes ∧ a.occurrence check_4d7b8990ed61_7.first = .yes) ∧
      (b.applies check_4d7b8990ed61_7.second = .yes ∧ b.occurrence check_4d7b8990ed61_7.second = .yes) :=
  review_iff check_4d7b8990ed61_7 a b
example : tests check_4d7b8990ed61_7 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第八条（节选）　收到举报的行政主管部门应当及时调查处理，并将处理结果告知举报人；属于违法行为的，处理结果应当向社会公示。
同句分段核对义务与义务
-/
def check_3eeed51b503f_8 : Rule :=
  ⟨⟨"收到举报的行政主管部门", .duty, "及时调查处理，并将处理结果告知举报人"⟩, ⟨"属于违法行为的，处理结果", .duty, "向社会公示"⟩⟩
theorem rule_3eeed51b503f_8 (a b : Evidence) :
    review check_3eeed51b503f_8 a b =
      (interpret check_3eeed51b503f_8.first.mode .yes, interpret check_3eeed51b503f_8.second.mode .yes) ↔
      (a.applies check_3eeed51b503f_8.first = .yes ∧ a.occurrence check_3eeed51b503f_8.first = .yes) ∧
      (b.applies check_3eeed51b503f_8.second = .yes ∧ b.occurrence check_3eeed51b503f_8.second = .yes) :=
  review_iff check_3eeed51b503f_8 a b
example : tests check_3eeed51b503f_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第十四条（节选）　县级以上人民政府水行政主管部门对取用水总量超过控制指标的区域，应当暂停审批其建设项目新增取水；对取用水总量接近控制指标的区域，应当对新增取水的取水量进行限制。
同句分段核对义务与义务
-/
def check_3eeed51b503f_14 : Rule :=
  ⟨⟨"县级以上人民政府水行政主管部门对取用水总量超过控制指标的区域，", .duty, "暂停审批其建设项目新增取水"⟩, ⟨"对取用水总量接近控制指标的区域，", .duty, "对新增取水的取水量进行限制"⟩⟩
theorem rule_3eeed51b503f_14 (a b : Evidence) :
    review check_3eeed51b503f_14 a b =
      (interpret check_3eeed51b503f_14.first.mode .yes, interpret check_3eeed51b503f_14.second.mode .yes) ↔
      (a.applies check_3eeed51b503f_14.first = .yes ∧ a.occurrence check_3eeed51b503f_14.first = .yes) ∧
      (b.applies check_3eeed51b503f_14.second = .yes ∧ b.occurrence check_3eeed51b503f_14.second = .yes) :=
  review_iff check_3eeed51b503f_14 a b
example : tests check_3eeed51b503f_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十条（节选）　任何单位和个人不得擅自凿井开采地下水，不得损毁地下水取水工程设施及破坏和污染地下水资源。
同句分段核对禁止与禁止
-/
def check_3eeed51b503f_20 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "擅自凿井开采地下水"⟩, ⟨"", .ban, "损毁地下水取水工程设施及破坏和污染地下水资源"⟩⟩
theorem rule_3eeed51b503f_20 (a b : Evidence) :
    review check_3eeed51b503f_20 a b =
      (interpret check_3eeed51b503f_20.first.mode .yes, interpret check_3eeed51b503f_20.second.mode .yes) ↔
      (a.applies check_3eeed51b503f_20.first = .yes ∧ a.occurrence check_3eeed51b503f_20.first = .yes) ∧
      (b.applies check_3eeed51b503f_20.second = .yes ∧ b.occurrence check_3eeed51b503f_20.second = .yes) :=
  review_iff check_3eeed51b503f_20 a b
example : tests check_3eeed51b503f_20 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十八条（节选）　人工回灌补给地下水，应当符合相关的水质标准，不得使地下水水质恶化。
同句分段核对义务与禁止
-/
def check_3eeed51b503f_28 : Rule :=
  ⟨⟨"人工回灌补给地下水，", .duty, "符合相关的水质标准"⟩, ⟨"", .ban, "使地下水水质恶化"⟩⟩
theorem rule_3eeed51b503f_28 (a b : Evidence) :
    review check_3eeed51b503f_28 a b =
      (interpret check_3eeed51b503f_28.first.mode .yes, interpret check_3eeed51b503f_28.second.mode .yes) ↔
      (a.applies check_3eeed51b503f_28.first = .yes ∧ a.occurrence check_3eeed51b503f_28.first = .yes) ∧
      (b.applies check_3eeed51b503f_28.second = .yes ∧ b.occurrence check_3eeed51b503f_28.second = .yes) :=
  review_iff check_3eeed51b503f_28 a b
example : tests check_3eeed51b503f_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第二十四条（节选）　情况紧急时，当地人民政府或者村民委员会、居民委员会可以强行组织避灾疏散；任何单位和个人不得干涉、阻碍、抗拒依法强行组织的避灾疏散工作。
同句分段核对可选行为与禁止
-/
def check_0f91cdb3f4e2_24 : Rule :=
  ⟨⟨"情况紧急时，当地人民政府或者村民委员会、居民委员会", .option, "强行组织避灾疏散"⟩, ⟨"任何单位和个人", .ban, "干涉、阻碍、抗拒依法强行组织的避灾疏散工作"⟩⟩
theorem rule_0f91cdb3f4e2_24 (a b : Evidence) :
    review check_0f91cdb3f4e2_24 a b =
      (interpret check_0f91cdb3f4e2_24.first.mode .yes, interpret check_0f91cdb3f4e2_24.second.mode .yes) ↔
      (a.applies check_0f91cdb3f4e2_24.first = .yes ∧ a.occurrence check_0f91cdb3f4e2_24.first = .yes) ∧
      (b.applies check_0f91cdb3f4e2_24.second = .yes ∧ b.occurrence check_0f91cdb3f4e2_24.second = .yes) :=
  review_iff check_0f91cdb3f4e2_24 a b
example : tests check_0f91cdb3f4e2_24 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第二十三条（节选）　具有典型意义的地质遗迹，可以建立地质遗迹保护区；具有观赏、科普价值的地质遗迹，可以建立地质公园。
同句分段核对可选行为与可选行为
-/
def check_5338eb723ebe_23 : Rule :=
  ⟨⟨"具有典型意义的地质遗迹，", .option, "建立地质遗迹保护区"⟩, ⟨"具有观赏、科普价值的地质遗迹，", .option, "建立地质公园"⟩⟩
theorem rule_5338eb723ebe_23 (a b : Evidence) :
    review check_5338eb723ebe_23 a b =
      (interpret check_5338eb723ebe_23.first.mode .yes, interpret check_5338eb723ebe_23.second.mode .yes) ↔
      (a.applies check_5338eb723ebe_23.first = .yes ∧ a.occurrence check_5338eb723ebe_23.first = .yes) ∧
      (b.applies check_5338eb723ebe_23.second = .yes ∧ b.occurrence check_5338eb723ebe_23.second = .yes) :=
  review_iff check_5338eb723ebe_23 a b
example : tests check_5338eb723ebe_23 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第十五条（节选）　坎儿井所在地县级以上人民政府水行政主管部门，应当结合本地区水利工程布局，采取合理措施，防止坎儿井水源枯竭，维护其良好的生态系统；对因地下水超采导致坎儿井水源枯竭的，应当采取限制取水、封停机井、涵养水源等有效措施，防止地下水位持续下降。
同句分段核对义务与义务
-/
def check_b4af8d981ad3_15 : Rule :=
  ⟨⟨"坎儿井所在地县级以上人民政府水行政主管部门，", .duty, "结合本地区水利工程布局，采取合理措施，防止坎儿井水源枯竭，维护其良好的生态系统"⟩, ⟨"对因地下水超采导致坎儿井水源枯竭的，", .duty, "采取限制取水、封停机井、涵养水源等有效措施，防止地下水位持续下降"⟩⟩
theorem rule_b4af8d981ad3_15 (a b : Evidence) :
    review check_b4af8d981ad3_15 a b =
      (interpret check_b4af8d981ad3_15.first.mode .yes, interpret check_b4af8d981ad3_15.second.mode .yes) ↔
      (a.applies check_b4af8d981ad3_15.first = .yes ∧ a.occurrence check_b4af8d981ad3_15.first = .yes) ∧
      (b.applies check_b4af8d981ad3_15.second = .yes ∧ b.occurrence check_b4af8d981ad3_15.second = .yes) :=
  review_iff check_b4af8d981ad3_15 a b
example : tests check_b4af8d981ad3_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第十七条（节选）　坎儿井所在地县级以上人民政府水行政主管部门、文物行政部门应当按照规定设立保护标志，任何单位和个人不得擅自设置、移动、涂改、损毁。
同句分段核对义务与禁止
-/
def check_b4af8d981ad3_17 : Rule :=
  ⟨⟨"坎儿井所在地县级以上人民政府水行政主管部门、文物行政部门", .duty, "按照规定设立保护标志"⟩, ⟨"任何单位和个人", .ban, "擅自设置、移动、涂改、损毁"⟩⟩
theorem rule_b4af8d981ad3_17 (a b : Evidence) :
    review check_b4af8d981ad3_17 a b =
      (interpret check_b4af8d981ad3_17.first.mode .yes, interpret check_b4af8d981ad3_17.second.mode .yes) ↔
      (a.applies check_b4af8d981ad3_17.first = .yes ∧ a.occurrence check_b4af8d981ad3_17.first = .yes) ∧
      (b.applies check_b4af8d981ad3_17.second = .yes ∧ b.occurrence check_b4af8d981ad3_17.second = .yes) :=
  review_iff check_b4af8d981ad3_17 a b
example : tests check_b4af8d981ad3_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第三十二条（节选）　任何单位和个人有权对破坏和损毁坎儿井的行为进行劝阻和举报，接到举报的部门应当及时依法处理。
同句分段核对权利与义务
-/
def check_b4af8d981ad3_32 : Rule :=
  ⟨⟨"任何单位和个人", .right, "对破坏和损毁坎儿井的行为进行劝阻和举报"⟩, ⟨"接到举报的部门", .duty, "及时依法处理"⟩⟩
theorem rule_b4af8d981ad3_32 (a b : Evidence) :
    review check_b4af8d981ad3_32 a b =
      (interpret check_b4af8d981ad3_32.first.mode .yes, interpret check_b4af8d981ad3_32.second.mode .yes) ↔
      (a.applies check_b4af8d981ad3_32.first = .yes ∧ a.occurrence check_b4af8d981ad3_32.first = .yes) ∧
      (b.applies check_b4af8d981ad3_32.second = .yes ∧ b.occurrence check_b4af8d981ad3_32.second = .yes) :=
  review_iff check_b4af8d981ad3_32 a b
example : tests check_b4af8d981ad3_32 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十八条（节选）　房屋权属证书、登记证明破损的，房屋权利人可以向原发证机构申请换发；原发证机构应当予以换发，并将原证书、登记证明收回。
同句分段核对可选行为与义务
-/
def check_9305dbd0e8f0_28 : Rule :=
  ⟨⟨"房屋权属证书、登记证明破损的，房屋权利人", .option, "向原发证机构申请换发"⟩, ⟨"原发证机构", .duty, "予以换发，并将原证书、登记证明收回"⟩⟩
theorem rule_9305dbd0e8f0_28 (a b : Evidence) :
    review check_9305dbd0e8f0_28 a b =
      (interpret check_9305dbd0e8f0_28.first.mode .yes, interpret check_9305dbd0e8f0_28.second.mode .yes) ↔
      (a.applies check_9305dbd0e8f0_28.first = .yes ∧ a.occurrence check_9305dbd0e8f0_28.first = .yes) ∧
      (b.applies check_9305dbd0e8f0_28.second = .yes ∧ b.occurrence check_9305dbd0e8f0_28.second = .yes) :=
  review_iff check_9305dbd0e8f0_28 a b
example : tests check_9305dbd0e8f0_28 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十九条（节选）　登记机构受理尚未建成的房屋的预购、预租登记申请，应当核实房屋预售许可文件；预购或者预租的房屋已经设定抵押的，应当核实抵押权人出具的同意出售或者出租的证明。
同句分段核对义务与义务
-/
def check_9305dbd0e8f0_49 : Rule :=
  ⟨⟨"登记机构受理尚未建成的房屋的预购、预租登记申请，", .duty, "核实房屋预售许可文件"⟩, ⟨"预购或者预租的房屋已经设定抵押的，", .duty, "核实抵押权人出具的同意出售或者出租的证明"⟩⟩
theorem rule_9305dbd0e8f0_49 (a b : Evidence) :
    review check_9305dbd0e8f0_49 a b =
      (interpret check_9305dbd0e8f0_49.first.mode .yes, interpret check_9305dbd0e8f0_49.second.mode .yes) ↔
      (a.applies check_9305dbd0e8f0_49.first = .yes ∧ a.occurrence check_9305dbd0e8f0_49.first = .yes) ∧
      (b.applies check_9305dbd0e8f0_49.second = .yes ∧ b.occurrence check_9305dbd0e8f0_49.second = .yes) :=
  review_iff check_9305dbd0e8f0_49 a b
example : tests check_9305dbd0e8f0_49 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第六十六条（节选）　本条例实施前，已经取得房屋权属证书的，登记机构应当按照房屋权属档案资料填写房屋权属登记簿，不得要求房屋权利人重复登记、重新领取房屋权属证书。
同句分段核对义务与禁止
-/
def check_9305dbd0e8f0_66 : Rule :=
  ⟨⟨"本条例实施前，已经取得房屋权属证书的，登记机构", .duty, "按照房屋权属档案资料填写房屋权属登记簿"⟩, ⟨"", .ban, "要求房屋权利人重复登记、重新领取房屋权属证书"⟩⟩
theorem rule_9305dbd0e8f0_66 (a b : Evidence) :
    review check_9305dbd0e8f0_66 a b =
      (interpret check_9305dbd0e8f0_66.first.mode .yes, interpret check_9305dbd0e8f0_66.second.mode .yes) ↔
      (a.applies check_9305dbd0e8f0_66.first = .yes ∧ a.occurrence check_9305dbd0e8f0_66.first = .yes) ∧
      (b.applies check_9305dbd0e8f0_66.second = .yes ∧ b.occurrence check_9305dbd0e8f0_66.second = .yes) :=
  review_iff check_9305dbd0e8f0_66 a b
example : tests check_9305dbd0e8f0_66 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十六条（节选）　供热单位应当按照设区的市、县（市）人民政府确定的时间供热，不得擅自推迟供热或者提前停止供热。
同句分段核对义务与禁止
-/
def check_ce80f8961a30_16 : Rule :=
  ⟨⟨"供热单位", .duty, "按照设区的市、县（市）人民政府确定的时间供热"⟩, ⟨"", .ban, "擅自推迟供热或者提前停止供热"⟩⟩
theorem rule_ce80f8961a30_16 (a b : Evidence) :
    review check_ce80f8961a30_16 a b =
      (interpret check_ce80f8961a30_16.first.mode .yes, interpret check_ce80f8961a30_16.second.mode .yes) ↔
      (a.applies check_ce80f8961a30_16.first = .yes ∧ a.occurrence check_ce80f8961a30_16.first = .yes) ∧
      (b.applies check_ce80f8961a30_16.second = .yes ∧ b.occurrence check_ce80f8961a30_16.second = .yes) :=
  review_iff check_ce80f8961a30_16 a b
example : tests check_ce80f8961a30_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十七条（节选）　向供热单位供应水、电、燃气、煤炭、热力等的单位，应当依法保障供应，不得擅自中断。
同句分段核对义务与禁止
-/
def check_ce80f8961a30_17 : Rule :=
  ⟨⟨"向供热单位供应水、电、燃气、煤炭、热力等的单位，", .duty, "依法保障供应"⟩, ⟨"", .ban, "擅自中断"⟩⟩
theorem rule_ce80f8961a30_17 (a b : Evidence) :
    review check_ce80f8961a30_17 a b =
      (interpret check_ce80f8961a30_17.first.mode .yes, interpret check_ce80f8961a30_17.second.mode .yes) ↔
      (a.applies check_ce80f8961a30_17.first = .yes ∧ a.occurrence check_ce80f8961a30_17.first = .yes) ∧
      (b.applies check_ce80f8961a30_17.second = .yes ∧ b.occurrence check_ce80f8961a30_17.second = .yes) :=
  review_iff check_ce80f8961a30_17 a b
example : tests check_ce80f8961a30_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十六条（节选）　供热单位可以向热用户直接收取热费，也可以委托有关单位代收热费。
同句分段核对可选行为与可选行为
-/
def check_ce80f8961a30_26 : Rule :=
  ⟨⟨"供热单位", .option, "向热用户直接收取热费"⟩, ⟨"也", .option, "委托有关单位代收热费"⟩⟩
theorem rule_ce80f8961a30_26 (a b : Evidence) :
    review check_ce80f8961a30_26 a b =
      (interpret check_ce80f8961a30_26.first.mode .yes, interpret check_ce80f8961a30_26.second.mode .yes) ↔
      (a.applies check_ce80f8961a30_26.first = .yes ∧ a.occurrence check_ce80f8961a30_26.first = .yes) ∧
      (b.applies check_ce80f8961a30_26.second = .yes ∧ b.occurrence check_ce80f8961a30_26.second = .yes) :=
  review_iff check_ce80f8961a30_26 a b
example : tests check_ce80f8961a30_26 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十条（节选）　具备分户供热条件的热用户，可以在供热期开始三十日前向供热单位申请整个供热期暂停供热或者恢复供热，供热单位应当在接到申请后十个工作日内办理。
同句分段核对可选行为与义务
-/
def check_ce80f8961a30_30 : Rule :=
  ⟨⟨"具备分户供热条件的热用户，", .option, "在供热期开始三十日前向供热单位申请整个供热期暂停供热或者恢复供热"⟩, ⟨"供热单位", .duty, "在接到申请后十个工作日内办理"⟩⟩
theorem rule_ce80f8961a30_30 (a b : Evidence) :
    review check_ce80f8961a30_30 a b =
      (interpret check_ce80f8961a30_30.first.mode .yes, interpret check_ce80f8961a30_30.second.mode .yes) ↔
      (a.applies check_ce80f8961a30_30.first = .yes ∧ a.occurrence check_ce80f8961a30_30.first = .yes) ∧
      (b.applies check_ce80f8961a30_30.second = .yes ∧ b.occurrence check_ce80f8961a30_30.second = .yes) :=
  review_iff check_ce80f8961a30_30 a b
example : tests check_ce80f8961a30_30 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十六条（节选）　新建、改建、扩建住宅小区、公共建筑、公共场所等建设项目应当按照国家有关环境卫生的规定配套建设生活垃圾分类收集设施，并与主体工程同步设计、同步建设、同步验收、同步投入使用，不得擅自改变用途。
同句分段核对义务与禁止
-/
def check_75d4392dc205_16 : Rule :=
  ⟨⟨"新建、改建、扩建住宅小区、公共建筑、公共场所等建设项目", .duty, "按照国家有关环境卫生的规定配套建设生活垃圾分类收集设施，并与主体工程同步设计、同步建设、同步验收、同步投入使用"⟩, ⟨"", .ban, "擅自改变用途"⟩⟩
theorem rule_75d4392dc205_16 (a b : Evidence) :
    review check_75d4392dc205_16 a b =
      (interpret check_75d4392dc205_16.first.mode .yes, interpret check_75d4392dc205_16.second.mode .yes) ↔
      (a.applies check_75d4392dc205_16.first = .yes ∧ a.occurrence check_75d4392dc205_16.first = .yes) ∧
      (b.applies check_75d4392dc205_16.second = .yes ∧ b.occurrence check_75d4392dc205_16.second = .yes) :=
  review_iff check_75d4392dc205_16 a b
example : tests check_75d4392dc205_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十二条（节选）　餐饮经营者提供自助餐的，在作出提示后，可以对造成明显浪费的消费者收取处理厨余垃圾的相应费用，收费标准应当明示。
同句分段核对可选行为与义务
-/
def check_75d4392dc205_22 : Rule :=
  ⟨⟨"餐饮经营者提供自助餐的，在作出提示后，", .option, "对造成明显浪费的消费者收取处理厨余垃圾的相应费用"⟩, ⟨"收费标准", .duty, "明示"⟩⟩
theorem rule_75d4392dc205_22 (a b : Evidence) :
    review check_75d4392dc205_22 a b =
      (interpret check_75d4392dc205_22.first.mode .yes, interpret check_75d4392dc205_22.second.mode .yes) ↔
      (a.applies check_75d4392dc205_22.first = .yes ∧ a.occurrence check_75d4392dc205_22.first = .yes) ∧
      (b.applies check_75d4392dc205_22.second = .yes ∧ b.occurrence check_75d4392dc205_22.second = .yes) :=
  review_iff check_75d4392dc205_22 a b
example : tests check_75d4392dc205_22 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十七条（节选）　餐饮服务场所、农贸市场、农产品批发市场、冷链仓储物流企业等应当设置厨余垃圾、可回收物、其他垃圾收集容器；其中，餐饮服务场所设置的厨余垃圾收集容器应当具有密闭性。
同句分段核对义务与义务
-/
def check_75d4392dc205_27 : Rule :=
  ⟨⟨"餐饮服务场所、农贸市场、农产品批发市场、冷链仓储物流企业等", .duty, "设置厨余垃圾、可回收物、其他垃圾收集容器"⟩, ⟨"其中，餐饮服务场所设置的厨余垃圾收集容器", .duty, "具有密闭性"⟩⟩
theorem rule_75d4392dc205_27 (a b : Evidence) :
    review check_75d4392dc205_27 a b =
      (interpret check_75d4392dc205_27.first.mode .yes, interpret check_75d4392dc205_27.second.mode .yes) ↔
      (a.applies check_75d4392dc205_27.first = .yes ∧ a.occurrence check_75d4392dc205_27.first = .yes) ∧
      (b.applies check_75d4392dc205_27.second = .yes ∧ b.occurrence check_75d4392dc205_27.second = .yes) :=
  review_iff check_75d4392dc205_27 a b
example : tests check_75d4392dc205_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十八条（节选）　产生生活垃圾的单位、家庭和个人应当在指定的地点分类投放生活垃圾；自驾车旅游者应当将生活垃圾投放至自驾车营地、城市道路、旅游景区等公共场所的垃圾收集容器。
同句分段核对义务与义务
-/
def check_75d4392dc205_28 : Rule :=
  ⟨⟨"产生生活垃圾的单位、家庭和个人", .duty, "在指定的地点分类投放生活垃圾"⟩, ⟨"自驾车旅游者", .duty, "将生活垃圾投放至自驾车营地、城市道路、旅游景区等公共场所的垃圾收集容器"⟩⟩
theorem rule_75d4392dc205_28 (a b : Evidence) :
    review check_75d4392dc205_28 a b =
      (interpret check_75d4392dc205_28.first.mode .yes, interpret check_75d4392dc205_28.second.mode .yes) ↔
      (a.applies check_75d4392dc205_28.first = .yes ∧ a.occurrence check_75d4392dc205_28.first = .yes) ∧
      (b.applies check_75d4392dc205_28.second = .yes ∧ b.occurrence check_75d4392dc205_28.second = .yes) :=
  review_iff check_75d4392dc205_28 a b
example : tests check_75d4392dc205_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第三十一条（节选）　新建储油库、储气库、加油加气站以及新登记油罐车、气罐车，应当按照国家有关规定安装油气回收装置并正常使用；已建储油库、储气库、加油加气站以及在用油罐车、气罐车，不符合国家有关规定的，应当限期完成回收治理。
同句分段核对义务与义务
-/
def check_651d17aa03ad_31 : Rule :=
  ⟨⟨"新建储油库、储气库、加油加气站以及新登记油罐车、气罐车，", .duty, "按照国家有关规定安装油气回收装置并正常使用"⟩, ⟨"已建储油库、储气库、加油加气站以及在用油罐车、气罐车，不符合国家有关规定的，", .duty, "限期完成回收治理"⟩⟩
theorem rule_651d17aa03ad_31 (a b : Evidence) :
    review check_651d17aa03ad_31 a b =
      (interpret check_651d17aa03ad_31.first.mode .yes, interpret check_651d17aa03ad_31.second.mode .yes) ↔
      (a.applies check_651d17aa03ad_31.first = .yes ∧ a.occurrence check_651d17aa03ad_31.first = .yes) ∧
      (b.applies check_651d17aa03ad_31.second = .yes ∧ b.occurrence check_651d17aa03ad_31.second = .yes) :=
  review_iff check_651d17aa03ad_31 a b
example : tests check_651d17aa03ad_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十三条（节选）　露天装卸物料应当采取密闭或者喷淋等抑尘措施；输送的物料应当在装料、卸料处配备吸尘、喷淋等防尘设施。
同句分段核对义务与义务
-/
def check_651d17aa03ad_43 : Rule :=
  ⟨⟨"露天装卸物料", .duty, "采取密闭或者喷淋等抑尘措施"⟩, ⟨"输送的物料", .duty, "在装料、卸料处配备吸尘、喷淋等防尘设施"⟩⟩
theorem rule_651d17aa03ad_43 (a b : Evidence) :
    review check_651d17aa03ad_43 a b =
      (interpret check_651d17aa03ad_43.first.mode .yes, interpret check_651d17aa03ad_43.second.mode .yes) ↔
      (a.applies check_651d17aa03ad_43.first = .yes ∧ a.occurrence check_651d17aa03ad_43.first = .yes) ∧
      (b.applies check_651d17aa03ad_43.second = .yes ∧ b.occurrence check_651d17aa03ad_43.second = .yes) :=
  review_iff check_651d17aa03ad_43 a b
example : tests check_651d17aa03ad_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四十四条（节选）　矿山开采产生的废石、废渣、泥土等应当堆放到专门存放地，并采取围挡、设置防尘网或者防尘布等防尘措施；施工便道应当硬化。
同句分段核对义务与义务
-/
def check_651d17aa03ad_44 : Rule :=
  ⟨⟨"矿山开采产生的废石、废渣、泥土等", .duty, "堆放到专门存放地，并采取围挡、设置防尘网或者防尘布等防尘措施"⟩, ⟨"施工便道", .duty, "硬化"⟩⟩
theorem rule_651d17aa03ad_44 (a b : Evidence) :
    review check_651d17aa03ad_44 a b =
      (interpret check_651d17aa03ad_44.first.mode .yes, interpret check_651d17aa03ad_44.second.mode .yes) ↔
      (a.applies check_651d17aa03ad_44.first = .yes ∧ a.occurrence check_651d17aa03ad_44.first = .yes) ∧
      (b.applies check_651d17aa03ad_44.second = .yes ∧ b.occurrence check_651d17aa03ad_44.second = .yes) :=
  review_iff check_651d17aa03ad_44 a b
example : tests check_651d17aa03ad_44 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第八条（节选）　妇女联合会及其团体会员可以向国家机关、群团组织、企业事业单位推荐女干部，相关部门应当重视其推荐意见。
同句分段核对可选行为与义务
-/
def check_6f3e0f6994b1_8 : Rule :=
  ⟨⟨"妇女联合会及其团体会员", .option, "向国家机关、群团组织、企业事业单位推荐女干部"⟩, ⟨"相关部门", .duty, "重视其推荐意见"⟩⟩
theorem rule_6f3e0f6994b1_8 (a b : Evidence) :
    review check_6f3e0f6994b1_8 a b =
      (interpret check_6f3e0f6994b1_8.first.mode .yes, interpret check_6f3e0f6994b1_8.second.mode .yes) ↔
      (a.applies check_6f3e0f6994b1_8.first = .yes ∧ a.occurrence check_6f3e0f6994b1_8.first = .yes) ∧
      (b.applies check_6f3e0f6994b1_8.second = .yes ∧ b.occurrence check_6f3e0f6994b1_8.second = .yes) :=
  review_iff check_6f3e0f6994b1_8 a b
example : tests check_6f3e0f6994b1_8 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第二十六条（节选）　用人单位应当依法缴纳生育保险费，女职工应当按照有关规定享受生育保险待遇。
同句分段核对义务与义务
-/
def check_6f3e0f6994b1_26 : Rule :=
  ⟨⟨"用人单位", .duty, "依法缴纳生育保险费"⟩, ⟨"女职工", .duty, "按照有关规定享受生育保险待遇"⟩⟩
theorem rule_6f3e0f6994b1_26 (a b : Evidence) :
    review check_6f3e0f6994b1_26 a b =
      (interpret check_6f3e0f6994b1_26.first.mode .yes, interpret check_6f3e0f6994b1_26.second.mode .yes) ↔
      (a.applies check_6f3e0f6994b1_26.first = .yes ∧ a.occurrence check_6f3e0f6994b1_26.first = .yes) ∧
      (b.applies check_6f3e0f6994b1_26.second = .yes ∧ b.occurrence check_6f3e0f6994b1_26.second = .yes) :=
  review_iff check_6f3e0f6994b1_26 a b
example : tests check_6f3e0f6994b1_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第三条（节选）　任何组织或者个人不得引诱、强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
同句分段核对禁止与禁止
-/
def check_bffa01816302_3 : Rule :=
  ⟨⟨"任何组织或者个人", .ban, "引诱、强制公民信仰宗教或者不信仰宗教"⟩, ⟨"", .ban, "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩⟩
theorem rule_bffa01816302_3 (a b : Evidence) :
    review check_bffa01816302_3 a b =
      (interpret check_bffa01816302_3.first.mode .yes, interpret check_bffa01816302_3.second.mode .yes) ↔
      (a.applies check_bffa01816302_3.first = .yes ∧ a.occurrence check_bffa01816302_3.first = .yes) ∧
      (b.applies check_bffa01816302_3.second = .yes ∧ b.occurrence check_bffa01816302_3.second = .yes) :=
  review_iff check_bffa01816302_3 a b
example : tests check_bffa01816302_3 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第十二条（节选）　宗教团体认定宗教教职人员，应当遵守有关法律、法规以及全国性宗教团体制定的宗教教职人员认定办法，不得擅自认定、委派、指定、聘任或者撤换宗教教职人员。
同句分段核对义务与禁止
-/
def check_bffa01816302_12 : Rule :=
  ⟨⟨"宗教团体认定宗教教职人员，", .duty, "遵守有关法律、法规以及全国性宗教团体制定的宗教教职人员认定办法"⟩, ⟨"", .ban, "擅自认定、委派、指定、聘任或者撤换宗教教职人员"⟩⟩
theorem rule_bffa01816302_12 (a b : Evidence) :
    review check_bffa01816302_12 a b =
      (interpret check_bffa01816302_12.first.mode .yes, interpret check_bffa01816302_12.second.mode .yes) ↔
      (a.applies check_bffa01816302_12.first = .yes ∧ a.occurrence check_bffa01816302_12.first = .yes) ∧
      (b.applies check_bffa01816302_12.second = .yes ∧ b.occurrence check_bffa01816302_12.second = .yes) :=
  review_iff check_bffa01816302_12 a b
example : tests check_bffa01816302_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第五十八条（节选）　宗教团体、宗教院校、宗教活动场所注销或者终止的，应当依照国家有关规定进行财产清算，清算后的剩余财产应当用于与其宗旨相符的事业。
同句分段核对义务与义务
-/
def check_bffa01816302_58 : Rule :=
  ⟨⟨"宗教团体、宗教院校、宗教活动场所注销或者终止的，", .duty, "依照国家有关规定进行财产清算"⟩, ⟨"清算后的剩余财产", .duty, "用于与其宗旨相符的事业"⟩⟩
theorem rule_bffa01816302_58 (a b : Evidence) :
    review check_bffa01816302_58 a b =
      (interpret check_bffa01816302_58.first.mode .yes, interpret check_bffa01816302_58.second.mode .yes) ↔
      (a.applies check_bffa01816302_58.first = .yes ∧ a.occurrence check_bffa01816302_58.first = .yes) ∧
      (b.applies check_bffa01816302_58.second = .yes ∧ b.occurrence check_bffa01816302_58.second = .yes) :=
  review_iff check_bffa01816302_58 a b
example : tests check_bffa01816302_58 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第三十八条（节选）　任何单位和个人不得阻挠和限制中小企业自由进入政府采购市场，政府采购不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行差别待遇或者歧视待遇。
同句分段核对禁止与禁止
-/
def check_161f631e2ab9_38 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "阻挠和限制中小企业自由进入政府采购市场"⟩, ⟨"政府采购", .ban, "在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行差别待遇或者歧视待遇"⟩⟩
theorem rule_161f631e2ab9_38 (a b : Evidence) :
    review check_161f631e2ab9_38 a b =
      (interpret check_161f631e2ab9_38.first.mode .yes, interpret check_161f631e2ab9_38.second.mode .yes) ↔
      (a.applies check_161f631e2ab9_38.first = .yes ∧ a.occurrence check_161f631e2ab9_38.first = .yes) ∧
      (b.applies check_161f631e2ab9_38.second = .yes ∧ b.occurrence check_161f631e2ab9_38.second = .yes) :=
  review_iff check_161f631e2ab9_38 a b
example : tests check_161f631e2ab9_38 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十六条（节选）　任何单位和个人不得非法改变企业的产权关系，不得非法占有或者无偿使用企业财产。
同句分段核对禁止与禁止
-/
def check_161f631e2ab9_46 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "非法改变企业的产权关系"⟩, ⟨"", .ban, "非法占有或者无偿使用企业财产"⟩⟩
theorem rule_161f631e2ab9_46 (a b : Evidence) :
    review check_161f631e2ab9_46 a b =
      (interpret check_161f631e2ab9_46.first.mode .yes, interpret check_161f631e2ab9_46.second.mode .yes) ↔
      (a.applies check_161f631e2ab9_46.first = .yes ∧ a.occurrence check_161f631e2ab9_46.first = .yes) ∧
      (b.applies check_161f631e2ab9_46.second = .yes ∧ b.occurrence check_161f631e2ab9_46.second = .yes) :=
  review_iff check_161f631e2ab9_46 a b
example : tests check_161f631e2ab9_46 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门应当规范对中小企业的检查行为，不得实施没有法律、法规依据的检查。
同句分段核对义务与禁止
-/
def check_161f631e2ab9_48 : Rule :=
  ⟨⟨"县级以上人民政府及其有关部门", .duty, "规范对中小企业的检查行为"⟩, ⟨"", .ban, "实施没有法律、法规依据的检查"⟩⟩
theorem rule_161f631e2ab9_48 (a b : Evidence) :
    review check_161f631e2ab9_48 a b =
      (interpret check_161f631e2ab9_48.first.mode .yes, interpret check_161f631e2ab9_48.second.mode .yes) ↔
      (a.applies check_161f631e2ab9_48.first = .yes ∧ a.occurrence check_161f631e2ab9_48.first = .yes) ∧
      (b.applies check_161f631e2ab9_48.second = .yes ∧ b.occurrence check_161f631e2ab9_48.second = .yes) :=
  review_iff check_161f631e2ab9_48 a b
example : tests check_161f631e2ab9_48 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第二十七条（节选）　科技成果转化情况应当作为科研人员职称评定、岗位聘用的重要依据；作出突出贡献的，可以按照自治区有关规定破格评定专业技术职称。
同句分段核对义务与可选行为
-/
def check_949a73e321a1_27 : Rule :=
  ⟨⟨"科技成果转化情况", .duty, "作为科研人员职称评定、岗位聘用的重要依据"⟩, ⟨"作出突出贡献的，", .option, "按照自治区有关规定破格评定专业技术职称"⟩⟩
theorem rule_949a73e321a1_27 (a b : Evidence) :
    review check_949a73e321a1_27 a b =
      (interpret check_949a73e321a1_27.first.mode .yes, interpret check_949a73e321a1_27.second.mode .yes) ↔
      (a.applies check_949a73e321a1_27.first = .yes ∧ a.occurrence check_949a73e321a1_27.first = .yes) ∧
      (b.applies check_949a73e321a1_27.second = .yes ∧ b.occurrence check_949a73e321a1_27.second = .yes) :=
  review_iff check_949a73e321a1_27 a b
example : tests check_949a73e321a1_27 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十一条（节选）　公路建设、养护资金应当专款专用，任何单位和个人不得截留、挤占和挪用，并接受审计、财政部门的监督检查。
同句分段核对义务与禁止
-/
def check_abedd4760fa5_11 : Rule :=
  ⟨⟨"公路建设、养护资金", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "截留、挤占和挪用，并接受审计、财政部门的监督检查"⟩⟩
theorem rule_abedd4760fa5_11 (a b : Evidence) :
    review check_abedd4760fa5_11 a b =
      (interpret check_abedd4760fa5_11.first.mode .yes, interpret check_abedd4760fa5_11.second.mode .yes) ↔
      (a.applies check_abedd4760fa5_11.first = .yes ∧ a.occurrence check_abedd4760fa5_11.first = .yes) ∧
      (b.applies check_abedd4760fa5_11.second = .yes ∧ b.occurrence check_abedd4760fa5_11.second = .yes) :=
  review_iff check_abedd4760fa5_11 a b
example : tests check_abedd4760fa5_11 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第十二条（节选）　自县级以上人民政府发布征收土地预公告之日起，在拟建公路用地和建筑控制区内不得再批准建设建筑物、构筑物；不得新建建筑物、构筑物以及抢种植物。
同句分段核对禁止与禁止
-/
def check_abedd4760fa5_12 : Rule :=
  ⟨⟨"自县级以上人民政府发布征收土地预公告之日起，在拟建公路用地和建筑控制区内", .ban, "再批准建设建筑物、构筑物"⟩, ⟨"", .ban, "新建建筑物、构筑物以及抢种植物"⟩⟩
theorem rule_abedd4760fa5_12 (a b : Evidence) :
    review check_abedd4760fa5_12 a b =
      (interpret check_abedd4760fa5_12.first.mode .yes, interpret check_abedd4760fa5_12.second.mode .yes) ↔
      (a.applies check_abedd4760fa5_12.first = .yes ∧ a.occurrence check_abedd4760fa5_12.first = .yes) ∧
      (b.applies check_abedd4760fa5_12.second = .yes ∧ b.occurrence check_abedd4760fa5_12.second = .yes) :=
  review_iff check_abedd4760fa5_12 a b
example : tests check_abedd4760fa5_12 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第二十二条（节选）　承包方或者第三方要求发包方在土地经营权流转过程中提供协助的，发包方应当提供协助，也可以指导承包方进行土地经营权流转。
同句分段核对义务与可选行为
-/
def check_1a0bd231b1a7_22 : Rule :=
  ⟨⟨"承包方或者第三方要求发包方在土地经营权流转过程中提供协助的，发包方", .duty, "提供协助"⟩, ⟨"也", .option, "指导承包方进行土地经营权流转"⟩⟩
theorem rule_1a0bd231b1a7_22 (a b : Evidence) :
    review check_1a0bd231b1a7_22 a b =
      (interpret check_1a0bd231b1a7_22.first.mode .yes, interpret check_1a0bd231b1a7_22.second.mode .yes) ↔
      (a.applies check_1a0bd231b1a7_22.first = .yes ∧ a.occurrence check_1a0bd231b1a7_22.first = .yes) ∧
      (b.applies check_1a0bd231b1a7_22.second = .yes ∧ b.occurrence check_1a0bd231b1a7_22.second = .yes) :=
  review_iff check_1a0bd231b1a7_22 a b
example : tests check_1a0bd231b1a7_22 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2ca97a172a86
原文节选
第三十二条（节选）　已办理农用地转用审批手续的，集体经济组织应当对原承包方予以公平、合理的补偿，也可以根据本办法第二十八条的规定为原承包方调整土地。
同句分段核对义务与可选行为
-/
def check_1a0bd231b1a7_32 : Rule :=
  ⟨⟨"已办理农用地转用审批手续的，集体经济组织", .duty, "对原承包方予以公平、合理的补偿"⟩, ⟨"也", .option, "根据本办法第二十八条的规定为原承包方调整土地"⟩⟩
theorem rule_1a0bd231b1a7_32 (a b : Evidence) :
    review check_1a0bd231b1a7_32 a b =
      (interpret check_1a0bd231b1a7_32.first.mode .yes, interpret check_1a0bd231b1a7_32.second.mode .yes) ↔
      (a.applies check_1a0bd231b1a7_32.first = .yes ∧ a.occurrence check_1a0bd231b1a7_32.first = .yes) ∧
      (b.applies check_1a0bd231b1a7_32.second = .yes ∧ b.occurrence check_1a0bd231b1a7_32.second = .yes) :=
  review_iff check_1a0bd231b1a7_32 a b
example : tests check_1a0bd231b1a7_32 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十三条（节选）　自治区人民政府应当在每年七月，自治州、设区的市和县（市、区）人民政府应当在每年六至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况。
同句分段核对义务与义务
-/
def check_6b08f83b555a_23 : Rule :=
  ⟨⟨"自治区人民政府", .duty, "在每年七月"⟩, ⟨"自治州、设区的市和县（市、区）人民政府", .duty, "在每年六至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况"⟩⟩
theorem rule_6b08f83b555a_23 (a b : Evidence) :
    review check_6b08f83b555a_23 a b =
      (interpret check_6b08f83b555a_23.first.mode .yes, interpret check_6b08f83b555a_23.second.mode .yes) ↔
      (a.applies check_6b08f83b555a_23.first = .yes ∧ a.occurrence check_6b08f83b555a_23.first = .yes) ∧
      (b.applies check_6b08f83b555a_23.second = .yes ∧ b.occurrence check_6b08f83b555a_23.second = .yes) :=
  review_iff check_6b08f83b555a_23 a b
example : tests check_6b08f83b555a_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第二十六条（节选）　计划调整方案应当在当年九月底前提出；规划纲要调整方案应当在其实施的第四年六月底前提出。
同句分段核对义务与义务
-/
def check_6b08f83b555a_26 : Rule :=
  ⟨⟨"计划调整方案", .duty, "在当年九月底前提出"⟩, ⟨"规划纲要调整方案", .duty, "在其实施的第四年六月底前提出"⟩⟩
theorem rule_6b08f83b555a_26 (a b : Evidence) :
    review check_6b08f83b555a_26 a b =
      (interpret check_6b08f83b555a_26.first.mode .yes, interpret check_6b08f83b555a_26.second.mode .yes) ↔
      (a.applies check_6b08f83b555a_26.first = .yes ∧ a.occurrence check_6b08f83b555a_26.first = .yes) ∧
      (b.applies check_6b08f83b555a_26.second = .yes ∧ b.occurrence check_6b08f83b555a_26.second = .yes) :=
  review_iff check_6b08f83b555a_26 a b
example : tests check_6b08f83b555a_26 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第三十六条（节选）　安置补助费必须专款专用，不得挪作他用。
同句分段核对义务与禁止
-/
def check_07312b78c923_36 : Rule :=
  ⟨⟨"安置补助费", .duty, "专款专用"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_07312b78c923_36 (a b : Evidence) :
    review check_07312b78c923_36 a b =
      (interpret check_07312b78c923_36.first.mode .yes, interpret check_07312b78c923_36.second.mode .yes) ↔
      (a.applies check_07312b78c923_36.first = .yes ∧ a.occurrence check_07312b78c923_36.first = .yes) ∧
      (b.applies check_07312b78c923_36.second = .yes ∧ b.occurrence check_07312b78c923_36.second = .yes) :=
  review_iff check_07312b78c923_36 a b
example : tests check_07312b78c923_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第四十三条（节选）　临时使用土地的单位或者个人，应当编制土地复垦方案；批准临时用地的人民政府自然资源主管部门应当按照有关规定对土地复垦方案进行审核，并监督实施。
同句分段核对义务与义务
-/
def check_07312b78c923_43 : Rule :=
  ⟨⟨"临时使用土地的单位或者个人，", .duty, "编制土地复垦方案"⟩, ⟨"批准临时用地的人民政府自然资源主管部门", .duty, "按照有关规定对土地复垦方案进行审核，并监督实施"⟩⟩
theorem rule_07312b78c923_43 (a b : Evidence) :
    review check_07312b78c923_43 a b =
      (interpret check_07312b78c923_43.first.mode .yes, interpret check_07312b78c923_43.second.mode .yes) ↔
      (a.applies check_07312b78c923_43.first = .yes ∧ a.occurrence check_07312b78c923_43.first = .yes) ∧
      (b.applies check_07312b78c923_43.second = .yes ∧ b.occurrence check_07312b78c923_43.second = .yes) :=
  review_iff check_07312b78c923_43 a b
example : tests check_07312b78c923_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第三条（节选）　城市、镇应当制定城市规划、镇规划，规划区内的建设活动应当符合规划要求。
同句分段核对义务与义务
-/
def check_751548831eca_3 : Rule :=
  ⟨⟨"城市、镇", .duty, "制定城市规划、镇规划"⟩, ⟨"规划区内的建设活动", .duty, "符合规划要求"⟩⟩
theorem rule_751548831eca_3 (a b : Evidence) :
    review check_751548831eca_3 a b =
      (interpret check_751548831eca_3.first.mode .yes, interpret check_751548831eca_3.second.mode .yes) ↔
      (a.applies check_751548831eca_3.first = .yes ∧ a.occurrence check_751548831eca_3.first = .yes) ∧
      (b.applies check_751548831eca_3.second = .yes ∧ b.occurrence check_751548831eca_3.second = .yes) :=
  review_iff check_751548831eca_3 a b
example : tests check_751548831eca_3 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第十三条（节选）　城市、县人民政府城乡规划行政主管部门和镇人民政府，对重要街区、重点景观区、广场、公园、重要交通枢纽用地、城镇主要出入口、公共设施用地以及其他重要地段，可以组织编制修建性详细规划，也可以要求建设单位编制修建性详细规划。
同句分段核对可选行为与可选行为
-/
def check_751548831eca_13 : Rule :=
  ⟨⟨"城市、县人民政府城乡规划行政主管部门和镇人民政府，对重要街区、重点景观区、广场、公园、重要交通枢纽用地、城镇主要出入口、公共设施用地以及其他重要地段，", .option, "组织编制修建性详细规划"⟩, ⟨"也", .option, "要求建设单位编制修建性详细规划"⟩⟩
theorem rule_751548831eca_13 (a b : Evidence) :
    review check_751548831eca_13 a b =
      (interpret check_751548831eca_13.first.mode .yes, interpret check_751548831eca_13.second.mode .yes) ↔
      (a.applies check_751548831eca_13.first = .yes ∧ a.occurrence check_751548831eca_13.first = .yes) ∧
      (b.applies check_751548831eca_13.second = .yes ∧ b.occurrence check_751548831eca_13.second = .yes) :=
  review_iff check_751548831eca_13 a b
example : tests check_751548831eca_13 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十条（节选）　建设单位、建设项目管理单位、工程建设监理单位应当按照规划许可证的规定进行建设和监理；勘察设计单位应当依据城乡规划进行勘察设计。
同句分段核对义务与义务
-/
def check_751548831eca_50 : Rule :=
  ⟨⟨"建设单位、建设项目管理单位、工程建设监理单位", .duty, "按照规划许可证的规定进行建设和监理"⟩, ⟨"勘察设计单位", .duty, "依据城乡规划进行勘察设计"⟩⟩
theorem rule_751548831eca_50 (a b : Evidence) :
    review check_751548831eca_50 a b =
      (interpret check_751548831eca_50.first.mode .yes, interpret check_751548831eca_50.second.mode .yes) ↔
      (a.applies check_751548831eca_50.first = .yes ∧ a.occurrence check_751548831eca_50.first = .yes) ∧
      (b.applies check_751548831eca_50.second = .yes ∧ b.occurrence check_751548831eca_50.second = .yes) :=
  review_iff check_751548831eca_50 a b
example : tests check_751548831eca_50 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第七条（节选）　居民委员会中应当有人数较少的民族的成员，居民委员会主任、副主任中应当有妇女成员。
同句分段核对义务与义务
-/
def check_e7cb6bfaa6d1_7 : Rule :=
  ⟨⟨"居民委员会中", .duty, "有人数较少的民族的成员"⟩, ⟨"居民委员会主任、副主任中", .duty, "有妇女成员"⟩⟩
theorem rule_e7cb6bfaa6d1_7 (a b : Evidence) :
    review check_e7cb6bfaa6d1_7 a b =
      (interpret check_e7cb6bfaa6d1_7.first.mode .yes, interpret check_e7cb6bfaa6d1_7.second.mode .yes) ↔
      (a.applies check_e7cb6bfaa6d1_7.first = .yes ∧ a.occurrence check_e7cb6bfaa6d1_7.first = .yes) ∧
      (b.applies check_e7cb6bfaa6d1_7.second = .yes ∧ b.occurrence check_e7cb6bfaa6d1_7.second = .yes) :=
  review_iff check_e7cb6bfaa6d1_7 a b
example : tests check_e7cb6bfaa6d1_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b49fc6167983
原文节选
第十五条（节选）　就业专项资金应当专款专用，任何单位和个人不得截留、挪用和侵占。
同句分段核对义务与禁止
-/
def check_b55d1ba6d076_15 : Rule :=
  ⟨⟨"就业专项资金", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "截留、挪用和侵占"⟩⟩
theorem rule_b55d1ba6d076_15 (a b : Evidence) :
    review check_b55d1ba6d076_15 a b =
      (interpret check_b55d1ba6d076_15.first.mode .yes, interpret check_b55d1ba6d076_15.second.mode .yes) ↔
      (a.applies check_b55d1ba6d076_15.first = .yes ∧ a.occurrence check_b55d1ba6d076_15.first = .yes) ∧
      (b.applies check_b55d1ba6d076_15.second = .yes ∧ b.occurrence check_b55d1ba6d076_15.second = .yes) :=
  review_iff check_b55d1ba6d076_15 a b
example : tests check_b55d1ba6d076_15 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第七条（节选）　上级工会有权派员督促、指导并帮助下级单位和职工组建工会，有关单位应当予以支持。
同句分段核对权利与义务
-/
def check_f78c1d920c4d_7 : Rule :=
  ⟨⟨"上级工会", .right, "派员督促、指导并帮助下级单位和职工组建工会"⟩, ⟨"有关单位", .duty, "予以支持"⟩⟩
theorem rule_f78c1d920c4d_7 (a b : Evidence) :
    review check_f78c1d920c4d_7 a b =
      (interpret check_f78c1d920c4d_7.first.mode .yes, interpret check_f78c1d920c4d_7.second.mode .yes) ↔
      (a.applies check_f78c1d920c4d_7.first = .yes ∧ a.occurrence check_f78c1d920c4d_7.first = .yes) ∧
      (b.applies check_f78c1d920c4d_7.second = .yes ∧ b.occurrence check_f78c1d920c4d_7.second = .yes) :=
  review_iff check_f78c1d920c4d_7 a b
example : tests check_f78c1d920c4d_7 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第十七条（节选）　上述事项未经职工（代表）大会审议通过、决定的，工会有权要求纠正，有关企业、事业单位应当召开并提交职工（代表）大会进行审议。
同句分段核对权利与义务
-/
def check_f78c1d920c4d_17 : Rule :=
  ⟨⟨"上述事项未经职工（代表）大会审议通过、决定的，工会", .right, "要求纠正"⟩, ⟨"有关企业、事业单位", .duty, "召开并提交职工（代表）大会进行审议"⟩⟩
theorem rule_f78c1d920c4d_17 (a b : Evidence) :
    review check_f78c1d920c4d_17 a b =
      (interpret check_f78c1d920c4d_17.first.mode .yes, interpret check_f78c1d920c4d_17.second.mode .yes) ↔
      (a.applies check_f78c1d920c4d_17.first = .yes ∧ a.occurrence check_f78c1d920c4d_17.first = .yes) ∧
      (b.applies check_f78c1d920c4d_17.second = .yes ∧ b.occurrence check_f78c1d920c4d_17.second = .yes) :=
  review_iff check_f78c1d920c4d_17 a b
example : tests check_f78c1d920c4d_17 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十八条（节选）　建立工会组织的企业、事业单位和机关，应当按照每月全部职工工资总额的２％定期向本单位工会拨付当月的工会经费，本单位工会应当将其中按规定上解的部分按时上缴给地方总工会。
同句分段核对义务与义务
-/
def check_f78c1d920c4d_28 : Rule :=
  ⟨⟨"建立工会组织的企业、事业单位和机关，", .duty, "按照每月全部职工工资总额的２％定期向本单位工会拨付当月的工会经费"⟩, ⟨"本单位工会", .duty, "将其中按规定上解的部分按时上缴给地方总工会"⟩⟩
theorem rule_f78c1d920c4d_28 (a b : Evidence) :
    review check_f78c1d920c4d_28 a b =
      (interpret check_f78c1d920c4d_28.first.mode .yes, interpret check_f78c1d920c4d_28.second.mode .yes) ↔
      (a.applies check_f78c1d920c4d_28.first = .yes ∧ a.occurrence check_f78c1d920c4d_28.first = .yes) ∧
      (b.applies check_f78c1d920c4d_28.second = .yes ∧ b.occurrence check_f78c1d920c4d_28.second = .yes) :=
  review_iff check_f78c1d920c4d_28 a b
example : tests check_f78c1d920c4d_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十二条（节选）　工会应当根据经费独立原则依法自主管理其财产和经费，任何组织和个人不得侵占、挪用和任意调拨。
同句分段核对义务与禁止
-/
def check_f78c1d920c4d_32 : Rule :=
  ⟨⟨"工会", .duty, "根据经费独立原则依法自主管理其财产和经费"⟩, ⟨"任何组织和个人", .ban, "侵占、挪用和任意调拨"⟩⟩
theorem rule_f78c1d920c4d_32 (a b : Evidence) :
    review check_f78c1d920c4d_32 a b =
      (interpret check_f78c1d920c4d_32.first.mode .yes, interpret check_f78c1d920c4d_32.second.mode .yes) ↔
      (a.applies check_f78c1d920c4d_32.first = .yes ∧ a.occurrence check_f78c1d920c4d_32.first = .yes) ∧
      (b.applies check_f78c1d920c4d_32.second = .yes ∧ b.occurrence check_f78c1d920c4d_32.second = .yes) :=
  review_iff check_f78c1d920c4d_32 a b
example : tests check_f78c1d920c4d_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十二条（节选）　对文物保护单位进行保护维修，应保持文物原有的整体性，不得改变文物的结构和原状，不得对不可移动文物及其附属物进行改建、添建、损毁、拆除。
同句分段核对禁止与禁止
-/
def check_65f87b0c8753_22 : Rule :=
  ⟨⟨"对文物保护单位进行保护维修，应保持文物原有的整体性，", .ban, "改变文物的结构和原状"⟩, ⟨"", .ban, "对不可移动文物及其附属物进行改建、添建、损毁、拆除"⟩⟩
theorem rule_65f87b0c8753_22 (a b : Evidence) :
    review check_65f87b0c8753_22 a b =
      (interpret check_65f87b0c8753_22.first.mode .yes, interpret check_65f87b0c8753_22.second.mode .yes) ↔
      (a.applies check_65f87b0c8753_22.first = .yes ∧ a.occurrence check_65f87b0c8753_22.first = .yes) ∧
      (b.applies check_65f87b0c8753_22.second = .yes ∧ b.occurrence check_65f87b0c8753_22.second = .yes) :=
  review_iff check_65f87b0c8753_22 a b
example : tests check_65f87b0c8753_22 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十六条（节选）　考古发掘的文物应当登记造册，妥善保管，任何单位和个人不得侵占。
同句分段核对义务与禁止
-/
def check_65f87b0c8753_26 : Rule :=
  ⟨⟨"考古发掘的文物", .duty, "登记造册，妥善保管"⟩, ⟨"任何单位和个人", .ban, "侵占"⟩⟩
theorem rule_65f87b0c8753_26 (a b : Evidence) :
    review check_65f87b0c8753_26 a b =
      (interpret check_65f87b0c8753_26.first.mode .yes, interpret check_65f87b0c8753_26.second.mode .yes) ↔
      (a.applies check_65f87b0c8753_26.first = .yes ∧ a.occurrence check_65f87b0c8753_26.first = .yes) ∧
      (b.applies check_65f87b0c8753_26.second = .yes ∧ b.occurrence check_65f87b0c8753_26.second = .yes) :=
  review_iff check_65f87b0c8753_26 a b
example : tests check_65f87b0c8753_26 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d718e5af52dca
原文节选
第二十七条（节选）　珍贵文物藏品档案应当报自治区文物行政部门备案，一般文物藏品档案应当报上一级文物行政部门备案。
同句分段核对义务与义务
-/
def check_65f87b0c8753_27 : Rule :=
  ⟨⟨"珍贵文物藏品档案", .duty, "报自治区文物行政部门备案"⟩, ⟨"一般文物藏品档案", .duty, "报上一级文物行政部门备案"⟩⟩
theorem rule_65f87b0c8753_27 (a b : Evidence) :
    review check_65f87b0c8753_27 a b =
      (interpret check_65f87b0c8753_27.first.mode .yes, interpret check_65f87b0c8753_27.second.mode .yes) ↔
      (a.applies check_65f87b0c8753_27.first = .yes ∧ a.occurrence check_65f87b0c8753_27.first = .yes) ∧
      (b.applies check_65f87b0c8753_27.second = .yes ∧ b.occurrence check_65f87b0c8753_27.second = .yes) :=
  review_iff check_65f87b0c8753_27 a b
example : tests check_65f87b0c8753_27 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十四条（节选）　县（市、区）人民政府农业部门、财政部门或者乡（镇）人民政府负责组织村民委员会成员任期和离任经济责任审计，审计结果应当公布，其中离任经济责任审计结果应当在下一届村民委员会选举之前公布。
同句分段核对义务与义务
-/
def check_e86281f5d44d_24 : Rule :=
  ⟨⟨"县（市、区）人民政府农业部门、财政部门或者乡（镇）人民政府负责组织村民委员会成员任期和离任经济责任审计，审计结果", .duty, "公布"⟩, ⟨"其中离任经济责任审计结果", .duty, "在下一届村民委员会选举之前公布"⟩⟩
theorem rule_e86281f5d44d_24 (a b : Evidence) :
    review check_e86281f5d44d_24 a b =
      (interpret check_e86281f5d44d_24.first.mode .yes, interpret check_e86281f5d44d_24.second.mode .yes) ↔
      (a.applies check_e86281f5d44d_24.first = .yes ∧ a.occurrence check_e86281f5d44d_24.first = .yes) ∧
      (b.applies check_e86281f5d44d_24.second = .yes ∧ b.occurrence check_e86281f5d44d_24.second = .yes) :=
  review_iff check_e86281f5d44d_24 a b
example : tests check_e86281f5d44d_24 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第五条（节选）　自治区水行政主管部门可以在自治区确定的重要河流、湖泊和跨州、市（地）的河流、湖泊设立流域管理机构，州、市（地）水行政主管部门可以在跨县（市）的河流、湖泊设立流域管理机构。
同句分段核对可选行为与可选行为
-/
def check_c4b4ccb13a8e_5 : Rule :=
  ⟨⟨"自治区水行政主管部门", .option, "在自治区确定的重要河流、湖泊和跨州、市（地）的河流、湖泊设立流域管理机构"⟩, ⟨"州、市（地）水行政主管部门", .option, "在跨县（市）的河流、湖泊设立流域管理机构"⟩⟩
theorem rule_c4b4ccb13a8e_5 (a b : Evidence) :
    review check_c4b4ccb13a8e_5 a b =
      (interpret check_c4b4ccb13a8e_5.first.mode .yes, interpret check_c4b4ccb13a8e_5.second.mode .yes) ↔
      (a.applies check_c4b4ccb13a8e_5.first = .yes ∧ a.occurrence check_c4b4ccb13a8e_5.first = .yes) ∧
      (b.applies check_c4b4ccb13a8e_5.second = .yes ∧ b.occurrence check_c4b4ccb13a8e_5.second = .yes) :=
  review_iff check_c4b4ccb13a8e_5 a b
example : tests check_c4b4ccb13a8e_5 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第八条（节选）　流域范围内的区域规划应当服从流域规划，专业规划应当服从综合规划。
同句分段核对义务与义务
-/
def check_c4b4ccb13a8e_8 : Rule :=
  ⟨⟨"流域范围内的区域规划", .duty, "服从流域规划"⟩, ⟨"专业规划", .duty, "服从综合规划"⟩⟩
theorem rule_c4b4ccb13a8e_8 (a b : Evidence) :
    review check_c4b4ccb13a8e_8 a b =
      (interpret check_c4b4ccb13a8e_8.first.mode .yes, interpret check_c4b4ccb13a8e_8.second.mode .yes) ↔
      (a.applies check_c4b4ccb13a8e_8.first = .yes ∧ a.occurrence check_c4b4ccb13a8e_8.first = .yes) ∧
      (b.applies check_c4b4ccb13a8e_8.second = .yes ∧ b.occurrence check_c4b4ccb13a8e_8.second = .yes) :=
  review_iff check_c4b4ccb13a8e_8 a b
example : tests check_c4b4ccb13a8e_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第九条（节选）　规划一经批准，必须严格执行，任何单位和个人不得违背。
同句分段核对义务与禁止
-/
def check_c4b4ccb13a8e_9 : Rule :=
  ⟨⟨"规划一经批准，", .duty, "严格执行"⟩, ⟨"任何单位和个人", .ban, "违背"⟩⟩
theorem rule_c4b4ccb13a8e_9 (a b : Evidence) :
    review check_c4b4ccb13a8e_9 a b =
      (interpret check_c4b4ccb13a8e_9.first.mode .yes, interpret check_c4b4ccb13a8e_9.second.mode .yes) ↔
      (a.applies check_c4b4ccb13a8e_9.first = .yes ∧ a.occurrence check_c4b4ccb13a8e_9.first = .yes) ∧
      (b.applies check_c4b4ccb13a8e_9.second = .yes ∧ b.occurrence check_c4b4ccb13a8e_9.second = .yes) :=
  review_iff check_c4b4ccb13a8e_9 a b
example : tests check_c4b4ccb13a8e_9 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第三十三条（节选）　水费应当按国家和自治区有关规定主要用于水工程的维护和运行管理，不得挪作他用。
同句分段核对义务与禁止
-/
def check_c4b4ccb13a8e_33 : Rule :=
  ⟨⟨"水费", .duty, "按国家和自治区有关规定主要用于水工程的维护和运行管理"⟩, ⟨"", .ban, "挪作他用"⟩⟩
theorem rule_c4b4ccb13a8e_33 (a b : Evidence) :
    review check_c4b4ccb13a8e_33 a b =
      (interpret check_c4b4ccb13a8e_33.first.mode .yes, interpret check_c4b4ccb13a8e_33.second.mode .yes) ↔
      (a.applies check_c4b4ccb13a8e_33.first = .yes ∧ a.occurrence check_c4b4ccb13a8e_33.first = .yes) ∧
      (b.applies check_c4b4ccb13a8e_33.second = .yes ∧ b.occurrence check_c4b4ccb13a8e_33.second = .yes) :=
  review_iff check_c4b4ccb13a8e_33 a b
example : tests check_c4b4ccb13a8e_33 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十二条（节选）　依法接受分包的单位应当具备相应的测绘资质，并不得再次分包。
同句分段核对义务与禁止
-/
def check_4b95d4548d2d_22 : Rule :=
  ⟨⟨"依法接受分包的单位", .duty, "具备相应的测绘资质"⟩, ⟨"并", .ban, "再次分包"⟩⟩
theorem rule_4b95d4548d2d_22 (a b : Evidence) :
    review check_4b95d4548d2d_22 a b =
      (interpret check_4b95d4548d2d_22.first.mode .yes, interpret check_4b95d4548d2d_22.second.mode .yes) ↔
      (a.applies check_4b95d4548d2d_22.first = .yes ∧ a.occurrence check_4b95d4548d2d_22.first = .yes) ∧
      (b.applies check_4b95d4548d2d_22.second = .yes ∧ b.occurrence check_4b95d4548d2d_22.second = .yes) :=
  review_iff check_4b95d4548d2d_22 a b
example : tests check_4b95d4548d2d_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第二十条（节选）　在重要渔业水域和水产养殖、水产种植资源保护区内不得新建排污口，对原有排污口应当按规定限期进行治理。
同句分段核对禁止与义务
-/
def check_671a464ead47_20 : Rule :=
  ⟨⟨"在重要渔业水域和水产养殖、水产种植资源保护区内", .ban, "新建排污口"⟩, ⟨"对原有排污口", .duty, "按规定限期进行治理"⟩⟩
theorem rule_671a464ead47_20 (a b : Evidence) :
    review check_671a464ead47_20 a b =
      (interpret check_671a464ead47_20.first.mode .yes, interpret check_671a464ead47_20.second.mode .yes) ↔
      (a.applies check_671a464ead47_20.first = .yes ∧ a.occurrence check_671a464ead47_20.first = .yes) ∧
      (b.applies check_671a464ead47_20.second = .yes ∧ b.occurrence check_671a464ead47_20.second = .yes) :=
  review_iff check_671a464ead47_20 a b
example : tests check_671a464ead47_20 =
    [.breach, .absent, .notSeen, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .breach] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十二条（节选）　煤矿建设项目的设计、施工，应当符合环境保护的要求，环境保护设施应当与主体工程同时设计、同时施工、同时验收、同时投入使用。
同句分段核对义务与义务
-/
def check_c204dc3959b8_12 : Rule :=
  ⟨⟨"煤矿建设项目的设计、施工，", .duty, "符合环境保护的要求"⟩, ⟨"环境保护设施", .duty, "与主体工程同时设计、同时施工、同时验收、同时投入使用"⟩⟩
theorem rule_c204dc3959b8_12 (a b : Evidence) :
    review check_c204dc3959b8_12 a b =
      (interpret check_c204dc3959b8_12.first.mode .yes, interpret check_c204dc3959b8_12.second.mode .yes) ↔
      (a.applies check_c204dc3959b8_12.first = .yes ∧ a.occurrence check_c204dc3959b8_12.first = .yes) ∧
      (b.applies check_c204dc3959b8_12.second = .yes ∧ b.occurrence check_c204dc3959b8_12.second = .yes) :=
  review_iff check_c204dc3959b8_12 a b
example : tests check_c204dc3959b8_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
