import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第十六条（节选）　常委会组成人员应当严守国家秘密，凡属规定不应公开的内容，不得以任何方式传播。
相邻行为分别核对义务与禁止
-/
def check_fca926bf7974_16 : Rule :=
  ⟨⟨"常委会组成人员", .duty, "严守国家秘密，凡属规定不应公开的内容"⟩, ⟨"", .ban, "以任何方式传播"⟩⟩
theorem rule_fca926bf7974_16 (a b : Evidence) :
    review check_fca926bf7974_16 a b =
      (interpret check_fca926bf7974_16.first.mode .yes, interpret check_fca926bf7974_16.second.mode .yes) ↔
      (a.applies check_fca926bf7974_16.first = .yes ∧ a.occurrence check_fca926bf7974_16.first = .yes) ∧
      (b.applies check_fca926bf7974_16.second = .yes ∧ b.occurrence check_fca926bf7974_16.second = .yes) :=
  review_iff check_fca926bf7974_16 a b
example : tests check_fca926bf7974_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第三十二条（节选）　学校应当落实生态环境保护责任，按照有关规定对产生的有毒有害废气、废水、废旧电池等危险废物进行收集处理，不得违法排放、倾倒或者丢弃。
相邻行为分别核对义务与禁止
-/
def check_b5496b09eb24_32 : Rule :=
  ⟨⟨"学校", .duty, "落实生态环境保护责任，按照有关规定对产生的有毒有害废气、废水、废旧电池等危险废物进行收集处理"⟩, ⟨"", .ban, "违法排放、倾倒或者丢弃"⟩⟩
theorem rule_b5496b09eb24_32 (a b : Evidence) :
    review check_b5496b09eb24_32 a b =
      (interpret check_b5496b09eb24_32.first.mode .yes, interpret check_b5496b09eb24_32.second.mode .yes) ↔
      (a.applies check_b5496b09eb24_32.first = .yes ∧ a.occurrence check_b5496b09eb24_32.first = .yes) ∧
      (b.applies check_b5496b09eb24_32.second = .yes ∧ b.occurrence check_b5496b09eb24_32.second = .yes) :=
  review_iff check_b5496b09eb24_32 a b
example : tests check_b5496b09eb24_32 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十四条（节选）　消费者有权向有关国家机关或者其他组织举报经营者的违法经营行为，有权依法向新闻媒体反映损害消费者合法权益的行为。
相邻行为分别核对权利与权利
-/
def check_daa5c4dc28a9_14 : Rule :=
  ⟨⟨"消费者", .right, "向有关国家机关或者其他组织举报经营者的违法经营行为"⟩, ⟨"", .right, "依法向新闻媒体反映损害消费者合法权益的行为"⟩⟩
theorem rule_daa5c4dc28a9_14 (a b : Evidence) :
    review check_daa5c4dc28a9_14 a b =
      (interpret check_daa5c4dc28a9_14.first.mode .yes, interpret check_daa5c4dc28a9_14.second.mode .yes) ↔
      (a.applies check_daa5c4dc28a9_14.first = .yes ∧ a.occurrence check_daa5c4dc28a9_14.first = .yes) ∧
      (b.applies check_daa5c4dc28a9_14.second = .yes ∧ b.occurrence check_daa5c4dc28a9_14.second = .yes) :=
  review_iff check_daa5c4dc28a9_14 a b
example : tests check_daa5c4dc28a9_14 =
    [.exercised, .notExercised, .notExercised, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .exercised] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第三十六条（节选）　机动车在停车场或者停车泊位停放、临时停车，应当按照标识方向停放，车身不得超出停车泊位。
相邻行为分别核对义务与禁止
-/
def check_cfc84faa2a5f_36 : Rule :=
  ⟨⟨"机动车在停车场或者停车泊位停放、临时停车，", .duty, "按照标识方向停放"⟩, ⟨"车身", .ban, "超出停车泊位"⟩⟩
theorem rule_cfc84faa2a5f_36 (a b : Evidence) :
    review check_cfc84faa2a5f_36 a b =
      (interpret check_cfc84faa2a5f_36.first.mode .yes, interpret check_cfc84faa2a5f_36.second.mode .yes) ↔
      (a.applies check_cfc84faa2a5f_36.first = .yes ∧ a.occurrence check_cfc84faa2a5f_36.first = .yes) ∧
      (b.applies check_cfc84faa2a5f_36.second = .yes ∧ b.occurrence check_cfc84faa2a5f_36.second = .yes) :=
  review_iff check_cfc84faa2a5f_36 a b
example : tests check_cfc84faa2a5f_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十六条（节选）　招标人可以要求投标人在提交符合招标文件规定要求的投标文件外，提交备选投标方案，但应当在招标文件中作出说明，并提出相应的评审和比较办法。
相邻行为分别核对可选行为与义务
-/
def check_e6718b0a6d5c_26 : Rule :=
  ⟨⟨"招标人", .option, "要求投标人在提交符合招标文件规定要求的投标文件外，提交备选投标方案"⟩, ⟨"但", .duty, "在招标文件中作出说明，并提出相应的评审和比较办法"⟩⟩
theorem rule_e6718b0a6d5c_26 (a b : Evidence) :
    review check_e6718b0a6d5c_26 a b =
      (interpret check_e6718b0a6d5c_26.first.mode .yes, interpret check_e6718b0a6d5c_26.second.mode .yes) ↔
      (a.applies check_e6718b0a6d5c_26.first = .yes ∧ a.occurrence check_e6718b0a6d5c_26.first = .yes) ∧
      (b.applies check_e6718b0a6d5c_26.second = .yes ∧ b.occurrence check_e6718b0a6d5c_26.second = .yes) :=
  review_iff check_e6718b0a6d5c_26 a b
example : tests check_e6718b0a6d5c_26 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十五条（节选）　开办除应当办理许可证以外的特种行业、娱乐场所、设置按摩项目的服务场所，应当在取得营业执照后十五日内向所在地公安派出所备案。
相邻行为分别核对义务与义务
-/
def check_c4cdc9040c4a_15 : Rule :=
  ⟨⟨"开办除", .duty, "办理许可证以外的特种行业、娱乐场所、设置按摩项目的服务场所"⟩, ⟨"", .duty, "在取得营业执照后十五日内向所在地公安派出所备案"⟩⟩
theorem rule_c4cdc9040c4a_15 (a b : Evidence) :
    review check_c4cdc9040c4a_15 a b =
      (interpret check_c4cdc9040c4a_15.first.mode .yes, interpret check_c4cdc9040c4a_15.second.mode .yes) ↔
      (a.applies check_c4cdc9040c4a_15.first = .yes ∧ a.occurrence check_c4cdc9040c4a_15.first = .yes) ∧
      (b.applies check_c4cdc9040c4a_15.second = .yes ∧ b.occurrence check_c4cdc9040c4a_15.second = .yes) :=
  review_iff check_c4cdc9040c4a_15 a b
example : tests check_c4cdc9040c4a_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第十一条（节选）　捐献人委托并登记的捐献执行人，可以是捐献人近亲属，也可以是其他自然人，或者是捐献人的工作单位、居住地的居（村）民委员会、养老机构等组织。
相邻行为分别核对可选行为与可选行为
-/
def check_4c08378a8bc7_11 : Rule :=
  ⟨⟨"捐献人委托并登记的捐献执行人，", .option, "是捐献人近亲属"⟩, ⟨"也", .option, "是其他自然人，或者是捐献人的工作单位、居住地的居（村）民委员会、养老机构等组织"⟩⟩
theorem rule_4c08378a8bc7_11 (a b : Evidence) :
    review check_4c08378a8bc7_11 a b =
      (interpret check_4c08378a8bc7_11.first.mode .yes, interpret check_4c08378a8bc7_11.second.mode .yes) ↔
      (a.applies check_4c08378a8bc7_11.first = .yes ∧ a.occurrence check_4c08378a8bc7_11.first = .yes) ∧
      (b.applies check_4c08378a8bc7_11.second = .yes ∧ b.occurrence check_4c08378a8bc7_11.second = .yes) :=
  review_iff check_4c08378a8bc7_11 a b
example : tests check_4c08378a8bc7_11 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
