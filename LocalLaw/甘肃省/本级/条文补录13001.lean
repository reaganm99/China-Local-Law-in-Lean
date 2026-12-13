import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第三条（节选）　敦煌莫高窟保护范围内的基本建设、旅游发展必须遵守文物保护工作的方针，其活动不得对文物及其环境造成损害。
同句分段核对义务与禁止
-/
def check_5c4892e7d977_3 : Rule :=
  ⟨⟨"敦煌莫高窟保护范围内的基本建设、旅游发展", .duty, "遵守文物保护工作的方针"⟩, ⟨"其活动", .ban, "对文物及其环境造成损害"⟩⟩
theorem rule_5c4892e7d977_3 (a b : Evidence) :
    review check_5c4892e7d977_3 a b =
      (interpret check_5c4892e7d977_3.first.mode .yes, interpret check_5c4892e7d977_3.second.mode .yes) ↔
      (a.applies check_5c4892e7d977_3.first = .yes ∧ a.occurrence check_5c4892e7d977_3.first = .yes) ∧
      (b.applies check_5c4892e7d977_3.second = .yes ∧ b.occurrence check_5c4892e7d977_3.second = .yes) :=
  review_iff check_5c4892e7d977_3 a b
example : tests check_5c4892e7d977_3 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第三十八条（节选）　补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会代表的时候，候选人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_12b985e4e692_38 : Rule :=
  ⟨⟨"补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，本省出席全国人民代表大会代表的时候，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_12b985e4e692_38 (a b : Evidence) :
    review check_12b985e4e692_38 a b =
      (interpret check_12b985e4e692_38.first.mode .yes, interpret check_12b985e4e692_38.second.mode .yes) ↔
      (a.applies check_12b985e4e692_38.first = .yes ∧ a.occurrence check_12b985e4e692_38.first = .yes) ∧
      (b.applies check_12b985e4e692_38.second = .yes ∧ b.occurrence check_12b985e4e692_38.second = .yes) :=
  review_iff check_12b985e4e692_38 a b
example : tests check_12b985e4e692_38 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第九条（节选）　经营者应当按照国家和本省有关规定发行单用途预付消费卡，单张限额和发行规模应当符合经营能力和财务状况，加强对预收资金的管理，保障商品或者服务按照约定兑付。
同句分段核对义务与义务
-/
def check_15dd48d27e6a_9 : Rule :=
  ⟨⟨"经营者", .duty, "按照国家和本省有关规定发行单用途预付消费卡"⟩, ⟨"单张限额和发行规模", .duty, "符合经营能力和财务状况，加强对预收资金的管理，保障商品或者服务按照约定兑付"⟩⟩
theorem rule_15dd48d27e6a_9 (a b : Evidence) :
    review check_15dd48d27e6a_9 a b =
      (interpret check_15dd48d27e6a_9.first.mode .yes, interpret check_15dd48d27e6a_9.second.mode .yes) ↔
      (a.applies check_15dd48d27e6a_9.first = .yes ∧ a.occurrence check_15dd48d27e6a_9.first = .yes) ∧
      (b.applies check_15dd48d27e6a_9.second = .yes ∧ b.occurrence check_15dd48d27e6a_9.second = .yes) :=
  review_iff check_15dd48d27e6a_9 a b
example : tests check_15dd48d27e6a_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第十三条（节选）　省宗教团体可以根据本宗教的需要按照规定选派和接收宗教留学人员，省内其他任何组织或者个人不得选派和接收宗教留学人员。
同句分段核对可选行为与禁止
-/
def check_4bc68c1b298e_13 : Rule :=
  ⟨⟨"省宗教团体", .option, "根据本宗教的需要按照规定选派和接收宗教留学人员"⟩, ⟨"省内其他任何组织或者个人", .ban, "选派和接收宗教留学人员"⟩⟩
theorem rule_4bc68c1b298e_13 (a b : Evidence) :
    review check_4bc68c1b298e_13 a b =
      (interpret check_4bc68c1b298e_13.first.mode .yes, interpret check_4bc68c1b298e_13.second.mode .yes) ↔
      (a.applies check_4bc68c1b298e_13.first = .yes ∧ a.occurrence check_4bc68c1b298e_13.first = .yes) ∧
      (b.applies check_4bc68c1b298e_13.second = .yes ∧ b.occurrence check_4bc68c1b298e_13.second = .yes) :=
  review_iff check_4bc68c1b298e_13 a b
example : tests check_4bc68c1b298e_13 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第十八条（节选）　归侨、侨眷与国（境）外亲友的往来和通讯受法律保护，任何组织或个人不得非法限制和干涉，不得非法开拆或扣压其往来邮件。
同句分段核对禁止与禁止
-/
def check_0bada2df6129_18 : Rule :=
  ⟨⟨"归侨、侨眷与国（境）外亲友的往来和通讯受法律保护，任何组织或个人", .ban, "非法限制和干涉"⟩, ⟨"", .ban, "非法开拆或扣压其往来邮件"⟩⟩
theorem rule_0bada2df6129_18 (a b : Evidence) :
    review check_0bada2df6129_18 a b =
      (interpret check_0bada2df6129_18.first.mode .yes, interpret check_0bada2df6129_18.second.mode .yes) ↔
      (a.applies check_0bada2df6129_18.first = .yes ∧ a.occurrence check_0bada2df6129_18.first = .yes) ∧
      (b.applies check_0bada2df6129_18.second = .yes ∧ b.occurrence check_0bada2df6129_18.second = .yes) :=
  review_iff check_0bada2df6129_18 a b
example : tests check_0bada2df6129_18 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第九条（节选）　消费者在购买商品或者接受服务时，有权获得质量保障、价格合理、计量正确等公平交易条件，有权拒绝经营者的强制交易行为。
同句分段核对权利与权利
-/
def check_f0d85173c229_9 : Rule :=
  ⟨⟨"消费者在购买商品或者接受服务时，", .right, "获得质量保障、价格合理、计量正确等公平交易条件"⟩, ⟨"", .right, "拒绝经营者的强制交易行为"⟩⟩
theorem rule_f0d85173c229_9 (a b : Evidence) :
    review check_f0d85173c229_9 a b =
      (interpret check_f0d85173c229_9.first.mode .yes, interpret check_f0d85173c229_9.second.mode .yes) ↔
      (a.applies check_f0d85173c229_9.first = .yes ∧ a.occurrence check_f0d85173c229_9.first = .yes) ∧
      (b.applies check_f0d85173c229_9.second = .yes ∧ b.occurrence check_f0d85173c229_9.second = .yes) :=
  review_iff check_f0d85173c229_9 a b
example : tests check_f0d85173c229_9 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第十四条（节选）　消费者有权检举、控告侵害消费者权益的行为和国家机关及其工作人员在保护消费者权益工作中的违法失职行为，有权对保护消费者权益工作提出批评、建议。
同句分段核对权利与权利
-/
def check_f0d85173c229_14 : Rule :=
  ⟨⟨"消费者", .right, "检举、控告侵害消费者权益的行为和国家机关及其工作人员在保护消费者权益工作中的违法失职行为"⟩, ⟨"", .right, "对保护消费者权益工作提出批评、建议"⟩⟩
theorem rule_f0d85173c229_14 (a b : Evidence) :
    review check_f0d85173c229_14 a b =
      (interpret check_f0d85173c229_14.first.mode .yes, interpret check_f0d85173c229_14.second.mode .yes) ↔
      (a.applies check_f0d85173c229_14.first = .yes ∧ a.occurrence check_f0d85173c229_14.first = .yes) ∧
      (b.applies check_f0d85173c229_14.second = .yes ∧ b.occurrence check_f0d85173c229_14.second = .yes) :=
  review_iff check_f0d85173c229_14 a b
example : tests check_f0d85173c229_14 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十三条（节选）　对拟任行政执法机关行政领导职务的，任命机关应当对其进行相关法律知识和执法实绩考核，考核结果应当作为任职的依据。
同句分段核对义务与义务
-/
def check_36cd3de60d74_13 : Rule :=
  ⟨⟨"对拟任行政执法机关行政领导职务的，任命机关", .duty, "对其进行相关法律知识和执法实绩考核"⟩, ⟨"考核结果", .duty, "作为任职的依据"⟩⟩
theorem rule_36cd3de60d74_13 (a b : Evidence) :
    review check_36cd3de60d74_13 a b =
      (interpret check_36cd3de60d74_13.first.mode .yes, interpret check_36cd3de60d74_13.second.mode .yes) ↔
      (a.applies check_36cd3de60d74_13.first = .yes ∧ a.occurrence check_36cd3de60d74_13.first = .yes) ∧
      (b.applies check_36cd3de60d74_13.second = .yes ∧ b.occurrence check_36cd3de60d74_13.second = .yes) :=
  review_iff check_36cd3de60d74_13 a b
example : tests check_36cd3de60d74_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
