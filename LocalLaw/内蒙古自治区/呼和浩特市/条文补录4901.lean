import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第二十六条（节选）　工会应当参与职工教育管理工作，开展思想道德教育、民族团结进步创建活动和群众性的文化体育活动，组织职工开展合理化建议、技术创新、劳动和技能竞赛活动，推进职业安全健康教育和劳动保护工作。市、旗县区人民政府及有关部门、用人单位应当予以支持。
两项义务分句核对
-/
def check_267bdf562330_26 : Rule :=
  ⟨⟨"工会", .must, "参与职工教育管理工作，开展思想道德教育、民族团结进步创建活动和群众性的文化体育活动，组织职工开展合理化建议、技术创新、劳动和技能竞赛活动，推进职业安全健康教育和劳动保护工作"⟩, ⟨"市、旗县区人民政府及有关部门、用人单位", .must, "予以支持"⟩⟩
theorem rule_267bdf562330_26 (e : Evidence) :
    review check_267bdf562330_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_267bdf562330_26.first = .yes ∧ e.happened true check_267bdf562330_26.first = desired .must) ∧
      (e.applies false check_267bdf562330_26.second = .yes ∧ e.happened false check_267bdf562330_26.second = desired .must) :=
  both_iff check_267bdf562330_26 e
example : tests check_267bdf562330_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第四十二条（节选）　市、旗县区人民政府应当通过新建水库、清淤等方式增加雨（雪）水集蓄能力，合理组织开发、综合利用水资源。市、旗县区人民政府应当将再生水、矿坑（井）水、集蓄雨（雪）水等非常规水统筹用于工业生产、城市杂用、生态环境等领域。
两项义务分句核对
-/
def check_254c8a2a0995_42 : Rule :=
  ⟨⟨"市、旗县区人民政府", .must, "通过新建水库、清淤等方式增加雨（雪）水集蓄能力，合理组织开发、综合利用水资源"⟩, ⟨"市、旗县区人民政府", .must, "将再生水、矿坑（井）水、集蓄雨（雪）水等非常规水统筹用于工业生产、城市杂用、生态环境等领域"⟩⟩
theorem rule_254c8a2a0995_42 (e : Evidence) :
    review check_254c8a2a0995_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_254c8a2a0995_42.first = .yes ∧ e.happened true check_254c8a2a0995_42.first = desired .must) ∧
      (e.applies false check_254c8a2a0995_42.second = .yes ∧ e.happened false check_254c8a2a0995_42.second = desired .must) :=
  both_iff check_254c8a2a0995_42 e
example : tests check_254c8a2a0995_42 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第三十二条（节选）　中小学校应当对学生进行健康教育，组织学生在校期间每天至少参加一小时体育锻炼活动，不得以其他课程替代、挤占。
先义务后禁止分句核对
-/
def check_0efe65f382f1_32 : Rule :=
  ⟨⟨"中小学校", .must, "对学生进行健康教育，组织学生在校期间每天至少参加一小时体育锻炼活动"⟩, ⟨"中小学校", .mustNot, "以其他课程替代、挤占"⟩⟩
theorem rule_0efe65f382f1_32 (e : Evidence) :
    review check_0efe65f382f1_32 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0efe65f382f1_32.first = .yes ∧ e.happened true check_0efe65f382f1_32.first = desired .must) ∧
      (e.applies false check_0efe65f382f1_32.second = .yes ∧ e.happened false check_0efe65f382f1_32.second = desired .mustNot) :=
  both_iff check_0efe65f382f1_32 e
example : tests check_0efe65f382f1_32 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第八条（节选）　市、旗县区人民政府应当优化产业结构，合理确定城乡经济社会发展布局和规模，发展节水型农业、工业和服务业，提高水资源利用效率。市、旗县区人民政府应当将再生水、矿坑（井）水、集蓄雨（雪）水等非常规水纳入水资源统一配置，优化用水结构，提高非常规水利用率。
两项义务分句核对
-/
def check_f1a076bad943_8 : Rule :=
  ⟨⟨"市、旗县区人民政府", .must, "优化产业结构，合理确定城乡经济社会发展布局和规模，发展节水型农业、工业和服务业，提高水资源利用效率"⟩, ⟨"市、旗县区人民政府", .must, "将再生水、矿坑（井）水、集蓄雨（雪）水等非常规水纳入水资源统一配置，优化用水结构，提高非常规水利用率"⟩⟩
theorem rule_f1a076bad943_8 (e : Evidence) :
    review check_f1a076bad943_8 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f1a076bad943_8.first = .yes ∧ e.happened true check_f1a076bad943_8.first = desired .must) ∧
      (e.applies false check_f1a076bad943_8.second = .yes ∧ e.happened false check_f1a076bad943_8.second = desired .must) :=
  both_iff check_f1a076bad943_8 e
example : tests check_f1a076bad943_8 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三条（节选）　街道办事处应当坚持中国共产党的领导，推进党建引领基层治理，按照职责清晰、权责一致，条块协同、运转协调，保障有力、依法高效的原则履行职能。街道办事处应当坚持党委领导、党政统筹、多元共治、简约高效的管理体制，以人为本、优质服务、精细管理，加强和改进工作。
两项义务分句核对
-/
def check_f0d140b1bfe4_3 : Rule :=
  ⟨⟨"街道办事处", .must, "坚持中国共产党的领导，推进党建引领基层治理，按照职责清晰、权责一致，条块协同、运转协调，保障有力、依法高效的原则履行职能"⟩, ⟨"街道办事处", .must, "坚持党委领导、党政统筹、多元共治、简约高效的管理体制，以人为本、优质服务、精细管理，加强和改进工作"⟩⟩
theorem rule_f0d140b1bfe4_3 (e : Evidence) :
    review check_f0d140b1bfe4_3 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f0d140b1bfe4_3.first = .yes ∧ e.happened true check_f0d140b1bfe4_3.first = desired .must) ∧
      (e.applies false check_f0d140b1bfe4_3.second = .yes ∧ e.happened false check_f0d140b1bfe4_3.second = desired .must) :=
  both_iff check_f0d140b1bfe4_3 e
example : tests check_f0d140b1bfe4_3 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
