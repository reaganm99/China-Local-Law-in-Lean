import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第三十七条（节选）　发生农业机械安全事故，当事人及有关人员应当抢救伤者，保护现场，并及时报告当地农业机械安全监理机构，不得伪造、破坏现场或者逃逸。
并列分句核对义务与禁止
-/
def check_5659c0141131_37 : Rule :=
  ⟨⟨"发生农业机械安全事故，当事人及有关人员", .duty, "抢救伤者，保护现场，并及时报告当地农业机械安全监理机构"⟩, ⟨"", .ban, "伪造、破坏现场或者逃逸"⟩⟩
theorem rule_5659c0141131_37 (a b : Evidence) :
    review check_5659c0141131_37 a b =
      (interpret check_5659c0141131_37.first.mode .yes, interpret check_5659c0141131_37.second.mode .yes) ↔
      (a.applies check_5659c0141131_37.first = .yes ∧ a.occurrence check_5659c0141131_37.first = .yes) ∧
      (b.applies check_5659c0141131_37.second = .yes ∧ b.occurrence check_5659c0141131_37.second = .yes) :=
  review_iff check_5659c0141131_37 a b
example : tests check_5659c0141131_37 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第五十二条（节选）　罚款必须全部上缴同级财政，任何部门和单位不得截留或者挪用。
并列分句核对义务与禁止
-/
def check_6661b50fcd3a_52 : Rule :=
  ⟨⟨"罚款", .duty, "全部上缴同级财政"⟩, ⟨"任何部门和单位", .ban, "截留或者挪用"⟩⟩
theorem rule_6661b50fcd3a_52 (a b : Evidence) :
    review check_6661b50fcd3a_52 a b =
      (interpret check_6661b50fcd3a_52.first.mode .yes, interpret check_6661b50fcd3a_52.second.mode .yes) ↔
      (a.applies check_6661b50fcd3a_52.first = .yes ∧ a.occurrence check_6661b50fcd3a_52.first = .yes) ∧
      (b.applies check_6661b50fcd3a_52.second = .yes ∧ b.occurrence check_6661b50fcd3a_52.second = .yes) :=
  review_iff check_6661b50fcd3a_52 a b
example : tests check_6661b50fcd3a_52 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第四十四条（节选）　从事河道采砂的单位或者个人应当按照河道采砂许可规定的要求进行采砂作业，不得危害水工程安全和航运安全。
并列分句核对义务与禁止
-/
def check_01dab53e3469_44 : Rule :=
  ⟨⟨"从事河道采砂的单位或者个人", .duty, "按照河道采砂许可规定的要求进行采砂作业"⟩, ⟨"", .ban, "危害水工程安全和航运安全"⟩⟩
theorem rule_01dab53e3469_44 (a b : Evidence) :
    review check_01dab53e3469_44 a b =
      (interpret check_01dab53e3469_44.first.mode .yes, interpret check_01dab53e3469_44.second.mode .yes) ↔
      (a.applies check_01dab53e3469_44.first = .yes ∧ a.occurrence check_01dab53e3469_44.first = .yes) ∧
      (b.applies check_01dab53e3469_44.second = .yes ∧ b.occurrence check_01dab53e3469_44.second = .yes) :=
  review_iff check_01dab53e3469_44 a b
example : tests check_01dab53e3469_44 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林省矿产资源储量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e3a970cec
原文节选
第十五条（节选）　未经评审机构评审和地质矿产主管部门备案的矿产资源储量，各级人民政府有关主管部门不得受理该矿山建设的立项申请，地质矿产主管部门不得受理采矿权申请。
并列分句核对禁止与禁止
-/
def check_958672ca2485_15 : Rule :=
  ⟨⟨"未经评审机构评审和地质矿产主管部门备案的矿产资源储量，各级人民政府有关主管部门", .ban, "受理该矿山建设的立项申请"⟩, ⟨"地质矿产主管部门", .ban, "受理采矿权申请"⟩⟩
theorem rule_958672ca2485_15 (a b : Evidence) :
    review check_958672ca2485_15 a b =
      (interpret check_958672ca2485_15.first.mode .yes, interpret check_958672ca2485_15.second.mode .yes) ↔
      (a.applies check_958672ca2485_15.first = .yes ∧ a.occurrence check_958672ca2485_15.first = .yes) ∧
      (b.applies check_958672ca2485_15.second = .yes ∧ b.occurrence check_958672ca2485_15.second = .yes) :=
  review_iff check_958672ca2485_15 a b
example : tests check_958672ca2485_15 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第十条（节选）　乡镇（街道）、村（社区）建立的红十字会基层组织可以每五年召开一次会员（代表）大会，学校、医疗机构等企业事业单位建立的红十字会基层组织可以每三年召开一次会员（代表）大会。
并列分句核对可选行为与可选行为
-/
def check_bdbe34b4f9a2_10 : Rule :=
  ⟨⟨"乡镇（街道）、村（社区）建立的红十字会基层组织", .option, "每五年召开一次会员（代表）大会"⟩, ⟨"学校、医疗机构等企业事业单位建立的红十字会基层组织", .option, "每三年召开一次会员（代表）大会"⟩⟩
theorem rule_bdbe34b4f9a2_10 (a b : Evidence) :
    review check_bdbe34b4f9a2_10 a b =
      (interpret check_bdbe34b4f9a2_10.first.mode .yes, interpret check_bdbe34b4f9a2_10.second.mode .yes) ↔
      (a.applies check_bdbe34b4f9a2_10.first = .yes ∧ a.occurrence check_bdbe34b4f9a2_10.first = .yes) ∧
      (b.applies check_bdbe34b4f9a2_10.second = .yes ∧ b.occurrence check_bdbe34b4f9a2_10.second = .yes) :=
  review_iff check_bdbe34b4f9a2_10 a b
example : tests check_bdbe34b4f9a2_10 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
