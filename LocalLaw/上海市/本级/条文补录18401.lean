import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第三十一条（节选）　市渔业行政主管部门应当与长江流域其他地区相关部门加强中华鲟保护管理的执法合作，
首项明确行为的履行义务
-/
def check_33c7f98e845e_31 : Rule :=
  ⟨"本条适用范围与共同条件", "市渔业行政主管部门", "", "与长江流域其他地区相关部门加强中华鲟保护管理的执法合作", .duty⟩
theorem rule_33c7f98e845e_31 (e : Evidence) :
    review check_33c7f98e845e_31 e = outcome check_33c7f98e845e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_33c7f98e845e_31.context = .yes ∧ e.party check_33c7f98e845e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_33c7f98e845e_31.action = .yes ∧ qualification check_33c7f98e845e_31 e = .yes :=
  review_iff check_33c7f98e845e_31 e
example : tests check_33c7f98e845e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十六条（节选）　依法承担行政裁决职责的行政机关，应当明确具体负责办理行政裁决案件的机构，
首项明确行为的履行义务
-/
def check_6fc2556db1f8_36 : Rule :=
  ⟨"依法承担行政裁决职责的行政机关，", "本分句依上下文确定的适用主体", "", "明确具体负责办理行政裁决案件的机构", .duty⟩
theorem rule_6fc2556db1f8_36 (e : Evidence) :
    review check_6fc2556db1f8_36 e = outcome check_6fc2556db1f8_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6fc2556db1f8_36.context = .yes ∧ e.party check_6fc2556db1f8_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6fc2556db1f8_36.action = .yes ∧ qualification check_6fc2556db1f8_36 e = .yes :=
  review_iff check_6fc2556db1f8_36 e
example : tests check_6fc2556db1f8_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第三条（节选）　科技成果转化活动应当遵守法律法规，
首项明确行为的履行义务
-/
def check_b064a02fb8d5_3 : Rule :=
  ⟨"本条适用范围与共同条件", "科技成果转化活动", "", "遵守法律法规", .duty⟩
theorem rule_b064a02fb8d5_3 (e : Evidence) :
    review check_b064a02fb8d5_3 e = outcome check_b064a02fb8d5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b064a02fb8d5_3.context = .yes ∧ e.party check_b064a02fb8d5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b064a02fb8d5_3.action = .yes ∧ qualification check_b064a02fb8d5_3 e = .yes :=
  review_iff check_b064a02fb8d5_3 e
example : tests check_b064a02fb8d5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第五十二条（节选）　商务区应当推动高端商务、会展、交通功能深度融合，
首项明确行为的履行义务
-/
def check_303415c401bf_52 : Rule :=
  ⟨"商务区", "本分句依上下文确定的适用主体", "", "推动高端商务、会展、交通功能深度融合", .duty⟩
theorem rule_303415c401bf_52 (e : Evidence) :
    review check_303415c401bf_52 e = outcome check_303415c401bf_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_303415c401bf_52.context = .yes ∧ e.party check_303415c401bf_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_303415c401bf_52.action = .yes ∧ qualification check_303415c401bf_52 e = .yes :=
  review_iff check_303415c401bf_52 e
example : tests check_303415c401bf_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十一条（节选）　公共卫生事件发生后，市、区卫生健康部门应当组织有关专业机构、专家库专家进行综合评估，
首项明确行为的履行义务
-/
def check_ebc060a6c84f_41 : Rule :=
  ⟨"公共卫生事件发生后", "市、区卫生健康部门", "", "组织有关专业机构、专家库专家进行综合评估", .duty⟩
theorem rule_ebc060a6c84f_41 (e : Evidence) :
    review check_ebc060a6c84f_41 e = outcome check_ebc060a6c84f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_41.context = .yes ∧ e.party check_ebc060a6c84f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_41.action = .yes ∧ qualification check_ebc060a6c84f_41 e = .yes :=
  review_iff check_ebc060a6c84f_41 e
example : tests check_ebc060a6c84f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第六十九条（节选）　市、区人民政府有关部门应当组织协调民航、铁路、公路、水路等经营单位，
首项明确行为的履行义务
-/
def check_ebc060a6c84f_69 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府有关部门", "", "组织协调民航、铁路、公路、水路等经营单位", .duty⟩
theorem rule_ebc060a6c84f_69 (e : Evidence) :
    review check_ebc060a6c84f_69 e = outcome check_ebc060a6c84f_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebc060a6c84f_69.context = .yes ∧ e.party check_ebc060a6c84f_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebc060a6c84f_69.action = .yes ∧ qualification check_ebc060a6c84f_69 e = .yes :=
  review_iff check_ebc060a6c84f_69 e
example : tests check_ebc060a6c84f_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第四十条（节选）　举办犬只展览展示、表演、比赛等大型活动的，举办者应当按照国家和本市有关规定办理相关手续，
首项明确行为的履行义务
-/
def check_bd4abe27c286_40 : Rule :=
  ⟨"举办犬只展览展示、表演、比赛等大型活动的，举办者", "本分句依上下文确定的适用主体", "", "按照国家和本市有关规定办理相关手续", .duty⟩
theorem rule_bd4abe27c286_40 (e : Evidence) :
    review check_bd4abe27c286_40 e = outcome check_bd4abe27c286_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd4abe27c286_40.context = .yes ∧ e.party check_bd4abe27c286_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd4abe27c286_40.action = .yes ∧ qualification check_bd4abe27c286_40 e = .yes :=
  review_iff check_bd4abe27c286_40 e
example : tests check_bd4abe27c286_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第五十七条（节选）　依法开展长期照护服务的养老服务机构，以及护理站等医疗机构，可以向医疗保障部门提出申请，
首项明确行为的选择办理
-/
def check_47edc0560861_57 : Rule :=
  ⟨"依法开展长期照护服务的养老服务机构，以及护理站等医疗机构，", "本分句依上下文确定的适用主体", "", "向医疗保障部门提出申请", .choice⟩
theorem rule_47edc0560861_57 (e : Evidence) :
    review check_47edc0560861_57 e = outcome check_47edc0560861_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_47edc0560861_57.context = .yes ∧ e.party check_47edc0560861_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47edc0560861_57.action = .yes ∧ qualification check_47edc0560861_57 e = .yes :=
  review_iff check_47edc0560861_57 e
example : tests check_47edc0560861_57 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第四十一条（节选）　申请外商投资企业设立、变更登记时，申请人承诺符合负面清单要求，并承诺所提交的章程、协议、决议和任职资格证明等材料真实、合法、有效的，市场监管部门可以对提交的材料进行形式审查，
首项明确行为的选择办理
-/
def check_c9d2e14e3855_41 : Rule :=
  ⟨"申请外商投资企业设立、变更登记时，申请人承诺符合负面清单要求，并承诺所提交的章程、协议、决议和任职资格证明等材料真实、合法、有效的", "市场监管部门", "", "对提交的材料进行形式审查", .choice⟩
theorem rule_c9d2e14e3855_41 (e : Evidence) :
    review check_c9d2e14e3855_41 e = outcome check_c9d2e14e3855_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9d2e14e3855_41.context = .yes ∧ e.party check_c9d2e14e3855_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9d2e14e3855_41.action = .yes ∧ qualification check_c9d2e14e3855_41 e = .yes :=
  review_iff check_c9d2e14e3855_41 e
example : tests check_c9d2e14e3855_41 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第五十三条（节选）　废弃物焚烧炉必须按照国家和本市规定的标准进行建设，
首项明确行为的履行义务
-/
def check_8cf39f0bccc5_53 : Rule :=
  ⟨"废弃物焚烧炉", "本分句依上下文确定的适用主体", "", "按照国家和本市规定的标准进行建设", .duty⟩
theorem rule_8cf39f0bccc5_53 (e : Evidence) :
    review check_8cf39f0bccc5_53 e = outcome check_8cf39f0bccc5_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cf39f0bccc5_53.context = .yes ∧ e.party check_8cf39f0bccc5_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cf39f0bccc5_53.action = .yes ∧ qualification check_8cf39f0bccc5_53 e = .yes :=
  review_iff check_8cf39f0bccc5_53 e
example : tests check_8cf39f0bccc5_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第三十七条（节选）　社区托育点应当按照规定建立健全安全管理制度，
首项明确行为的履行义务
-/
def check_c1af9d7fab8a_37 : Rule :=
  ⟨"社区托育点", "本分句依上下文确定的适用主体", "", "按照规定建立健全安全管理制度", .duty⟩
theorem rule_c1af9d7fab8a_37 (e : Evidence) :
    review check_c1af9d7fab8a_37 e = outcome check_c1af9d7fab8a_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c1af9d7fab8a_37.context = .yes ∧ e.party check_c1af9d7fab8a_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c1af9d7fab8a_37.action = .yes ∧ qualification check_c1af9d7fab8a_37 e = .yes :=
  review_iff check_c1af9d7fab8a_37 e
example : tests check_c1af9d7fab8a_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第五十三条（节选）　商务楼宇、商业综合体的物业服务企业应当协调管理服务区域内的生产经营单位做好安全生产工作，
首项明确行为的履行义务
-/
def check_52431c4bad2c_53 : Rule :=
  ⟨"本条适用范围与共同条件", "商务楼宇、商业综合体的物业服务企业", "", "协调管理服务区域内的生产经营单位做好安全生产工作", .duty⟩
theorem rule_52431c4bad2c_53 (e : Evidence) :
    review check_52431c4bad2c_53 e = outcome check_52431c4bad2c_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_52431c4bad2c_53.context = .yes ∧ e.party check_52431c4bad2c_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52431c4bad2c_53.action = .yes ∧ qualification check_52431c4bad2c_53 e = .yes :=
  review_iff check_52431c4bad2c_53 e
example : tests check_52431c4bad2c_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第二十二条（节选）　宗教活动场所管理组织应当维护宗教活动场所的合法权益，
首项明确行为的履行义务
-/
def check_d24e8c610dab_22 : Rule :=
  ⟨"本条适用范围与共同条件", "宗教活动场所管理组织", "", "维护宗教活动场所的合法权益", .duty⟩
theorem rule_d24e8c610dab_22 (e : Evidence) :
    review check_d24e8c610dab_22 e = outcome check_d24e8c610dab_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d24e8c610dab_22.context = .yes ∧ e.party check_d24e8c610dab_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d24e8c610dab_22.action = .yes ∧ qualification check_d24e8c610dab_22 e = .yes :=
  review_iff check_d24e8c610dab_22 e
example : tests check_d24e8c610dab_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第四十七条（节选）　本市外国人集体宗教活动应当在本市依法登记的寺观教堂内进行，
首项明确行为的履行义务
-/
def check_d24e8c610dab_47 : Rule :=
  ⟨"本条适用范围与共同条件", "本市外国人集体宗教活动", "", "在本市依法登记的寺观教堂内进行", .duty⟩
theorem rule_d24e8c610dab_47 (e : Evidence) :
    review check_d24e8c610dab_47 e = outcome check_d24e8c610dab_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_d24e8c610dab_47.context = .yes ∧ e.party check_d24e8c610dab_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d24e8c610dab_47.action = .yes ∧ qualification check_d24e8c610dab_47 e = .yes :=
  review_iff check_d24e8c610dab_47 e
example : tests check_d24e8c610dab_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十九条（节选）　农业技术推广机构、农业科研单位、有关学校及科技人员，以技术转让、技术服务、技术承包等形式，向农业劳动者和农业生产经营组织提供农业技术的，根据《中华人民共和国技术合同法》、《中华人民共和国专利法》的规定，可以实行有偿服务，
首项明确行为的选择办理
-/
def check_ddc7d9b8d56c_19 : Rule :=
  ⟨"农业技术推广机构、农业科研单位、有关学校及科技人员，以技术转让、技术服务、技术承包等形式，向农业劳动者和农业生产经营组织提供农业技术的，根据《中华人民共和国技术合同法》、《中华人民共和国专利法》的规定，", "本分句依上下文确定的适用主体", "", "实行有偿服务", .choice⟩
theorem rule_ddc7d9b8d56c_19 (e : Evidence) :
    review check_ddc7d9b8d56c_19 e = outcome check_ddc7d9b8d56c_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddc7d9b8d56c_19.context = .yes ∧ e.party check_ddc7d9b8d56c_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddc7d9b8d56c_19.action = .yes ∧ qualification check_ddc7d9b8d56c_19 e = .yes :=
  review_iff check_ddc7d9b8d56c_19 e
example : tests check_ddc7d9b8d56c_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第四条（节选）　工会必须遵守宪法和法律，
首项明确行为的履行义务
-/
def check_104aa92e6ec7_4 : Rule :=
  ⟨"工会", "本分句依上下文确定的适用主体", "", "遵守宪法和法律", .duty⟩
theorem rule_104aa92e6ec7_4 (e : Evidence) :
    review check_104aa92e6ec7_4 e = outcome check_104aa92e6ec7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_104aa92e6ec7_4.context = .yes ∧ e.party check_104aa92e6ec7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_104aa92e6ec7_4.action = .yes ∧ qualification check_104aa92e6ec7_4 e = .yes :=
  review_iff check_104aa92e6ec7_4 e
example : tests check_104aa92e6ec7_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第二十四条（节选）　市和区、县公安机关负责抽调人员组成政治审查组，组织各承办单位对应征公民实施政治审查，有关单位和公民应当予以配合，
首项明确行为的履行义务
-/
def check_881baf7c18cf_24 : Rule :=
  ⟨"市和区、县公安机关负责抽调人员组成政治审查组，组织各承办单位对应征公民实施政治审查", "有关单位和公民", "", "予以配合", .duty⟩
theorem rule_881baf7c18cf_24 (e : Evidence) :
    review check_881baf7c18cf_24 e = outcome check_881baf7c18cf_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_881baf7c18cf_24.context = .yes ∧ e.party check_881baf7c18cf_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_881baf7c18cf_24.action = .yes ∧ qualification check_881baf7c18cf_24 e = .yes :=
  review_iff check_881baf7c18cf_24 e
example : tests check_881baf7c18cf_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第四十九条（节选）　公安交通管理部门应当保障执行急救任务的救护车优先通行，
首项明确行为的履行义务
-/
def check_28c4a859cadc_49 : Rule :=
  ⟨"本条适用范围与共同条件", "公安交通管理部门", "", "保障执行急救任务的救护车优先通行", .duty⟩
theorem rule_28c4a859cadc_49 (e : Evidence) :
    review check_28c4a859cadc_49 e = outcome check_28c4a859cadc_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_28c4a859cadc_49.context = .yes ∧ e.party check_28c4a859cadc_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28c4a859cadc_49.action = .yes ∧ qualification check_28c4a859cadc_49 e = .yes :=
  review_iff check_28c4a859cadc_49 e
example : tests check_28c4a859cadc_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第二十三条（节选）　市科学技术部门应当会同科技创新中心建设推进机构、市发展改革等部门，
首项明确行为的履行义务
-/
def check_4201e9beaee2_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市科学技术部门", "", "会同科技创新中心建设推进机构、市发展改革等部门", .duty⟩
theorem rule_4201e9beaee2_23 (e : Evidence) :
    review check_4201e9beaee2_23 e = outcome check_4201e9beaee2_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_4201e9beaee2_23.context = .yes ∧ e.party check_4201e9beaee2_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4201e9beaee2_23.action = .yes ∧ qualification check_4201e9beaee2_23 e = .yes :=
  review_iff check_4201e9beaee2_23 e
example : tests check_4201e9beaee2_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市服务办好中国国际进口博览会条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979ed34d6c9f
原文节选
第三条（节选）　市人民政府应当完善与商务部、海关总署、市场监管总局等国家有关部门的部市合作机制，
首项明确行为的履行义务
-/
def check_ef47906d77e0_3 : Rule :=
  ⟨"本条适用范围与共同条件", "市人民政府", "", "完善与商务部、海关总署、市场监管总局等国家有关部门的部市合作机制", .duty⟩
theorem rule_ef47906d77e0_3 (e : Evidence) :
    review check_ef47906d77e0_3 e = outcome check_ef47906d77e0_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef47906d77e0_3.context = .yes ∧ e.party check_ef47906d77e0_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef47906d77e0_3.action = .yes ∧ qualification check_ef47906d77e0_3 e = .yes :=
  review_iff check_ef47906d77e0_3 e
example : tests check_ef47906d77e0_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第十八条（节选）　未成年人应当遵守法律、法规和社会公德，
首项明确行为的履行义务
-/
def check_c997d5bb5253_18 : Rule :=
  ⟨"未成年人", "本分句依上下文确定的适用主体", "", "遵守法律、法规和社会公德", .duty⟩
theorem rule_c997d5bb5253_18 (e : Evidence) :
    review check_c997d5bb5253_18 e = outcome check_c997d5bb5253_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_18.context = .yes ∧ e.party check_c997d5bb5253_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_18.action = .yes ∧ qualification check_c997d5bb5253_18 e = .yes :=
  review_iff check_c997d5bb5253_18 e
example : tests check_c997d5bb5253_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第二十七条（节选）　学校、幼儿园应当指定专人负责日常卫生管理工作，
首项明确行为的履行义务
-/
def check_c997d5bb5253_27 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "指定专人负责日常卫生管理工作", .duty⟩
theorem rule_c997d5bb5253_27 (e : Evidence) :
    review check_c997d5bb5253_27 e = outcome check_c997d5bb5253_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_c997d5bb5253_27.context = .yes ∧ e.party check_c997d5bb5253_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c997d5bb5253_27.action = .yes ∧ qualification check_c997d5bb5253_27 e = .yes :=
  review_iff check_c997d5bb5253_27 e
example : tests check_c997d5bb5253_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第十二条（节选）　本市水路运输经营者合并、分立或者变更经营范围，应当报经原审批机关批准后换领有关许可证件，
首项明确行为的履行义务
-/
def check_8e8be50d9280_12 : Rule :=
  ⟨"本市水路运输经营者合并、分立或者变更经营范围，", "本分句依上下文确定的适用主体", "", "报经原审批机关批准后换领有关许可证件", .duty⟩
theorem rule_8e8be50d9280_12 (e : Evidence) :
    review check_8e8be50d9280_12 e = outcome check_8e8be50d9280_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e8be50d9280_12.context = .yes ∧ e.party check_8e8be50d9280_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e8be50d9280_12.action = .yes ∧ qualification check_8e8be50d9280_12 e = .yes :=
  review_iff check_8e8be50d9280_12 e
example : tests check_8e8be50d9280_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第十五条（节选）　申请甲级测绘资格的，市测绘管理部门应当自收到申请材料之日起三十日内作出初审意见，
首项明确行为的履行义务
-/
def check_8babb139263a_15 : Rule :=
  ⟨"申请甲级测绘资格的", "市测绘管理部门", "", "自收到申请材料之日起三十日内作出初审意见", .duty⟩
theorem rule_8babb139263a_15 (e : Evidence) :
    review check_8babb139263a_15 e = outcome check_8babb139263a_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8babb139263a_15.context = .yes ∧ e.party check_8babb139263a_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8babb139263a_15.action = .yes ∧ qualification check_8babb139263a_15 e = .yes :=
  review_iff check_8babb139263a_15 e
example : tests check_8babb139263a_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第二十一条（节选）　需要在本市申请航线、航带进行民用航空摄影测量的任何单位，应当向市测绘管理部门提出申请，
首项明确行为的履行义务
-/
def check_8babb139263a_21 : Rule :=
  ⟨"需要在本市申请航线、航带进行民用航空摄影测量的任何单位，", "本分句依上下文确定的适用主体", "", "向市测绘管理部门提出申请", .duty⟩
theorem rule_8babb139263a_21 (e : Evidence) :
    review check_8babb139263a_21 e = outcome check_8babb139263a_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8babb139263a_21.context = .yes ∧ e.party check_8babb139263a_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8babb139263a_21.action = .yes ∧ qualification check_8babb139263a_21 e = .yes :=
  review_iff check_8babb139263a_21 e
example : tests check_8babb139263a_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第十三条（节选）　居、村民委员会应当确定消防安全管理人，
首项明确行为的履行义务
-/
def check_7fa2c991aff9_13 : Rule :=
  ⟨"本条适用范围与共同条件", "居、村民委员会", "", "确定消防安全管理人", .duty⟩
theorem rule_7fa2c991aff9_13 (e : Evidence) :
    review check_7fa2c991aff9_13 e = outcome check_7fa2c991aff9_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fa2c991aff9_13.context = .yes ∧ e.party check_7fa2c991aff9_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fa2c991aff9_13.action = .yes ∧ qualification check_7fa2c991aff9_13 e = .yes :=
  review_iff check_7fa2c991aff9_13 e
example : tests check_7fa2c991aff9_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第二十一条（节选）　市环保、气象部门应当通过新闻媒体及时发布重污染天气预报信息，
首项明确行为的履行义务
-/
def check_0ff6f9b14ffd_21 : Rule :=
  ⟨"本条适用范围与共同条件", "市环保、气象部门", "", "通过新闻媒体及时发布重污染天气预报信息", .duty⟩
theorem rule_0ff6f9b14ffd_21 (e : Evidence) :
    review check_0ff6f9b14ffd_21 e = outcome check_0ff6f9b14ffd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ff6f9b14ffd_21.context = .yes ∧ e.party check_0ff6f9b14ffd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ff6f9b14ffd_21.action = .yes ∧ qualification check_0ff6f9b14ffd_21 e = .yes :=
  review_iff check_0ff6f9b14ffd_21 e
example : tests check_0ff6f9b14ffd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第二十一条（节选）　各级人民政府应当引导和支持病媒生物预防控制相关科学技术研究，
首项明确行为的履行义务
-/
def check_998b11a0c8b4_21 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "引导和支持病媒生物预防控制相关科学技术研究", .duty⟩
theorem rule_998b11a0c8b4_21 (e : Evidence) :
    review check_998b11a0c8b4_21 e = outcome check_998b11a0c8b4_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_998b11a0c8b4_21.context = .yes ∧ e.party check_998b11a0c8b4_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_998b11a0c8b4_21.action = .yes ∧ qualification check_998b11a0c8b4_21 e = .yes :=
  review_iff check_998b11a0c8b4_21 e
example : tests check_998b11a0c8b4_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第十七条（节选）　乡镇人民政府、街道办事处应当会同公安、农业农村等部门加强巡查，
首项明确行为的履行义务
-/
def check_65323869b786_17 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "会同公安、农业农村等部门加强巡查", .duty⟩
theorem rule_65323869b786_17 (e : Evidence) :
    review check_65323869b786_17 e = outcome check_65323869b786_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_17.context = .yes ∧ e.party check_65323869b786_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_17.action = .yes ∧ qualification check_65323869b786_17 e = .yes :=
  review_iff check_65323869b786_17 e
example : tests check_65323869b786_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第二十五条（节选）　网络交易平台经营者、平台内经营者，以及通过自建网站、网络社交、网络直播等其他网络服务开展交易活动的经营者，应当依法披露商品的注册或者备案、相关许可信息，
首项明确行为的履行义务
-/
def check_65323869b786_25 : Rule :=
  ⟨"网络交易平台经营者、平台内经营者，以及通过自建网站、网络社交、网络直播等其他网络服务开展交易活动的经营者，", "本分句依上下文确定的适用主体", "依法", "披露商品的注册或者备案、相关许可信息", .duty⟩
theorem rule_65323869b786_25 (e : Evidence) :
    review check_65323869b786_25 e = outcome check_65323869b786_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_25.context = .yes ∧ e.party check_65323869b786_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_25.action = .yes ∧ qualification check_65323869b786_25 e = .yes :=
  review_iff check_65323869b786_25 e
example : tests check_65323869b786_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第二十九条（节选）　金融机构应当依法执行大额交易和可疑交易的报告管理制度，
首项明确行为的履行义务
-/
def check_65323869b786_29 : Rule :=
  ⟨"本条适用范围与共同条件", "金融机构", "依法", "执行大额交易和可疑交易的报告管理制度", .duty⟩
theorem rule_65323869b786_29 (e : Evidence) :
    review check_65323869b786_29 e = outcome check_65323869b786_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_65323869b786_29.context = .yes ∧ e.party check_65323869b786_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65323869b786_29.action = .yes ∧ qualification check_65323869b786_29 e = .yes :=
  review_iff check_65323869b786_29 e
example : tests check_65323869b786_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第二十条（节选）　市、区人民政府及农业农村、林业、科技等部门应当加强种业创新资源整合和利用，
首项明确行为的履行义务
-/
def check_9e25e61ea8fc_20 : Rule :=
  ⟨"本条适用范围与共同条件", "市、区人民政府及农业农村、林业、科技等部门", "", "加强种业创新资源整合和利用", .duty⟩
theorem rule_9e25e61ea8fc_20 (e : Evidence) :
    review check_9e25e61ea8fc_20 e = outcome check_9e25e61ea8fc_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9e25e61ea8fc_20.context = .yes ∧ e.party check_9e25e61ea8fc_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9e25e61ea8fc_20.action = .yes ∧ qualification check_9e25e61ea8fc_20 e = .yes :=
  review_iff check_9e25e61ea8fc_20 e
example : tests check_9e25e61ea8fc_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第二十三条（节选）　公安、交通、民航、铁路、税务、海关等部门对红十字会接受境内外援助或者捐赠用于救助和公益事业的款物，应当按照国家规定优先办理有关手续，
首项明确行为的履行义务
-/
def check_ed8919f13dc8_23 : Rule :=
  ⟨"公安、交通、民航、铁路、税务、海关等部门对红十字会接受境内外援助或者捐赠用于救助和公益事业的款物，", "本分句依上下文确定的适用主体", "", "按照国家规定优先办理有关手续", .duty⟩
theorem rule_ed8919f13dc8_23 (e : Evidence) :
    review check_ed8919f13dc8_23 e = outcome check_ed8919f13dc8_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed8919f13dc8_23.context = .yes ∧ e.party check_ed8919f13dc8_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed8919f13dc8_23.action = .yes ∧ qualification check_ed8919f13dc8_23 e = .yes :=
  review_iff check_ed8919f13dc8_23 e
example : tests check_ed8919f13dc8_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三条（节选）　红色资源的传承弘扬和保护利用，必须坚持中国共产党的领导，
首项明确行为的履行义务
-/
def check_37432314a98e_3 : Rule :=
  ⟨"红色资源的传承弘扬和保护利用，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导", .duty⟩
theorem rule_37432314a98e_3 (e : Evidence) :
    review check_37432314a98e_3 e = outcome check_37432314a98e_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_37432314a98e_3.context = .yes ∧ e.party check_37432314a98e_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_37432314a98e_3.action = .yes ∧ qualification check_37432314a98e_3 e = .yes :=
  review_iff check_37432314a98e_3 e
example : tests check_37432314a98e_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第三十七条（节选）　市和区人民政府统计机构履行监督检查职责时，有关单位和个人应当予以配合，
首项明确行为的履行义务
-/
def check_09241ef1afe9_37 : Rule :=
  ⟨"市和区人民政府统计机构履行监督检查职责时", "有关单位和个人", "", "予以配合", .duty⟩
theorem rule_09241ef1afe9_37 (e : Evidence) :
    review check_09241ef1afe9_37 e = outcome check_09241ef1afe9_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_09241ef1afe9_37.context = .yes ∧ e.party check_09241ef1afe9_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_09241ef1afe9_37.action = .yes ∧ qualification check_09241ef1afe9_37 e = .yes :=
  review_iff check_09241ef1afe9_37 e
example : tests check_09241ef1afe9_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第七条（节选）　从事药品和医疗器械研制、生产、经营、使用活动的，应当遵守相关法律、行政法规的规定，
首项明确行为的履行义务
-/
def check_0b9a2e7e1cb4_7 : Rule :=
  ⟨"从事药品和医疗器械研制、生产、经营、使用活动的，", "本分句依上下文确定的适用主体", "", "遵守相关法律、行政法规的规定", .duty⟩
theorem rule_0b9a2e7e1cb4_7 (e : Evidence) :
    review check_0b9a2e7e1cb4_7 e = outcome check_0b9a2e7e1cb4_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b9a2e7e1cb4_7.context = .yes ∧ e.party check_0b9a2e7e1cb4_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b9a2e7e1cb4_7.action = .yes ∧ qualification check_0b9a2e7e1cb4_7 e = .yes :=
  review_iff check_0b9a2e7e1cb4_7 e
example : tests check_0b9a2e7e1cb4_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第三十五条（节选）　轨道交通企业是轨道交通运营安全的责任主体，应当按照有关规定设置安全生产管理机构，
首项明确行为的履行义务
-/
def check_a0188ff8101d_35 : Rule :=
  ⟨"轨道交通企业是轨道交通运营安全的责任主体，", "本分句依上下文确定的适用主体", "", "按照有关规定设置安全生产管理机构", .duty⟩
theorem rule_a0188ff8101d_35 (e : Evidence) :
    review check_a0188ff8101d_35 e = outcome check_a0188ff8101d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0188ff8101d_35.context = .yes ∧ e.party check_a0188ff8101d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0188ff8101d_35.action = .yes ∧ qualification check_a0188ff8101d_35 e = .yes :=
  review_iff check_a0188ff8101d_35 e
example : tests check_a0188ff8101d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第六条（节选）　任何组织和个人应当自觉遵守国家和本市野生动物保护法律法规，
首项明确行为的履行义务
-/
def check_60f84f94d5f0_6 : Rule :=
  ⟨"本条适用范围与共同条件", "任何组织和个人", "", "自觉遵守国家和本市野生动物保护法律法规", .duty⟩
theorem rule_60f84f94d5f0_6 (e : Evidence) :
    review check_60f84f94d5f0_6 e = outcome check_60f84f94d5f0_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_60f84f94d5f0_6.context = .yes ∧ e.party check_60f84f94d5f0_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60f84f94d5f0_6.action = .yes ∧ qualification check_60f84f94d5f0_6 e = .yes :=
  review_iff check_60f84f94d5f0_6 e
example : tests check_60f84f94d5f0_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第二十一条（节选）　学校应当依法履行教育、管理职责，
首项明确行为的履行义务
-/
def check_861079669184_21 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "依法", "履行教育、管理职责", .duty⟩
theorem rule_861079669184_21 (e : Evidence) :
    review check_861079669184_21 e = outcome check_861079669184_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_861079669184_21.context = .yes ∧ e.party check_861079669184_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861079669184_21.action = .yes ∧ qualification check_861079669184_21 e = .yes :=
  review_iff check_861079669184_21 e
example : tests check_861079669184_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
