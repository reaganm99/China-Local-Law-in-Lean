import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十二条（节选）　各片区应当依法推行行政许可权、行政处罚权相对集中行使，各片区管委会以及海关、外汇、金融监管、税务等机构应当依法公布行政权责清单，优化执法环境，提高行政效率。
并列分句核对义务与义务
-/
def check_47349151b751_12 : Rule :=
  ⟨⟨"各片区", .duty, "依法推行行政许可权、行政处罚权相对集中行使"⟩, ⟨"各片区管委会以及海关、外汇、金融监管、税务等机构", .duty, "依法公布行政权责清单，优化执法环境，提高行政效率"⟩⟩
theorem rule_47349151b751_12 (a b : Evidence) :
    review check_47349151b751_12 a b =
      (interpret check_47349151b751_12.first.mode .yes, interpret check_47349151b751_12.second.mode .yes) ↔
      (a.applies check_47349151b751_12.first = .yes ∧ a.occurrence check_47349151b751_12.first = .yes) ∧
      (b.applies check_47349151b751_12.second = .yes ∧ b.occurrence check_47349151b751_12.second = .yes) :=
  review_iff check_47349151b751_12 a b
example : tests check_47349151b751_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第十六条（节选）　任何单位和个人不得向归侨、侨眷摊派、强行借贷，不得非法扣压、截留、挪用、冻结或者没收侨汇。
并列分句核对禁止与禁止
-/
def check_89606e9ec8ea_16 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "向归侨、侨眷摊派、强行借贷"⟩, ⟨"", .ban, "非法扣压、截留、挪用、冻结或者没收侨汇"⟩⟩
theorem rule_89606e9ec8ea_16 (a b : Evidence) :
    review check_89606e9ec8ea_16 a b =
      (interpret check_89606e9ec8ea_16.first.mode .yes, interpret check_89606e9ec8ea_16.second.mode .yes) ↔
      (a.applies check_89606e9ec8ea_16.first = .yes ∧ a.occurrence check_89606e9ec8ea_16.first = .yes) ∧
      (b.applies check_89606e9ec8ea_16.second = .yes ∧ b.occurrence check_89606e9ec8ea_16.second = .yes) :=
  review_iff check_89606e9ec8ea_16 a b
example : tests check_89606e9ec8ea_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第三十一条（节选）　电信业务经营者应当规范用户消费提醒方式，采用相对固定的渠道和统一格式，控制合理的提醒时间和频次，不得夹带或者变相夹带广告；
并列分句核对义务与禁止
-/
def check_c2668f00ea28_31 : Rule :=
  ⟨⟨"电信业务经营者", .duty, "规范用户消费提醒方式，采用相对固定的渠道和统一格式，控制合理的提醒时间和频次"⟩, ⟨"", .ban, "夹带或者变相夹带广告"⟩⟩
theorem rule_c2668f00ea28_31 (a b : Evidence) :
    review check_c2668f00ea28_31 a b =
      (interpret check_c2668f00ea28_31.first.mode .yes, interpret check_c2668f00ea28_31.second.mode .yes) ↔
      (a.applies check_c2668f00ea28_31.first = .yes ∧ a.occurrence check_c2668f00ea28_31.first = .yes) ∧
      (b.applies check_c2668f00ea28_31.second = .yes ∧ b.occurrence check_c2668f00ea28_31.second = .yes) :=
  review_iff check_c2668f00ea28_31 a b
example : tests check_c2668f00ea28_31 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十二条（节选）　机动车报废回收企业应当依法处理报废车辆，并向公安机关交通管理部门备案，不得利用报废车辆配件拼装、组装车辆或者出售报废车辆及其零、部件。
并列分句核对义务与禁止
-/
def check_3964195a0ce9_12 : Rule :=
  ⟨⟨"机动车报废回收企业", .duty, "依法处理报废车辆，并向公安机关交通管理部门备案"⟩, ⟨"", .ban, "利用报废车辆配件拼装、组装车辆或者出售报废车辆及其零、部件"⟩⟩
theorem rule_3964195a0ce9_12 (a b : Evidence) :
    review check_3964195a0ce9_12 a b =
      (interpret check_3964195a0ce9_12.first.mode .yes, interpret check_3964195a0ce9_12.second.mode .yes) ↔
      (a.applies check_3964195a0ce9_12.first = .yes ∧ a.occurrence check_3964195a0ce9_12.first = .yes) ∧
      (b.applies check_3964195a0ce9_12.second = .yes ∧ b.occurrence check_3964195a0ce9_12.second = .yes) :=
  review_iff check_3964195a0ce9_12 a b
example : tests check_3964195a0ce9_12 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第四十七条（节选）　地震灾害发生后，地震发生地的县级以上人民政府应当按照国家规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作，并及时将地震震情和灾情等信息向上级人民政府报告，不得迟报、谎报、瞒报。
并列分句核对义务与禁止
-/
def check_8ce0bf711ffe_47 : Rule :=
  ⟨⟨"地震灾害发生后，地震发生地的县级以上人民政府", .duty, "按照国家规定的地震应急响应级别，分级分类启动地震应急预案，开展抗震救灾工作，并及时将地震震情和灾情等信息向上级人民政府报告"⟩, ⟨"", .ban, "迟报、谎报、瞒报"⟩⟩
theorem rule_8ce0bf711ffe_47 (a b : Evidence) :
    review check_8ce0bf711ffe_47 a b =
      (interpret check_8ce0bf711ffe_47.first.mode .yes, interpret check_8ce0bf711ffe_47.second.mode .yes) ↔
      (a.applies check_8ce0bf711ffe_47.first = .yes ∧ a.occurrence check_8ce0bf711ffe_47.first = .yes) ∧
      (b.applies check_8ce0bf711ffe_47.second = .yes ∧ b.occurrence check_8ce0bf711ffe_47.second = .yes) :=
  review_iff check_8ce0bf711ffe_47 a b
example : tests check_8ce0bf711ffe_47 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
