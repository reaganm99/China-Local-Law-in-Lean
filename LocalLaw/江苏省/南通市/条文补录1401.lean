import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南通市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5b69e5d05d0
原文节选
第三条（节选）　人才发展工作应当遵循党管人才、服务发展、市场导向、分类施策、扩大开放的原则。
并列原则核对
-/
def check_dc288d5eb02b_3 : Rule := ⟨.principles, "人才发展工作", "遵循", "党管人才", ["服务发展", "市场导向", "分类施策", "扩大开放"]⟩
theorem rule_dc288d5eb02b_3 (e : Evidence) :
    review check_dc288d5eb02b_3 e = .unmet ↔ gap check_dc288d5eb02b_3 e :=
  gap_iff check_dc288d5eb02b_3 e
example : tests check_dc288d5eb02b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十五条（节选）　停车场的设计方案，应当符合国家、省、市停车场设置标准和设计规范，
标准规范核对
-/
def check_ce0b4a0c23b1_15 : Rule := ⟨.technical, "停车场的设计方案，", "符合", "国家、省、市停车场设置标准和设计规范", []⟩
theorem rule_ce0b4a0c23b1_15 (e : Evidence) :
    review check_ce0b4a0c23b1_15 e = .unmet ↔ gap check_ce0b4a0c23b1_15 e :=
  gap_iff check_ce0b4a0c23b1_15 e
example : tests check_ce0b4a0c23b1_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第十五条（节选）　水利工程管理范围内的开发、利用活动，应当符合防洪标准、岸线规划和其他技术要求，
标准规范核对
-/
def check_39f3af7ad3ce_15 : Rule := ⟨.technical, "水利工程管理范围内的开发、利用活动，", "符合", "防洪标准、岸线规划和其他技术要求", []⟩
theorem rule_39f3af7ad3ce_15 (e : Evidence) :
    review check_39f3af7ad3ce_15 e = .unmet ↔ gap check_39f3af7ad3ce_15 e :=
  gap_iff check_39f3af7ad3ce_15 e
example : tests check_39f3af7ad3ce_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b734c7d7d0926
原文节选
第二十一条（节选）　河道管理应当坚持全面规划、综合治理、保护优先、合理利用的原则。
并列原则核对
-/
def check_39f3af7ad3ce_21 : Rule := ⟨.principles, "河道管理", "坚持", "全面规划", ["综合治理", "保护优先", "合理利用"]⟩
theorem rule_39f3af7ad3ce_21 (e : Evidence) :
    review check_39f3af7ad3ce_21 e = .unmet ↔ gap check_39f3af7ad3ce_21 e :=
  gap_iff check_39f3af7ad3ce_21 e
example : tests check_39f3af7ad3ce_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第十九条（节选）　轨道交通线路公共消防设施建设应当符合消防规划要求，
规划方案核对
-/
def check_499aab650e6e_19 : Rule := ⟨.planning, "轨道交通线路公共消防设施建设", "符合", "消防规划要求", []⟩
theorem rule_499aab650e6e_19 (e : Evidence) :
    review check_499aab650e6e_19 e = .unmet ↔ gap check_499aab650e6e_19 e :=
  gap_iff check_499aab650e6e_19 e
example : tests check_499aab650e6e_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第十条（节选）　风景区总体规划应当符合南通市国土空间总体规划，
规划方案核对
-/
def check_a3db6795d574_10 : Rule := ⟨.planning, "风景区总体规划", "符合", "南通市国土空间总体规划", []⟩
theorem rule_a3db6795d574_10 (e : Evidence) :
    review check_a3db6795d574_10 e = .unmet ↔ gap check_a3db6795d574_10 e :=
  gap_iff check_a3db6795d574_10 e
example : tests check_a3db6795d574_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第十二条（节选）　风景区内的单位和个人应当遵守风景区规划，
规划方案核对
-/
def check_a3db6795d574_12 : Rule := ⟨.planning, "风景区内的单位和个人", "遵守", "风景区规划", []⟩
theorem rule_a3db6795d574_12 (e : Evidence) :
    review check_a3db6795d574_12 e = .unmet ↔ gap check_a3db6795d574_12 e :=
  gap_iff check_a3db6795d574_12 e
example : tests check_a3db6795d574_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第十五条（节选）　风景区内新建、改建、扩建建设项目，其选址、布局、高度、体量、造型和色调等，应当符合风景区规划，
规划方案核对
-/
def check_a3db6795d574_15 : Rule := ⟨.planning, "风景区内新建、改建、扩建建设项目，其选址、布局、高度、体量、造型和色调等，", "符合", "风景区规划", []⟩
theorem rule_a3db6795d574_15 (e : Evidence) :
    review check_a3db6795d574_15 e = .unmet ↔ gap check_a3db6795d574_15 e :=
  gap_iff check_a3db6795d574_15 e
example : tests check_a3db6795d574_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第三条（节选）　知识产权促进和保护应当遵循激励创新、质量优先、有效运用、依法保护、科学管理、优化服务的原则。
并列原则核对
-/
def check_6d630212b1b1_3 : Rule := ⟨.principles, "知识产权促进和保护", "遵循", "激励创新", ["质量优先", "有效运用", "依法保护", "科学管理", "优化服务"]⟩
theorem rule_6d630212b1b1_3 (e : Evidence) :
    review check_6d630212b1b1_3 e = .unmet ↔ gap check_6d630212b1b1_3 e :=
  gap_iff check_6d630212b1b1_3 e
example : tests check_6d630212b1b1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南通市质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c807030603
原文节选
第三条（节选）　质量促进应当坚持质量第一、创新创造、品牌发展、企业主责、社会共治的原则，
并列原则核对
-/
def check_e331550be6ae_3 : Rule := ⟨.principles, "质量促进", "坚持", "质量第一", ["创新创造", "品牌发展", "企业主责", "社会共治"]⟩
theorem rule_e331550be6ae_3 (e : Evidence) :
    review check_e331550be6ae_3 e = .unmet ↔ gap check_e331550be6ae_3 e :=
  gap_iff check_e331550be6ae_3 e
example : tests check_e331550be6ae_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第四条（节选）　轨道交通发展应当遵循科学规划、配套建设、综合开发、安全运营、规范服务的原则。
并列原则核对
-/
def check_512384e65fdf_4 : Rule := ⟨.principles, "轨道交通发展", "遵循", "科学规划", ["配套建设", "综合开发", "安全运营", "规范服务"]⟩
theorem rule_512384e65fdf_4 (e : Evidence) :
    review check_512384e65fdf_4 e = .unmet ↔ gap check_512384e65fdf_4 e :=
  gap_iff check_512384e65fdf_4 e
example : tests check_512384e65fdf_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
