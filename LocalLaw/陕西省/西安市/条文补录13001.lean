import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第四十三条（节选）　国有独资公司、两个以上的国有企业或者两个以上的其他国有投资主体投资设立的有限责任公司和国有控股公司，其董事会成员中应当有职工董事；其他有限责任公司和股份有限公司董事会成员中可以有职工董事。
同句分段核对义务与可选行为
-/
def check_fbb1087d55a0_43 : Rule :=
  ⟨⟨"国有独资公司、两个以上的国有企业或者两个以上的其他国有投资主体投资设立的有限责任公司和国有控股公司，其董事会成员中", .duty, "有职工董事"⟩, ⟨"其他有限责任公司和股份有限公司董事会成员中", .option, "有职工董事"⟩⟩
theorem rule_fbb1087d55a0_43 (a b : Evidence) :
    review check_fbb1087d55a0_43 a b =
      (interpret check_fbb1087d55a0_43.first.mode .yes, interpret check_fbb1087d55a0_43.second.mode .yes) ↔
      (a.applies check_fbb1087d55a0_43.first = .yes ∧ a.occurrence check_fbb1087d55a0_43.first = .yes) ∧
      (b.applies check_fbb1087d55a0_43.second = .yes ∧ b.occurrence check_fbb1087d55a0_43.second = .yes) :=
  review_iff check_fbb1087d55a0_43 a b
example : tests check_fbb1087d55a0_43 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第三十四条（节选）　园内的各类标牌应当规范清晰、整洁完备，标牌文字应当用规范的汉字并有外文对照。
同句分段核对义务与义务
-/
def check_429505fb179b_34 : Rule :=
  ⟨⟨"园内的各类标牌", .duty, "规范清晰、整洁完备"⟩, ⟨"标牌文字", .duty, "用规范的汉字并有外文对照"⟩⟩
theorem rule_429505fb179b_34 (a b : Evidence) :
    review check_429505fb179b_34 a b =
      (interpret check_429505fb179b_34.first.mode .yes, interpret check_429505fb179b_34.second.mode .yes) ↔
      (a.applies check_429505fb179b_34.first = .yes ∧ a.occurrence check_429505fb179b_34.first = .yes) ∧
      (b.applies check_429505fb179b_34.second = .yes ∧ b.occurrence check_429505fb179b_34.second = .yes) :=
  review_iff check_429505fb179b_34 a b
example : tests check_429505fb179b_34 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第三十九条（节选）　向城建档案馆报送、移交、捐赠、寄存城乡建设档案的单位和个人，对其档案享有优先利用权，并可以对其档案中不宜向社会开放的部分提出限制利用的意见，城建档案馆应当维护其合法权益。
同句分段核对可选行为与义务
-/
def check_9c186aef0df5_39 : Rule :=
  ⟨⟨"向城建档案馆报送、移交、捐赠、寄存城乡建设档案的单位和个人，对其档案享有优先利用权，并", .option, "对其档案中不宜向社会开放的部分提出限制利用的意见"⟩, ⟨"城建档案馆", .duty, "维护其合法权益"⟩⟩
theorem rule_9c186aef0df5_39 (a b : Evidence) :
    review check_9c186aef0df5_39 a b =
      (interpret check_9c186aef0df5_39.first.mode .yes, interpret check_9c186aef0df5_39.second.mode .yes) ↔
      (a.applies check_9c186aef0df5_39.first = .yes ∧ a.occurrence check_9c186aef0df5_39.first = .yes) ∧
      (b.applies check_9c186aef0df5_39.second = .yes ∧ b.occurrence check_9c186aef0df5_39.second = .yes) :=
  review_iff check_9c186aef0df5_39 a b
example : tests check_9c186aef0df5_39 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第五十条（节选）　未取得建设工程竣工规划验收合格证，建设单位和个人不得组织验收，有关单位不得予以建设工程验收备案和房屋权属登记。
同句分段核对禁止与禁止
-/
def check_c9ea1e6622f2_50 : Rule :=
  ⟨⟨"未取得建设工程竣工规划验收合格证，建设单位和个人", .ban, "组织验收"⟩, ⟨"有关单位", .ban, "予以建设工程验收备案和房屋权属登记"⟩⟩
theorem rule_c9ea1e6622f2_50 (a b : Evidence) :
    review check_c9ea1e6622f2_50 a b =
      (interpret check_c9ea1e6622f2_50.first.mode .yes, interpret check_c9ea1e6622f2_50.second.mode .yes) ↔
      (a.applies check_c9ea1e6622f2_50.first = .yes ∧ a.occurrence check_c9ea1e6622f2_50.first = .yes) ∧
      (b.applies check_c9ea1e6622f2_50.second = .yes ∧ b.occurrence check_c9ea1e6622f2_50.second = .yes) :=
  review_iff check_c9ea1e6622f2_50 a b
example : tests check_c9ea1e6622f2_50 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
