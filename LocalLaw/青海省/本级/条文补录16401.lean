import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第三十五条（节选）　在青海湖景区内从事经营活动的单位和个人，应当明码标价、文明经营，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ca7e241896f9_35 : Rule :=
  ⟨"在青海湖景区内从事经营活动的单位和个人，", "本分句依上下文确定的适用主体", "", "明码标价、文明经营", .duty⟩
theorem rule_ca7e241896f9_35 (e : Evidence) :
    review check_ca7e241896f9_35 e = outcome check_ca7e241896f9_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca7e241896f9_35.context = .yes ∧ e.party check_ca7e241896f9_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca7e241896f9_35.action = .yes ∧ qualification check_ca7e241896f9_35 e = .yes :=
  review_iff check_ca7e241896f9_35 e
example : tests check_ca7e241896f9_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第二十五条（节选）　当事人申请行政裁决的，除当事人达成调解协议或者撤回行政裁决请求以外，专利管理部门应当在规定期限内对专利侵权行为是否成立作出行政裁决。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_aeb4c8f906f4_25 : Rule :=
  ⟨"当事人申请行政裁决的，除当事人达成调解协议或者撤回行政裁决请求以外", "专利管理部门", "", "在规定期限内对专利侵权行为是否成立作出行政裁决", .duty⟩
theorem rule_aeb4c8f906f4_25 (e : Evidence) :
    review check_aeb4c8f906f4_25 e = outcome check_aeb4c8f906f4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_aeb4c8f906f4_25.context = .yes ∧ e.party check_aeb4c8f906f4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aeb4c8f906f4_25.action = .yes ∧ qualification check_aeb4c8f906f4_25 e = .yes :=
  review_iff check_aeb4c8f906f4_25 e
example : tests check_aeb4c8f906f4_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第五十二条（节选）　本省民族自治地方可以根据《中华人民共和国民族区域自治法》《中华人民共和国中医药法》和本条例的有关规定，结合实际，制定促进和规范本地方少数民族医药事业发展的办法。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2856aecad94c_52 : Rule :=
  ⟨"本省民族自治地方", "本分句依上下文确定的适用主体", "", "根据《中华人民共和国民族区域自治法》《中华人民共和国中医药法》和本条例的有关规定，结合实际，制定促进和规范本地方少数民族医药事业发展的办法", .choice⟩
theorem rule_2856aecad94c_52 (e : Evidence) :
    review check_2856aecad94c_52 e = outcome check_2856aecad94c_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_2856aecad94c_52.context = .yes ∧ e.party check_2856aecad94c_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2856aecad94c_52.action = .yes ∧ qualification check_2856aecad94c_52 e = .yes :=
  review_iff check_2856aecad94c_52 e
example : tests check_2856aecad94c_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第二十九条（节选）　禁止在图书、报刊、音像制品、影视、网络等载体，以及地域名称、企业名称、品牌商标、广告信息等方面出现侵害民族风俗习惯、损害民族尊严、伤害民族感情的内容。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6692b44af5fb_29 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在图书、报刊、音像制品、影视、网络等载体，以及地域名称、企业名称、品牌商标、广告信息等方面出现侵害民族风俗习惯、损害民族尊严、伤害民族感情的内容", .ban⟩
theorem rule_6692b44af5fb_29 (e : Evidence) :
    review check_6692b44af5fb_29 e = outcome check_6692b44af5fb_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6692b44af5fb_29.context = .yes ∧ e.party check_6692b44af5fb_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6692b44af5fb_29.action = .yes ∧ qualification check_6692b44af5fb_29 e = .yes :=
  review_iff check_6692b44af5fb_29 e
example : tests check_6692b44af5fb_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二十四条（节选）　在公路建筑控制区内，除公路保护需要外，禁止修建建筑物和地面构筑物；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_15f3f914075c_24 : Rule :=
  ⟨"在公路建筑控制区内，除公路保护需要外，", "本分句依上下文确定的适用主体", "", "修建建筑物和地面构筑物", .ban⟩
theorem rule_15f3f914075c_24 (e : Evidence) :
    review check_15f3f914075c_24 e = outcome check_15f3f914075c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_15f3f914075c_24.context = .yes ∧ e.party check_15f3f914075c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_15f3f914075c_24.action = .yes ∧ qualification check_15f3f914075c_24 e = .yes :=
  review_iff check_15f3f914075c_24 e
example : tests check_15f3f914075c_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第二十条（节选）　常务委员会办事机构对人民代表大会会议期间提出的代表建议，应当自大会闭会之日起１个月内通过会议或者书面通知形式交办。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_19b73bc83fbb_20 : Rule :=
  ⟨"常务委员会办事机构对人民代表大会会议期间提出的代表建议，", "本分句依上下文确定的适用主体", "", "自大会闭会之日起１个月内通过会议或者书面通知形式交办", .duty⟩
theorem rule_19b73bc83fbb_20 (e : Evidence) :
    review check_19b73bc83fbb_20 e = outcome check_19b73bc83fbb_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_19b73bc83fbb_20.context = .yes ∧ e.party check_19b73bc83fbb_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19b73bc83fbb_20.action = .yes ∧ qualification check_19b73bc83fbb_20 e = .yes :=
  review_iff check_19b73bc83fbb_20 e
example : tests check_19b73bc83fbb_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十八条（节选）　禁止投资、承包经营宗教活动场所或者大型露天宗教造像，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f3c20823b84a_58 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "投资、承包经营宗教活动场所或者大型露天宗教造像", .ban⟩
theorem rule_f3c20823b84a_58 (e : Evidence) :
    review check_f3c20823b84a_58 e = outcome check_f3c20823b84a_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c20823b84a_58.context = .yes ∧ e.party check_f3c20823b84a_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c20823b84a_58.action = .yes ∧ qualification check_f3c20823b84a_58 e = .yes :=
  review_iff check_f3c20823b84a_58 e
example : tests check_f3c20823b84a_58 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741009aed6589c
原文节选
第二十四条（节选）　禁止在学校周围200米范围内开设网吧、电子游艺、歌舞厅、彩票销售网点等场所。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_824ff4829c3a_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在学校周围200米范围内开设网吧、电子游艺、歌舞厅、彩票销售网点等场所", .ban⟩
theorem rule_824ff4829c3a_24 (e : Evidence) :
    review check_824ff4829c3a_24 e = outcome check_824ff4829c3a_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_824ff4829c3a_24.context = .yes ∧ e.party check_824ff4829c3a_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_824ff4829c3a_24.action = .yes ∧ qualification check_824ff4829c3a_24 e = .yes :=
  review_iff check_824ff4829c3a_24 e
example : tests check_824ff4829c3a_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第三十一条（节选）　被判处拘役，受行政拘留处罚的人也可以在选举日回原选区参加选举。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_3f133be2ef77_31 : Rule :=
  ⟨"被判处拘役，受行政拘留处罚的人也", "本分句依上下文确定的适用主体", "", "在选举日回原选区参加选举", .choice⟩
theorem rule_3f133be2ef77_31 (e : Evidence) :
    review check_3f133be2ef77_31 e = outcome check_3f133be2ef77_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f133be2ef77_31.context = .yes ∧ e.party check_3f133be2ef77_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f133be2ef77_31.action = .yes ∧ qualification check_3f133be2ef77_31 e = .yes :=
  review_iff check_3f133be2ef77_31 e
example : tests check_3f133be2ef77_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第二十四条（节选）　不设区的市、市辖区人民政府的有关部门和单位，需要居民委员会或者其下属委员会协助进行工作，应当经不设区的市、市辖区人民政府同意并统一安排。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2e3d8934cd13_24 : Rule :=
  ⟨"不设区的市、市辖区人民政府的有关部门和单位，需要居民委员会或者其下属委员会协助进行工作，", "本分句依上下文确定的适用主体", "", "经不设区的市、市辖区人民政府同意并统一安排", .duty⟩
theorem rule_2e3d8934cd13_24 (e : Evidence) :
    review check_2e3d8934cd13_24 e = outcome check_2e3d8934cd13_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e3d8934cd13_24.context = .yes ∧ e.party check_2e3d8934cd13_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e3d8934cd13_24.action = .yes ∧ qualification check_2e3d8934cd13_24 e = .yes :=
  review_iff check_2e3d8934cd13_24 e
example : tests check_2e3d8934cd13_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十三条（节选）　禁止溺、弃、残害女婴；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dfad5a081c20_33 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "溺、弃、残害女婴", .ban⟩
theorem rule_dfad5a081c20_33 (e : Evidence) :
    review check_dfad5a081c20_33 e = outcome check_dfad5a081c20_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfad5a081c20_33.context = .yes ∧ e.party check_dfad5a081c20_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfad5a081c20_33.action = .yes ∧ qualification check_dfad5a081c20_33 e = .yes :=
  review_iff check_dfad5a081c20_33 e
example : tests check_dfad5a081c20_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第十八条（节选）　依法必须招标的项目开标，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d9776e78a871_18 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "招标的项目开标", .duty⟩
theorem rule_d9776e78a871_18 (e : Evidence) :
    review check_d9776e78a871_18 e = outcome check_d9776e78a871_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d9776e78a871_18.context = .yes ∧ e.party check_d9776e78a871_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d9776e78a871_18.action = .yes ∧ qualification check_d9776e78a871_18 e = .yes :=
  review_iff check_d9776e78a871_18 e
example : tests check_d9776e78a871_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第十三条（节选）　村民自治章程、村规民约以及村民会议或者村民代表会议的决定不得与宪法、法律、法规和国家的政策相抵触，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_655de84c6799_13 : Rule :=
  ⟨"本条适用范围与共同条件", "村民自治章程、村规民约以及村民会议或者村民代表会议的决定", "", "与宪法、法律、法规和国家的政策相抵触", .ban⟩
theorem rule_655de84c6799_13 (e : Evidence) :
    review check_655de84c6799_13 e = outcome check_655de84c6799_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_655de84c6799_13.context = .yes ∧ e.party check_655de84c6799_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655de84c6799_13.action = .yes ∧ qualification check_655de84c6799_13 e = .yes :=
  review_iff check_655de84c6799_13 e
example : tests check_655de84c6799_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第二十四条（节选）　村民小组会议决定不得与法律法规和国家政策相抵触，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_655de84c6799_24 : Rule :=
  ⟨"本条适用范围与共同条件", "村民小组会议决定", "", "与法律法规和国家政策相抵触", .ban⟩
theorem rule_655de84c6799_24 (e : Evidence) :
    review check_655de84c6799_24 e = outcome check_655de84c6799_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_655de84c6799_24.context = .yes ∧ e.party check_655de84c6799_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_655de84c6799_24.action = .yes ∧ qualification check_655de84c6799_24 e = .yes :=
  review_iff check_655de84c6799_24 e
example : tests check_655de84c6799_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十四条（节选）　未解决之前，任何一方不得破坏养殖生产。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_a0f29f0a6fec_14 : Rule :=
  ⟨"未解决之前，任何一方", "本分句依上下文确定的适用主体", "", "破坏养殖生产", .ban⟩
theorem rule_a0f29f0a6fec_14 (e : Evidence) :
    review check_a0f29f0a6fec_14 e = outcome check_a0f29f0a6fec_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0f29f0a6fec_14.context = .yes ∧ e.party check_a0f29f0a6fec_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0f29f0a6fec_14.action = .yes ∧ qualification check_a0f29f0a6fec_14 e = .yes :=
  review_iff check_a0f29f0a6fec_14 e
example : tests check_a0f29f0a6fec_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第四十条（节选）　机动车通过限制通行道路，应当向公安机关交通管理部门申请办理通行证件，按照通行证件规定的时间、区域、路线通行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_066e86fbdc3a_40 : Rule :=
  ⟨"机动车通过限制通行道路，", "本分句依上下文确定的适用主体", "", "向公安机关交通管理部门申请办理通行证件，按照通行证件规定的时间、区域、路线通行", .duty⟩
theorem rule_066e86fbdc3a_40 (e : Evidence) :
    review check_066e86fbdc3a_40 e = outcome check_066e86fbdc3a_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_066e86fbdc3a_40.context = .yes ∧ e.party check_066e86fbdc3a_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_066e86fbdc3a_40.action = .yes ∧ qualification check_066e86fbdc3a_40 e = .yes :=
  review_iff check_066e86fbdc3a_40 e
example : tests check_066e86fbdc3a_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第二十八条（节选）　未经批准餐饮业经营者不得收购、销售野生动物及其产品，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af9bf155eacf_28 : Rule :=
  ⟨"本条适用范围与共同条件", "未经批准餐饮业经营者", "", "收购、销售野生动物及其产品", .ban⟩
theorem rule_af9bf155eacf_28 (e : Evidence) :
    review check_af9bf155eacf_28 e = outcome check_af9bf155eacf_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_af9bf155eacf_28.context = .yes ∧ e.party check_af9bf155eacf_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af9bf155eacf_28.action = .yes ∧ qualification check_af9bf155eacf_28 e = .yes :=
  review_iff check_af9bf155eacf_28 e
example : tests check_af9bf155eacf_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第十一条（节选）　未成年人的父母或者其他监护人、家庭成员应当注重家庭文明建设，坚持以身作则、言传身教，培养互相尊重、互相帮助、男女平等、夫妻和睦、邻里团结的观念，培育积极健康的家庭文化，树立和传承良好家风，为未成年人营造平等和谐的家庭教育环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_640598eb8fb8_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人、家庭成员", "本分句依上下文确定的适用主体", "", "注重家庭文明建设，坚持以身作则、言传身教，培养互相尊重、互相帮助、男女平等、夫妻和睦、邻里团结的观念，培育积极健康的家庭文化，树立和传承良好家风，为未成年人营造平等和谐的家庭教育环境", .duty⟩
theorem rule_640598eb8fb8_11 (e : Evidence) :
    review check_640598eb8fb8_11 e = outcome check_640598eb8fb8_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_640598eb8fb8_11.context = .yes ∧ e.party check_640598eb8fb8_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640598eb8fb8_11.action = .yes ∧ qualification check_640598eb8fb8_11 e = .yes :=
  review_iff check_640598eb8fb8_11 e
example : tests check_640598eb8fb8_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当树立正确的家庭教育理念，自觉学习家庭教育知识，加强与学校、幼儿园、婴幼儿照护服务机构、居民委员会、村民委员会的配合，积极参加其提供的公益性家庭教育指导和实践活动，掌握科学的家庭教育方法，提高实施家庭教育的能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_640598eb8fb8_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "树立正确的家庭教育理念，自觉学习家庭教育知识，加强与学校、幼儿园、婴幼儿照护服务机构、居民委员会、村民委员会的配合，积极参加其提供的公益性家庭教育指导和实践活动，掌握科学的家庭教育方法，提高实施家庭教育的能力", .duty⟩
theorem rule_640598eb8fb8_12 (e : Evidence) :
    review check_640598eb8fb8_12 e = outcome check_640598eb8fb8_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_640598eb8fb8_12.context = .yes ∧ e.party check_640598eb8fb8_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_640598eb8fb8_12.action = .yes ∧ qualification check_640598eb8fb8_12 e = .yes :=
  review_iff check_640598eb8fb8_12 e
example : tests check_640598eb8fb8_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第十二条（节选）　未成年人的父母或者其他监护人应当树立正确的家庭教育理念，学习家庭教育知识，自觉参加国家机关、人民团体、社会组织、学校、幼儿园、社区等提供的家庭教育指导和实践活动，掌握科学的家庭教育方法，提高家庭教育能力，营造良好的家庭环境，以健康的思想、良好的言行和适宜的方法，教育、引导、影响和保护未成年人。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d6fcc620bbf9_12 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "树立正确的家庭教育理念，学习家庭教育知识，自觉参加国家机关、人民团体、社会组织、学校、幼儿园、社区等提供的家庭教育指导和实践活动，掌握科学的家庭教育方法，提高家庭教育能力，营造良好的家庭环境，以健康的思想、良好的言行和适宜的方法，教育、引导、影响和保护未成年人", .duty⟩
theorem rule_d6fcc620bbf9_12 (e : Evidence) :
    review check_d6fcc620bbf9_12 e = outcome check_d6fcc620bbf9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6fcc620bbf9_12.context = .yes ∧ e.party check_d6fcc620bbf9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6fcc620bbf9_12.action = .yes ∧ qualification check_d6fcc620bbf9_12 e = .yes :=
  review_iff check_d6fcc620bbf9_12 e
example : tests check_d6fcc620bbf9_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三十八条（节选）　未成年人的父母或者其他监护人应当注重提高自身网络素养，加强对未成年人使用网络行为的引导和监督，合理安排未成年人使用网络的时间，在未成年人使用网络游戏时督促其以真实身份验证，防止其使用成年人的网络支付账户、网络游戏注册账号进行网络消费或者接触不适合未成年人的网络游戏。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d6fcc620bbf9_38 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "注重提高自身网络素养，加强对未成年人使用网络行为的引导和监督，合理安排未成年人使用网络的时间，在未成年人使用网络游戏时督促其以真实身份验证，防止其使用成年人的网络支付账户、网络游戏注册账号进行网络消费或者接触不适合未成年人的网络游戏", .duty⟩
theorem rule_d6fcc620bbf9_38 (e : Evidence) :
    review check_d6fcc620bbf9_38 e = outcome check_d6fcc620bbf9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6fcc620bbf9_38.context = .yes ∧ e.party check_d6fcc620bbf9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6fcc620bbf9_38.action = .yes ∧ qualification check_d6fcc620bbf9_38 e = .yes :=
  review_iff check_d6fcc620bbf9_38 e
example : tests check_d6fcc620bbf9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十四条（节选）　禁止使用未经检定或者检定不合格、超过检定有效期的气象环境专用计量器具。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_88d50fc3e043_14 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "使用未经检定或者检定不合格、超过检定有效期的气象环境专用计量器具", .ban⟩
theorem rule_88d50fc3e043_14 (e : Evidence) :
    review check_88d50fc3e043_14 e = outcome check_88d50fc3e043_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_88d50fc3e043_14.context = .yes ∧ e.party check_88d50fc3e043_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_88d50fc3e043_14.action = .yes ∧ qualification check_88d50fc3e043_14 e = .yes :=
  review_iff check_88d50fc3e043_14 e
example : tests check_88d50fc3e043_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第二十三条（节选）　县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门，应当与公安机关、人民检察院、人民法院加强协调配合，完善案件移送、证据材料移交接收、案件处理信息通报等行政执法与刑事司法衔接机制。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d11045ed66cf_23 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门，", "本分句依上下文确定的适用主体", "", "与公安机关、人民检察院、人民法院加强协调配合，完善案件移送、证据材料移交接收、案件处理信息通报等行政执法与刑事司法衔接机制", .duty⟩
theorem rule_d11045ed66cf_23 (e : Evidence) :
    review check_d11045ed66cf_23 e = outcome check_d11045ed66cf_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_d11045ed66cf_23.context = .yes ∧ e.party check_d11045ed66cf_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d11045ed66cf_23.action = .yes ∧ qualification check_d11045ed66cf_23 e = .yes :=
  review_iff check_d11045ed66cf_23 e
example : tests check_d11045ed66cf_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第四十八条（节选）　地质矿产主管部门对开采回采率、采矿贫化率和选矿回收率达不到设计要求的矿山企业，应当责令限期改正。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_06a1ef19c08b_48 : Rule :=
  ⟨"地质矿产主管部门对开采回采率、采矿贫化率和选矿回收率达不到设计要求的矿山企业，", "本分句依上下文确定的适用主体", "", "责令限期改正", .duty⟩
theorem rule_06a1ef19c08b_48 (e : Evidence) :
    review check_06a1ef19c08b_48 e = outcome check_06a1ef19c08b_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_06a1ef19c08b_48.context = .yes ∧ e.party check_06a1ef19c08b_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06a1ef19c08b_48.action = .yes ∧ qualification check_06a1ef19c08b_48 e = .yes :=
  review_iff check_06a1ef19c08b_48 e
example : tests check_06a1ef19c08b_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第二条（节选）　禁止以科普为名，进行有损社会公共利益，传播迷信、伪科学以及不健康、不文明生活方式的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1c0ae4883950_2 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "以科普为名，进行有损社会公共利益，传播迷信、伪科学以及不健康、不文明生活方式的活动", .ban⟩
theorem rule_1c0ae4883950_2 (e : Evidence) :
    review check_1c0ae4883950_2 e = outcome check_1c0ae4883950_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c0ae4883950_2.context = .yes ∧ e.party check_1c0ae4883950_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c0ae4883950_2.action = .yes ∧ qualification check_1c0ae4883950_2 e = .yes :=
  review_iff check_1c0ae4883950_2 e
example : tests check_1c0ae4883950_2 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第七条（节选）　行政执法机关进行罚没处罚，必须给被处罚人出具处罚决定书和罚没票据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ae117306670_7 : Rule :=
  ⟨"行政执法机关进行罚没处罚，", "本分句依上下文确定的适用主体", "", "给被处罚人出具处罚决定书和罚没票据", .duty⟩
theorem rule_0ae117306670_7 (e : Evidence) :
    review check_0ae117306670_7 e = outcome check_0ae117306670_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ae117306670_7.context = .yes ∧ e.party check_0ae117306670_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ae117306670_7.action = .yes ∧ qualification check_0ae117306670_7 e = .yes :=
  review_iff check_0ae117306670_7 e
example : tests check_0ae117306670_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第二十条（节选）　各级人民代表大会常务委员会对执法机关的罚没处罚实行监督，可以依法撤销同级人民政府、人民法院、人民检察院超越权限制定的有关罚没处罚的规定。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0ae117306670_20 : Rule :=
  ⟨"各级人民代表大会常务委员会对执法机关的罚没处罚实行监督，", "本分句依上下文确定的适用主体", "", "依法撤销同级人民政府、人民法院、人民检察院超越权限制定的有关罚没处罚的规定", .choice⟩
theorem rule_0ae117306670_20 (e : Evidence) :
    review check_0ae117306670_20 e = outcome check_0ae117306670_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ae117306670_20.context = .yes ∧ e.party check_0ae117306670_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ae117306670_20.action = .yes ∧ qualification check_0ae117306670_20 e = .yes :=
  review_iff check_0ae117306670_20 e
example : tests check_0ae117306670_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《青海省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6c393700f
原文节选
第二十八条（节选）　禁止司乘人员在驾驶室内和影响车辆安全的范围内吸烟。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2b44766a6920_28 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "司乘人员在驾驶室内和影响车辆安全的范围内吸烟", .ban⟩
theorem rule_2b44766a6920_28 (e : Evidence) :
    review check_2b44766a6920_28 e = outcome check_2b44766a6920_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b44766a6920_28.context = .yes ∧ e.party check_2b44766a6920_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b44766a6920_28.action = .yes ∧ qualification check_2b44766a6920_28 e = .yes :=
  review_iff check_2b44766a6920_28 e
example : tests check_2b44766a6920_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
