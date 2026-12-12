import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十八条（节选）　自贸试验区的开发建设应当遵守生态环境保护相关法律法规，
规定要求核对
-/
def check_113d7b3ae463_28 : Rule := ⟨.provisions, "自贸试验区的开发建设", "遵守", "生态环境保护相关法律法规", []⟩
theorem rule_113d7b3ae463_28 (e : Evidence) :
    review check_113d7b3ae463_28 e = .unmet ↔ gap check_113d7b3ae463_28 e :=
  gap_iff check_113d7b3ae463_28 e
example : tests check_113d7b3ae463_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省企业事业单位公开管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b
原文节选
第四条（节选）　实行公开管理应当遵循依法、真实、全面和及时的原则。
并列原则核对
-/
def check_ee18577bbcff_4 : Rule := ⟨.principles, "实行公开管理", "遵循", "依法", ["真实", "全面和及时"]⟩
theorem rule_ee18577bbcff_4 (e : Evidence) :
    review check_ee18577bbcff_4 e = .unmet ↔ gap check_ee18577bbcff_4 e :=
  gap_iff check_ee18577bbcff_4 e
example : tests check_ee18577bbcff_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
原文节选
第十七条（节选）　公路建设必须符合公路工程技术标准。
标准规范核对
-/
def check_847340ced319_17 : Rule := ⟨.technical, "公路建设", "符合", "公路工程技术标准", []⟩
theorem rule_847340ced319_17 (e : Evidence) :
    review check_847340ced319_17 e = .unmet ↔ gap check_847340ced319_17 e :=
  gap_iff check_847340ced319_17 e
example : tests check_847340ced319_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第十四条（节选）　内部审计人员办理审计事项应当遵守《中华人民共和国审计法实施条例》有关回避的规定。
规定要求核对
-/
def check_b8a8b0246b34_14 : Rule := ⟨.provisions, "内部审计人员办理审计事项", "遵守", "《中华人民共和国审计法实施条例》有关回避的规定", []⟩
theorem rule_b8a8b0246b34_14 (e : Evidence) :
    review check_b8a8b0246b34_14 e = .unmet ↔ gap check_b8a8b0246b34_14 e :=
  gap_iff check_b8a8b0246b34_14 e
example : tests check_b8a8b0246b34_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第十七条（节选）　农村可再生能源产品的生产，应当执行国家标准、行业标准。
标准规范核对
-/
def check_fbffbd5cd8bd_17 : Rule := ⟨.technical, "农村可再生能源产品的生产，", "执行", "国家标准、行业标准", []⟩
theorem rule_fbffbd5cd8bd_17 (e : Evidence) :
    review check_fbffbd5cd8bd_17 e = .unmet ↔ gap check_fbffbd5cd8bd_17 e :=
  gap_iff check_fbffbd5cd8bd_17 e
example : tests check_fbffbd5cd8bd_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第三条（节选）　医疗保障基金监督管理应当坚持依法监管、协同高效、公开便民、保障安全的原则，
并列原则核对
-/
def check_afcbd31cdcbd_3 : Rule := ⟨.principles, "医疗保障基金监督管理", "坚持", "依法监管", ["协同高效", "公开便民", "保障安全"]⟩
theorem rule_afcbd31cdcbd_3 (e : Evidence) :
    review check_afcbd31cdcbd_3 e = .unmet ↔ gap check_afcbd31cdcbd_3 e :=
  gap_iff check_afcbd31cdcbd_3 e
example : tests check_afcbd31cdcbd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第三十七条（节选）　公立定点医疗机构为参保人员提供医疗服务，应当执行国家、省和统筹地区有关医疗服务、药品、医用耗材的医保支付标准等规定，
规定要求核对
-/
def check_afcbd31cdcbd_37 : Rule := ⟨.provisions, "公立定点医疗机构为参保人员提供医疗服务，", "执行", "国家、省和统筹地区有关医疗服务、药品、医用耗材的医保支付标准等规定", []⟩
theorem rule_afcbd31cdcbd_37 (e : Evidence) :
    review check_afcbd31cdcbd_37 e = .unmet ↔ gap check_afcbd31cdcbd_37 e :=
  gap_iff check_afcbd31cdcbd_37 e
example : tests check_afcbd31cdcbd_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第三条（节选）　历史文化建筑的保护，应当遵循统筹规划、科学管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_6a7768162515_3 : Rule := ⟨.principles, "历史文化建筑的保护，", "遵循", "统筹规划", ["科学管理", "有效保护", "合理利用"]⟩
theorem rule_6a7768162515_3 (e : Evidence) :
    review check_6a7768162515_3 e = .unmet ↔ gap check_6a7768162515_3 e :=
  gap_iff check_6a7768162515_3 e
example : tests check_6a7768162515_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第十七条（节选）　保护责任人负责历史文化建筑的维护和修缮，维护和修缮应当符合保护规划、保护图则和分级分类保护要求，
规定要求核对
-/
def check_6a7768162515_17 : Rule := ⟨.provisions, "保护责任人负责历史文化建筑的维护和修缮，维护和修缮", "符合", "保护规划、保护图则和分级分类保护要求", []⟩
theorem rule_6a7768162515_17 (e : Evidence) :
    review check_6a7768162515_17 e = .unmet ↔ gap check_6a7768162515_17 e :=
  gap_iff check_6a7768162515_17 e
example : tests check_6a7768162515_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第七条（节选）　相关主管部门组织编制专项规划，应当遵循国土空间总体规划，
规划方案核对
-/
def check_c35184502caf_7 : Rule := ⟨.planning, "相关主管部门组织编制专项规划，", "遵循", "国土空间总体规划", []⟩
theorem rule_c35184502caf_7 (e : Evidence) :
    review check_c35184502caf_7 e = .unmet ↔ gap check_c35184502caf_7 e :=
  gap_iff check_c35184502caf_7 e
example : tests check_c35184502caf_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第二十四条（节选）　开发利用地上、地下空间，应当符合国土空间规划要求。
规划方案核对
-/
def check_c35184502caf_24 : Rule := ⟨.planning, "开发利用地上、地下空间，", "符合", "国土空间规划要求", []⟩
theorem rule_c35184502caf_24 (e : Evidence) :
    review check_c35184502caf_24 e = .unmet ↔ gap check_c35184502caf_24 e :=
  gap_iff check_c35184502caf_24 e
example : tests check_c35184502caf_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十条（节选）　农村村民建住宅应当符合乡（镇）国土空间规划和村庄规划，
规划方案核对
-/
def check_c35184502caf_40 : Rule := ⟨.planning, "农村村民建住宅", "符合", "乡（镇）国土空间规划和村庄规划", []⟩
theorem rule_c35184502caf_40 (e : Evidence) :
    review check_c35184502caf_40 e = .unmet ↔ gap check_c35184502caf_40 e :=
  gap_iff check_c35184502caf_40 e
example : tests check_c35184502caf_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第三条（节选）　制定和实施城乡规划，应当遵循城乡统筹、合理布局、先规划后建设、保护和改善生态环境、综合利用资源的原则，
并列原则核对
-/
def check_2f5df1a2147b_3 : Rule := ⟨.principles, "制定和实施城乡规划，", "遵循", "城乡统筹", ["合理布局", "先规划后建设", "保护和改善生态环境", "综合利用资源"]⟩
theorem rule_2f5df1a2147b_3 (e : Evidence) :
    review check_2f5df1a2147b_3 e = .unmet ↔ gap check_2f5df1a2147b_3 e :=
  gap_iff check_2f5df1a2147b_3 e
example : tests check_2f5df1a2147b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第七条（节选）　实行城乡规划公开公示制度，公开公示的内容和期限应当符合国务院城乡规划主管部门的有关规定。
规定要求核对
-/
def check_2f5df1a2147b_7 : Rule := ⟨.provisions, "实行城乡规划公开公示制度，公开公示的内容和期限", "符合", "国务院城乡规划主管部门的有关规定", []⟩
theorem rule_2f5df1a2147b_7 (e : Evidence) :
    review check_2f5df1a2147b_7 e = .unmet ↔ gap check_2f5df1a2147b_7 e :=
  gap_iff check_2f5df1a2147b_7 e
example : tests check_2f5df1a2147b_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十三条（节选）　各有关行政主管部门组织编制基础设施、公共服务设施、环境保护、防灾减灾、城市交通、绿地系统、旅游、河湖水系、低影响开发雨水系统、住房建设、商业网点等有关专项规划，应当符合城市总体规划。
规划方案核对
-/
def check_2f5df1a2147b_13 : Rule := ⟨.planning, "各有关行政主管部门组织编制基础设施、公共服务设施、环境保护、防灾减灾、城市交通、绿地系统、旅游、河湖水系、低影响开发雨水系统、住房建设、商业网点等有关专项规划，", "符合", "城市总体规划", []⟩
theorem rule_2f5df1a2147b_13 (e : Evidence) :
    review check_2f5df1a2147b_13 e = .unmet ↔ gap check_2f5df1a2147b_13 e :=
  gap_iff check_2f5df1a2147b_13 e
example : tests check_2f5df1a2147b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十六条（节选）　控制性详细规划应当符合城市、镇总体规划和国家、省相关技术规范、标准，
标准规范核对
-/
def check_2f5df1a2147b_16 : Rule := ⟨.technical, "控制性详细规划", "符合", "城市、镇总体规划和国家、省相关技术规范、标准", []⟩
theorem rule_2f5df1a2147b_16 (e : Evidence) :
    review check_2f5df1a2147b_16 e = .unmet ↔ gap check_2f5df1a2147b_16 e :=
  gap_iff check_2f5df1a2147b_16 e
example : tests check_2f5df1a2147b_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第七条（节选）　编制供热专项规划应当遵循统筹安排、合理布局、远近结合、分期实施的原则，
并列原则核对
-/
def check_4e963ceef32e_7 : Rule := ⟨.principles, "编制供热专项规划", "遵循", "统筹安排", ["合理布局", "远近结合", "分期实施"]⟩
theorem rule_4e963ceef32e_7 (e : Evidence) :
    review check_4e963ceef32e_7 e = .unmet ↔ gap check_4e963ceef32e_7 e :=
  gap_iff check_4e963ceef32e_7 e
example : tests check_4e963ceef32e_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十一条（节选）　新建、扩建、改建供热工程，应当符合供热专项规划。
规划方案核对
-/
def check_4e963ceef32e_11 : Rule := ⟨.planning, "新建、扩建、改建供热工程，", "符合", "供热专项规划", []⟩
theorem rule_4e963ceef32e_11 (e : Evidence) :
    review check_4e963ceef32e_11 e = .unmet ↔ gap check_4e963ceef32e_11 e :=
  gap_iff check_4e963ceef32e_11 e
example : tests check_4e963ceef32e_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第五条（节选）　房地产开发必须执行国土空间规划，
规划方案核对
-/
def check_cd1a5c8936f2_5 : Rule := ⟨.planning, "房地产开发", "执行", "国土空间规划", []⟩
theorem rule_cd1a5c8936f2_5 (e : Evidence) :
    review check_cd1a5c8936f2_5 e = .unmet ↔ gap check_cd1a5c8936f2_5 e :=
  gap_iff check_cd1a5c8936f2_5 e
example : tests check_cd1a5c8936f2_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第十条（节选）　设立开发企业，应当符合法律、行政法规规定的条件和其他有关规定。
规定要求核对
-/
def check_cd1a5c8936f2_10 : Rule := ⟨.provisions, "设立开发企业，", "符合", "法律、行政法规规定的条件和其他有关规定", []⟩
theorem rule_cd1a5c8936f2_10 (e : Evidence) :
    review check_cd1a5c8936f2_10 e = .unmet ↔ gap check_cd1a5c8936f2_10 e :=
  gap_iff check_cd1a5c8936f2_10 e
example : tests check_cd1a5c8936f2_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二十一条（节选）　开发企业预售商品房，应当符合《中华人民共和国城市房地产管理法》规定，
规定要求核对
-/
def check_cd1a5c8936f2_21 : Rule := ⟨.provisions, "开发企业预售商品房，", "符合", "《中华人民共和国城市房地产管理法》规定", []⟩
theorem rule_cd1a5c8936f2_21 (e : Evidence) :
    review check_cd1a5c8936f2_21 e = .unmet ↔ gap check_cd1a5c8936f2_21 e :=
  gap_iff check_cd1a5c8936f2_21 e
example : tests check_cd1a5c8936f2_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
原文节选
第十五条（节选）　采购的融雪剂及其使用，应当符合国家和省相关技术标准。
标准规范核对
-/
def check_b7c3712e1ee0_15 : Rule := ⟨.technical, "采购的融雪剂及其使用，", "符合", "国家和省相关技术标准", []⟩
theorem rule_b7c3712e1ee0_15 (e : Evidence) :
    review check_b7c3712e1ee0_15 e = .unmet ↔ gap check_b7c3712e1ee0_15 e :=
  gap_iff check_b7c3712e1ee0_15 e
example : tests check_b7c3712e1ee0_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三条（节选）　燃气工作应当遵循统筹规划、保障安全、确保供应、规范服务和节能高效的原则。
并列原则核对
-/
def check_0a5e361c8c30_3 : Rule := ⟨.principles, "燃气工作", "遵循", "统筹规划", ["保障安全", "确保供应", "规范服务和节能高效"]⟩
theorem rule_0a5e361c8c30_3 (e : Evidence) :
    review check_0a5e361c8c30_3 e = .unmet ↔ gap check_0a5e361c8c30_3 e :=
  gap_iff check_0a5e361c8c30_3 e
example : tests check_0a5e361c8c30_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十三条（节选）　安全检查的内容应当符合国家标准和有关安全技术规程的规定，
规定要求核对
-/
def check_0a5e361c8c30_33 : Rule := ⟨.provisions, "安全检查的内容", "符合", "国家标准和有关安全技术规程的规定", []⟩
theorem rule_0a5e361c8c30_33 (e : Evidence) :
    review check_0a5e361c8c30_33 e = .unmet ↔ gap check_0a5e361c8c30_33 e :=
  gap_iff check_0a5e361c8c30_33 e
example : tests check_0a5e361c8c30_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第八条（节选）　向大气排放污染物的，应当符合大气污染物排放标准，
标准规范核对
-/
def check_97badc8bd6e7_8 : Rule := ⟨.technical, "向大气排放污染物的，", "符合", "大气污染物排放标准", []⟩
theorem rule_97badc8bd6e7_8 (e : Evidence) :
    review check_97badc8bd6e7_8 e = .unmet ↔ gap check_97badc8bd6e7_8 e :=
  gap_iff check_97badc8bd6e7_8 e
example : tests check_97badc8bd6e7_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第十七条（节选）　接受委托的第三方治理企业应当遵守环境保护法律、法规、规章和相关技术标准以及委托要求，
规定要求核对
-/
def check_97badc8bd6e7_17 : Rule := ⟨.provisions, "接受委托的第三方治理企业", "遵守", "环境保护法律、法规、规章和相关技术标准以及委托要求", []⟩
theorem rule_97badc8bd6e7_17 (e : Evidence) :
    review check_97badc8bd6e7_17 e = .unmet ↔ gap check_97badc8bd6e7_17 e :=
  gap_iff check_97badc8bd6e7_17 e
example : tests check_97badc8bd6e7_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第四十六条（节选）　在道路、广场、停车场和其他公共场所进行清扫保洁作业的单位和个人，应当执行清扫保洁作业有关标准，
标准规范核对
-/
def check_97badc8bd6e7_46 : Rule := ⟨.technical, "在道路、广场、停车场和其他公共场所进行清扫保洁作业的单位和个人，", "执行", "清扫保洁作业有关标准", []⟩
theorem rule_97badc8bd6e7_46 (e : Evidence) :
    review check_97badc8bd6e7_46 e = .unmet ↔ gap check_97badc8bd6e7_46 e :=
  gap_iff check_97badc8bd6e7_46 e
example : tests check_97badc8bd6e7_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第四条（节选）　宗教团体、宗教院校、宗教活动场所和信仰宗教的公民（以下简称信教公民）应当遵守宪法、法律、法规和规章，
规定要求核对
-/
def check_38e54e2cbd06_4 : Rule := ⟨.provisions, "宗教团体、宗教院校、宗教活动场所和信仰宗教的公民（以下简称信教公民）", "遵守", "宪法、法律、法规和规章", []⟩
theorem rule_38e54e2cbd06_4 (e : Evidence) :
    review check_38e54e2cbd06_4 e = .unmet ↔ gap check_38e54e2cbd06_4 e :=
  gap_iff check_38e54e2cbd06_4 e
example : tests check_38e54e2cbd06_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第二十四条（节选）　县级以上人民政府应当遵循科学规划、合理布局、规模适度的原则，
并列原则核对
-/
def check_38e54e2cbd06_24 : Rule := ⟨.principles, "县级以上人民政府", "遵循", "科学规划", ["合理布局", "规模适度"]⟩
theorem rule_38e54e2cbd06_24 (e : Evidence) :
    review check_38e54e2cbd06_24 e = .unmet ↔ gap check_38e54e2cbd06_24 e :=
  gap_iff check_38e54e2cbd06_24 e
example : tests check_38e54e2cbd06_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第二十七条（节选）　开采地下水资源，应当符合地下水区划管理要求。
规定要求核对
-/
def check_abb45b412ec9_27 : Rule := ⟨.provisions, "开采地下水资源，", "符合", "地下水区划管理要求", []⟩
theorem rule_abb45b412ec9_27 (e : Evidence) :
    review check_abb45b412ec9_27 e = .unmet ↔ gap check_abb45b412ec9_27 e :=
  gap_iff check_abb45b412ec9_27 e
example : tests check_abb45b412ec9_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b
原文节选
第三条（节选）　建筑市场活动应当遵循依法经营、公平竞争、诚实信用的原则。
并列原则核对
-/
def check_ad3088d52116_3 : Rule := ⟨.principles, "建筑市场活动", "遵循", "依法经营", ["公平竞争", "诚实信用"]⟩
theorem rule_ad3088d52116_3 (e : Evidence) :
    review check_ad3088d52116_3 e = .unmet ↔ gap check_ad3088d52116_3 e :=
  gap_iff check_ad3088d52116_3 e
example : tests check_ad3088d52116_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第四条（节选）　勘察、设计应当遵守有关法律、法规、规章，
规定要求核对
-/
def check_c2c080fa5a85_4 : Rule := ⟨.provisions, "勘察、设计", "遵守", "有关法律、法规、规章", []⟩
theorem rule_c2c080fa5a85_4 (e : Evidence) :
    review check_c2c080fa5a85_4 e = .unmet ↔ gap check_c2c080fa5a85_4 e :=
  gap_iff check_c2c080fa5a85_4 e
example : tests check_c2c080fa5a85_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第三条（节选）　投资促进和服务保障工作应当坚持市场化、法治化、便利化的原则，
并列原则核对
-/
def check_bd7007b3b854_3 : Rule := ⟨.principles, "投资促进和服务保障工作", "坚持", "市场化", ["法治化", "便利化"]⟩
theorem rule_bd7007b3b854_3 (e : Evidence) :
    review check_bd7007b3b854_3 e = .unmet ↔ gap check_bd7007b3b854_3 e :=
  gap_iff check_bd7007b3b854_3 e
example : tests check_bd7007b3b854_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第四条（节选）　政府非税收入管理工作应当坚持依法、规范、公开透明、高效便民的原则。
并列原则核对
-/
def check_c6a58f4084db_4 : Rule := ⟨.principles, "政府非税收入管理工作", "坚持", "依法", ["规范", "公开透明", "高效便民"]⟩
theorem rule_c6a58f4084db_4 (e : Evidence) :
    review check_c6a58f4084db_4 e = .unmet ↔ gap check_c6a58f4084db_4 e :=
  gap_iff check_c6a58f4084db_4 e
example : tests check_c6a58f4084db_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第三条（节选）　发展数字经济应当遵循创新引领、产业支撑、应用牵引、数据赋能、公平竞争、安全有序、系统推进、协同高效的原则。
并列原则核对
-/
def check_40d861e5aaf1_3 : Rule := ⟨.principles, "发展数字经济", "遵循", "创新引领", ["产业支撑", "应用牵引", "数据赋能", "公平竞争", "安全有序", "系统推进", "协同高效"]⟩
theorem rule_40d861e5aaf1_3 (e : Evidence) :
    review check_40d861e5aaf1_3 e = .unmet ↔ gap check_40d861e5aaf1_3 e :=
  gap_iff check_40d861e5aaf1_3 e
example : tests check_40d861e5aaf1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第十四条（节选）　各级机关办公用房的建设和维修应当执行机关办公用房建设、维修标准，
标准规范核对
-/
def check_cfbe950072cf_14 : Rule := ⟨.technical, "各级机关办公用房的建设和维修", "执行", "机关办公用房建设、维修标准", []⟩
theorem rule_cfbe950072cf_14 (e : Evidence) :
    review check_cfbe950072cf_14 e = .unmet ↔ gap check_cfbe950072cf_14 e :=
  gap_iff check_cfbe950072cf_14 e
example : tests check_cfbe950072cf_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第三十五条（节选）　档案研究人员和有关专家研究整理档案，应当遵守档案管理的规定。
规定要求核对
-/
def check_ed81c7c294a7_35 : Rule := ⟨.provisions, "档案研究人员和有关专家研究整理档案，", "遵守", "档案管理的规定", []⟩
theorem rule_ed81c7c294a7_35 (e : Evidence) :
    review check_ed81c7c294a7_35 e = .unmet ↔ gap check_ed81c7c294a7_35 e :=
  gap_iff check_ed81c7c294a7_35 e
example : tests check_ed81c7c294a7_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十九条（节选）　异地备份选址应当满足安全保密等要求。
规定要求核对
-/
def check_ed81c7c294a7_49 : Rule := ⟨.provisions, "异地备份选址", "满足", "安全保密等要求", []⟩
theorem rule_ed81c7c294a7_49 (e : Evidence) :
    review check_ed81c7c294a7_49 e = .unmet ↔ gap check_ed81c7c294a7_49 e :=
  gap_iff check_ed81c7c294a7_49 e
example : tests check_ed81c7c294a7_49 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第六条（节选）　植物园管理机构应当遵守所在地市、区人民政府依法制定的有关社会事务管理等规定。
规定要求核对
-/
def check_8ee4c4ac4371_6 : Rule := ⟨.provisions, "植物园管理机构", "遵守", "所在地市、区人民政府依法制定的有关社会事务管理等规定", []⟩
theorem rule_8ee4c4ac4371_6 (e : Evidence) :
    review check_8ee4c4ac4371_6 e = .unmet ↔ gap check_8ee4c4ac4371_6 e :=
  gap_iff check_8ee4c4ac4371_6 e
example : tests check_8ee4c4ac4371_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第五十二条（节选）　民营经济组织从事生产经营活动应当遵守劳动用工、安全生产、职业卫生、社会保障、生态环境、质量标准、知识产权、网络和数据安全、财政税收、金融等方面的法律法规；
规定要求核对
-/
def check_ed5cd00fb3b2_52 : Rule := ⟨.provisions, "民营经济组织从事生产经营活动", "遵守", "劳动用工、安全生产、职业卫生、社会保障、生态环境、质量标准、知识产权、网络和数据安全、财政税收、金融等方面的法律法规", []⟩
theorem rule_ed5cd00fb3b2_52 (e : Evidence) :
    review check_ed5cd00fb3b2_52 e = .unmet ↔ gap check_ed5cd00fb3b2_52 e :=
  gap_iff check_ed5cd00fb3b2_52 e
example : tests check_ed5cd00fb3b2_52 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第九条（节选）　气候资源的探测活动应当执行国家、行业有关技术标准和规范。
规定要求核对
-/
def check_3fdf289c8f88_9 : Rule := ⟨.provisions, "气候资源的探测活动", "执行", "国家、行业有关技术标准和规范", []⟩
theorem rule_3fdf289c8f88_9 (e : Evidence) :
    review check_3fdf289c8f88_9 e = .unmet ↔ gap check_3fdf289c8f88_9 e :=
  gap_iff check_3fdf289c8f88_9 e
example : tests check_3fdf289c8f88_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省气象信息服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3
原文节选
第五条（节选）　从事气象信息服务活动，应当执行国家和省规定的气象技术标准、规范和规程。
标准规范核对
-/
def check_c50aadf5543a_5 : Rule := ⟨.technical, "从事气象信息服务活动，", "执行", "国家和省规定的气象技术标准、规范和规程", []⟩
theorem rule_c50aadf5543a_5 (e : Evidence) :
    review check_c50aadf5543a_5 e = .unmet ↔ gap check_c50aadf5543a_5 e :=
  gap_iff check_c50aadf5543a_5 e
example : tests check_c50aadf5543a_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第二十四条（节选）　在水利工程保护范围内进行建设，应当符合水利工程安全的要求。
规定要求核对
-/
def check_8db6c6f9919e_24 : Rule := ⟨.provisions, "在水利工程保护范围内进行建设，", "符合", "水利工程安全的要求", []⟩
theorem rule_8db6c6f9919e_24 (e : Evidence) :
    review check_8db6c6f9919e_24 e = .unmet ↔ gap check_8db6c6f9919e_24 e :=
  gap_iff check_8db6c6f9919e_24 e
example : tests check_8db6c6f9919e_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第二十八条（节选）　任何组织和个人制作、收发、传递、使用、复制、保存、维修和销毁涉密地理信息载体，应当遵守保密法律、行政法规和国家有关规定，
规定要求核对
-/
def check_e6885318f8d5_28 : Rule := ⟨.provisions, "任何组织和个人制作、收发、传递、使用、复制、保存、维修和销毁涉密地理信息载体，", "遵守", "保密法律、行政法规和国家有关规定", []⟩
theorem rule_e6885318f8d5_28 (e : Evidence) :
    review check_e6885318f8d5_28 e = .unmet ↔ gap check_e6885318f8d5_28 e :=
  gap_iff check_e6885318f8d5_28 e
example : tests check_e6885318f8d5_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第三十二条（节选）　在边境地区从事测绘地理信息活动应当遵守国家和省边境管理的有关规定。
规定要求核对
-/
def check_e6885318f8d5_32 : Rule := ⟨.provisions, "在边境地区从事测绘地理信息活动", "遵守", "国家和省边境管理的有关规定", []⟩
theorem rule_e6885318f8d5_32 (e : Evidence) :
    review check_e6885318f8d5_32 e = .unmet ↔ gap check_e6885318f8d5_32 e :=
  gap_iff check_e6885318f8d5_32 e
example : tests check_e6885318f8d5_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第十一条（节选）　电信设施建设应当遵守有关法律、法规的规定，
规定要求核对
-/
def check_dd381af9db56_11 : Rule := ⟨.provisions, "电信设施建设", "遵守", "有关法律、法规的规定", []⟩
theorem rule_dd381af9db56_11 (e : Evidence) :
    review check_dd381af9db56_11 e = .unmet ↔ gap check_dd381af9db56_11 e :=
  gap_iff check_dd381af9db56_11 e
example : tests check_dd381af9db56_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第十条（节选）　电力设施建设应当遵守国家法律、法规的规定，
规定要求核对
-/
def check_6609f2a8cf6b_10 : Rule := ⟨.provisions, "电力设施建设", "遵守", "国家法律、法规的规定", []⟩
theorem rule_6609f2a8cf6b_10 (e : Evidence) :
    review check_6609f2a8cf6b_10 e = .unmet ↔ gap check_6609f2a8cf6b_10 e :=
  gap_iff check_6609f2a8cf6b_10 e
example : tests check_6609f2a8cf6b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第四条（节选）　电动车管理应当遵循科学规划、依法规范，
规定要求核对
-/
def check_687c4032369b_4 : Rule := ⟨.provisions, "电动车管理", "遵循", "科学规划、依法规范", []⟩
theorem rule_687c4032369b_4 (e : Evidence) :
    review check_687c4032369b_4 e = .unmet ↔ gap check_687c4032369b_4 e :=
  gap_iff check_687c4032369b_4 e
example : tests check_687c4032369b_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第九条（节选）　电动车生产者生产的电动车应当符合强制性国家标准。
标准规范核对
-/
def check_687c4032369b_9 : Rule := ⟨.technical, "电动车生产者生产的电动车", "符合", "强制性国家标准", []⟩
theorem rule_687c4032369b_9 (e : Evidence) :
    review check_687c4032369b_9 e = .unmet ↔ gap check_687c4032369b_9 e :=
  gap_iff check_687c4032369b_9 e
example : tests check_687c4032369b_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第二十八条（节选）　既有住宅加装电梯应当遵循业主自愿、充分协商、依法合规、保障安全的原则，
并列原则核对
-/
def check_d706d33accc0_28 : Rule := ⟨.principles, "既有住宅加装电梯", "遵循", "业主自愿", ["充分协商", "依法合规", "保障安全"]⟩
theorem rule_d706d33accc0_28 (e : Evidence) :
    review check_d706d33accc0_28 e = .unmet ↔ gap check_d706d33accc0_28 e :=
  gap_iff check_d706d33accc0_28 e
example : tests check_d706d33accc0_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第九条（节选）　设立（包括新建、迁建，下同）畜禽定点屠宰厂（场）、小型生猪屠宰场点，应当符合畜禽屠宰行业发展规划和国土空间规划。
规划方案核对
-/
def check_3ad135230c5a_9 : Rule := ⟨.planning, "设立（包括新建、迁建，下同）畜禽定点屠宰厂（场）、小型生猪屠宰场点，", "符合", "畜禽屠宰行业发展规划和国土空间规划", []⟩
theorem rule_3ad135230c5a_9 (e : Evidence) :
    review check_3ad135230c5a_9 e = .unmet ↔ gap check_3ad135230c5a_9 e :=
  gap_iff check_3ad135230c5a_9 e
example : tests check_3ad135230c5a_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第六条（节选）　中长期规划和年度污染控制计划应当符合国家、省及所在地人民政府的环境保护规划。
规划方案核对
-/
def check_e1b3c5ba3ab0_6 : Rule := ⟨.planning, "中长期规划和年度污染控制计划", "符合", "国家、省及所在地人民政府的环境保护规划", []⟩
theorem rule_e1b3c5ba3ab0_6 (e : Evidence) :
    review check_e1b3c5ba3ab0_6 e = .unmet ↔ gap check_e1b3c5ba3ab0_6 e :=
  gap_iff check_e1b3c5ba3ab0_6 e
example : tests check_e1b3c5ba3ab0_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第四条（节选）　社会信用工作应当坚持党委领导、政府推动、社会共建、信息共享、保护权益、奖惩结合、强化应用的原则，
并列原则核对
-/
def check_2d20dc786b57_4 : Rule := ⟨.principles, "社会信用工作", "坚持", "党委领导", ["政府推动", "社会共建", "信息共享", "保护权益", "奖惩结合", "强化应用"]⟩
theorem rule_2d20dc786b57_4 (e : Evidence) :
    review check_2d20dc786b57_4 e = .unmet ↔ gap check_2d20dc786b57_4 e :=
  gap_iff check_2d20dc786b57_4 e
example : tests check_2d20dc786b57_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第十七条（节选）　社会信用信息的采集、归集、共享、开放和应用等活动，应当遵循合法、正当、必要、审慎的原则，
并列原则核对
-/
def check_2d20dc786b57_17 : Rule := ⟨.principles, "社会信用信息的采集、归集、共享、开放和应用等活动，", "遵循", "合法", ["正当", "必要", "审慎"]⟩
theorem rule_2d20dc786b57_17 (e : Evidence) :
    review check_2d20dc786b57_17 e = .unmet ↔ gap check_2d20dc786b57_17 e :=
  gap_iff check_2d20dc786b57_17 e
example : tests check_2d20dc786b57_17 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第三十一条（节选）　农田防护林建设应当符合国家和本省标准。
标准规范核对
-/
def check_cb770fcd9e39_31 : Rule := ⟨.technical, "农田防护林建设", "符合", "国家和本省标准", []⟩
theorem rule_cb770fcd9e39_31 (e : Evidence) :
    review check_cb770fcd9e39_31 e = .unmet ↔ gap check_cb770fcd9e39_31 e :=
  gap_iff check_cb770fcd9e39_31 e
example : tests check_cb770fcd9e39_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4
原文节选
第十一条（节选）　航道建设工程的设计和施工，应当执行国家有关技术标准和规范，
规定要求核对
-/
def check_05babb19b552_11 : Rule := ⟨.provisions, "航道建设工程的设计和施工，", "执行", "国家有关技术标准和规范", []⟩
theorem rule_05babb19b552_11 (e : Evidence) :
    review check_05babb19b552_11 e = .unmet ↔ gap check_05babb19b552_11 e :=
  gap_iff check_05babb19b552_11 e
example : tests check_05babb19b552_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第三条（节选）　节约用水应当坚持统一规划、合理配置、总量控制、节水优先、全程管理、高效利用的原则，
并列原则核对
-/
def check_98188cfec13d_3 : Rule := ⟨.principles, "节约用水", "坚持", "统一规划", ["合理配置", "总量控制", "节水优先", "全程管理", "高效利用"]⟩
theorem rule_98188cfec13d_3 (e : Evidence) :
    review check_98188cfec13d_3 e = .unmet ↔ gap check_98188cfec13d_3 e :=
  gap_iff check_98188cfec13d_3 e
example : tests check_98188cfec13d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第三条（节选）　节能工作应当遵循宏观调控、统筹兼顾、市场导向、政策激励、技术进步、全社会参与和依法管理的原则。
并列原则核对
-/
def check_bfb2189f743e_3 : Rule := ⟨.principles, "节能工作", "遵循", "宏观调控", ["统筹兼顾", "市场导向", "政策激励", "技术进步", "全社会参与和依法管理"]⟩
theorem rule_bfb2189f743e_3 (e : Evidence) :
    review check_bfb2189f743e_3 e = .unmet ↔ gap check_bfb2189f743e_3 e :=
  gap_iff check_bfb2189f743e_3 e
example : tests check_bfb2189f743e_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三条（节选）　行政执法和行政执法监督工作应当坚持职权法定、权责一致、程序规范、公正文明、高效便民、监督有效的原则。
并列原则核对
-/
def check_ab04127999c6_3 : Rule := ⟨.principles, "行政执法和行政执法监督工作", "坚持", "职权法定", ["权责一致", "程序规范", "公正文明", "高效便民", "监督有效"]⟩
theorem rule_ab04127999c6_3 (e : Evidence) :
    review check_ab04127999c6_3 e = .unmet ↔ gap check_ab04127999c6_3 e :=
  gap_iff check_ab04127999c6_3 e
example : tests check_ab04127999c6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第四条（节选）　规范行政许可应当遵循公平公正、依法设定、简政放权、合法公开、高效便民、监督问责的原则。
并列原则核对
-/
def check_5c0b07f7e66c_4 : Rule := ⟨.principles, "规范行政许可", "遵循", "公平公正", ["依法设定", "简政放权", "合法公开", "高效便民", "监督问责"]⟩
theorem rule_5c0b07f7e66c_4 (e : Evidence) :
    review check_5c0b07f7e66c_4 e = .unmet ↔ gap check_5c0b07f7e66c_4 e :=
  gap_iff check_5c0b07f7e66c_4 e
example : tests check_5c0b07f7e66c_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第三十四条（节选）　机动车驾驶培训学校和培训班用于驾驶培训的专用机动车应当符合有关安全技术规定，
规定要求核对
-/
def check_d3f68cd1e21b_34 : Rule := ⟨.provisions, "机动车驾驶培训学校和培训班用于驾驶培训的专用机动车", "符合", "有关安全技术规定", []⟩
theorem rule_d3f68cd1e21b_34 (e : Evidence) :
    review check_d3f68cd1e21b_34 e = .unmet ↔ gap check_d3f68cd1e21b_34 e :=
  gap_iff check_d3f68cd1e21b_34 e
example : tests check_d3f68cd1e21b_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第三条（节选）　遗体和眼角膜捐献应当遵循自愿、无偿的原则。
并列原则核对
-/
def check_2890d68474e8_3 : Rule := ⟨.principles, "遗体和眼角膜捐献", "遵循", "自愿", ["无偿"]⟩
theorem rule_2890d68474e8_3 (e : Evidence) :
    review check_2890d68474e8_3 e = .unmet ↔ gap check_2890d68474e8_3 e :=
  gap_iff check_2890d68474e8_3 e
example : tests check_2890d68474e8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第十九条（节选）　邮政企业提供邮政普遍服务，应当符合邮政普遍服务标准，
标准规范核对
-/
def check_1189bf0ba1b8_19 : Rule := ⟨.technical, "邮政企业提供邮政普遍服务，", "符合", "邮政普遍服务标准", []⟩
theorem rule_1189bf0ba1b8_19 (e : Evidence) :
    review check_1189bf0ba1b8_19 e = .unmet ↔ gap check_1189bf0ba1b8_19 e :=
  gap_iff check_1189bf0ba1b8_19 e
example : tests check_1189bf0ba1b8_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205
原文节选
第三十二条（节选）　经营快递业务应当遵守国家有关法律、法规的规定，
规定要求核对
-/
def check_1189bf0ba1b8_32 : Rule := ⟨.provisions, "经营快递业务", "遵守", "国家有关法律、法规的规定", []⟩
theorem rule_1189bf0ba1b8_32 (e : Evidence) :
    review check_1189bf0ba1b8_32 e = .unmet ↔ gap check_1189bf0ba1b8_32 e :=
  gap_iff check_1189bf0ba1b8_32 e
example : tests check_1189bf0ba1b8_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第二十条（节选）　采集野生药材资源保护区内的野生植物药材物种，应当遵循采大留小、采密留稀、划片轮采、采育结合的原则。
并列原则核对
-/
def check_37a3203e9b91_20 : Rule := ⟨.principles, "采集野生药材资源保护区内的野生植物药材物种，", "遵循", "采大留小", ["采密留稀", "划片轮采", "采育结合"]⟩
theorem rule_37a3203e9b91_20 (e : Evidence) :
    review check_37a3203e9b91_20 e = .unmet ↔ gap check_37a3203e9b91_20 e :=
  gap_iff check_37a3203e9b91_20 e
example : tests check_37a3203e9b91_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第十二条（节选）　各级防沙治沙规划应当符合本级人民政府的土地利用总体规划。
规划方案核对
-/
def check_f772b2d3d01d_12 : Rule := ⟨.planning, "各级防沙治沙规划", "符合", "本级人民政府的土地利用总体规划", []⟩
theorem rule_f772b2d3d01d_12 (e : Evidence) :
    review check_f772b2d3d01d_12 e = .unmet ↔ gap check_f772b2d3d01d_12 e :=
  gap_iff check_f772b2d3d01d_12 e
example : tests check_f772b2d3d01d_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第四条（节选）　签订、履行集体合同应当遵循公正合法、平等协商、诚实守信和兼顾双方利益的原则。
并列原则核对
-/
def check_13379cd1c1cf_4 : Rule := ⟨.principles, "签订、履行集体合同", "遵循", "公正合法", ["平等协商", "诚实守信和兼顾双方利益"]⟩
theorem rule_13379cd1c1cf_4 (e : Evidence) :
    review check_13379cd1c1cf_4 e = .unmet ↔ gap check_13379cd1c1cf_4 e :=
  gap_iff check_13379cd1c1cf_4 e
example : tests check_13379cd1c1cf_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第二十九条（节选）　在省级文化生态保护区内从事生产、建设和开发活动，应当符合专项保护规划，
规划方案核对
-/
def check_6ca64c738f2d_29 : Rule := ⟨.planning, "在省级文化生态保护区内从事生产、建设和开发活动，", "符合", "专项保护规划", []⟩
theorem rule_6ca64c738f2d_29 (e : Evidence) :
    review check_6ca64c738f2d_29 e = .unmet ↔ gap check_6ca64c738f2d_29 e :=
  gap_iff check_6ca64c738f2d_29 e
example : tests check_6ca64c738f2d_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第三条（节选）　高速公路管理应当坚持依法管理、统一规范、安全畅通、高效便民的原则。
并列原则核对
-/
def check_41a05fc83c29_3 : Rule := ⟨.principles, "高速公路管理", "坚持", "依法管理", ["统一规范", "安全畅通", "高效便民"]⟩
theorem rule_41a05fc83c29_3 (e : Evidence) :
    review check_41a05fc83c29_3 e = .unmet ↔ gap check_41a05fc83c29_3 e :=
  gap_iff check_41a05fc83c29_3 e
example : tests check_41a05fc83c29_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第三条（节选）　黑土地保护利用应当遵循统筹规划、因地制宜、全面保护、集约利用、用养结合、近期目标与远期目标结合、突出重点、综合施策的原则。
并列原则核对
-/
def check_66727f392d76_3 : Rule := ⟨.principles, "黑土地保护利用", "遵循", "统筹规划", ["因地制宜", "全面保护", "集约利用", "用养结合", "近期目标与远期目标结合", "突出重点", "综合施策"]⟩
theorem rule_66727f392d76_3 (e : Evidence) :
    review check_66727f392d76_3 e = .unmet ↔ gap check_66727f392d76_3 e :=
  gap_iff check_66727f392d76_3 e
example : tests check_66727f392d76_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
