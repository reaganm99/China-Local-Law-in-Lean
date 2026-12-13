import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十一条（节选）　传统村落建设控制地带新建、扩建、改建、修缮建筑物、构筑物，应当与传统村落整体风貌相协调，不得影响传统村落核心保护范围轮廓线和主要视线走廊。
同句分段核对义务与禁止
-/
def check_7bc50d582a7c_21 : Rule :=
  ⟨⟨"传统村落建设控制地带新建、扩建、改建、修缮建筑物、构筑物，", .duty, "与传统村落整体风貌相协调"⟩, ⟨"", .ban, "影响传统村落核心保护范围轮廓线和主要视线走廊"⟩⟩
theorem rule_7bc50d582a7c_21 (a b : Evidence) :
    review check_7bc50d582a7c_21 a b =
      (interpret check_7bc50d582a7c_21.first.mode .yes, interpret check_7bc50d582a7c_21.second.mode .yes) ↔
      (a.applies check_7bc50d582a7c_21.first = .yes ∧ a.occurrence check_7bc50d582a7c_21.first = .yes) ∧
      (b.applies check_7bc50d582a7c_21.second = .yes ∧ b.occurrence check_7bc50d582a7c_21.second = .yes) :=
  review_iff check_7bc50d582a7c_21 a b
example : tests check_7bc50d582a7c_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黄南藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b570d9b15712
原文节选
第二十二条（节选）　利害关系人要求听证的，应当在公示期间提出，审批机关应当在公示期满后20日内组织听证。
同句分段核对义务与义务
-/
def check_7bc50d582a7c_22 : Rule :=
  ⟨⟨"利害关系人要求听证的，", .duty, "在公示期间提出"⟩, ⟨"审批机关", .duty, "在公示期满后20日内组织听证"⟩⟩
theorem rule_7bc50d582a7c_22 (a b : Evidence) :
    review check_7bc50d582a7c_22 a b =
      (interpret check_7bc50d582a7c_22.first.mode .yes, interpret check_7bc50d582a7c_22.second.mode .yes) ↔
      (a.applies check_7bc50d582a7c_22.first = .yes ∧ a.occurrence check_7bc50d582a7c_22.first = .yes) ∧
      (b.applies check_7bc50d582a7c_22.second = .yes ∧ b.occurrence check_7bc50d582a7c_22.second = .yes) :=
  review_iff check_7bc50d582a7c_22 a b
example : tests check_7bc50d582a7c_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第十七条（节选）　在水功能区依法从事工程建设以及养殖、旅游、水上运动等开发利用活动的，不得影响本水功能区及相邻水功能区的水域使用功能，不得降低水功能区相应的水环境质量标准，确保水生态安全。
同句分段核对禁止与禁止
-/
def check_77c69c4c8cf1_17 : Rule :=
  ⟨⟨"在水功能区依法从事工程建设以及养殖、旅游、水上运动等开发利用活动的，", .ban, "影响本水功能区及相邻水功能区的水域使用功能"⟩, ⟨"", .ban, "降低水功能区相应的水环境质量标准，确保水生态安全"⟩⟩
theorem rule_77c69c4c8cf1_17 (a b : Evidence) :
    review check_77c69c4c8cf1_17 a b =
      (interpret check_77c69c4c8cf1_17.first.mode .yes, interpret check_77c69c4c8cf1_17.second.mode .yes) ↔
      (a.applies check_77c69c4c8cf1_17.first = .yes ∧ a.occurrence check_77c69c4c8cf1_17.first = .yes) ∧
      (b.applies check_77c69c4c8cf1_17.second = .yes ∧ b.occurrence check_77c69c4c8cf1_17.second = .yes) :=
  review_iff check_77c69c4c8cf1_17 a b
example : tests check_77c69c4c8cf1_17 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第二十八条（节选）　建设项目的建设和生产运行，应当按照取水许可取用水资源，不得挤占生活和生态环境用水。
同句分段核对义务与禁止
-/
def check_77c69c4c8cf1_28 : Rule :=
  ⟨⟨"建设项目的建设和生产运行，", .duty, "按照取水许可取用水资源"⟩, ⟨"", .ban, "挤占生活和生态环境用水"⟩⟩
theorem rule_77c69c4c8cf1_28 (a b : Evidence) :
    review check_77c69c4c8cf1_28 a b =
      (interpret check_77c69c4c8cf1_28.first.mode .yes, interpret check_77c69c4c8cf1_28.second.mode .yes) ↔
      (a.applies check_77c69c4c8cf1_28.first = .yes ∧ a.occurrence check_77c69c4c8cf1_28.first = .yes) ∧
      (b.applies check_77c69c4c8cf1_28.second = .yes ∧ b.occurrence check_77c69c4c8cf1_28.second = .yes) :=
  review_iff check_77c69c4c8cf1_28 a b
example : tests check_77c69c4c8cf1_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第三十条（节选）　入河（湖）排污口设置单位应当每年向县级人民政府生态环境主管部门报告入河（湖）排污情况，不得拒报、瞒报或者谎报。
同句分段核对义务与禁止
-/
def check_77c69c4c8cf1_30 : Rule :=
  ⟨⟨"入河（湖）排污口设置单位", .duty, "每年向县级人民政府生态环境主管部门报告入河（湖）排污情况"⟩, ⟨"", .ban, "拒报、瞒报或者谎报"⟩⟩
theorem rule_77c69c4c8cf1_30 (a b : Evidence) :
    review check_77c69c4c8cf1_30 a b =
      (interpret check_77c69c4c8cf1_30.first.mode .yes, interpret check_77c69c4c8cf1_30.second.mode .yes) ↔
      (a.applies check_77c69c4c8cf1_30.first = .yes ∧ a.occurrence check_77c69c4c8cf1_30.first = .yes) ∧
      (b.applies check_77c69c4c8cf1_30.second = .yes ∧ b.occurrence check_77c69c4c8cf1_30.second = .yes) :=
  review_iff check_77c69c4c8cf1_30 a b
example : tests check_77c69c4c8cf1_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黄南藏族自治州水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
原文节选
第四十五条（节选）　发现涉及其他部门执法管辖范围的违法行为时，应当及时通报有关部门，有关部门应当及时进行查处并反馈处理情况。
同句分段核对义务与义务
-/
def check_77c69c4c8cf1_45 : Rule :=
  ⟨⟨"发现涉及其他部门执法管辖范围的违法行为时，", .duty, "及时通报有关部门"⟩, ⟨"有关部门", .duty, "及时进行查处并反馈处理情况"⟩⟩
theorem rule_77c69c4c8cf1_45 (a b : Evidence) :
    review check_77c69c4c8cf1_45 a b =
      (interpret check_77c69c4c8cf1_45.first.mode .yes, interpret check_77c69c4c8cf1_45.second.mode .yes) ↔
      (a.applies check_77c69c4c8cf1_45.first = .yes ∧ a.occurrence check_77c69c4c8cf1_45.first = .yes) ∧
      (b.applies check_77c69c4c8cf1_45.second = .yes ∧ b.occurrence check_77c69c4c8cf1_45.second = .yes) :=
  review_iff check_77c69c4c8cf1_45 a b
example : tests check_77c69c4c8cf1_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《黄南藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443e159a06ec5
原文节选
第二十六条（节选）　在热贡文化生态保护区内从事生产、建设开发，应当符合热贡文化生态保护区的总体保护规划，不得破坏非物质文化遗产所依存的建筑物、场所、遗迹等古村落整体风貌。
同句分段核对义务与禁止
-/
def check_dd80a416f643_26 : Rule :=
  ⟨⟨"在热贡文化生态保护区内从事生产、建设开发，", .duty, "符合热贡文化生态保护区的总体保护规划"⟩, ⟨"", .ban, "破坏非物质文化遗产所依存的建筑物、场所、遗迹等古村落整体风貌"⟩⟩
theorem rule_dd80a416f643_26 (a b : Evidence) :
    review check_dd80a416f643_26 a b =
      (interpret check_dd80a416f643_26.first.mode .yes, interpret check_dd80a416f643_26.second.mode .yes) ↔
      (a.applies check_dd80a416f643_26.first = .yes ∧ a.occurrence check_dd80a416f643_26.first = .yes) ∧
      (b.applies check_dd80a416f643_26.second = .yes ∧ b.occurrence check_dd80a416f643_26.second = .yes) :=
  review_iff check_dd80a416f643_26 a b
example : tests check_dd80a416f643_26 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《黄南藏族自治州黄河支流保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2693382e2b89
原文节选
第十六条（节选）　作业完成后，应当及时恢复生态和恢复河流原态，水行政主管部门应当会同有关部门依规验收河道恢复、生态恢复等情况。
同句分段核对义务与义务
-/
def check_9b4c7cf3796f_16 : Rule :=
  ⟨⟨"作业完成后，", .duty, "及时恢复生态和恢复河流原态"⟩, ⟨"水行政主管部门", .duty, "会同有关部门依规验收河道恢复、生态恢复等情况"⟩⟩
theorem rule_9b4c7cf3796f_16 (a b : Evidence) :
    review check_9b4c7cf3796f_16 a b =
      (interpret check_9b4c7cf3796f_16.first.mode .yes, interpret check_9b4c7cf3796f_16.second.mode .yes) ↔
      (a.applies check_9b4c7cf3796f_16.first = .yes ∧ a.occurrence check_9b4c7cf3796f_16.first = .yes) ∧
      (b.applies check_9b4c7cf3796f_16.second = .yes ∧ b.occurrence check_9b4c7cf3796f_16.second = .yes) :=
  review_iff check_9b4c7cf3796f_16 a b
example : tests check_9b4c7cf3796f_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
