import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第二十七条（节选）　工资集体合同期满前60日内，企业方或者职工方均有权提出续订或者重新订立工资集体合同的要求，双方应当依法进行工资集体协商。
同句分段核对权利与义务
-/
def check_4b1ba96c0783_27 : Rule :=
  ⟨⟨"工资集体合同期满前60日内，企业方或者职工方均", .right, "提出续订或者重新订立工资集体合同的要求"⟩, ⟨"双方", .duty, "依法进行工资集体协商"⟩⟩
theorem rule_4b1ba96c0783_27 (a b : Evidence) :
    review check_4b1ba96c0783_27 a b =
      (interpret check_4b1ba96c0783_27.first.mode .yes, interpret check_4b1ba96c0783_27.second.mode .yes) ↔
      (a.applies check_4b1ba96c0783_27.first = .yes ∧ a.occurrence check_4b1ba96c0783_27.first = .yes) ∧
      (b.applies check_4b1ba96c0783_27.second = .yes ∧ b.occurrence check_4b1ba96c0783_27.second = .yes) :=
  review_iff check_4b1ba96c0783_27 a b
example : tests check_4b1ba96c0783_27 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第三十条（节选）　选民或者代表10人以上联名推荐的代表候选人都应当列入代表候选人名单，选举委员会或者人民代表大会主席团及任何个人都不得调换或者增减。
同句分段核对义务与禁止
-/
def check_e5d95655f0a8_30 : Rule :=
  ⟨⟨"选民或者代表10人以上联名推荐的代表候选人都", .duty, "列入代表候选人名单"⟩, ⟨"选举委员会或者人民代表大会主席团及任何个人都", .ban, "调换或者增减"⟩⟩
theorem rule_e5d95655f0a8_30 (a b : Evidence) :
    review check_e5d95655f0a8_30 a b =
      (interpret check_e5d95655f0a8_30.first.mode .yes, interpret check_e5d95655f0a8_30.second.mode .yes) ↔
      (a.applies check_e5d95655f0a8_30.first = .yes ∧ a.occurrence check_e5d95655f0a8_30.first = .yes) ∧
      (b.applies check_e5d95655f0a8_30.second = .yes ∧ b.occurrence check_e5d95655f0a8_30.second = .yes) :=
  review_iff check_e5d95655f0a8_30 a b
example : tests check_e5d95655f0a8_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第三十一条（节选）　由选民直接选举的正式代表候选人的名额，应当多于应选代表名额三分之一至一倍；由地方各级人民代表大会选举上一级人民代表大会代表候选人的名额，应当多于应选代表名额五分之一至二分之一。
同句分段核对义务与义务
-/
def check_e5d95655f0a8_31 : Rule :=
  ⟨⟨"由选民直接选举的正式代表候选人的名额，", .duty, "多于应选代表名额三分之一至一倍"⟩, ⟨"由地方各级人民代表大会选举上一级人民代表大会代表候选人的名额，", .duty, "多于应选代表名额五分之一至二分之一"⟩⟩
theorem rule_e5d95655f0a8_31 (a b : Evidence) :
    review check_e5d95655f0a8_31 a b =
      (interpret check_e5d95655f0a8_31.first.mode .yes, interpret check_e5d95655f0a8_31.second.mode .yes) ↔
      (a.applies check_e5d95655f0a8_31.first = .yes ∧ a.occurrence check_e5d95655f0a8_31.first = .yes) ∧
      (b.applies check_e5d95655f0a8_31.second = .yes ∧ b.occurrence check_e5d95655f0a8_31.second = .yes) :=
  review_iff check_e5d95655f0a8_31 a b
example : tests check_e5d95655f0a8_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第三十七条（节选）　代表被采取法律规定的限制人身自由的措施时，有权主动表明代表身份，有权向本级人民代表大会主席团或者常务委员会提出申诉。
同句分段核对权利与权利
-/
def check_e614d2d8eabb_37 : Rule :=
  ⟨⟨"代表被采取法律规定的限制人身自由的措施时，", .right, "主动表明代表身份"⟩, ⟨"", .right, "向本级人民代表大会主席团或者常务委员会提出申诉"⟩⟩
theorem rule_e614d2d8eabb_37 (a b : Evidence) :
    review check_e614d2d8eabb_37 a b =
      (interpret check_e614d2d8eabb_37.first.mode .yes, interpret check_e614d2d8eabb_37.second.mode .yes) ↔
      (a.applies check_e614d2d8eabb_37.first = .yes ∧ a.occurrence check_e614d2d8eabb_37.first = .yes) ∧
      (b.applies check_e614d2d8eabb_37.second = .yes ∧ b.occurrence check_e614d2d8eabb_37.second = .yes) :=
  review_iff check_e614d2d8eabb_37 a b
example : tests check_e614d2d8eabb_37 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第二十五条（节选）　工会有权要求纠正无故克扣职工工资及侵犯职工劳动权益的违法行为，有权制止非法限制职工人身自由、殴打体罚职工及非法扣留职工证件等行为，依法维护职工的合法权益。
同句分段核对权利与权利
-/
def check_43176c0f8570_25 : Rule :=
  ⟨⟨"工会", .right, "要求纠正无故克扣职工工资及侵犯职工劳动权益的违法行为"⟩, ⟨"", .right, "制止非法限制职工人身自由、殴打体罚职工及非法扣留职工证件等行为，依法维护职工的合法权益"⟩⟩
theorem rule_43176c0f8570_25 (a b : Evidence) :
    review check_43176c0f8570_25 a b =
      (interpret check_43176c0f8570_25.first.mode .yes, interpret check_43176c0f8570_25.second.mode .yes) ↔
      (a.applies check_43176c0f8570_25.first = .yes ∧ a.occurrence check_43176c0f8570_25.first = .yes) ∧
      (b.applies check_43176c0f8570_25.second = .yes ∧ b.occurrence check_43176c0f8570_25.second = .yes) :=
  review_iff check_43176c0f8570_25 a b
example : tests check_43176c0f8570_25 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第二十四条（节选）　特许经营者在经营期间，因不可抗力原因无法正常经营时，可以向特许经营权授权主体提出提前终止特许经营权的申请，特许经营权授权主体应当批准提前终止特许经营权。
同句分段核对可选行为与义务
-/
def check_68dfe638cb55_24 : Rule :=
  ⟨⟨"特许经营者在经营期间，因不可抗力原因无法正常经营时，", .option, "向特许经营权授权主体提出提前终止特许经营权的申请"⟩, ⟨"特许经营权授权主体", .duty, "批准提前终止特许经营权"⟩⟩
theorem rule_68dfe638cb55_24 (a b : Evidence) :
    review check_68dfe638cb55_24 a b =
      (interpret check_68dfe638cb55_24.first.mode .yes, interpret check_68dfe638cb55_24.second.mode .yes) ↔
      (a.applies check_68dfe638cb55_24.first = .yes ∧ a.occurrence check_68dfe638cb55_24.first = .yes) ∧
      (b.applies check_68dfe638cb55_24.second = .yes ∧ b.occurrence check_68dfe638cb55_24.second = .yes) :=
  review_iff check_68dfe638cb55_24 a b
example : tests check_68dfe638cb55_24 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十五条（节选）　资格预审合格的投标人的项目主要负责人在提交投标文件截止时间之前发生变化的，应当通过招标公告明确的交易平台网站通知招标人和招标代理机构，变更后的项目主要负责人资格应当符合招标文件的要求。
同句分段核对义务与义务
-/
def check_f3c80488bb5b_15 : Rule :=
  ⟨⟨"资格预审合格的投标人的项目主要负责人在提交投标文件截止时间之前发生变化的，", .duty, "通过招标公告明确的交易平台网站通知招标人和招标代理机构"⟩, ⟨"变更后的项目主要负责人资格", .duty, "符合招标文件的要求"⟩⟩
theorem rule_f3c80488bb5b_15 (a b : Evidence) :
    review check_f3c80488bb5b_15 a b =
      (interpret check_f3c80488bb5b_15.first.mode .yes, interpret check_f3c80488bb5b_15.second.mode .yes) ↔
      (a.applies check_f3c80488bb5b_15.first = .yes ∧ a.occurrence check_f3c80488bb5b_15.first = .yes) ∧
      (b.applies check_f3c80488bb5b_15.second = .yes ∧ b.occurrence check_f3c80488bb5b_15.second = .yes) :=
  review_iff check_f3c80488bb5b_15 a b
example : tests check_f3c80488bb5b_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第二十条（节选）　招标文件中评标标准、评标方法和授标条件应当明确具体，开标后不得修改。
同句分段核对义务与禁止
-/
def check_f3c80488bb5b_20 : Rule :=
  ⟨⟨"招标文件中评标标准、评标方法和授标条件", .duty, "明确具体"⟩, ⟨"开标后", .ban, "修改"⟩⟩
theorem rule_f3c80488bb5b_20 (a b : Evidence) :
    review check_f3c80488bb5b_20 a b =
      (interpret check_f3c80488bb5b_20.first.mode .yes, interpret check_f3c80488bb5b_20.second.mode .yes) ↔
      (a.applies check_f3c80488bb5b_20.first = .yes ∧ a.occurrence check_f3c80488bb5b_20.first = .yes) ∧
      (b.applies check_f3c80488bb5b_20.second = .yes ∧ b.occurrence check_f3c80488bb5b_20.second = .yes) :=
  review_iff check_f3c80488bb5b_20 a b
example : tests check_f3c80488bb5b_20 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第十九条（节选）　政务服务大厅和在线政务服务平台均能办理的政务服务事项,申请人有权自主选择在大厅或者在线办理，政务服务机构不得限定。
同句分段核对权利与禁止
-/
def check_8c04426c8c57_19 : Rule :=
  ⟨⟨"政务服务大厅和在线政务服务平台均能办理的政务服务事项,申请人", .right, "自主选择在大厅或者在线办理"⟩, ⟨"政务服务机构", .ban, "限定"⟩⟩
theorem rule_8c04426c8c57_19 (a b : Evidence) :
    review check_8c04426c8c57_19 a b =
      (interpret check_8c04426c8c57_19.first.mode .yes, interpret check_8c04426c8c57_19.second.mode .yes) ↔
      (a.applies check_8c04426c8c57_19.first = .yes ∧ a.occurrence check_8c04426c8c57_19.first = .yes) ∧
      (b.applies check_8c04426c8c57_19.second = .yes ∧ b.occurrence check_8c04426c8c57_19.second = .yes) :=
  review_iff check_8c04426c8c57_19 a b
example : tests check_8c04426c8c57_19 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十八条（节选）　河道应当按照行政区域分级分段设立河（湖）长，名单应当向社会公布。
同句分段核对义务与义务
-/
def check_e26f067e61cc_38 : Rule :=
  ⟨⟨"河道", .duty, "按照行政区域分级分段设立河（湖）长"⟩, ⟨"名单", .duty, "向社会公布"⟩⟩
theorem rule_e26f067e61cc_38 (a b : Evidence) :
    review check_e26f067e61cc_38 a b =
      (interpret check_e26f067e61cc_38.first.mode .yes, interpret check_e26f067e61cc_38.second.mode .yes) ↔
      (a.applies check_e26f067e61cc_38.first = .yes ∧ a.occurrence check_e26f067e61cc_38.first = .yes) ∧
      (b.applies check_e26f067e61cc_38.second = .yes ∧ b.occurrence check_e26f067e61cc_38.second = .yes) :=
  review_iff check_e26f067e61cc_38 a b
example : tests check_e26f067e61cc_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第二十三条（节选）　博物馆、图书馆、青少年科技活动中心、青少年宫、文化馆（站）、天文台（站）等科普场所，应当面向公众开展科普活动，节假日应当免费向中小学生开放。
同句分段核对义务与义务
-/
def check_6256590e2fc5_23 : Rule :=
  ⟨⟨"博物馆、图书馆、青少年科技活动中心、青少年宫、文化馆（站）、天文台（站）等科普场所，", .duty, "面向公众开展科普活动"⟩, ⟨"节假日", .duty, "免费向中小学生开放"⟩⟩
theorem rule_6256590e2fc5_23 (a b : Evidence) :
    review check_6256590e2fc5_23 a b =
      (interpret check_6256590e2fc5_23.first.mode .yes, interpret check_6256590e2fc5_23.second.mode .yes) ↔
      (a.applies check_6256590e2fc5_23.first = .yes ∧ a.occurrence check_6256590e2fc5_23.first = .yes) ∧
      (b.applies check_6256590e2fc5_23.second = .yes ∧ b.occurrence check_6256590e2fc5_23.second = .yes) :=
  review_iff check_6256590e2fc5_23 a b
example : tests check_6256590e2fc5_23 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《贵州省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ced66cfba6c82
原文节选
第六条（节选）　主任应当专职配备，有条件的地方可以配备专职副主任。
同句分段核对义务与可选行为
-/
def check_50b3d0a9dc2a_6 : Rule :=
  ⟨⟨"主任", .duty, "专职配备"⟩, ⟨"有条件的地方", .option, "配备专职副主任"⟩⟩
theorem rule_50b3d0a9dc2a_6 (a b : Evidence) :
    review check_50b3d0a9dc2a_6 a b =
      (interpret check_50b3d0a9dc2a_6.first.mode .yes, interpret check_50b3d0a9dc2a_6.second.mode .yes) ↔
      (a.applies check_50b3d0a9dc2a_6.first = .yes ∧ a.occurrence check_50b3d0a9dc2a_6.first = .yes) ∧
      (b.applies check_50b3d0a9dc2a_6.second = .yes ∧ b.occurrence check_50b3d0a9dc2a_6.second = .yes) :=
  review_iff check_50b3d0a9dc2a_6 a b
example : tests check_50b3d0a9dc2a_6 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第二十九条（节选）　在公交专用车道内行驶的公共汽车，遇前方有障碍无法正常通行时，可以临时借用相邻车道，超越障碍后应当驶回公交专用车道。
同句分段核对可选行为与义务
-/
def check_38af5d638033_29 : Rule :=
  ⟨⟨"在公交专用车道内行驶的公共汽车，遇前方有障碍无法正常通行时，", .option, "临时借用相邻车道"⟩, ⟨"超越障碍后", .duty, "驶回公交专用车道"⟩⟩
theorem rule_38af5d638033_29 (a b : Evidence) :
    review check_38af5d638033_29 a b =
      (interpret check_38af5d638033_29.first.mode .yes, interpret check_38af5d638033_29.second.mode .yes) ↔
      (a.applies check_38af5d638033_29.first = .yes ∧ a.occurrence check_38af5d638033_29.first = .yes) ∧
      (b.applies check_38af5d638033_29.second = .yes ∧ b.occurrence check_38af5d638033_29.second = .yes) :=
  review_iff check_38af5d638033_29 a b
example : tests check_38af5d638033_29 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第二十二条（节选）　用户交寄的邮件应当清楚、准确填写姓名、地址和邮政编码，使用的信封、明信片应当符合国家标准或者邮政行业标准。
同句分段核对义务与义务
-/
def check_9f258ebe6e1e_22 : Rule :=
  ⟨⟨"用户交寄的邮件", .duty, "清楚、准确填写姓名、地址和邮政编码"⟩, ⟨"使用的信封、明信片", .duty, "符合国家标准或者邮政行业标准"⟩⟩
theorem rule_9f258ebe6e1e_22 (a b : Evidence) :
    review check_9f258ebe6e1e_22 a b =
      (interpret check_9f258ebe6e1e_22.first.mode .yes, interpret check_9f258ebe6e1e_22.second.mode .yes) ↔
      (a.applies check_9f258ebe6e1e_22.first = .yes ∧ a.occurrence check_9f258ebe6e1e_22.first = .yes) ∧
      (b.applies check_9f258ebe6e1e_22.second = .yes ∧ b.occurrence check_9f258ebe6e1e_22.second = .yes) :=
  review_iff check_9f258ebe6e1e_22 a b
example : tests check_9f258ebe6e1e_22 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
