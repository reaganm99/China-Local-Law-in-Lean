import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第三条（节选）　中小学校、幼儿园规划、建设，应当坚持政府主导、科学规划、统筹建设、依法管理的原则，
并列原则核对
-/
def check_cd641ea89486_3 : Rule := ⟨.principles, "中小学校、幼儿园规划、建设，", "坚持", "政府主导", ["科学规划", "统筹建设", "依法管理"]⟩
theorem rule_cd641ea89486_3 (e : Evidence) :
    review check_cd641ea89486_3 e = .unmet ↔ gap check_cd641ea89486_3 e :=
  gap_iff check_cd641ea89486_3 e
example : tests check_cd641ea89486_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第七条（节选）　新建中小学校、幼儿园生均用地面积应当符合国家和省的相关规定。
规定要求核对
-/
def check_cd641ea89486_7 : Rule := ⟨.provisions, "新建中小学校、幼儿园生均用地面积", "符合", "国家和省的相关规定", []⟩
theorem rule_cd641ea89486_7 (e : Evidence) :
    review check_cd641ea89486_7 e = .unmet ↔ gap check_cd641ea89486_7 e :=
  gap_iff check_cd641ea89486_7 e
example : tests check_cd641ea89486_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08
原文节选
第二十条（节选）　中小学校、幼儿园建设应当符合国家规定的设计、建设标准和规范，
规定要求核对
-/
def check_cd641ea89486_20 : Rule := ⟨.provisions, "中小学校、幼儿园建设", "符合", "国家规定的设计、建设标准和规范", []⟩
theorem rule_cd641ea89486_20 (e : Evidence) :
    review check_cd641ea89486_20 e = .unmet ↔ gap check_cd641ea89486_20 e :=
  gap_iff check_cd641ea89486_20 e
example : tests check_cd641ea89486_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第三条（节选）　历史文化名城保护应当遵循科学规划、严格保护、分类管理、合理利用的原则，
并列原则核对
-/
def check_13d559671429_3 : Rule := ⟨.principles, "历史文化名城保护", "遵循", "科学规划", ["严格保护", "分类管理", "合理利用"]⟩
theorem rule_13d559671429_3 (e : Evidence) :
    review check_13d559671429_3 e = .unmet ↔ gap check_13d559671429_3 e :=
  gap_iff check_13d559671429_3 e
example : tests check_13d559671429_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第三十条（节选）　新建、改建、扩建公共厕所，应当符合国家环境卫生设施设置标准，
标准规范核对
-/
def check_eed03bb2e2ef_30 : Rule := ⟨.technical, "新建、改建、扩建公共厕所，", "符合", "国家环境卫生设施设置标准", []⟩
theorem rule_eed03bb2e2ef_30 (e : Evidence) :
    review check_eed03bb2e2ef_30 e = .unmet ↔ gap check_eed03bb2e2ef_30 e :=
  gap_iff check_eed03bb2e2ef_30 e
example : tests check_eed03bb2e2ef_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第四条（节选）　城市内河管理应当遵循统一规划、生态优先、综合治理、严格保护、合理利用的原则，
并列原则核对
-/
def check_af721c0a1854_4 : Rule := ⟨.principles, "城市内河管理", "遵循", "统一规划", ["生态优先", "综合治理", "严格保护", "合理利用"]⟩
theorem rule_af721c0a1854_4 (e : Evidence) :
    review check_af721c0a1854_4 e = .unmet ↔ gap check_af721c0a1854_4 e :=
  gap_iff check_af721c0a1854_4 e
example : tests check_af721c0a1854_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb
原文节选
第十一条（节选）　修建涉河建设项目，应当符合防洪要求、河道专项规划和相关技术规范、标准，
标准规范核对
-/
def check_af721c0a1854_11 : Rule := ⟨.technical, "修建涉河建设项目，", "符合", "防洪要求、河道专项规划和相关技术规范、标准", []⟩
theorem rule_af721c0a1854_11 (e : Evidence) :
    review check_af721c0a1854_11 e = .unmet ↔ gap check_af721c0a1854_11 e :=
  gap_iff check_af721c0a1854_11 e
example : tests check_af721c0a1854_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第三条（节选）　绿心保护应当遵循科学规划、生态优先、严格保护、绿色发展的原则。
并列原则核对
-/
def check_f705b891eeef_3 : Rule := ⟨.principles, "绿心保护", "遵循", "科学规划", ["生态优先", "严格保护", "绿色发展"]⟩
theorem rule_f705b891eeef_3 (e : Evidence) :
    review check_f705b891eeef_3 e = .unmet ↔ gap check_f705b891eeef_3 e :=
  gap_iff check_f705b891eeef_3 e
example : tests check_f705b891eeef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第三条（节选）　山体保护应当坚持生态优先、科学规划、严格保护、合理利用、损害担责的原则。
并列原则核对
-/
def check_d4e72af1d765_3 : Rule := ⟨.principles, "山体保护", "坚持", "生态优先", ["科学规划", "严格保护", "合理利用", "损害担责"]⟩
theorem rule_d4e72af1d765_3 (e : Evidence) :
    review check_d4e72af1d765_3 e = .unmet ↔ gap check_d4e72af1d765_3 e :=
  gap_iff check_d4e72af1d765_3 e
example : tests check_d4e72af1d765_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《莆田市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748
原文节选
第八条（节选）　山体保护规划应当符合国土空间规划，
规划方案核对
-/
def check_d4e72af1d765_8 : Rule := ⟨.planning, "山体保护规划", "符合", "国土空间规划", []⟩
theorem rule_d4e72af1d765_8 (e : Evidence) :
    review check_d4e72af1d765_8 e = .unmet ↔ gap check_d4e72af1d765_8 e :=
  gap_iff check_d4e72af1d765_8 e
example : tests check_d4e72af1d765_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
原文节选
第十五条（节选）　瞻仰、祭扫、参观英雄烈士纪念设施，应当遵守祭扫制度和礼仪规范，
规定要求核对
-/
def check_cbbd90c03a4a_15 : Rule := ⟨.provisions, "瞻仰、祭扫、参观英雄烈士纪念设施，", "遵守", "祭扫制度和礼仪规范", []⟩
theorem rule_cbbd90c03a4a_15 (e : Evidence) :
    review check_cbbd90c03a4a_15 e = .unmet ↔ gap check_cbbd90c03a4a_15 e :=
  gap_iff check_cbbd90c03a4a_15 e
example : tests check_cbbd90c03a4a_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第三条（节选）　湄洲岛保护管理应当坚持保护优先、科学规划、统一管理、绿色发展的原则。
并列原则核对
-/
def check_684a47b083b5_3 : Rule := ⟨.principles, "湄洲岛保护管理", "坚持", "保护优先", ["科学规划", "统一管理", "绿色发展"]⟩
theorem rule_684a47b083b5_3 (e : Evidence) :
    review check_684a47b083b5_3 e = .unmet ↔ gap check_684a47b083b5_3 e :=
  gap_iff check_684a47b083b5_3 e
example : tests check_684a47b083b5_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
