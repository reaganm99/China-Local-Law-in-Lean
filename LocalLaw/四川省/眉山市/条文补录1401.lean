import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第四条（节选）　三苏遗址遗迹保护管理应当遵循科学规划、严格保护、合理利用、传承发展的原则。
并列原则核对
-/
def check_75ab04cb9e41_4 : Rule := ⟨.principles, "三苏遗址遗迹保护管理", "遵循", "科学规划", ["严格保护", "合理利用", "传承发展"]⟩
theorem rule_75ab04cb9e41_4 (e : Evidence) :
    review check_75ab04cb9e41_4 e = .unmet ↔ gap check_75ab04cb9e41_4 e :=
  gap_iff check_75ab04cb9e41_4 e
example : tests check_75ab04cb9e41_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十五条（节选）　政府性融资担保机构的担保费率以及各类政府性投融资平台收取的费用应当符合国家、四川省、本市的有关规定。
规定要求核对
-/
def check_3d593e3ad18e_15 : Rule := ⟨.provisions, "政府性融资担保机构的担保费率以及各类政府性投融资平台收取的费用", "符合", "国家、四川省、本市的有关规定", []⟩
theorem rule_3d593e3ad18e_15 (e : Evidence) :
    review check_3d593e3ad18e_15 e = .unmet ↔ gap check_3d593e3ad18e_15 e :=
  gap_iff check_3d593e3ad18e_15 e
example : tests check_3d593e3ad18e_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十六条（节选）　在历史文化名城、名镇、名村、街区、文物保护单位核心保护范围和建设控制地带内，新建、改建、扩建和修缮建筑物的，应当符合历史文化名城、名镇、名村、街区、文物保护单位保护规划，
规划方案核对
-/
def check_adfa622165bf_26 : Rule := ⟨.planning, "在历史文化名城、名镇、名村、街区、文物保护单位核心保护范围和建设控制地带内，新建、改建、扩建和修缮建筑物的，", "符合", "历史文化名城、名镇、名村、街区、文物保护单位保护规划", []⟩
theorem rule_adfa622165bf_26 (e : Evidence) :
    review check_adfa622165bf_26 e = .unmet ↔ gap check_adfa622165bf_26 e :=
  gap_iff check_adfa622165bf_26 e
example : tests check_adfa622165bf_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十七条（节选）　城市照明的设置应当符合城市照明专项规划的要求，
规划方案核对
-/
def check_adfa622165bf_27 : Rule := ⟨.planning, "城市照明的设置", "符合", "城市照明专项规划的要求", []⟩
theorem rule_adfa622165bf_27 (e : Evidence) :
    review check_adfa622165bf_27 e = .unmet ↔ gap check_adfa622165bf_27 e :=
  gap_iff check_adfa622165bf_27 e
example : tests check_adfa622165bf_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十八条（节选）　户外广告的设置应当符合《中华人民共和国广告法》及有关法律、法规和户外广告设置专项规划的要求。
规划方案核对
-/
def check_adfa622165bf_28 : Rule := ⟨.planning, "户外广告的设置", "符合", "《中华人民共和国广告法》及有关法律、法规和户外广告设置专项规划的要求", []⟩
theorem rule_adfa622165bf_28 (e : Evidence) :
    review check_adfa622165bf_28 e = .unmet ↔ gap check_adfa622165bf_28 e :=
  gap_iff check_adfa622165bf_28 e
example : tests check_adfa622165bf_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第二十九条（节选）　利用地下空间进行建设的项目，应当符合地下空间开发利用专项规划，
规划方案核对
-/
def check_adfa622165bf_29 : Rule := ⟨.planning, "利用地下空间进行建设的项目，", "符合", "地下空间开发利用专项规划", []⟩
theorem rule_adfa622165bf_29 (e : Evidence) :
    review check_adfa622165bf_29 e = .unmet ↔ gap check_adfa622165bf_29 e :=
  gap_iff check_adfa622165bf_29 e
example : tests check_adfa622165bf_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十四条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当执行大气污染物排放标准，
标准规范核对
-/
def check_5ab7482024a3_24 : Rule := ⟨.technical, "企业事业单位和其他生产经营者向大气排放污染物的，", "执行", "大气污染物排放标准", []⟩
theorem rule_5ab7482024a3_24 (e : Evidence) :
    review check_5ab7482024a3_24 e = .unmet ↔ gap check_5ab7482024a3_24 e :=
  gap_iff check_5ab7482024a3_24 e
example : tests check_5ab7482024a3_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第三十条（节选）　设置户外广告应当符合户外广告设置规划，
规划方案核对
-/
def check_97d3876da6a5_30 : Rule := ⟨.planning, "设置户外广告", "符合", "户外广告设置规划", []⟩
theorem rule_97d3876da6a5_30 (e : Evidence) :
    review check_97d3876da6a5_30 e = .unmet ↔ gap check_97d3876da6a5_30 e :=
  gap_iff check_97d3876da6a5_30 e
example : tests check_97d3876da6a5_30 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第三十五条（节选）　申请开办歌舞城（厅）、电玩城等易产生噪声污染的娱乐场所的，其边界噪声及选址应当符合《中华人民共和国环境噪声污染防治法》《娱乐场所管理条例》等法律、法规规定。
规定要求核对
-/
def check_97d3876da6a5_35 : Rule := ⟨.provisions, "申请开办歌舞城（厅）、电玩城等易产生噪声污染的娱乐场所的，其边界噪声及选址", "符合", "《中华人民共和国环境噪声污染防治法》《娱乐场所管理条例》等法律、法规规定", []⟩
theorem rule_97d3876da6a5_35 (e : Evidence) :
    review check_97d3876da6a5_35 e = .unmet ↔ gap check_97d3876da6a5_35 e :=
  gap_iff check_97d3876da6a5_35 e
example : tests check_97d3876da6a5_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第五十一条（节选）　新建、改建的公共厕所，应当符合国家城市公共厕所设计标准。
标准规范核对
-/
def check_97d3876da6a5_51 : Rule := ⟨.technical, "新建、改建的公共厕所，", "符合", "国家城市公共厕所设计标准", []⟩
theorem rule_97d3876da6a5_51 (e : Evidence) :
    review check_97d3876da6a5_51 e = .unmet ↔ gap check_97d3876da6a5_51 e :=
  gap_iff check_97d3876da6a5_51 e
example : tests check_97d3876da6a5_51 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第三条（节选）　物业管理应当坚持党建引领、政府监管、业主自治、诚实信用、服务规范、行业自律的原则。
并列原则核对
-/
def check_f8d46ccd85fa_3 : Rule := ⟨.principles, "物业管理", "坚持", "党建引领", ["政府监管", "业主自治", "诚实信用", "服务规范", "行业自律"]⟩
theorem rule_f8d46ccd85fa_3 (e : Evidence) :
    review check_f8d46ccd85fa_3 e = .unmet ↔ gap check_f8d46ccd85fa_3 e :=
  gap_iff check_f8d46ccd85fa_3 e
example : tests check_f8d46ccd85fa_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第三条（节选）　集中式饮用水水源地保护管理应当遵循保护优先、科学规划、综合治理、权责统一、确保安全的原则。
并列原则核对
-/
def check_004236776583_3 : Rule := ⟨.principles, "集中式饮用水水源地保护管理", "遵循", "保护优先", ["科学规划", "综合治理", "权责统一", "确保安全"]⟩
theorem rule_004236776583_3 (e : Evidence) :
    review check_004236776583_3 e = .unmet ↔ gap check_004236776583_3 e :=
  gap_iff check_004236776583_3 e
example : tests check_004236776583_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第十条（节选）　编制涉及黑龙滩水库的国土空间规划应当坚持生态优先、绿色发展的原则，
并列原则核对
-/
def check_1b8df62c3d2f_10 : Rule := ⟨.principles, "编制涉及黑龙滩水库的国土空间规划", "坚持", "生态优先", ["绿色发展"]⟩
theorem rule_1b8df62c3d2f_10 (e : Evidence) :
    review check_1b8df62c3d2f_10 e = .unmet ↔ gap check_1b8df62c3d2f_10 e :=
  gap_iff check_1b8df62c3d2f_10 e
example : tests check_1b8df62c3d2f_10 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
