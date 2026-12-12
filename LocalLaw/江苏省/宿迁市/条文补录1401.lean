import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第四条（节选）　涉企行政检查应当遵循合法、必要、精准、规范的原则，
并列原则核对
-/
def check_a7fbb1ecba24_4 : Rule := ⟨.principles, "涉企行政检查", "遵循", "合法", ["必要", "精准", "规范"]⟩
theorem rule_a7fbb1ecba24_4 (e : Evidence) :
    review check_a7fbb1ecba24_4 e = .unmet ↔ gap check_a7fbb1ecba24_4 e :=
  gap_iff check_a7fbb1ecba24_4 e
example : tests check_a7fbb1ecba24_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第九条（节选）　农村公路规划应当符合国土空间规划，
规划方案核对
-/
def check_0bdce701464a_9 : Rule := ⟨.planning, "农村公路规划", "符合", "国土空间规划", []⟩
theorem rule_0bdce701464a_9 (e : Evidence) :
    review check_0bdce701464a_9 e = .unmet ↔ gap check_0bdce701464a_9 e :=
  gap_iff check_0bdce701464a_9 e
example : tests check_0bdce701464a_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
原文节选
第十六条（节选）　农贸市场经营活动应当遵循自愿公平、诚实信用、守法经营的原则，
并列原则核对
-/
def check_713f456be461_16 : Rule := ⟨.principles, "农贸市场经营活动", "遵循", "自愿公平", ["诚实信用", "守法经营"]⟩
theorem rule_713f456be461_16 (e : Evidence) :
    review check_713f456be461_16 e = .unmet ↔ gap check_713f456be461_16 e :=
  gap_iff check_713f456be461_16 e
example : tests check_713f456be461_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第十一条（节选）　向城镇污水集中处理设施排放水污染物，应当符合水污染物排放标准。
标准规范核对
-/
def check_5dc8c9ed18b2_11 : Rule := ⟨.technical, "向城镇污水集中处理设施排放水污染物，", "符合", "水污染物排放标准", []⟩
theorem rule_5dc8c9ed18b2_11 (e : Evidence) :
    review check_5dc8c9ed18b2_11 e = .unmet ↔ gap check_5dc8c9ed18b2_11 e :=
  gap_iff check_5dc8c9ed18b2_11 e
example : tests check_5dc8c9ed18b2_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第三条（节选）　管线管理应当遵循规划引领、统筹建设、信息共享、保障安全的原则。
并列原则核对
-/
def check_2321b96cf4fd_3 : Rule := ⟨.principles, "管线管理", "遵循", "规划引领", ["统筹建设", "信息共享", "保障安全"]⟩
theorem rule_2321b96cf4fd_3 (e : Evidence) :
    review check_2321b96cf4fd_3 e = .unmet ↔ gap check_2321b96cf4fd_3 e :=
  gap_iff check_2321b96cf4fd_3 e
example : tests check_2321b96cf4fd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第四十六条（节选）　自然人、法人和非法人组织利用管线档案、信息，应当遵守国家有关保密规定，
规定要求核对
-/
def check_2321b96cf4fd_46 : Rule := ⟨.provisions, "自然人、法人和非法人组织利用管线档案、信息，", "遵守", "国家有关保密规定", []⟩
theorem rule_2321b96cf4fd_46 (e : Evidence) :
    review check_2321b96cf4fd_46 e = .unmet ↔ gap check_2321b96cf4fd_46 e :=
  gap_iff check_2321b96cf4fd_46 e
example : tests check_2321b96cf4fd_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
原文节选
第十五条（节选）　在大运河物质文化遗产保护范围和建设控制地带内开展建设活动的，应当符合大运河文化遗产保护规划，
规划方案核对
-/
def check_d5a0f0e57234_15 : Rule := ⟨.planning, "在大运河物质文化遗产保护范围和建设控制地带内开展建设活动的，", "符合", "大运河文化遗产保护规划", []⟩
theorem rule_d5a0f0e57234_15 (e : Evidence) :
    review check_d5a0f0e57234_15 e = .unmet ↔ gap check_d5a0f0e57234_15 e :=
  gap_iff check_d5a0f0e57234_15 e
example : tests check_d5a0f0e57234_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第五条（节选）　设置户外广告设施应当符合户外广告设施设置规划，
规划方案核对
-/
def check_7efeecd3398a_5 : Rule := ⟨.planning, "设置户外广告设施", "符合", "户外广告设施设置规划", []⟩
theorem rule_7efeecd3398a_5 (e : Evidence) :
    review check_7efeecd3398a_5 e = .unmet ↔ gap check_7efeecd3398a_5 e :=
  gap_iff check_7efeecd3398a_5 e
example : tests check_7efeecd3398a_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第四条（节选）　社会信用体系建设应当遵循统筹规划、共建共享、依法依规、保护权益、公正公开、奖惩结合的原则。
并列原则核对
-/
def check_5079ded6f420_4 : Rule := ⟨.principles, "社会信用体系建设", "遵循", "统筹规划", ["共建共享", "依法依规", "保护权益", "公正公开", "奖惩结合"]⟩
theorem rule_5079ded6f420_4 (e : Evidence) :
    review check_5079ded6f420_4 e = .unmet ↔ gap check_5079ded6f420_4 e :=
  gap_iff check_5079ded6f420_4 e
example : tests check_5079ded6f420_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第十一条（节选）　养殖规模、品种和密度应当符合骆马湖水生态环境保护规划和骆马湖有关养殖水域滩涂规划。
规划方案核对
-/
def check_2c8c98e524ed_11 : Rule := ⟨.planning, "养殖规模、品种和密度", "符合", "骆马湖水生态环境保护规划和骆马湖有关养殖水域滩涂规划", []⟩
theorem rule_2c8c98e524ed_11 (e : Evidence) :
    review check_2c8c98e524ed_11 e = .unmet ↔ gap check_2c8c98e524ed_11 e :=
  gap_iff check_2c8c98e524ed_11 e
example : tests check_2c8c98e524ed_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第二十七条（节选）　建设项目和水上设施应当符合国家和省有关生态保护红线、生态环境准入清单、生态环境质量、水域岸线功能分区管控和资源利用的要求。
规定要求核对
-/
def check_2c8c98e524ed_27 : Rule := ⟨.provisions, "建设项目和水上设施", "符合", "国家和省有关生态保护红线、生态环境准入清单、生态环境质量、水域岸线功能分区管控和资源利用的要求", []⟩
theorem rule_2c8c98e524ed_27 (e : Evidence) :
    review check_2c8c98e524ed_27 e = .unmet ↔ gap check_2c8c98e524ed_27 e :=
  gap_iff check_2c8c98e524ed_27 e
example : tests check_2c8c98e524ed_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
