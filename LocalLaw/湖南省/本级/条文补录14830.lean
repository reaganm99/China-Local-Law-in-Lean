import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第十四条（节选）　按照国家规定设立国库的乡镇，应当通过乡镇国库单一账户体系管理财政收入和支出；未设立国库的，应当通过县级国库单一账户体系管理其收入和支出。
同句分段核对义务与义务
-/
def check_a3165bd450e6_14 : Rule :=
  ⟨⟨"按照国家规定设立国库的乡镇，", .duty, "通过乡镇国库单一账户体系管理财政收入和支出"⟩, ⟨"未设立国库的，", .duty, "通过县级国库单一账户体系管理其收入和支出"⟩⟩
theorem rule_a3165bd450e6_14 (a b : Evidence) :
    review check_a3165bd450e6_14 a b =
      (interpret check_a3165bd450e6_14.first.mode .yes, interpret check_a3165bd450e6_14.second.mode .yes) ↔
      (a.applies check_a3165bd450e6_14.first = .yes ∧ a.occurrence check_a3165bd450e6_14.first = .yes) ∧
      (b.applies check_a3165bd450e6_14.second = .yes ∧ b.occurrence check_a3165bd450e6_14.second = .yes) :=
  review_iff check_a3165bd450e6_14 a b
example : tests check_a3165bd450e6_14 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第十七条（节选）　乡镇行政、事业单位应当执行预算确定的基本支出经费开支范围和标准，乡镇财政机构应当严格财务支出核算。
同句分段核对义务与义务
-/
def check_a3165bd450e6_17 : Rule :=
  ⟨⟨"乡镇行政、事业单位", .duty, "执行预算确定的基本支出经费开支范围和标准"⟩, ⟨"乡镇财政机构", .duty, "严格财务支出核算"⟩⟩
theorem rule_a3165bd450e6_17 (a b : Evidence) :
    review check_a3165bd450e6_17 a b =
      (interpret check_a3165bd450e6_17.first.mode .yes, interpret check_a3165bd450e6_17.second.mode .yes) ↔
      (a.applies check_a3165bd450e6_17.first = .yes ∧ a.occurrence check_a3165bd450e6_17.first = .yes) ∧
      (b.applies check_a3165bd450e6_17.second = .yes ∧ b.occurrence check_a3165bd450e6_17.second = .yes) :=
  review_iff check_a3165bd450e6_17 a b
example : tests check_a3165bd450e6_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第二十条（节选）　超过公路及其桥梁、隧道或者汽车渡船的限高、限长、限宽、限载标准的车辆，不得在有限定标准的公路及其桥梁上或者隧道内行驶，不得使用汽车渡船。
同句分段核对禁止与禁止
-/
def check_34628f8b2e6d_20 : Rule :=
  ⟨⟨"超过公路及其桥梁、隧道或者汽车渡船的限高、限长、限宽、限载标准的车辆，", .ban, "在有限定标准的公路及其桥梁上或者隧道内行驶"⟩, ⟨"", .ban, "使用汽车渡船"⟩⟩
theorem rule_34628f8b2e6d_20 (a b : Evidence) :
    review check_34628f8b2e6d_20 a b =
      (interpret check_34628f8b2e6d_20.first.mode .yes, interpret check_34628f8b2e6d_20.second.mode .yes) ↔
      (a.applies check_34628f8b2e6d_20.first = .yes ∧ a.occurrence check_34628f8b2e6d_20.first = .yes) ∧
      (b.applies check_34628f8b2e6d_20.second = .yes ∧ b.occurrence check_34628f8b2e6d_20.second = .yes) :=
  review_iff check_34628f8b2e6d_20 a b
example : tests check_34628f8b2e6d_20 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二十五条（节选）　收费标准应当向社会公布，有关部门应当加强监督管理。
同句分段核对义务与义务
-/
def check_fc4674586c53_25 : Rule :=
  ⟨⟨"收费标准", .duty, "向社会公布"⟩, ⟨"有关部门", .duty, "加强监督管理"⟩⟩
theorem rule_fc4674586c53_25 (a b : Evidence) :
    review check_fc4674586c53_25 a b =
      (interpret check_fc4674586c53_25.first.mode .yes, interpret check_fc4674586c53_25.second.mode .yes) ↔
      (a.applies check_fc4674586c53_25.first = .yes ∧ a.occurrence check_fc4674586c53_25.first = .yes) ∧
      (b.applies check_fc4674586c53_25.second = .yes ∧ b.occurrence check_fc4674586c53_25.second = .yes) :=
  review_iff check_fc4674586c53_25 a b
example : tests check_fc4674586c53_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第二十一条（节选）　各级人民政府应当为进城务工的农村劳动者创造公平的就业环境和条件，不得设置歧视性就业限制。
同句分段核对义务与禁止
-/
def check_af64e3cfc67c_21 : Rule :=
  ⟨⟨"各级人民政府", .duty, "为进城务工的农村劳动者创造公平的就业环境和条件"⟩, ⟨"", .ban, "设置歧视性就业限制"⟩⟩
theorem rule_af64e3cfc67c_21 (a b : Evidence) :
    review check_af64e3cfc67c_21 a b =
      (interpret check_af64e3cfc67c_21.first.mode .yes, interpret check_af64e3cfc67c_21.second.mode .yes) ↔
      (a.applies check_af64e3cfc67c_21.first = .yes ∧ a.occurrence check_af64e3cfc67c_21.first = .yes) ∧
      (b.applies check_af64e3cfc67c_21.second = .yes ∧ b.occurrence check_af64e3cfc67c_21.second = .yes) :=
  review_iff check_af64e3cfc67c_21 a b
example : tests check_af64e3cfc67c_21 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《湖南省实施《中华人民共和国旅游法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b682ae4a4471
原文节选
第十七条（节选）　从事旅游经营活动的组织或者个人应当依法取得营业执照；法律法规规定需经相关行政主管部门许可的，应当取得相应的许可。
同句分段核对义务与义务
-/
def check_bfc04408d493_17 : Rule :=
  ⟨⟨"从事旅游经营活动的组织或者个人", .duty, "依法取得营业执照"⟩, ⟨"法律法规规定需经相关行政主管部门许可的，", .duty, "取得相应的许可"⟩⟩
theorem rule_bfc04408d493_17 (a b : Evidence) :
    review check_bfc04408d493_17 a b =
      (interpret check_bfc04408d493_17.first.mode .yes, interpret check_bfc04408d493_17.second.mode .yes) ↔
      (a.applies check_bfc04408d493_17.first = .yes ∧ a.occurrence check_bfc04408d493_17.first = .yes) ∧
      (b.applies check_bfc04408d493_17.second = .yes ∧ b.occurrence check_bfc04408d493_17.second = .yes) :=
  review_iff check_bfc04408d493_17 a b
example : tests check_bfc04408d493_17 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第三十三条（节选）　法律援助机构应当优先指派熟悉未成年人身心特点的律师，为未成年人提供法律援助；女性未成年人遭受性侵害案件，应当优先指派女性律师提供法律援助。
同句分段核对义务与义务
-/
def check_b35fcc6b4aaa_33 : Rule :=
  ⟨⟨"法律援助机构", .duty, "优先指派熟悉未成年人身心特点的律师，为未成年人提供法律援助"⟩, ⟨"女性未成年人遭受性侵害案件，", .duty, "优先指派女性律师提供法律援助"⟩⟩
theorem rule_b35fcc6b4aaa_33 (a b : Evidence) :
    review check_b35fcc6b4aaa_33 a b =
      (interpret check_b35fcc6b4aaa_33.first.mode .yes, interpret check_b35fcc6b4aaa_33.second.mode .yes) ↔
      (a.applies check_b35fcc6b4aaa_33.first = .yes ∧ a.occurrence check_b35fcc6b4aaa_33.first = .yes) ∧
      (b.applies check_b35fcc6b4aaa_33.second = .yes ∧ b.occurrence check_b35fcc6b4aaa_33.second = .yes) :=
  review_iff check_b35fcc6b4aaa_33 a b
example : tests check_b35fcc6b4aaa_33 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第十五条（节选）　涉及村民利益的重大事项应当随时公布，财务收支情况应当每月公布一次。
同句分段核对义务与义务
-/
def check_6e5d76538edc_15 : Rule :=
  ⟨⟨"涉及村民利益的重大事项", .duty, "随时公布"⟩, ⟨"财务收支情况", .duty, "每月公布一次"⟩⟩
theorem rule_6e5d76538edc_15 (a b : Evidence) :
    review check_6e5d76538edc_15 a b =
      (interpret check_6e5d76538edc_15.first.mode .yes, interpret check_6e5d76538edc_15.second.mode .yes) ↔
      (a.applies check_6e5d76538edc_15.first = .yes ∧ a.occurrence check_6e5d76538edc_15.first = .yes) ∧
      (b.applies check_6e5d76538edc_15.second = .yes ∧ b.occurrence check_6e5d76538edc_15.second = .yes) :=
  review_iff check_6e5d76538edc_15 a b
example : tests check_6e5d76538edc_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128172c3457c4
原文节选
第二十九条（节选）　志愿服务经费应当专款专用，任何单位和个人不得侵占、私分、挪用。
同句分段核对义务与禁止
-/
def check_5f2c037b88ce_29 : Rule :=
  ⟨⟨"志愿服务经费", .duty, "专款专用"⟩, ⟨"任何单位和个人", .ban, "侵占、私分、挪用"⟩⟩
theorem rule_5f2c037b88ce_29 (a b : Evidence) :
    review check_5f2c037b88ce_29 a b =
      (interpret check_5f2c037b88ce_29.first.mode .yes, interpret check_5f2c037b88ce_29.second.mode .yes) ↔
      (a.applies check_5f2c037b88ce_29.first = .yes ∧ a.occurrence check_5f2c037b88ce_29.first = .yes) ∧
      (b.applies check_5f2c037b88ce_29.second = .yes ∧ b.occurrence check_5f2c037b88ce_29.second = .yes) :=
  review_iff check_5f2c037b88ce_29 a b
example : tests check_5f2c037b88ce_29 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第六条（节选）　法律援助人员应当按照法律、法规和国家有关规定履行法律援助义务，法律援助的方式应当与其从业资格相适应。
同句分段核对义务与义务
-/
def check_750fb3fb3356_6 : Rule :=
  ⟨⟨"法律援助人员", .duty, "按照法律、法规和国家有关规定履行法律援助义务"⟩, ⟨"法律援助的方式", .duty, "与其从业资格相适应"⟩⟩
theorem rule_750fb3fb3356_6 (a b : Evidence) :
    review check_750fb3fb3356_6 a b =
      (interpret check_750fb3fb3356_6.first.mode .yes, interpret check_750fb3fb3356_6.second.mode .yes) ↔
      (a.applies check_750fb3fb3356_6.first = .yes ∧ a.occurrence check_750fb3fb3356_6.first = .yes) ∧
      (b.applies check_750fb3fb3356_6.second = .yes ∧ b.occurrence check_750fb3fb3356_6.second = .yes) :=
  review_iff check_750fb3fb3356_6 a b
example : tests check_750fb3fb3356_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第十五条（节选）　法律援助机构应当在收到法律援助申请之日起五个工作日内进行审查，并作出是否援助的决定；决定援助的，应当在三个工作日内指派或者安排法律援助人员。
同句分段核对义务与义务
-/
def check_750fb3fb3356_15 : Rule :=
  ⟨⟨"法律援助机构", .duty, "在收到法律援助申请之日起五个工作日内进行审查，并作出是否援助的决定"⟩, ⟨"决定援助的，", .duty, "在三个工作日内指派或者安排法律援助人员"⟩⟩
theorem rule_750fb3fb3356_15 (a b : Evidence) :
    review check_750fb3fb3356_15 a b =
      (interpret check_750fb3fb3356_15.first.mode .yes, interpret check_750fb3fb3356_15.second.mode .yes) ↔
      (a.applies check_750fb3fb3356_15.first = .yes ∧ a.occurrence check_750fb3fb3356_15.first = .yes) ∧
      (b.applies check_750fb3fb3356_15.second = .yes ∧ b.occurrence check_750fb3fb3356_15.second = .yes) :=
  review_iff check_750fb3fb3356_15 a b
example : tests check_750fb3fb3356_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
