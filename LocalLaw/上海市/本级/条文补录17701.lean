import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第二十一条（节选）　学生伤害事故赔偿金可以一次性支付，也可以分期支付。
相邻行为分别核对可选行为与可选行为
-/
def check_911c981b2ee7_21 : Rule :=
  ⟨⟨"学生伤害事故赔偿金", .option, "一次性支付"⟩, ⟨"也", .option, "分期支付"⟩⟩
theorem rule_911c981b2ee7_21 (a b : Evidence) :
    review check_911c981b2ee7_21 a b =
      (interpret check_911c981b2ee7_21.first.mode .yes, interpret check_911c981b2ee7_21.second.mode .yes) ↔
      (a.applies check_911c981b2ee7_21.first = .yes ∧ a.occurrence check_911c981b2ee7_21.first = .yes) ∧
      (b.applies check_911c981b2ee7_21.second = .yes ∧ b.occurrence check_911c981b2ee7_21.second = .yes) :=
  review_iff check_911c981b2ee7_21 a b
example : tests check_911c981b2ee7_21 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第四十条（节选）　有关部门应当采取必要措施保护数据信息的安全，并对其中的个人信息、隐私和商业秘密严格保密，不得泄露、出售或者非法向他人提供。
相邻行为分别核对义务与禁止
-/
def check_c9246deba8e8_40 : Rule :=
  ⟨⟨"有关部门", .duty, "采取必要措施保护数据信息的安全，并对其中的个人信息、隐私和商业秘密严格保密"⟩, ⟨"", .ban, "泄露、出售或者非法向他人提供"⟩⟩
theorem rule_c9246deba8e8_40 (a b : Evidence) :
    review check_c9246deba8e8_40 a b =
      (interpret check_c9246deba8e8_40.first.mode .yes, interpret check_c9246deba8e8_40.second.mode .yes) ↔
      (a.applies check_c9246deba8e8_40.first = .yes ∧ a.occurrence check_c9246deba8e8_40.first = .yes) ∧
      (b.applies check_c9246deba8e8_40.second = .yes ∧ b.occurrence check_c9246deba8e8_40.second = .yes) :=
  review_iff check_c9246deba8e8_40 a b
example : tests check_c9246deba8e8_40 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十六条（节选）　被调查单位和个人应当予以配合，不得拒绝、阻挠。
相邻行为分别核对义务与禁止
-/
def check_ebc060a6c84f_46 : Rule :=
  ⟨⟨"被调查单位和个人", .duty, "予以配合"⟩, ⟨"", .ban, "拒绝、阻挠"⟩⟩
theorem rule_ebc060a6c84f_46 (a b : Evidence) :
    review check_ebc060a6c84f_46 a b =
      (interpret check_ebc060a6c84f_46.first.mode .yes, interpret check_ebc060a6c84f_46.second.mode .yes) ↔
      (a.applies check_ebc060a6c84f_46.first = .yes ∧ a.occurrence check_ebc060a6c84f_46.first = .yes) ∧
      (b.applies check_ebc060a6c84f_46.second = .yes ∧ b.occurrence check_ebc060a6c84f_46.second = .yes) :=
  review_iff check_ebc060a6c84f_46 a b
example : tests check_ebc060a6c84f_46 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第二十九条（节选）　场内经营者对场内管理秩序和安全隐患问题，有权向市场经营管理者提出改进意见，必要时可以向有关行政管理部门报告。
相邻行为分别核对权利与可选行为
-/
def check_4f1af66b8aff_29 : Rule :=
  ⟨⟨"场内经营者对场内管理秩序和安全隐患问题，", .right, "向市场经营管理者提出改进意见"⟩, ⟨"必要时", .option, "向有关行政管理部门报告"⟩⟩
theorem rule_4f1af66b8aff_29 (a b : Evidence) :
    review check_4f1af66b8aff_29 a b =
      (interpret check_4f1af66b8aff_29.first.mode .yes, interpret check_4f1af66b8aff_29.second.mode .yes) ↔
      (a.applies check_4f1af66b8aff_29.first = .yes ∧ a.occurrence check_4f1af66b8aff_29.first = .yes) ∧
      (b.applies check_4f1af66b8aff_29.second = .yes ∧ b.occurrence check_4f1af66b8aff_29.second = .yes) :=
  review_iff check_4f1af66b8aff_29 a b
example : tests check_4f1af66b8aff_29 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第十八条（节选）　对违反学校管理制度的学生，学校应当予以批评教育，帮助学生改正错误，但不得劝退或者开除。
相邻行为分别核对义务与禁止
-/
def check_3cfef4b3db1f_18 : Rule :=
  ⟨⟨"对违反学校管理制度的学生，学校", .duty, "予以批评教育，帮助学生改正错误"⟩, ⟨"但", .ban, "劝退或者开除"⟩⟩
theorem rule_3cfef4b3db1f_18 (a b : Evidence) :
    review check_3cfef4b3db1f_18 a b =
      (interpret check_3cfef4b3db1f_18.first.mode .yes, interpret check_3cfef4b3db1f_18.second.mode .yes) ↔
      (a.applies check_3cfef4b3db1f_18.first = .yes ∧ a.occurrence check_3cfef4b3db1f_18.first = .yes) ∧
      (b.applies check_3cfef4b3db1f_18.second = .yes ∧ b.occurrence check_3cfef4b3db1f_18.second = .yes) :=
  review_iff check_3cfef4b3db1f_18 a b
example : tests check_3cfef4b3db1f_18 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第十七条（节选）　有关部门应当采取必要措施保护数据信息的安全，并对在履行职责中知悉的个人信息、个人隐私、商业秘密等予以保密，不得泄露、出售或者非法向他人提供。
相邻行为分别核对义务与禁止
-/
def check_645beb1a974f_17 : Rule :=
  ⟨⟨"有关部门", .duty, "采取必要措施保护数据信息的安全，并对在履行职责中知悉的个人信息、个人隐私、商业秘密等予以保密"⟩, ⟨"", .ban, "泄露、出售或者非法向他人提供"⟩⟩
theorem rule_645beb1a974f_17 (a b : Evidence) :
    review check_645beb1a974f_17 a b =
      (interpret check_645beb1a974f_17.first.mode .yes, interpret check_645beb1a974f_17.second.mode .yes) ↔
      (a.applies check_645beb1a974f_17.first = .yes ∧ a.occurrence check_645beb1a974f_17.first = .yes) ∧
      (b.applies check_645beb1a974f_17.second = .yes ∧ b.occurrence check_645beb1a974f_17.second = .yes) :=
  review_iff check_645beb1a974f_17 a b
example : tests check_645beb1a974f_17 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
