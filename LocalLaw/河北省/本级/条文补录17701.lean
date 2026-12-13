import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第四十二条（节选）　医疗损害鉴定机构开展医疗损害鉴定，应当执行规定的标准和程序，尊重科学，恪守职业道德，对出具的医疗损害鉴定意见负责，不得出具虚假鉴定意见。
相邻行为分别核对义务与禁止
-/
def check_fe38963de0b1_42 : Rule :=
  ⟨⟨"医疗损害鉴定机构开展医疗损害鉴定，", .duty, "执行规定的标准和程序，尊重科学，恪守职业道德，对出具的医疗损害鉴定意见负责"⟩, ⟨"", .ban, "出具虚假鉴定意见"⟩⟩
theorem rule_fe38963de0b1_42 (a b : Evidence) :
    review check_fe38963de0b1_42 a b =
      (interpret check_fe38963de0b1_42.first.mode .yes, interpret check_fe38963de0b1_42.second.mode .yes) ↔
      (a.applies check_fe38963de0b1_42.first = .yes ∧ a.occurrence check_fe38963de0b1_42.first = .yes) ∧
      (b.applies check_fe38963de0b1_42.second = .yes ∧ b.occurrence check_fe38963de0b1_42.second = .yes) :=
  review_iff check_fe38963de0b1_42 a b
example : tests check_fe38963de0b1_42 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第六十六条（节选）　县级以上人民政府自然资源主管部门以及其他有关部门在监督检查工作中发现涉嫌违法犯罪活动的，应当依法向有关机关移送，有关机关应当按照相关规定接受并审查处理。
相邻行为分别核对义务与义务
-/
def check_ee9f3207d4c1_66 : Rule :=
  ⟨⟨"县级以上人民政府自然资源主管部门以及其他有关部门在监督检查工作中发现涉嫌违法犯罪活动的，", .duty, "依法向有关机关移送"⟩, ⟨"有关机关", .duty, "按照相关规定接受并审查处理"⟩⟩
theorem rule_ee9f3207d4c1_66 (a b : Evidence) :
    review check_ee9f3207d4c1_66 a b =
      (interpret check_ee9f3207d4c1_66.first.mode .yes, interpret check_ee9f3207d4c1_66.second.mode .yes) ↔
      (a.applies check_ee9f3207d4c1_66.first = .yes ∧ a.occurrence check_ee9f3207d4c1_66.first = .yes) ∧
      (b.applies check_ee9f3207d4c1_66.second = .yes ∧ b.occurrence check_ee9f3207d4c1_66.second = .yes) :=
  review_iff check_ee9f3207d4c1_66 a b
example : tests check_ee9f3207d4c1_66 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二十五条（节选）　民商事仲裁机构、劳动人事争议仲裁机构、农村土地承包仲裁机构应当依法履行职责，对受理的案件，应当引导当事人和解或者主动进行调解。
相邻行为分别核对义务与义务
-/
def check_e8c1c5396bf2_25 : Rule :=
  ⟨⟨"民商事仲裁机构、劳动人事争议仲裁机构、农村土地承包仲裁机构", .duty, "依法履行职责，对受理的案件"⟩, ⟨"", .duty, "引导当事人和解或者主动进行调解"⟩⟩
theorem rule_e8c1c5396bf2_25 (a b : Evidence) :
    review check_e8c1c5396bf2_25 a b =
      (interpret check_e8c1c5396bf2_25.first.mode .yes, interpret check_e8c1c5396bf2_25.second.mode .yes) ↔
      (a.applies check_e8c1c5396bf2_25.first = .yes ∧ a.occurrence check_e8c1c5396bf2_25.first = .yes) ∧
      (b.applies check_e8c1c5396bf2_25.second = .yes ∧ b.occurrence check_e8c1c5396bf2_25.second = .yes) :=
  review_iff check_e8c1c5396bf2_25 a b
example : tests check_e8c1c5396bf2_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第四十五条（节选）　涉氨涉氯等有毒有害作业场所的生产经营单位除应当符合前款规定外，还应当定期检验储存装置，在储存、使用区域设置泄漏收集处理装置和事故排水系统，在操作岗位设置洗眼器、淋洗器，配备空气呼吸器、防毒面具以及相关急救药品。
相邻行为分别核对义务与义务
-/
def check_16c5d607e5bb_45 : Rule :=
  ⟨⟨"涉氨涉氯等有毒有害作业场所的生产经营单位除", .duty, "符合前款规定外"⟩, ⟨"还", .duty, "定期检验储存装置，在储存、使用区域设置泄漏收集处理装置和事故排水系统，在操作岗位设置洗眼器、淋洗器，配备空气呼吸器、防毒面具以及相关急救药品"⟩⟩
theorem rule_16c5d607e5bb_45 (a b : Evidence) :
    review check_16c5d607e5bb_45 a b =
      (interpret check_16c5d607e5bb_45.first.mode .yes, interpret check_16c5d607e5bb_45.second.mode .yes) ↔
      (a.applies check_16c5d607e5bb_45.first = .yes ∧ a.occurrence check_16c5d607e5bb_45.first = .yes) ∧
      (b.applies check_16c5d607e5bb_45.second = .yes ∧ b.occurrence check_16c5d607e5bb_45.second = .yes) :=
  review_iff check_16c5d607e5bb_45 a b
example : tests check_16c5d607e5bb_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第三十条（节选）　学校对违反学校管理制度的学生应当予以批评教育，但不得责令学生停课、转学、退学或者开除学生。
相邻行为分别核对义务与禁止
-/
def check_f9114d1f9da8_30 : Rule :=
  ⟨⟨"学校对违反学校管理制度的学生", .duty, "予以批评教育"⟩, ⟨"但", .ban, "责令学生停课、转学、退学或者开除学生"⟩⟩
theorem rule_f9114d1f9da8_30 (a b : Evidence) :
    review check_f9114d1f9da8_30 a b =
      (interpret check_f9114d1f9da8_30.first.mode .yes, interpret check_f9114d1f9da8_30.second.mode .yes) ↔
      (a.applies check_f9114d1f9da8_30.first = .yes ∧ a.occurrence check_f9114d1f9da8_30.first = .yes) ∧
      (b.applies check_f9114d1f9da8_30.second = .yes ∧ b.occurrence check_f9114d1f9da8_30.second = .yes) :=
  review_iff check_f9114d1f9da8_30 a b
example : tests check_f9114d1f9da8_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第二十八条（节选）　统计机构、统计人员对统计调查中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息，应当予以保密，不得泄露或者向他人非法提供。
相邻行为分别核对义务与禁止
-/
def check_874a5b5acecb_28 : Rule :=
  ⟨⟨"统计机构、统计人员对统计调查中知悉的国家秘密、工作秘密、商业秘密、个人隐私和个人信息，", .duty, "予以保密"⟩, ⟨"", .ban, "泄露或者向他人非法提供"⟩⟩
theorem rule_874a5b5acecb_28 (a b : Evidence) :
    review check_874a5b5acecb_28 a b =
      (interpret check_874a5b5acecb_28.first.mode .yes, interpret check_874a5b5acecb_28.second.mode .yes) ↔
      (a.applies check_874a5b5acecb_28.first = .yes ∧ a.occurrence check_874a5b5acecb_28.first = .yes) ∧
      (b.applies check_874a5b5acecb_28.second = .yes ∧ b.occurrence check_874a5b5acecb_28.second = .yes) :=
  review_iff check_874a5b5acecb_28 a b
example : tests check_874a5b5acecb_28 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河北省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
原文节选
第二十四条（节选）　行政执法监督机关应当采取日常监督、专项监督等基本方式，可以通过抽查、暗访等手段，运用大数据监测分析、委托第三方评估等方法，开展行政执法监督工作。
相邻行为分别核对义务与可选行为
-/
def check_a9b7f9daf9b9_24 : Rule :=
  ⟨⟨"行政执法监督机关", .duty, "采取日常监督、专项监督等基本方式"⟩, ⟨"", .option, "通过抽查、暗访等手段，运用大数据监测分析、委托第三方评估等方法，开展行政执法监督工作"⟩⟩
theorem rule_a9b7f9daf9b9_24 (a b : Evidence) :
    review check_a9b7f9daf9b9_24 a b =
      (interpret check_a9b7f9daf9b9_24.first.mode .yes, interpret check_a9b7f9daf9b9_24.second.mode .yes) ↔
      (a.applies check_a9b7f9daf9b9_24.first = .yes ∧ a.occurrence check_a9b7f9daf9b9_24.first = .yes) ∧
      (b.applies check_a9b7f9daf9b9_24.second = .yes ∧ b.occurrence check_a9b7f9daf9b9_24.second = .yes) :=
  review_iff check_a9b7f9daf9b9_24 a b
example : tests check_a9b7f9daf9b9_24 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

end LocalLaw.Supplement
