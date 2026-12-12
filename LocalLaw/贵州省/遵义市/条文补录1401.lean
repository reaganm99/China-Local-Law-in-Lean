import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十七条（节选）　历史建筑周边新建、改建建（构）筑物，应当符合保护规划的要求，
规划方案核对
-/
def check_44cd8f29d895_27 : Rule := ⟨.planning, "历史建筑周边新建、改建建（构）筑物，", "符合", "保护规划的要求", []⟩
theorem rule_44cd8f29d895_27 (e : Evidence) :
    review check_44cd8f29d895_27 e = .unmet ↔ gap check_44cd8f29d895_27 e :=
  gap_iff check_44cd8f29d895_27 e
example : tests check_44cd8f29d895_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第十二条（节选）　建设项目的布局、风貌、高度、体量、造型、色彩和规模等，应当符合凤凰山公园总体规划、专项规划和详细规划，
规划方案核对
-/
def check_7f17e2c29315_12 : Rule := ⟨.planning, "建设项目的布局、风貌、高度、体量、造型、色彩和规模等，", "符合", "凤凰山公园总体规划、专项规划和详细规划", []⟩
theorem rule_7f17e2c29315_12 (e : Evidence) :
    review check_7f17e2c29315_12 e = .unmet ↔ gap check_7f17e2c29315_12 e :=
  gap_iff check_7f17e2c29315_12 e
example : tests check_7f17e2c29315_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第九条（节选）　燃气设施建设项目应当符合国土空间规划、城镇燃气发展规划和安全生产规划，
规划方案核对
-/
def check_4d130ce14541_9 : Rule := ⟨.planning, "燃气设施建设项目", "符合", "国土空间规划、城镇燃气发展规划和安全生产规划", []⟩
theorem rule_4d130ce14541_9 (e : Evidence) :
    review check_4d130ce14541_9 e = .unmet ↔ gap check_4d130ce14541_9 e :=
  gap_iff check_4d130ce14541_9 e
example : tests check_4d130ce14541_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第十三条（节选）　燃气设施设备中的特种设备、计量、雷电防护装置应当符合有关技术规范及相关标准，
标准规范核对
-/
def check_4d130ce14541_13 : Rule := ⟨.technical, "燃气设施设备中的特种设备、计量、雷电防护装置", "符合", "有关技术规范及相关标准", []⟩
theorem rule_4d130ce14541_13 (e : Evidence) :
    review check_4d130ce14541_13 e = .unmet ↔ gap check_4d130ce14541_13 e :=
  gap_iff check_4d130ce14541_13 e
example : tests check_4d130ce14541_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第二十六条（节选）　瓶装燃气储存点应当符合法律、法规以及安全生产和消防等技术标准和管理规定。
规定要求核对
-/
def check_4d130ce14541_26 : Rule := ⟨.provisions, "瓶装燃气储存点", "符合", "法律、法规以及安全生产和消防等技术标准和管理规定", []⟩
theorem rule_4d130ce14541_26 (e : Evidence) :
    review check_4d130ce14541_26 e = .unmet ↔ gap check_4d130ce14541_26 e :=
  gap_iff check_4d130ce14541_26 e
example : tests check_4d130ce14541_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第十六条（节选）　建筑规模、建筑高度和容积率等必须符合海龙屯保护管理规划的规定。
规划方案核对
-/
def check_8fba0bbacc4f_16 : Rule := ⟨.planning, "建筑规模、建筑高度和容积率等", "符合", "海龙屯保护管理规划的规定", []⟩
theorem rule_8fba0bbacc4f_16 (e : Evidence) :
    review check_8fba0bbacc4f_16 e = .unmet ↔ gap check_8fba0bbacc4f_16 e :=
  gap_iff check_8fba0bbacc4f_16 e
example : tests check_8fba0bbacc4f_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第十七条（节选）　市、汇川区人民政府及其相关行政主管部门应当遵守国家、省有关文物保护的法律法规，
规定要求核对
-/
def check_8fba0bbacc4f_17 : Rule := ⟨.provisions, "市、汇川区人民政府及其相关行政主管部门", "遵守", "国家、省有关文物保护的法律法规", []⟩
theorem rule_8fba0bbacc4f_17 (e : Evidence) :
    review check_8fba0bbacc4f_17 e = .unmet ↔ gap check_8fba0bbacc4f_17 e :=
  gap_iff check_8fba0bbacc4f_17 e
example : tests check_8fba0bbacc4f_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四条（节选）　湘江保护应当坚持统筹规划、系统保护、分类施策、综合治理、人水和谐的原则。
并列原则核对
-/
def check_1c72648fcff6_4 : Rule := ⟨.principles, "湘江保护", "坚持", "统筹规划", ["系统保护", "分类施策", "综合治理", "人水和谐"]⟩
theorem rule_1c72648fcff6_4 (e : Evidence) :
    review check_1c72648fcff6_4 e = .unmet ↔ gap check_1c72648fcff6_4 e :=
  gap_iff check_1c72648fcff6_4 e
example : tests check_1c72648fcff6_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第十六条（节选）　湘江水资源开发利用应当符合水资源保护规划，
规划方案核对
-/
def check_1c72648fcff6_16 : Rule := ⟨.planning, "湘江水资源开发利用", "符合", "水资源保护规划", []⟩
theorem rule_1c72648fcff6_16 (e : Evidence) :
    review check_1c72648fcff6_16 e = .unmet ↔ gap check_1c72648fcff6_16 e :=
  gap_iff check_1c72648fcff6_16 e
example : tests check_1c72648fcff6_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87b46b1a6730
原文节选
第十六条（节选）　征集、收购应当遵循公平、自愿的原则。
并列原则核对
-/
def check_450d4ff73c7e_16 : Rule := ⟨.principles, "征集、收购", "遵循", "公平", ["自愿"]⟩
theorem rule_450d4ff73c7e_16 (e : Evidence) :
    review check_450d4ff73c7e_16 e = .unmet ↔ gap check_450d4ff73c7e_16 e :=
  gap_iff check_450d4ff73c7e_16 e
example : tests check_450d4ff73c7e_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《遵义市红高粱生产环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818b8f7f62018ba3981b143c65
原文节选
第十六条（节选）　从事红高粱收购、贮运的企业和个人使用的仓储设施，应当符合粮食贮运有关标准和技术规范以及安全生产法律、法规的要求，
规定要求核对
-/
def check_784c67c78cf2_16 : Rule := ⟨.provisions, "从事红高粱收购、贮运的企业和个人使用的仓储设施，", "符合", "粮食贮运有关标准和技术规范以及安全生产法律、法规的要求", []⟩
theorem rule_784c67c78cf2_16 (e : Evidence) :
    review check_784c67c78cf2_16 e = .unmet ↔ gap check_784c67c78cf2_16 e :=
  gap_iff check_784c67c78cf2_16 e
example : tests check_784c67c78cf2_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
