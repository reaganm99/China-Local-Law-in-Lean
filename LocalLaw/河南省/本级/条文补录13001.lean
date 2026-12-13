import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十二条（节选）　省人民代表大会补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，全国人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_f58f26040028_52 : Rule :=
  ⟨⟨"省人民代表大会补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，全国人民代表大会代表时，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_f58f26040028_52 (a b : Evidence) :
    review check_f58f26040028_52 a b =
      (interpret check_f58f26040028_52.first.mode .yes, interpret check_f58f26040028_52.second.mode .yes) ↔
      (a.applies check_f58f26040028_52.first = .yes ∧ a.occurrence check_f58f26040028_52.first = .yes) ∧
      (b.applies check_f58f26040028_52.second = .yes ∧ b.occurrence check_f58f26040028_52.second = .yes) :=
  review_iff check_f58f26040028_52 a b
example : tests check_f58f26040028_52 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第十五条（节选）　对港区内需要同时使用土地和港口岸线的港口设施项目，所需的土地和港口岸线应当由同一主体使用，使用期限应当保持协调。
同句分段核对义务与义务
-/
def check_35f68b6191dd_15 : Rule :=
  ⟨⟨"对港区内需要同时使用土地和港口岸线的港口设施项目，所需的土地和港口岸线", .duty, "由同一主体使用"⟩, ⟨"使用期限", .duty, "保持协调"⟩⟩
theorem rule_35f68b6191dd_15 (a b : Evidence) :
    review check_35f68b6191dd_15 a b =
      (interpret check_35f68b6191dd_15.first.mode .yes, interpret check_35f68b6191dd_15.second.mode .yes) ↔
      (a.applies check_35f68b6191dd_15.first = .yes ∧ a.occurrence check_35f68b6191dd_15.first = .yes) ∧
      (b.applies check_35f68b6191dd_15.second = .yes ∧ b.occurrence check_35f68b6191dd_15.second = .yes) :=
  review_iff check_35f68b6191dd_15 a b
example : tests check_35f68b6191dd_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第三十五条（节选）　由选民直接选举人民代表大会代表的，代表候选人的人数应当多于应选代表名额的三分之一至一倍；由省、设区的市、不设区的市、市辖区、县人民代表大会选举上一级人民代表大会代表的，代表候选人的人数应当多于应选代表名额的五分之一至二分之一。
同句分段核对义务与义务
-/
def check_e172c3ca7463_35 : Rule :=
  ⟨⟨"由选民直接选举人民代表大会代表的，代表候选人的人数", .duty, "多于应选代表名额的三分之一至一倍"⟩, ⟨"由省、设区的市、不设区的市、市辖区、县人民代表大会选举上一级人民代表大会代表的，代表候选人的人数", .duty, "多于应选代表名额的五分之一至二分之一"⟩⟩
theorem rule_e172c3ca7463_35 (a b : Evidence) :
    review check_e172c3ca7463_35 a b =
      (interpret check_e172c3ca7463_35.first.mode .yes, interpret check_e172c3ca7463_35.second.mode .yes) ↔
      (a.applies check_e172c3ca7463_35.first = .yes ∧ a.occurrence check_e172c3ca7463_35.first = .yes) ∧
      (b.applies check_e172c3ca7463_35.second = .yes ∧ b.occurrence check_e172c3ca7463_35.second = .yes) :=
  review_iff check_e172c3ca7463_35 a b
example : tests check_e172c3ca7463_35 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第五十二条（节选）　有关行政监督部门应当将监督过程中发现的违法行为，及时以书面形式通知项目审批部门，项目审批部门可以根据情况依法暂停项目执行或者暂停资金拨付。
同句分段核对义务与可选行为
-/
def check_25a91bd07b24_52 : Rule :=
  ⟨⟨"有关行政监督部门", .duty, "将监督过程中发现的违法行为，及时以书面形式通知项目审批部门"⟩, ⟨"项目审批部门", .option, "根据情况依法暂停项目执行或者暂停资金拨付"⟩⟩
theorem rule_25a91bd07b24_52 (a b : Evidence) :
    review check_25a91bd07b24_52 a b =
      (interpret check_25a91bd07b24_52.first.mode .yes, interpret check_25a91bd07b24_52.second.mode .yes) ↔
      (a.applies check_25a91bd07b24_52.first = .yes ∧ a.occurrence check_25a91bd07b24_52.first = .yes) ∧
      (b.applies check_25a91bd07b24_52.second = .yes ∧ b.occurrence check_25a91bd07b24_52.second = .yes) :=
  review_iff check_25a91bd07b24_52 a b
example : tests check_25a91bd07b24_52 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三十七条（节选）　县级以上人民政府或者其授权的部门在处理水事纠纷时，有权采取临时处置措施，有关各方或者当事人必须服从。
同句分段核对权利与义务
-/
def check_3241d34b8d9a_37 : Rule :=
  ⟨⟨"县级以上人民政府或者其授权的部门在处理水事纠纷时，", .right, "采取临时处置措施"⟩, ⟨"有关各方或者当事人", .duty, "服从"⟩⟩
theorem rule_3241d34b8d9a_37 (a b : Evidence) :
    review check_3241d34b8d9a_37 a b =
      (interpret check_3241d34b8d9a_37.first.mode .yes, interpret check_3241d34b8d9a_37.second.mode .yes) ↔
      (a.applies check_3241d34b8d9a_37.first = .yes ∧ a.occurrence check_3241d34b8d9a_37.first = .yes) ∧
      (b.applies check_3241d34b8d9a_37.second = .yes ∧ b.occurrence check_3241d34b8d9a_37.second = .yes) :=
  review_iff check_3241d34b8d9a_37 a b
example : tests check_3241d34b8d9a_37 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第八条（节选）　消费者有权检举、控告侵害消费者合法权益的行为和国家机关及其工作人员在保护消费者合法权益工作中的违法失职行为，有权对保护消费者合法权益工作提出批评、建议。
同句分段核对权利与权利
-/
def check_c45a9b0f604d_8 : Rule :=
  ⟨⟨"消费者", .right, "检举、控告侵害消费者合法权益的行为和国家机关及其工作人员在保护消费者合法权益工作中的违法失职行为"⟩, ⟨"", .right, "对保护消费者合法权益工作提出批评、建议"⟩⟩
theorem rule_c45a9b0f604d_8 (a b : Evidence) :
    review check_c45a9b0f604d_8 a b =
      (interpret check_c45a9b0f604d_8.first.mode .yes, interpret check_c45a9b0f604d_8.second.mode .yes) ↔
      (a.applies check_c45a9b0f604d_8.first = .yes ∧ a.occurrence check_c45a9b0f604d_8.first = .yes) ∧
      (b.applies check_c45a9b0f604d_8.second = .yes ∧ b.occurrence check_c45a9b0f604d_8.second = .yes) :=
  review_iff check_c45a9b0f604d_8 a b
example : tests check_c45a9b0f604d_8 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第三十七条（节选）　省人民政府统计机构在监督检查中发现弄虚作假等统计违法行为，可以直接约谈或者要求省辖市人民政府统计机构约谈下级人民政府统计机构主要负责人；问题涉及范围广或者情节严重的，可以直接约谈或者要求省辖市人民政府统计机构约谈下级人民政府主要负责人，并责令限期改正。
同句分段核对可选行为与可选行为
-/
def check_13b32714f667_37 : Rule :=
  ⟨⟨"省人民政府统计机构在监督检查中发现弄虚作假等统计违法行为，", .option, "直接约谈或者要求省辖市人民政府统计机构约谈下级人民政府统计机构主要负责人"⟩, ⟨"问题涉及范围广或者情节严重的，", .option, "直接约谈或者要求省辖市人民政府统计机构约谈下级人民政府主要负责人，并责令限期改正"⟩⟩
theorem rule_13b32714f667_37 (a b : Evidence) :
    review check_13b32714f667_37 a b =
      (interpret check_13b32714f667_37.first.mode .yes, interpret check_13b32714f667_37.second.mode .yes) ↔
      (a.applies check_13b32714f667_37.first = .yes ∧ a.occurrence check_13b32714f667_37.first = .yes) ∧
      (b.applies check_13b32714f667_37.second = .yes ∧ b.occurrence check_13b32714f667_37.second = .yes) :=
  review_iff check_13b32714f667_37 a b
example : tests check_13b32714f667_37 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第十七条（节选）　劳动合同可以约定试用期，试用期的期限应当符合国家规定。
同句分段核对可选行为与义务
-/
def check_22cf6d0080c0_17 : Rule :=
  ⟨⟨"劳动合同", .option, "约定试用期"⟩, ⟨"试用期的期限", .duty, "符合国家规定"⟩⟩
theorem rule_22cf6d0080c0_17 (a b : Evidence) :
    review check_22cf6d0080c0_17 a b =
      (interpret check_22cf6d0080c0_17.first.mode .yes, interpret check_22cf6d0080c0_17.second.mode .yes) ↔
      (a.applies check_22cf6d0080c0_17.first = .yes ∧ a.occurrence check_22cf6d0080c0_17.first = .yes) ∧
      (b.applies check_22cf6d0080c0_17.second = .yes ∧ b.occurrence check_22cf6d0080c0_17.second = .yes) :=
  review_iff check_22cf6d0080c0_17 a b
example : tests check_22cf6d0080c0_17 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
