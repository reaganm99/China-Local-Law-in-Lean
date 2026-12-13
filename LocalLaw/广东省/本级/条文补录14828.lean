import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第十八条（节选）　商事主体可以在其住所、经营场所以外增设经营场所，增设经营场所应当在其登记机关管辖范围内，并办理登记手续。
同句分段核对可选行为与义务
-/
def check_9722add26f57_18 : Rule :=
  ⟨⟨"商事主体", .option, "在其住所、经营场所以外增设经营场所"⟩, ⟨"增设经营场所", .duty, "在其登记机关管辖范围内，并办理登记手续"⟩⟩
theorem rule_9722add26f57_18 (a b : Evidence) :
    review check_9722add26f57_18 a b =
      (interpret check_9722add26f57_18.first.mode .yes, interpret check_9722add26f57_18.second.mode .yes) ↔
      (a.applies check_9722add26f57_18.first = .yes ∧ a.occurrence check_9722add26f57_18.first = .yes) ∧
      (b.applies check_9722add26f57_18.second = .yes ∧ b.occurrence check_9722add26f57_18.second = .yes) :=
  review_iff check_9722add26f57_18 a b
example : tests check_9722add26f57_18 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第二十九条（节选）　备案申报人或者备案事项涉及的董事、监事、经理、分公司和清算组等备案关系人认为登记机关公开的备案信息与申报备案事项内容不一致，可以要求登记机关更正，登记机关应当更正。
同句分段核对可选行为与义务
-/
def check_9722add26f57_29 : Rule :=
  ⟨⟨"备案申报人或者备案事项涉及的董事、监事、经理、分公司和清算组等备案关系人认为登记机关公开的备案信息与申报备案事项内容不一致，", .option, "要求登记机关更正"⟩, ⟨"登记机关", .duty, "更正"⟩⟩
theorem rule_9722add26f57_29 (a b : Evidence) :
    review check_9722add26f57_29 a b =
      (interpret check_9722add26f57_29.first.mode .yes, interpret check_9722add26f57_29.second.mode .yes) ↔
      (a.applies check_9722add26f57_29.first = .yes ∧ a.occurrence check_9722add26f57_29.first = .yes) ∧
      (b.applies check_9722add26f57_29.second = .yes ∧ b.occurrence check_9722add26f57_29.second = .yes) :=
  review_iff check_9722add26f57_29 a b
example : tests check_9722add26f57_29 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第四十三条（节选）　申请商事登记，申请人可以到登记机关提交申请，也可以通过网络平台、信函、电报、电传、传真、电子邮件等方式提交申请。
同句分段核对可选行为与可选行为
-/
def check_9722add26f57_43 : Rule :=
  ⟨⟨"申请商事登记，申请人", .option, "到登记机关提交申请"⟩, ⟨"也", .option, "通过网络平台、信函、电报、电传、传真、电子邮件等方式提交申请"⟩⟩
theorem rule_9722add26f57_43 (a b : Evidence) :
    review check_9722add26f57_43 a b =
      (interpret check_9722add26f57_43.first.mode .yes, interpret check_9722add26f57_43.second.mode .yes) ↔
      (a.applies check_9722add26f57_43.first = .yes ∧ a.occurrence check_9722add26f57_43.first = .yes) ∧
      (b.applies check_9722add26f57_43.second = .yes ∧ b.occurrence check_9722add26f57_43.second = .yes) :=
  review_iff check_9722add26f57_43 a b
example : tests check_9722add26f57_43 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第四十六条（节选）　商事主体申请商事登记涉及后置许可事项的，登记机关在办理登记注册时，应当告知商事主体依法取得有关行政许可部门的许可后方可经营；在办理登记注册后，应当通过将商事主体登记注册信息共享至信息共享平台的方式告知同级有关行政许可部门。
同句分段核对义务与义务
-/
def check_9722add26f57_46 : Rule :=
  ⟨⟨"商事主体申请商事登记涉及后置许可事项的，登记机关在办理登记注册时，", .duty, "告知商事主体依法取得有关行政许可部门的许可后方可经营"⟩, ⟨"在办理登记注册后，", .duty, "通过将商事主体登记注册信息共享至信息共享平台的方式告知同级有关行政许可部门"⟩⟩
theorem rule_9722add26f57_46 (a b : Evidence) :
    review check_9722add26f57_46 a b =
      (interpret check_9722add26f57_46.first.mode .yes, interpret check_9722add26f57_46.second.mode .yes) ↔
      (a.applies check_9722add26f57_46.first = .yes ∧ a.occurrence check_9722add26f57_46.first = .yes) ∧
      (b.applies check_9722add26f57_46.second = .yes ∧ b.occurrence check_9722add26f57_46.second = .yes) :=
  review_iff check_9722add26f57_46 a b
example : tests check_9722add26f57_46 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第二十八条（节选）　流动人口合法权益受到侵害的，可以向有关行政管理部门投诉，有关行政管理部门应当及时受理，并依法处理。
同句分段核对可选行为与义务
-/
def check_a6d1dc385501_28 : Rule :=
  ⟨⟨"流动人口合法权益受到侵害的，", .option, "向有关行政管理部门投诉"⟩, ⟨"有关行政管理部门", .duty, "及时受理，并依法处理"⟩⟩
theorem rule_a6d1dc385501_28 (a b : Evidence) :
    review check_a6d1dc385501_28 a b =
      (interpret check_a6d1dc385501_28.first.mode .yes, interpret check_a6d1dc385501_28.second.mode .yes) ↔
      (a.applies check_a6d1dc385501_28.first = .yes ∧ a.occurrence check_a6d1dc385501_28.first = .yes) ∧
      (b.applies check_a6d1dc385501_28.second = .yes ∧ b.occurrence check_a6d1dc385501_28.second = .yes) :=
  review_iff check_a6d1dc385501_28 a b
example : tests check_a6d1dc385501_28 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第十四条（节选）　因生产原因造成特种设备存在危及安全的同一性缺陷的，特种设备生产单位应当立即停止生产和交付使用，已交付使用的应当召回。
同句分段核对义务与义务
-/
def check_ecbb29321be5_14 : Rule :=
  ⟨⟨"因生产原因造成特种设备存在危及安全的同一性缺陷的，特种设备生产单位", .duty, "立即停止生产和交付使用"⟩, ⟨"已交付使用的", .duty, "召回"⟩⟩
theorem rule_ecbb29321be5_14 (a b : Evidence) :
    review check_ecbb29321be5_14 a b =
      (interpret check_ecbb29321be5_14.first.mode .yes, interpret check_ecbb29321be5_14.second.mode .yes) ↔
      (a.applies check_ecbb29321be5_14.first = .yes ∧ a.occurrence check_ecbb29321be5_14.first = .yes) ∧
      (b.applies check_ecbb29321be5_14.second = .yes ∧ b.occurrence check_ecbb29321be5_14.second = .yes) :=
  review_iff check_ecbb29321be5_14 a b
example : tests check_ecbb29321be5_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第十三条（节选）　驾驶应当登记的非机动车上道路行驶，必须悬挂非机动车号牌。
同句分段核对义务与义务
-/
def check_9798e26ad56c_13 : Rule :=
  ⟨⟨"驾驶", .duty, "登记的非机动车上道路行驶"⟩, ⟨"", .duty, "悬挂非机动车号牌"⟩⟩
theorem rule_9798e26ad56c_13 (a b : Evidence) :
    review check_9798e26ad56c_13 a b =
      (interpret check_9798e26ad56c_13.first.mode .yes, interpret check_9798e26ad56c_13.second.mode .yes) ↔
      (a.applies check_9798e26ad56c_13.first = .yes ∧ a.occurrence check_9798e26ad56c_13.first = .yes) ∧
      (b.applies check_9798e26ad56c_13.second = .yes ∧ b.occurrence check_9798e26ad56c_13.second = .yes) :=
  review_iff check_9798e26ad56c_13 a b
example : tests check_9798e26ad56c_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广东省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845ce1f0503
原文节选
第三十四条（节选）　低速载货汽车、三轮汽车、拖拉机不得进入高速公路、城市快速路，也不得在大中城市中心城区内的道路通行。
同句分段核对禁止与禁止
-/
def check_9798e26ad56c_34 : Rule :=
  ⟨⟨"低速载货汽车、三轮汽车、拖拉机", .ban, "进入高速公路、城市快速路"⟩, ⟨"也", .ban, "在大中城市中心城区内的道路通行"⟩⟩
theorem rule_9798e26ad56c_34 (a b : Evidence) :
    review check_9798e26ad56c_34 a b =
      (interpret check_9798e26ad56c_34.first.mode .yes, interpret check_9798e26ad56c_34.second.mode .yes) ↔
      (a.applies check_9798e26ad56c_34.first = .yes ∧ a.occurrence check_9798e26ad56c_34.first = .yes) ∧
      (b.applies check_9798e26ad56c_34.second = .yes ∧ b.occurrence check_9798e26ad56c_34.second = .yes) :=
  review_iff check_9798e26ad56c_34 a b
example : tests check_9798e26ad56c_34 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
