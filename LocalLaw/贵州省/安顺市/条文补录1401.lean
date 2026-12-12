import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《安顺市一流旅游城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469
原文节选
第三条（节选）　一流旅游城市建设应当遵循国际视野、文化铸魂、生态优先、产业融合、景城共建、主客共享的原则，
并列原则核对
-/
def check_285f6b16bec4_3 : Rule := ⟨.principles, "一流旅游城市建设", "遵循", "国际视野", ["文化铸魂", "生态优先", "产业融合", "景城共建", "主客共享"]⟩
theorem rule_285f6b16bec4_3 (e : Evidence) :
    review check_285f6b16bec4_3 e = .unmet ↔ gap check_285f6b16bec4_3 e :=
  gap_iff check_285f6b16bec4_3 e
example : tests check_285f6b16bec4_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第八条（节选）　编制农村公路规划，应当符合国土空间规划，
规划方案核对
-/
def check_561d2a8daa56_8 : Rule := ⟨.planning, "编制农村公路规划，", "符合", "国土空间规划", []⟩
theorem rule_561d2a8daa56_8 (e : Evidence) :
    review check_561d2a8daa56_8 e = .unmet ↔ gap check_561d2a8daa56_8 e :=
  gap_iff check_561d2a8daa56_8 e
example : tests check_561d2a8daa56_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第三条（节选）　节约用水应当遵循节水优先、统一规划、总量控制、合理配置、循环高效的原则，
并列原则核对
-/
def check_6a007f76af87_3 : Rule := ⟨.principles, "节约用水", "遵循", "节水优先", ["统一规划", "总量控制", "合理配置", "循环高效"]⟩
theorem rule_6a007f76af87_3 (e : Evidence) :
    review check_6a007f76af87_3 e = .unmet ↔ gap check_6a007f76af87_3 e :=
  gap_iff check_6a007f76af87_3 e
example : tests check_6a007f76af87_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安顺市旅游市场秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919
原文节选
第三条（节选）　旅游市场秩序管理应当坚持政府主导、部门联动、行业自律、社会监督、高效便民的原则。
并列原则核对
-/
def check_8aa33b648334_3 : Rule := ⟨.principles, "旅游市场秩序管理", "坚持", "政府主导", ["部门联动", "行业自律", "社会监督", "高效便民"]⟩
theorem rule_8aa33b648334_3 (e : Evidence) :
    review check_8aa33b648334_3 e = .unmet ↔ gap check_8aa33b648334_3 e :=
  gap_iff check_8aa33b648334_3 e
example : tests check_8aa33b648334_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十四条（节选）　村寨建设应当符合消防安全要求，
规定要求核对
-/
def check_e20c5a812fd7_24 : Rule := ⟨.provisions, "村寨建设", "符合", "消防安全要求", []⟩
theorem rule_e20c5a812fd7_24 (e : Evidence) :
    review check_e20c5a812fd7_24 e = .unmet ↔ gap check_e20c5a812fd7_24 e :=
  gap_iff check_e20c5a812fd7_24 e
example : tests check_e20c5a812fd7_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第八条（节选）　编制海绵城市专项规划，应当符合本级国土空间规划，
规划方案核对
-/
def check_71817b51683f_8 : Rule := ⟨.planning, "编制海绵城市专项规划，", "符合", "本级国土空间规划", []⟩
theorem rule_71817b51683f_8 (e : Evidence) :
    review check_71817b51683f_8 e = .unmet ↔ gap check_71817b51683f_8 e :=
  gap_iff check_71817b51683f_8 e
example : tests check_71817b51683f_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第九条（节选）　虹山湖公园规划编制，应当符合土地利用总体规划、城市总体规划和生态文明建设规划，
规划方案核对
-/
def check_5948e66cd92b_9 : Rule := ⟨.planning, "虹山湖公园规划编制，", "符合", "土地利用总体规划、城市总体规划和生态文明建设规划", []⟩
theorem rule_5948e66cd92b_9 (e : Evidence) :
    review check_5948e66cd92b_9 e = .unmet ↔ gap check_5948e66cd92b_9 e :=
  gap_iff check_5948e66cd92b_9 e
example : tests check_5948e66cd92b_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安顺市虹山湖公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc
原文节选
第十一条（节选）　虹山湖公园内规划的建设项目选址、布局、高度、体量、造型、风格和色调等应当符合详细规划。
规划方案核对
-/
def check_5948e66cd92b_11 : Rule := ⟨.planning, "虹山湖公园内规划的建设项目选址、布局、高度、体量、造型、风格和色调等", "符合", "详细规划", []⟩
theorem rule_5948e66cd92b_11 (e : Evidence) :
    review check_5948e66cd92b_11 e = .unmet ↔ gap check_5948e66cd92b_11 e :=
  gap_iff check_5948e66cd92b_11 e
example : tests check_5948e66cd92b_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
