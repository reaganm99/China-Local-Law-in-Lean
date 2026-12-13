import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第十九条（节选）　村民委员会和村务监督委员会应当建立村务档案，村务档案应当真实、准确、完整、规范。
同句分段核对义务与义务
-/
def check_1363eea8ec3d_19 : Rule :=
  ⟨⟨"村民委员会和村务监督委员会", .duty, "建立村务档案"⟩, ⟨"村务档案", .duty, "真实、准确、完整、规范"⟩⟩
theorem rule_1363eea8ec3d_19 (a b : Evidence) :
    review check_1363eea8ec3d_19 a b =
      (interpret check_1363eea8ec3d_19.first.mode .yes, interpret check_1363eea8ec3d_19.second.mode .yes) ↔
      (a.applies check_1363eea8ec3d_19.first = .yes ∧ a.occurrence check_1363eea8ec3d_19.first = .yes) ∧
      (b.applies check_1363eea8ec3d_19.second = .yes ∧ b.occurrence check_1363eea8ec3d_19.second = .yes) :=
  review_iff check_1363eea8ec3d_19 a b
example : tests check_1363eea8ec3d_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第四十五条（节选）　出境旅游者不得在境外非法滞留，随团出境的旅游者不得擅自分团、脱团。
同句分段核对禁止与禁止
-/
def check_00a1e21648f1_45 : Rule :=
  ⟨⟨"出境旅游者", .ban, "在境外非法滞留"⟩, ⟨"随团出境的旅游者", .ban, "擅自分团、脱团"⟩⟩
theorem rule_00a1e21648f1_45 (a b : Evidence) :
    review check_00a1e21648f1_45 a b =
      (interpret check_00a1e21648f1_45.first.mode .yes, interpret check_00a1e21648f1_45.second.mode .yes) ↔
      (a.applies check_00a1e21648f1_45.first = .yes ∧ a.occurrence check_00a1e21648f1_45.first = .yes) ∧
      (b.applies check_00a1e21648f1_45.second = .yes ∧ b.occurrence check_00a1e21648f1_45.second = .yes) :=
  review_iff check_00a1e21648f1_45 a b
example : tests check_00a1e21648f1_45 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第四十八条（节选）　据以认定信用主体失信状态的具体行为被有关国家机关依法撤销或者被确认无效的，原社会信用信息提供单位应当撤销并及时向社会信用信息归集单位和使用单位共享更新信息，相关单位应当在收到更新信息之日起一个工作日内在数据库中删除该信息。
同句分段核对义务与义务
-/
def check_8569de9331d4_48 : Rule :=
  ⟨⟨"据以认定信用主体失信状态的具体行为被有关国家机关依法撤销或者被确认无效的，原社会信用信息提供单位", .duty, "撤销并及时向社会信用信息归集单位和使用单位共享更新信息"⟩, ⟨"相关单位", .duty, "在收到更新信息之日起一个工作日内在数据库中删除该信息"⟩⟩
theorem rule_8569de9331d4_48 (a b : Evidence) :
    review check_8569de9331d4_48 a b =
      (interpret check_8569de9331d4_48.first.mode .yes, interpret check_8569de9331d4_48.second.mode .yes) ↔
      (a.applies check_8569de9331d4_48.first = .yes ∧ a.occurrence check_8569de9331d4_48.first = .yes) ∧
      (b.applies check_8569de9331d4_48.second = .yes ∧ b.occurrence check_8569de9331d4_48.second = .yes) :=
  review_iff check_8569de9331d4_48 a b
example : tests check_8569de9331d4_48 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第四十五条（节选）　法律法规规定限运和凭证运输的货物，托运人应当办理准运手续，道路货物运输经营者在承运时应当查验并随车携带。
同句分段核对义务与义务
-/
def check_1e792596ecdc_45 : Rule :=
  ⟨⟨"法律法规规定限运和凭证运输的货物，托运人", .duty, "办理准运手续"⟩, ⟨"道路货物运输经营者在承运时", .duty, "查验并随车携带"⟩⟩
theorem rule_1e792596ecdc_45 (a b : Evidence) :
    review check_1e792596ecdc_45 a b =
      (interpret check_1e792596ecdc_45.first.mode .yes, interpret check_1e792596ecdc_45.second.mode .yes) ↔
      (a.applies check_1e792596ecdc_45.first = .yes ∧ a.occurrence check_1e792596ecdc_45.first = .yes) ∧
      (b.applies check_1e792596ecdc_45.second = .yes ∧ b.occurrence check_1e792596ecdc_45.second = .yes) :=
  review_iff check_1e792596ecdc_45 a b
example : tests check_1e792596ecdc_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第十六条（节选）　网络食品交易第三方平台应当对入网的食品小作坊、小经营店进行实名登记并审查其登记证，网络食品交易第三方平台不得准许食品小摊点入网。
同句分段核对义务与禁止
-/
def check_7331dedaea1a_16 : Rule :=
  ⟨⟨"网络食品交易第三方平台", .duty, "对入网的食品小作坊、小经营店进行实名登记并审查其登记证"⟩, ⟨"网络食品交易第三方平台", .ban, "准许食品小摊点入网"⟩⟩
theorem rule_7331dedaea1a_16 (a b : Evidence) :
    review check_7331dedaea1a_16 a b =
      (interpret check_7331dedaea1a_16.first.mode .yes, interpret check_7331dedaea1a_16.second.mode .yes) ↔
      (a.applies check_7331dedaea1a_16.first = .yes ∧ a.occurrence check_7331dedaea1a_16.first = .yes) ∧
      (b.applies check_7331dedaea1a_16.second = .yes ∧ b.occurrence check_7331dedaea1a_16.second = .yes) :=
  review_iff check_7331dedaea1a_16 a b
example : tests check_7331dedaea1a_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
