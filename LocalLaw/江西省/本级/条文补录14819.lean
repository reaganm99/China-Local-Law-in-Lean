import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第十条（节选）　常务委员会举行会议时，新闻单位应当进行宣传报道；经主任会议决定，可以召开新闻发布会。
同句分段核对义务与可选行为
-/
def check_5b9d75f7c1e4_10 : Rule :=
  ⟨⟨"常务委员会举行会议时，新闻单位", .duty, "进行宣传报道"⟩, ⟨"经主任会议决定，", .option, "召开新闻发布会"⟩⟩
theorem rule_5b9d75f7c1e4_10 (a b : Evidence) :
    review check_5b9d75f7c1e4_10 a b =
      (interpret check_5b9d75f7c1e4_10.first.mode .yes, interpret check_5b9d75f7c1e4_10.second.mode .yes) ↔
      (a.applies check_5b9d75f7c1e4_10.first = .yes ∧ a.occurrence check_5b9d75f7c1e4_10.first = .yes) ∧
      (b.applies check_5b9d75f7c1e4_10.second = .yes ∧ b.occurrence check_5b9d75f7c1e4_10.second = .yes) :=
  review_iff check_5b9d75f7c1e4_10 a b
example : tests check_5b9d75f7c1e4_10 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第二十四条（节选）　公众使用公共文化设施，参加公共文化活动，应当遵守公共秩序和公共文化设施管理单位的管理制度，不得损坏公共设施设备和物品。
同句分段核对义务与禁止
-/
def check_4043d8a9983f_24 : Rule :=
  ⟨⟨"公众使用公共文化设施，参加公共文化活动，", .duty, "遵守公共秩序和公共文化设施管理单位的管理制度"⟩, ⟨"", .ban, "损坏公共设施设备和物品"⟩⟩
theorem rule_4043d8a9983f_24 (a b : Evidence) :
    review check_4043d8a9983f_24 a b =
      (interpret check_4043d8a9983f_24.first.mode .yes, interpret check_4043d8a9983f_24.second.mode .yes) ↔
      (a.applies check_4043d8a9983f_24.first = .yes ∧ a.occurrence check_4043d8a9983f_24.first = .yes) ∧
      (b.applies check_4043d8a9983f_24.second = .yes ∧ b.occurrence check_4043d8a9983f_24.second = .yes) :=
  review_iff check_4043d8a9983f_24 a b
example : tests check_4043d8a9983f_24 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第五十六条（节选）　对破坏公共文化设施或者扰乱公共文化服务秩序的行为，公共文化设施管理单位有权予以劝阻、制止；经劝阻、制止无效的，可以停止为其提供服务。
同句分段核对权利与可选行为
-/
def check_4043d8a9983f_56 : Rule :=
  ⟨⟨"对破坏公共文化设施或者扰乱公共文化服务秩序的行为，公共文化设施管理单位", .right, "予以劝阻、制止"⟩, ⟨"经劝阻、制止无效的，", .option, "停止为其提供服务"⟩⟩
theorem rule_4043d8a9983f_56 (a b : Evidence) :
    review check_4043d8a9983f_56 a b =
      (interpret check_4043d8a9983f_56.first.mode .yes, interpret check_4043d8a9983f_56.second.mode .yes) ↔
      (a.applies check_4043d8a9983f_56.first = .yes ∧ a.occurrence check_4043d8a9983f_56.first = .yes) ∧
      (b.applies check_4043d8a9983f_56.second = .yes ∧ b.occurrence check_4043d8a9983f_56.second = .yes) :=
  review_iff check_4043d8a9983f_56 a b
example : tests check_4043d8a9983f_56 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第二十四条（节选）　第三方专业机构、专家观察员与案件存在利害关系的，应当主动申请回避，当事人有权申请其回避。
同句分段核对义务与权利
-/
def check_d7b7cc1a341d_24 : Rule :=
  ⟨⟨"第三方专业机构、专家观察员与案件存在利害关系的，", .duty, "主动申请回避"⟩, ⟨"当事人", .right, "申请其回避"⟩⟩
theorem rule_d7b7cc1a341d_24 (a b : Evidence) :
    review check_d7b7cc1a341d_24 a b =
      (interpret check_d7b7cc1a341d_24.first.mode .yes, interpret check_d7b7cc1a341d_24.second.mode .yes) ↔
      (a.applies check_d7b7cc1a341d_24.first = .yes ∧ a.occurrence check_d7b7cc1a341d_24.first = .yes) ∧
      (b.applies check_d7b7cc1a341d_24.second = .yes ∧ b.occurrence check_d7b7cc1a341d_24.second = .yes) :=
  review_iff check_d7b7cc1a341d_24 a b
example : tests check_d7b7cc1a341d_24 =
    [.performed, .notExercised, .absent, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .performed] := by rfl

end LocalLaw.Supplement
