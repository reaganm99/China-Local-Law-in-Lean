import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第二十四条（节选）　自种、自采、自用的中药材应当保证质量，不得使用变质、被污染的药材。
并列分句核对义务与禁止
-/
def check_3caa8f7fb4e6_24 : Rule :=
  ⟨⟨"自种、自采、自用的中药材", .duty, "保证质量"⟩, ⟨"", .ban, "使用变质、被污染的药材"⟩⟩
theorem rule_3caa8f7fb4e6_24 (a b : Evidence) :
    review check_3caa8f7fb4e6_24 a b =
      (interpret check_3caa8f7fb4e6_24.first.mode .yes, interpret check_3caa8f7fb4e6_24.second.mode .yes) ↔
      (a.applies check_3caa8f7fb4e6_24.first = .yes ∧ a.occurrence check_3caa8f7fb4e6_24.first = .yes) ∧
      (b.applies check_3caa8f7fb4e6_24.second = .yes ∧ b.occurrence check_3caa8f7fb4e6_24.second = .yes) :=
  review_iff check_3caa8f7fb4e6_24 a b
example : tests check_3caa8f7fb4e6_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a819e24b44
原文节选
第二十一条（节选）　生产者的质量检验机构及其质量检验人员或者受生产者委托代为出厂检验的检验机构及其检验人员应当对产品的检验结果负责，不得为未经检验或者检验不合格的产品签发合格证。
并列分句核对义务与禁止
-/
def check_b689571f0aea_21 : Rule :=
  ⟨⟨"生产者的质量检验机构及其质量检验人员或者受生产者委托代为出厂检验的检验机构及其检验人员", .duty, "对产品的检验结果负责"⟩, ⟨"", .ban, "为未经检验或者检验不合格的产品签发合格证"⟩⟩
theorem rule_b689571f0aea_21 (a b : Evidence) :
    review check_b689571f0aea_21 a b =
      (interpret check_b689571f0aea_21.first.mode .yes, interpret check_b689571f0aea_21.second.mode .yes) ↔
      (a.applies check_b689571f0aea_21.first = .yes ∧ a.occurrence check_b689571f0aea_21.first = .yes) ∧
      (b.applies check_b689571f0aea_21.second = .yes ∧ b.occurrence check_b689571f0aea_21.second = .yes) :=
  review_iff check_b689571f0aea_21 a b
example : tests check_b689571f0aea_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第八条（节选）　公民有权举报、制止侵犯妇女合法权益的行为，任何单位和个人不得压制和打击报复。
并列分句核对权利与禁止
-/
def check_33663d30cb0a_8 : Rule :=
  ⟨⟨"公民", .right, "举报、制止侵犯妇女合法权益的行为"⟩, ⟨"任何单位和个人", .ban, "压制和打击报复"⟩⟩
theorem rule_33663d30cb0a_8 (a b : Evidence) :
    review check_33663d30cb0a_8 a b =
      (interpret check_33663d30cb0a_8.first.mode .yes, interpret check_33663d30cb0a_8.second.mode .yes) ↔
      (a.applies check_33663d30cb0a_8.first = .yes ∧ a.occurrence check_33663d30cb0a_8.first = .yes) ∧
      (b.applies check_33663d30cb0a_8.second = .yes ∧ b.occurrence check_33663d30cb0a_8.second = .yes) :=
  review_iff check_33663d30cb0a_8 a b
example : tests check_33663d30cb0a_8 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

/- 《广西壮族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0744ee2736ff
原文节选
第十七条（节选）　逾期不答复，又不改正的，工会可以提请劳动行政部门或者其他有关部门依法处理，劳动行政部门或者其他有关部门应当自接到工会处理请求之日起三十日内将处理的情况书面告知工会。
并列分句核对可选行为与义务
-/
def check_2b85398524fc_17 : Rule :=
  ⟨⟨"逾期不答复，又不改正的，工会", .option, "提请劳动行政部门或者其他有关部门依法处理"⟩, ⟨"劳动行政部门或者其他有关部门", .duty, "自接到工会处理请求之日起三十日内将处理的情况书面告知工会"⟩⟩
theorem rule_2b85398524fc_17 (a b : Evidence) :
    review check_2b85398524fc_17 a b =
      (interpret check_2b85398524fc_17.first.mode .yes, interpret check_2b85398524fc_17.second.mode .yes) ↔
      (a.applies check_2b85398524fc_17.first = .yes ∧ a.occurrence check_2b85398524fc_17.first = .yes) ∧
      (b.applies check_2b85398524fc_17.second = .yes ∧ b.occurrence check_2b85398524fc_17.second = .yes) :=
  review_iff check_2b85398524fc_17 a b
example : tests check_2b85398524fc_17 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十九条（节选）　瓶装燃气经营者应当使用符合危险货物道路运输安全要求的车辆运输瓶装燃气，不得使用厢体封闭的车辆及其他不符合安全要求的车辆运输。
并列分句核对义务与禁止
-/
def check_b298f7706940_29 : Rule :=
  ⟨⟨"瓶装燃气经营者", .duty, "使用符合危险货物道路运输安全要求的车辆运输瓶装燃气"⟩, ⟨"", .ban, "使用厢体封闭的车辆及其他不符合安全要求的车辆运输"⟩⟩
theorem rule_b298f7706940_29 (a b : Evidence) :
    review check_b298f7706940_29 a b =
      (interpret check_b298f7706940_29.first.mode .yes, interpret check_b298f7706940_29.second.mode .yes) ↔
      (a.applies check_b298f7706940_29.first = .yes ∧ a.occurrence check_b298f7706940_29.first = .yes) ∧
      (b.applies check_b298f7706940_29.second = .yes ∧ b.occurrence check_b298f7706940_29.second = .yes) :=
  review_iff check_b298f7706940_29 a b
example : tests check_b298f7706940_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第五十条（节选）　自治区人民政府燃气管理部门应当制定全区重大燃气安全事故应急预案，设区的市、县（市）人民政府燃气管理部门应当会同有关部门制定本行政区域燃气安全事故应急预案，并负责应急预案的组织实施工作。
并列分句核对义务与义务
-/
def check_b298f7706940_50 : Rule :=
  ⟨⟨"自治区人民政府燃气管理部门", .duty, "制定全区重大燃气安全事故应急预案"⟩, ⟨"设区的市、县（市）人民政府燃气管理部门", .duty, "会同有关部门制定本行政区域燃气安全事故应急预案，并负责应急预案的组织实施工作"⟩⟩
theorem rule_b298f7706940_50 (a b : Evidence) :
    review check_b298f7706940_50 a b =
      (interpret check_b298f7706940_50.first.mode .yes, interpret check_b298f7706940_50.second.mode .yes) ↔
      (a.applies check_b298f7706940_50.first = .yes ∧ a.occurrence check_b298f7706940_50.first = .yes) ∧
      (b.applies check_b298f7706940_50.second = .yes ∧ b.occurrence check_b298f7706940_50.second = .yes) :=
  review_iff check_b298f7706940_50 a b
example : tests check_b298f7706940_50 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b8119a4d93
原文节选
第四十二条（节选）　自动监测设备管理运营单位应当保障自动监测设备的正常运行，保证自动监测数据的真实性、准确性，不得弄虚作假，隐瞒、伪造、篡改自动监测数据，并按规定保存原始监测记录。
并列分句核对义务与禁止
-/
def check_bb557d6e4999_42 : Rule :=
  ⟨⟨"自动监测设备管理运营单位", .duty, "保障自动监测设备的正常运行，保证自动监测数据的真实性、准确性"⟩, ⟨"", .ban, "弄虚作假，隐瞒、伪造、篡改自动监测数据，并按规定保存原始监测记录"⟩⟩
theorem rule_bb557d6e4999_42 (a b : Evidence) :
    review check_bb557d6e4999_42 a b =
      (interpret check_bb557d6e4999_42.first.mode .yes, interpret check_bb557d6e4999_42.second.mode .yes) ↔
      (a.applies check_bb557d6e4999_42.first = .yes ∧ a.occurrence check_bb557d6e4999_42.first = .yes) ∧
      (b.applies check_bb557d6e4999_42.second = .yes ∧ b.occurrence check_bb557d6e4999_42.second = .yes) :=
  review_iff check_bb557d6e4999_42 a b
example : tests check_bb557d6e4999_42 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第三十二条（节选）　受检测者应当主动向检测机构提供本人真实信息，检测机构应当为受检测者保守信息秘密。
并列分句核对义务与义务
-/
def check_6bd0c9510954_32 : Rule :=
  ⟨⟨"受检测者", .duty, "主动向检测机构提供本人真实信息"⟩, ⟨"检测机构", .duty, "为受检测者保守信息秘密"⟩⟩
theorem rule_6bd0c9510954_32 (a b : Evidence) :
    review check_6bd0c9510954_32 a b =
      (interpret check_6bd0c9510954_32.first.mode .yes, interpret check_6bd0c9510954_32.second.mode .yes) ↔
      (a.applies check_6bd0c9510954_32.first = .yes ∧ a.occurrence check_6bd0c9510954_32.first = .yes) ∧
      (b.applies check_6bd0c9510954_32.second = .yes ∧ b.occurrence check_6bd0c9510954_32.second = .yes) :=
  review_iff check_6bd0c9510954_32 a b
example : tests check_6bd0c9510954_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十二条（节选）　蚕种和商品小蚕生产经营者应当对不合格蚕种、病死蚕以及蚕沙等废弃物进行销毁或者无害化处理，不得随意处置污染环境。
并列分句核对义务与禁止
-/
def check_8917d8171631_22 : Rule :=
  ⟨⟨"蚕种和商品小蚕生产经营者", .duty, "对不合格蚕种、病死蚕以及蚕沙等废弃物进行销毁或者无害化处理"⟩, ⟨"", .ban, "随意处置污染环境"⟩⟩
theorem rule_8917d8171631_22 (a b : Evidence) :
    review check_8917d8171631_22 a b =
      (interpret check_8917d8171631_22.first.mode .yes, interpret check_8917d8171631_22.second.mode .yes) ↔
      (a.applies check_8917d8171631_22.first = .yes ∧ a.occurrence check_8917d8171631_22.first = .yes) ∧
      (b.applies check_8917d8171631_22.second = .yes ∧ b.occurrence check_8917d8171631_22.second = .yes) :=
  review_iff check_8917d8171631_22 a b
example : tests check_8917d8171631_22 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十八条（节选）　移民管理机构在进出边境地区的交通要道设立边境检查站，实施边防检查，应当报国务院有关主管部门批准，当地人民政府应当给予支持。
并列分句核对义务与义务
-/
def check_a3235f4120e7_18 : Rule :=
  ⟨⟨"移民管理机构在进出边境地区的交通要道设立边境检查站，实施边防检查，", .duty, "报国务院有关主管部门批准"⟩, ⟨"当地人民政府", .duty, "给予支持"⟩⟩
theorem rule_a3235f4120e7_18 (a b : Evidence) :
    review check_a3235f4120e7_18 a b =
      (interpret check_a3235f4120e7_18.first.mode .yes, interpret check_a3235f4120e7_18.second.mode .yes) ↔
      (a.applies check_a3235f4120e7_18.first = .yes ∧ a.occurrence check_a3235f4120e7_18.first = .yes) ∧
      (b.applies check_a3235f4120e7_18.second = .yes ∧ b.occurrence check_a3235f4120e7_18.second = .yes) :=
  review_iff check_a3235f4120e7_18 a b
example : tests check_a3235f4120e7_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
