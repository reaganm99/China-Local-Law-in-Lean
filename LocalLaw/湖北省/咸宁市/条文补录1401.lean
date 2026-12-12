import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第十三条（节选）　建设农村生活垃圾处置设施和场所，应当符合国家有关部门规定的环境保护和环境卫生标准。
标准规范核对
-/
def check_1e8ce9ade0f5_13 : Rule := ⟨.technical, "建设农村生活垃圾处置设施和场所，", "符合", "国家有关部门规定的环境保护和环境卫生标准", []⟩
theorem rule_1e8ce9ade0f5_13 (e : Evidence) :
    review check_1e8ce9ade0f5_13 e = .unmet ↔ gap check_1e8ce9ade0f5_13 e :=
  gap_iff check_1e8ce9ade0f5_13 e
example : tests check_1e8ce9ade0f5_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十六条（节选）　利用古桂花树资源应当符合古桂花树保护规划，
规划方案核对
-/
def check_1d395759dc42_26 : Rule := ⟨.planning, "利用古桂花树资源", "符合", "古桂花树保护规划", []⟩
theorem rule_1d395759dc42_26 (e : Evidence) :
    review check_1d395759dc42_26 e = .unmet ↔ gap check_1d395759dc42_26 e :=
  gap_iff check_1d395759dc42_26 e
example : tests check_1d395759dc42_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第二十二条（节选）　古民居的修缮应当符合保护规划的要求，
规划方案核对
-/
def check_d2cb3a6c9dc7_22 : Rule := ⟨.planning, "古民居的修缮", "符合", "保护规划的要求", []⟩
theorem rule_d2cb3a6c9dc7_22 (e : Evidence) :
    review check_d2cb3a6c9dc7_22 e = .unmet ↔ gap check_d2cb3a6c9dc7_22 e :=
  gap_iff check_d2cb3a6c9dc7_22 e
example : tests check_d2cb3a6c9dc7_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第二十六条（节选）　在古民居核心保护范围和建设控制地带内的建设活动，应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_d2cb3a6c9dc7_26 : Rule := ⟨.provisions, "在古民居核心保护范围和建设控制地带内的建设活动，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_d2cb3a6c9dc7_26 (e : Evidence) :
    review check_d2cb3a6c9dc7_26 e = .unmet ↔ gap check_d2cb3a6c9dc7_26 e :=
  gap_iff check_d2cb3a6c9dc7_26 e
example : tests check_d2cb3a6c9dc7_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第五条（节选）　地热资源的保护和利用，应当坚持统一规划、合理开采、综合利用和保护环境的原则。
并列原则核对
-/
def check_78057e6cea68_5 : Rule := ⟨.principles, "地热资源的保护和利用，", "坚持", "统一规划", ["合理开采", "综合利用和保护环境"]⟩
theorem rule_78057e6cea68_5 (e : Evidence) :
    review check_78057e6cea68_5 e = .unmet ↔ gap check_78057e6cea68_5 e :=
  gap_iff check_78057e6cea68_5 e
example : tests check_78057e6cea68_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第十九条（节选）　探矿权人和采矿权人应当遵守环境保护、水污染防治和土地复垦等法律、法规的相关规定，
规定要求核对
-/
def check_78057e6cea68_19 : Rule := ⟨.provisions, "探矿权人和采矿权人", "遵守", "环境保护、水污染防治和土地复垦等法律、法规的相关规定", []⟩
theorem rule_78057e6cea68_19 (e : Evidence) :
    review check_78057e6cea68_19 e = .unmet ↔ gap check_78057e6cea68_19 e :=
  gap_iff check_78057e6cea68_19 e
example : tests check_78057e6cea68_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第二十三条（节选）　山体保护线周边的建筑物、构筑物及其他设施，其选址和布局应当符合山体保护规划要求，
规划方案核对
-/
def check_a8a6ce332521_23 : Rule := ⟨.planning, "山体保护线周边的建筑物、构筑物及其他设施，其选址和布局", "符合", "山体保护规划要求", []⟩
theorem rule_a8a6ce332521_23 (e : Evidence) :
    review check_a8a6ce332521_23 e = .unmet ↔ gap check_a8a6ce332521_23 e :=
  gap_iff check_a8a6ce332521_23 e
example : tests check_a8a6ce332521_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第十三条（节选）　设置户外广告和门店招牌应当符合城市容貌标准和有关技术规范，
标准规范核对
-/
def check_750efd66a66d_13 : Rule := ⟨.technical, "设置户外广告和门店招牌", "符合", "城市容貌标准和有关技术规范", []⟩
theorem rule_750efd66a66d_13 (e : Evidence) :
    review check_750efd66a66d_13 e = .unmet ↔ gap check_750efd66a66d_13 e :=
  gap_iff check_750efd66a66d_13 e
example : tests check_750efd66a66d_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f
原文节选
第二十条（节选）　新建、改建公共厕所的布局和建设标准，应当符合相关规定和环境卫生专项规划。
规划方案核对
-/
def check_750efd66a66d_20 : Rule := ⟨.planning, "新建、改建公共厕所的布局和建设标准，", "符合", "相关规定和环境卫生专项规划", []⟩
theorem rule_750efd66a66d_20 (e : Evidence) :
    review check_750efd66a66d_20 e = .unmet ↔ gap check_750efd66a66d_20 e :=
  gap_iff check_750efd66a66d_20 e
example : tests check_750efd66a66d_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第十一条（节选）　加装电梯设计应当坚持因地制宜、安全适用、经济美观、风貌协调的原则，
并列原则核对
-/
def check_d9457914818a_11 : Rule := ⟨.principles, "加装电梯设计", "坚持", "因地制宜", ["安全适用", "经济美观", "风貌协调"]⟩
theorem rule_d9457914818a_11 (e : Evidence) :
    review check_d9457914818a_11 e = .unmet ↔ gap check_d9457914818a_11 e :=
  gap_iff check_d9457914818a_11 e
example : tests check_d9457914818a_11 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《咸宁市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab
原文节选
第十五条（节选）　加装电梯的土建施工、电梯安装、工程监理单位应当遵守有关法律、法规规定，
规定要求核对
-/
def check_d9457914818a_15 : Rule := ⟨.provisions, "加装电梯的土建施工、电梯安装、工程监理单位", "遵守", "有关法律、法规规定", []⟩
theorem rule_d9457914818a_15 (e : Evidence) :
    review check_d9457914818a_15 e = .unmet ↔ gap check_d9457914818a_15 e :=
  gap_iff check_d9457914818a_15 e
example : tests check_d9457914818a_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第十九条（节选）　西凉湖的开发利用应当符合涉及西凉湖保护的相关规划，
规划方案核对
-/
def check_d9d13e4a2565_19 : Rule := ⟨.planning, "西凉湖的开发利用", "符合", "涉及西凉湖保护的相关规划", []⟩
theorem rule_d9d13e4a2565_19 (e : Evidence) :
    review check_d9d13e4a2565_19 e = .unmet ↔ gap check_d9d13e4a2565_19 e :=
  gap_iff check_d9d13e4a2565_19 e
example : tests check_d9d13e4a2565_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第十四条（节选）　陆水流域水资源的保护与利用，应当符合流域综合规划，
规划方案核对
-/
def check_4f9ed77475b2_14 : Rule := ⟨.planning, "陆水流域水资源的保护与利用，", "符合", "流域综合规划", []⟩
theorem rule_4f9ed77475b2_14 (e : Evidence) :
    review check_4f9ed77475b2_14 e = .unmet ↔ gap check_4f9ed77475b2_14 e :=
  gap_iff check_4f9ed77475b2_14 e
example : tests check_4f9ed77475b2_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
