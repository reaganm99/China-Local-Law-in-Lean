import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第三十八条（节选）　消费者有权获得商品品名、产地、规格、等级、质量或者服务项目、内容等真实情况，有权拒绝经营者的价格欺诈、价格歧视及其他价格违法行为，并向有关行政部门举报。
相邻行为分别核对权利与权利
-/
def check_44b241a4025d_38 : Rule :=
  ⟨⟨"消费者", .right, "获得商品品名、产地、规格、等级、质量或者服务项目、内容等真实情况"⟩, ⟨"", .right, "拒绝经营者的价格欺诈、价格歧视及其他价格违法行为，并向有关行政部门举报"⟩⟩
theorem rule_44b241a4025d_38 (a b : Evidence) :
    review check_44b241a4025d_38 a b =
      (interpret check_44b241a4025d_38.first.mode .yes, interpret check_44b241a4025d_38.second.mode .yes) ↔
      (a.applies check_44b241a4025d_38.first = .yes ∧ a.occurrence check_44b241a4025d_38.first = .yes) ∧
      (b.applies check_44b241a4025d_38.second = .yes ∧ b.occurrence check_44b241a4025d_38.second = .yes) :=
  review_iff check_44b241a4025d_38 a b
example : tests check_44b241a4025d_38 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第十七条（节选）　前款规定的农业环境污染区域未经治理的，不得种植供人畜食用的农作物，不得将受污染的农作物产品加工成食品销售。
相邻行为分别核对禁止与禁止
-/
def check_0da9261f43f9_17 : Rule :=
  ⟨⟨"前款规定的农业环境污染区域未经治理的，", .ban, "种植供人畜食用的农作物"⟩, ⟨"", .ban, "将受污染的农作物产品加工成食品销售"⟩⟩
theorem rule_0da9261f43f9_17 (a b : Evidence) :
    review check_0da9261f43f9_17 a b =
      (interpret check_0da9261f43f9_17.first.mode .yes, interpret check_0da9261f43f9_17.second.mode .yes) ↔
      (a.applies check_0da9261f43f9_17.first = .yes ∧ a.occurrence check_0da9261f43f9_17.first = .yes) ∧
      (b.applies check_0da9261f43f9_17.second = .yes ∧ b.occurrence check_0da9261f43f9_17.second = .yes) :=
  review_iff check_0da9261f43f9_17 a b
example : tests check_0da9261f43f9_17 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第六条（节选）　交通干线产生的噪声，对两侧噪声敏感建筑物的影响昼间不得超过70分贝，夜间不得超过55分贝；
相邻行为分别核对禁止与禁止
-/
def check_6363cb16537e_6 : Rule :=
  ⟨⟨"交通干线产生的噪声，对两侧噪声敏感建筑物的影响昼间", .ban, "超过70分贝"⟩, ⟨"夜间", .ban, "超过55分贝"⟩⟩
theorem rule_6363cb16537e_6 (a b : Evidence) :
    review check_6363cb16537e_6 a b =
      (interpret check_6363cb16537e_6.first.mode .yes, interpret check_6363cb16537e_6.second.mode .yes) ↔
      (a.applies check_6363cb16537e_6.first = .yes ∧ a.occurrence check_6363cb16537e_6.first = .yes) ∧
      (b.applies check_6363cb16537e_6.second = .yes ∧ b.occurrence check_6363cb16537e_6.second = .yes) :=
  review_iff check_6363cb16537e_6 a b
example : tests check_6363cb16537e_6 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第十二条（节选）　县级以上人民政府应当加强对下级人民政府贯彻实施土地管理法律、法规情况的监督检查，对下级人民政府在土地管理活动中的违法行为，应当责令其纠正或者依法予以查处。
相邻行为分别核对义务与义务
-/
def check_5139f0d95453_12 : Rule :=
  ⟨⟨"县级以上人民政府", .duty, "加强对下级人民政府贯彻实施土地管理法律、法规情况的监督检查，对下级人民政府在土地管理活动中的违法行为"⟩, ⟨"", .duty, "责令其纠正或者依法予以查处"⟩⟩
theorem rule_5139f0d95453_12 (a b : Evidence) :
    review check_5139f0d95453_12 a b =
      (interpret check_5139f0d95453_12.first.mode .yes, interpret check_5139f0d95453_12.second.mode .yes) ↔
      (a.applies check_5139f0d95453_12.first = .yes ∧ a.occurrence check_5139f0d95453_12.first = .yes) ∧
      (b.applies check_5139f0d95453_12.second = .yes ∧ b.occurrence check_5139f0d95453_12.second = .yes) :=
  review_iff check_5139f0d95453_12 a b
example : tests check_5139f0d95453_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第三十条（节选）　商务楼宇、商业综合体、商住楼等建筑的所有权人、使用人、房屋建设单位，应当依法履行房屋安全责任，可以委托物业服务企业或者专业单位提供安全管理服务，并在物业服务合同中予以约定。
相邻行为分别核对义务与可选行为
-/
def check_a33ab50857a3_30 : Rule :=
  ⟨⟨"商务楼宇、商业综合体、商住楼等建筑的所有权人、使用人、房屋建设单位，", .duty, "依法履行房屋安全责任"⟩, ⟨"", .option, "委托物业服务企业或者专业单位提供安全管理服务，并在物业服务合同中予以约定"⟩⟩
theorem rule_a33ab50857a3_30 (a b : Evidence) :
    review check_a33ab50857a3_30 a b =
      (interpret check_a33ab50857a3_30.first.mode .yes, interpret check_a33ab50857a3_30.second.mode .yes) ↔
      (a.applies check_a33ab50857a3_30.first = .yes ∧ a.occurrence check_a33ab50857a3_30.first = .yes) ∧
      (b.applies check_a33ab50857a3_30.second = .yes ∧ b.occurrence check_a33ab50857a3_30.second = .yes) :=
  review_iff check_a33ab50857a3_30 a b
example : tests check_a33ab50857a3_30 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十一条（节选）　公路管理机构应当在公路及其桥梁、隧道、渡口设置限高、限长、限宽、限载标志，并可以根据需要在公路上设置运输车辆轴载质量及车货总质量的检测装置，对超限运输车辆进行检测。
相邻行为分别核对义务与可选行为
-/
def check_34628f8b2e6d_21 : Rule :=
  ⟨⟨"公路管理机构", .duty, "在公路及其桥梁、隧道、渡口设置限高、限长、限宽、限载标志"⟩, ⟨"并", .option, "根据需要在公路上设置运输车辆轴载质量及车货总质量的检测装置，对超限运输车辆进行检测"⟩⟩
theorem rule_34628f8b2e6d_21 (a b : Evidence) :
    review check_34628f8b2e6d_21 a b =
      (interpret check_34628f8b2e6d_21.first.mode .yes, interpret check_34628f8b2e6d_21.second.mode .yes) ↔
      (a.applies check_34628f8b2e6d_21.first = .yes ∧ a.occurrence check_34628f8b2e6d_21.first = .yes) ∧
      (b.applies check_34628f8b2e6d_21.second = .yes ∧ b.occurrence check_34628f8b2e6d_21.second = .yes) :=
  review_iff check_34628f8b2e6d_21 a b
example : tests check_34628f8b2e6d_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十八条（节选）　视力残疾人可以携带导盲犬出入公共场所或者乘坐公共交通工具，但必须为导盲犬佩带导盲鞍、携带导盲犬使用证件，并遵守其他有关规定。
相邻行为分别核对可选行为与义务
-/
def check_8ff6bb81b949_38 : Rule :=
  ⟨⟨"视力残疾人", .option, "携带导盲犬出入公共场所或者乘坐公共交通工具"⟩, ⟨"但", .duty, "为导盲犬佩带导盲鞍、携带导盲犬使用证件，并遵守其他有关规定"⟩⟩
theorem rule_8ff6bb81b949_38 (a b : Evidence) :
    review check_8ff6bb81b949_38 a b =
      (interpret check_8ff6bb81b949_38.first.mode .yes, interpret check_8ff6bb81b949_38.second.mode .yes) ↔
      (a.applies check_8ff6bb81b949_38.first = .yes ∧ a.occurrence check_8ff6bb81b949_38.first = .yes) ∧
      (b.applies check_8ff6bb81b949_38.second = .yes ∧ b.occurrence check_8ff6bb81b949_38.second = .yes) :=
  review_iff check_8ff6bb81b949_38 a b
example : tests check_8ff6bb81b949_38 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第十四条（节选）　教育督导应当由两名以上教育督导人员参加并出示督学证书，可以吸收被督导单位的举办单位或者主管单位参加；
相邻行为分别核对义务与可选行为
-/
def check_af5d1b19f8e4_14 : Rule :=
  ⟨⟨"教育督导", .duty, "由两名以上教育督导人员参加并出示督学证书"⟩, ⟨"", .option, "吸收被督导单位的举办单位或者主管单位参加"⟩⟩
theorem rule_af5d1b19f8e4_14 (a b : Evidence) :
    review check_af5d1b19f8e4_14 a b =
      (interpret check_af5d1b19f8e4_14.first.mode .yes, interpret check_af5d1b19f8e4_14.second.mode .yes) ↔
      (a.applies check_af5d1b19f8e4_14.first = .yes ∧ a.occurrence check_af5d1b19f8e4_14.first = .yes) ∧
      (b.applies check_af5d1b19f8e4_14.second = .yes ∧ b.occurrence check_af5d1b19f8e4_14.second = .yes) :=
  review_iff check_af5d1b19f8e4_14 a b
example : tests check_af5d1b19f8e4_14 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第二十五条（节选）　县级以上人民政府社会保险、财政等部门以及税务机关在监督中发现有关部门、社会保险经办机构等存在问题的，应当提出整改意见，并可以采取约谈、函询、通报等措施督促整改；
相邻行为分别核对义务与可选行为
-/
def check_6201debd981a_25 : Rule :=
  ⟨⟨"县级以上人民政府社会保险、财政等部门以及税务机关在监督中发现有关部门、社会保险经办机构等存在问题的，", .duty, "提出整改意见"⟩, ⟨"并", .option, "采取约谈、函询、通报等措施督促整改"⟩⟩
theorem rule_6201debd981a_25 (a b : Evidence) :
    review check_6201debd981a_25 a b =
      (interpret check_6201debd981a_25.first.mode .yes, interpret check_6201debd981a_25.second.mode .yes) ↔
      (a.applies check_6201debd981a_25.first = .yes ∧ a.occurrence check_6201debd981a_25.first = .yes) ∧
      (b.applies check_6201debd981a_25.second = .yes ∧ b.occurrence check_6201debd981a_25.second = .yes) :=
  review_iff check_6201debd981a_25 a b
example : tests check_6201debd981a_25 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第九条（节选）　确因林木更新或者新技术推广的需要，经风景名胜区管理机构审核、林业主管部门审批后，可以适当进行更新、抚育采伐，但不得破坏原有生态体系和景区风貌。
相邻行为分别核对可选行为与禁止
-/
def check_702541819ee8_9 : Rule :=
  ⟨⟨"确因林木更新或者新技术推广的需要，经风景名胜区管理机构审核、林业主管部门审批后，", .option, "适当进行更新、抚育采伐"⟩, ⟨"但", .ban, "破坏原有生态体系和景区风貌"⟩⟩
theorem rule_702541819ee8_9 (a b : Evidence) :
    review check_702541819ee8_9 a b =
      (interpret check_702541819ee8_9.first.mode .yes, interpret check_702541819ee8_9.second.mode .yes) ↔
      (a.applies check_702541819ee8_9.first = .yes ∧ a.occurrence check_702541819ee8_9.first = .yes) ∧
      (b.applies check_702541819ee8_9.second = .yes ∧ b.occurrence check_702541819ee8_9.second = .yes) :=
  review_iff check_702541819ee8_9 a b
example : tests check_702541819ee8_9 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第十四条（节选）　行政执法机关收取行政事业费，必须依照《湖南省行政事业性收费条例》执行，不得违反该条例的规定加收其他费用。
相邻行为分别核对义务与禁止
-/
def check_012111d661a3_14 : Rule :=
  ⟨⟨"行政执法机关收取行政事业费，", .duty, "依照《湖南省行政事业性收费条例》执行"⟩, ⟨"", .ban, "违反该条例的规定加收其他费用"⟩⟩
theorem rule_012111d661a3_14 (a b : Evidence) :
    review check_012111d661a3_14 a b =
      (interpret check_012111d661a3_14.first.mode .yes, interpret check_012111d661a3_14.second.mode .yes) ↔
      (a.applies check_012111d661a3_14.first = .yes ∧ a.occurrence check_012111d661a3_14.first = .yes) ∧
      (b.applies check_012111d661a3_14.second = .yes ∧ b.occurrence check_012111d661a3_14.second = .yes) :=
  review_iff check_012111d661a3_14 a b
example : tests check_012111d661a3_14 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十九条（节选）　自创区高层次人才可以在长株潭三市的一个市内申请落户，相关人民政府及有关部门应当在户籍、居住证、住房保障、医疗服务、子女教育、配偶就业等方面提供便利条件。
相邻行为分别核对可选行为与义务
-/
def check_92f6502760a3_19 : Rule :=
  ⟨⟨"自创区高层次人才", .option, "在长株潭三市的一个市内申请落户"⟩, ⟨"相关人民政府及有关部门", .duty, "在户籍、居住证、住房保障、医疗服务、子女教育、配偶就业等方面提供便利条件"⟩⟩
theorem rule_92f6502760a3_19 (a b : Evidence) :
    review check_92f6502760a3_19 a b =
      (interpret check_92f6502760a3_19.first.mode .yes, interpret check_92f6502760a3_19.second.mode .yes) ↔
      (a.applies check_92f6502760a3_19.first = .yes ∧ a.occurrence check_92f6502760a3_19.first = .yes) ∧
      (b.applies check_92f6502760a3_19.second = .yes ∧ b.occurrence check_92f6502760a3_19.second = .yes) :=
  review_iff check_92f6502760a3_19 a b
example : tests check_92f6502760a3_19 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
