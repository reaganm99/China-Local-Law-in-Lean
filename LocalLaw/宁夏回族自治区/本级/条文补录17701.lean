import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十一条（节选）　供用电设施的设计、建设、安装、试验和运行，应当符合国家标准或者电力行业标准，不得使用国家淘汰和影响电网安全、环境保护以及人身安全的电力设备和技术。
相邻行为分别核对义务与禁止
-/
def check_83a6481c4672_11 : Rule :=
  ⟨⟨"供用电设施的设计、建设、安装、试验和运行，", .duty, "符合国家标准或者电力行业标准"⟩, ⟨"", .ban, "使用国家淘汰和影响电网安全、环境保护以及人身安全的电力设备和技术"⟩⟩
theorem rule_83a6481c4672_11 (a b : Evidence) :
    review check_83a6481c4672_11 a b =
      (interpret check_83a6481c4672_11.first.mode .yes, interpret check_83a6481c4672_11.second.mode .yes) ↔
      (a.applies check_83a6481c4672_11.first = .yes ∧ a.occurrence check_83a6481c4672_11.first = .yes) ∧
      (b.applies check_83a6481c4672_11.second = .yes ∧ b.occurrence check_83a6481c4672_11.second = .yes) :=
  review_iff check_83a6481c4672_11 a b
example : tests check_83a6481c4672_11 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第五十四条（节选）　妇女合法权益受到侵害的，有权要求有关部门依法处理，可以依法向仲裁机构申请仲裁，或者向人民法院起诉；
相邻行为分别核对权利与可选行为
-/
def check_16696bd43dac_54 : Rule :=
  ⟨⟨"妇女合法权益受到侵害的，", .right, "要求有关部门依法处理"⟩, ⟨"", .option, "依法向仲裁机构申请仲裁，或者向人民法院起诉"⟩⟩
theorem rule_16696bd43dac_54 (a b : Evidence) :
    review check_16696bd43dac_54 a b =
      (interpret check_16696bd43dac_54.first.mode .yes, interpret check_16696bd43dac_54.second.mode .yes) ↔
      (a.applies check_16696bd43dac_54.first = .yes ∧ a.occurrence check_16696bd43dac_54.first = .yes) ∧
      (b.applies check_16696bd43dac_54.second = .yes ∧ b.occurrence check_16696bd43dac_54.second = .yes) :=
  review_iff check_16696bd43dac_54 a b
example : tests check_16696bd43dac_54 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c5321b007796
原文节选
第三十五条（节选）　选举委员会或者人民代表大会主席团应当向选民或者代表介绍代表候选人情况，推荐代表候选人的各政党、各人民团体和选民、代表，都可以在选民小组或者代表小组会议上介绍代表候选人的情况。
相邻行为分别核对义务与可选行为
-/
def check_da67b11b6fa3_35 : Rule :=
  ⟨⟨"选举委员会或者人民代表大会主席团", .duty, "向选民或者代表介绍代表候选人情况，推荐代表候选人的各政党、各人民团体和选民、代表"⟩, ⟨"都", .option, "在选民小组或者代表小组会议上介绍代表候选人的情况"⟩⟩
theorem rule_da67b11b6fa3_35 (a b : Evidence) :
    review check_da67b11b6fa3_35 a b =
      (interpret check_da67b11b6fa3_35.first.mode .yes, interpret check_da67b11b6fa3_35.second.mode .yes) ↔
      (a.applies check_da67b11b6fa3_35.first = .yes ∧ a.occurrence check_da67b11b6fa3_35.first = .yes) ∧
      (b.applies check_da67b11b6fa3_35.second = .yes ∧ b.occurrence check_da67b11b6fa3_35.second = .yes) :=
  review_iff check_da67b11b6fa3_35 a b
example : tests check_da67b11b6fa3_35 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b808d7aec
原文节选
第十五条（节选）　集会、游行、示威的负责人必须随时保持与人民警察现场负责人的联系，负责维持秩序，并应当指定参加集会、游行、示威人数十分之一的人员协助人民警察维持秩序，严格防止其他人员加入。
相邻行为分别核对义务与义务
-/
def check_a9b58b671801_15 : Rule :=
  ⟨⟨"集会、游行、示威的负责人", .duty, "随时保持与人民警察现场负责人的联系，负责维持秩序"⟩, ⟨"并", .duty, "指定参加集会、游行、示威人数十分之一的人员协助人民警察维持秩序，严格防止其他人员加入"⟩⟩
theorem rule_a9b58b671801_15 (a b : Evidence) :
    review check_a9b58b671801_15 a b =
      (interpret check_a9b58b671801_15.first.mode .yes, interpret check_a9b58b671801_15.second.mode .yes) ↔
      (a.applies check_a9b58b671801_15.first = .yes ∧ a.occurrence check_a9b58b671801_15.first = .yes) ∧
      (b.applies check_a9b58b671801_15.second = .yes ∧ b.occurrence check_a9b58b671801_15.second = .yes) :=
  review_iff check_a9b58b671801_15 a b
example : tests check_a9b58b671801_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十二条（节选）　中介组织应当就有关订立合同的事项向家庭服务人员和家庭服务消费者如实告知，不得隐瞒与订立合同有关的重要事实或者提供虚假信息，对执业中知悉的个人隐私及其他秘密事项予以保密。
相邻行为分别核对义务与禁止
-/
def check_0a83b2fe9373_22 : Rule :=
  ⟨⟨"中介组织", .duty, "就有关订立合同的事项向家庭服务人员和家庭服务消费者如实告知"⟩, ⟨"", .ban, "隐瞒与订立合同有关的重要事实或者提供虚假信息，对执业中知悉的个人隐私及其他秘密事项予以保密"⟩⟩
theorem rule_0a83b2fe9373_22 (a b : Evidence) :
    review check_0a83b2fe9373_22 a b =
      (interpret check_0a83b2fe9373_22.first.mode .yes, interpret check_0a83b2fe9373_22.second.mode .yes) ↔
      (a.applies check_0a83b2fe9373_22.first = .yes ∧ a.occurrence check_0a83b2fe9373_22.first = .yes) ∧
      (b.applies check_0a83b2fe9373_22.second = .yes ∧ b.occurrence check_0a83b2fe9373_22.second = .yes) :=
  review_iff check_0a83b2fe9373_22 a b
example : tests check_0a83b2fe9373_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第三十五条（节选）　任何单位和个人对建设、设计、施工、造价咨询等单位违反建设工程造价管理规定的行为，有权向建设行政主管部门或者其他有关行政管理部门进行举报，受理部门应当依法查处。
相邻行为分别核对权利与义务
-/
def check_dc8ed44634e3_35 : Rule :=
  ⟨⟨"任何单位和个人对建设、设计、施工、造价咨询等单位违反建设工程造价管理规定的行为，", .right, "向建设行政主管部门或者其他有关行政管理部门进行举报"⟩, ⟨"受理部门", .duty, "依法查处"⟩⟩
theorem rule_dc8ed44634e3_35 (a b : Evidence) :
    review check_dc8ed44634e3_35 a b =
      (interpret check_dc8ed44634e3_35.first.mode .yes, interpret check_dc8ed44634e3_35.second.mode .yes) ↔
      (a.applies check_dc8ed44634e3_35.first = .yes ∧ a.occurrence check_dc8ed44634e3_35.first = .yes) ∧
      (b.applies check_dc8ed44634e3_35.second = .yes ∧ b.occurrence check_dc8ed44634e3_35.second = .yes) :=
  review_iff check_dc8ed44634e3_35 a b
example : tests check_dc8ed44634e3_35 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十条（节选）　信用主体有权知晓与其相关的信用信息归集、共享、公示和评价等情况，知晓自身信用报告载明的信息来源和变动理由，有权查询、使用自身信用报告。
相邻行为分别核对权利与权利
-/
def check_54615066a49c_50 : Rule :=
  ⟨⟨"信用主体", .right, "知晓与其相关的信用信息归集、共享、公示和评价等情况，知晓自身信用报告载明的信息来源和变动理由"⟩, ⟨"", .right, "查询、使用自身信用报告"⟩⟩
theorem rule_54615066a49c_50 (a b : Evidence) :
    review check_54615066a49c_50 a b =
      (interpret check_54615066a49c_50.first.mode .yes, interpret check_54615066a49c_50.second.mode .yes) ↔
      (a.applies check_54615066a49c_50.first = .yes ∧ a.occurrence check_54615066a49c_50.first = .yes) ∧
      (b.applies check_54615066a49c_50.second = .yes ∧ b.occurrence check_54615066a49c_50.second = .yes) :=
  review_iff check_54615066a49c_50 a b
example : tests check_54615066a49c_50 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《宁夏回族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da16a118fd
原文节选
第二十一条（节选）　科协对违反法律、法规，侵犯学会和科学技术工作者合法权益的行为，应当向有关部门和单位反映，有关部门应当依法予以处理。
相邻行为分别核对义务与义务
-/
def check_ae48ca3e0447_21 : Rule :=
  ⟨⟨"科协对违反法律、法规，侵犯学会和科学技术工作者合法权益的行为，", .duty, "向有关部门和单位反映"⟩, ⟨"有关部门", .duty, "依法予以处理"⟩⟩
theorem rule_ae48ca3e0447_21 (a b : Evidence) :
    review check_ae48ca3e0447_21 a b =
      (interpret check_ae48ca3e0447_21.first.mode .yes, interpret check_ae48ca3e0447_21.second.mode .yes) ↔
      (a.applies check_ae48ca3e0447_21.first = .yes ∧ a.occurrence check_ae48ca3e0447_21.first = .yes) ∧
      (b.applies check_ae48ca3e0447_21.second = .yes ∧ b.occurrence check_ae48ca3e0447_21.second = .yes) :=
  review_iff check_ae48ca3e0447_21 a b
example : tests check_ae48ca3e0447_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第六十四条（节选）　行政机关及其工作人员违反《中华人民共和国行政复议法》规定的，行政复议机关可以向监察机关或者公职人员任免机关、单位移送有关人员违法的事实材料，接受移送的监察机关或者公职人员任免机关、单位应当依法处理。
相邻行为分别核对可选行为与义务
-/
def check_df8f935d28cb_64 : Rule :=
  ⟨⟨"行政机关及其工作人员违反《中华人民共和国行政复议法》规定的，行政复议机关", .option, "向监察机关或者公职人员任免机关、单位移送有关人员违法的事实材料"⟩, ⟨"接受移送的监察机关或者公职人员任免机关、单位", .duty, "依法处理"⟩⟩
theorem rule_df8f935d28cb_64 (a b : Evidence) :
    review check_df8f935d28cb_64 a b =
      (interpret check_df8f935d28cb_64.first.mode .yes, interpret check_df8f935d28cb_64.second.mode .yes) ↔
      (a.applies check_df8f935d28cb_64.first = .yes ∧ a.occurrence check_df8f935d28cb_64.first = .yes) ∧
      (b.applies check_df8f935d28cb_64.second = .yes ∧ b.occurrence check_df8f935d28cb_64.second = .yes) :=
  review_iff check_df8f935d28cb_64 a b
example : tests check_df8f935d28cb_64 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第二十九条（节选）　自治区食品安全监督管理部门应当会同有关部门，根据食品安全风险评估结果、食品安全监督管理信息，对食品安全状况进行综合分析，对可能存在较高程度安全风险的食品，应当提出食品安全风险警示，并向社会公布。
相邻行为分别核对义务与义务
-/
def check_a1ca83c44c25_29 : Rule :=
  ⟨⟨"自治区食品安全监督管理部门", .duty, "会同有关部门，根据食品安全风险评估结果、食品安全监督管理信息，对食品安全状况进行综合分析，对可能存在较高程度安全风险的食品"⟩, ⟨"", .duty, "提出食品安全风险警示，并向社会公布"⟩⟩
theorem rule_a1ca83c44c25_29 (a b : Evidence) :
    review check_a1ca83c44c25_29 a b =
      (interpret check_a1ca83c44c25_29.first.mode .yes, interpret check_a1ca83c44c25_29.second.mode .yes) ↔
      (a.applies check_a1ca83c44c25_29.first = .yes ∧ a.occurrence check_a1ca83c44c25_29.first = .yes) ∧
      (b.applies check_a1ca83c44c25_29.second = .yes ∧ b.occurrence check_a1ca83c44c25_29.second = .yes) :=
  review_iff check_a1ca83c44c25_29 a b
example : tests check_a1ca83c44c25_29 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
