import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《南阳市中医药产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32
原文节选
第三条（节选）　中医药产业发展应当遵循传承精华、守正创新的原则，
并列原则核对
-/
def check_2c20fe55a4cf_3 : Rule := ⟨.principles, "中医药产业发展", "遵循", "传承精华", ["守正创新"]⟩
theorem rule_2c20fe55a4cf_3 (e : Evidence) :
    review check_2c20fe55a4cf_3 e = .unmet ↔ gap check_2c20fe55a4cf_3 e :=
  gap_iff check_2c20fe55a4cf_3 e
example : tests check_2c20fe55a4cf_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第四条（节选）　工业用地控制线管理应当遵循严守总量、合理布局、刚性管控、占补平衡、提质增效的原则。
并列原则核对
-/
def check_e2f170ec8502_4 : Rule := ⟨.principles, "工业用地控制线管理", "遵循", "严守总量", ["合理布局", "刚性管控", "占补平衡", "提质增效"]⟩
theorem rule_e2f170ec8502_4 (e : Evidence) :
    review check_e2f170ec8502_4 e = .unmet ↔ gap check_e2f170ec8502_4 e :=
  gap_iff check_e2f170ec8502_4 e
example : tests check_e2f170ec8502_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南阳市中心城区工业用地控制线管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078
原文节选
第十二条（节选）　一级控制线内的建筑功能布局应当符合国家、省有关规定和本市城市规划管理技术规定。
规定要求核对
-/
def check_e2f170ec8502_12 : Rule := ⟨.provisions, "一级控制线内的建筑功能布局", "符合", "国家、省有关规定和本市城市规划管理技术规定", []⟩
theorem rule_e2f170ec8502_12 (e : Evidence) :
    review check_e2f170ec8502_12 e = .unmet ↔ gap check_e2f170ec8502_12 e :=
  gap_iff check_e2f170ec8502_12 e
example : tests check_e2f170ec8502_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南阳市公共停车场建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185
原文节选
第十二条（节选）　建设机械式、自走式等立体化停车设施，应当符合相关法律法规要求和技术标准，
标准规范核对
-/
def check_076b07001083_12 : Rule := ⟨.technical, "建设机械式、自走式等立体化停车设施，", "符合", "相关法律法规要求和技术标准", []⟩
theorem rule_076b07001083_12 (e : Evidence) :
    review check_076b07001083_12 e = .unmet ↔ gap check_076b07001083_12 e :=
  gap_iff check_076b07001083_12 e
example : tests check_076b07001083_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第四条（节选）　城市管理综合执法应当遵循合法、合理、公正、公开的原则，
并列原则核对
-/
def check_510eb21a9bfa_4 : Rule := ⟨.principles, "城市管理综合执法", "遵循", "合法", ["合理", "公正", "公开"]⟩
theorem rule_510eb21a9bfa_4 (e : Evidence) :
    review check_510eb21a9bfa_4 e = .unmet ↔ gap check_510eb21a9bfa_4 e :=
  gap_iff check_510eb21a9bfa_4 e
example : tests check_510eb21a9bfa_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第八条（节选）　学校供餐单位采购食品应当遵循安全、平价、健康、营养的原则。
并列原则核对
-/
def check_8770546c87ce_8 : Rule := ⟨.principles, "学校供餐单位采购食品", "遵循", "安全", ["平价", "健康", "营养"]⟩
theorem rule_8770546c87ce_8 (e : Evidence) :
    review check_8770546c87ce_8 e = .unmet ↔ gap check_8770546c87ce_8 e :=
  gap_iff check_8770546c87ce_8 e
example : tests check_8770546c87ce_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《南阳市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0
原文节选
第十四条（节选）　高等学校供餐单位留样应当符合国家有关规定。
规定要求核对
-/
def check_8770546c87ce_14 : Rule := ⟨.provisions, "高等学校供餐单位留样", "符合", "国家有关规定", []⟩
theorem rule_8770546c87ce_14 (e : Evidence) :
    review check_8770546c87ce_14 e = .unmet ↔ gap check_8770546c87ce_14 e :=
  gap_iff check_8770546c87ce_14 e
example : tests check_8770546c87ce_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南阳市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc
原文节选
第三十一条（节选）　在居民住宅区敷设电线、燃气管道和使用电器产品、燃气用具，应当符合消防技术标准和管理规定。
规定要求核对
-/
def check_70fb1203820c_31 : Rule := ⟨.provisions, "在居民住宅区敷设电线、燃气管道和使用电器产品、燃气用具，", "符合", "消防技术标准和管理规定", []⟩
theorem rule_70fb1203820c_31 (e : Evidence) :
    review check_70fb1203820c_31 e = .unmet ↔ gap check_70fb1203820c_31 e :=
  gap_iff check_70fb1203820c_31 e
example : tests check_70fb1203820c_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《南阳市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce
原文节选
第十条（节选）　修建开发水利、防治水害、整治河湖的各类工程和跨河、穿河、穿堤、临河的码头、道路、桥梁、渡口、管道、缆线等建（构）筑物和设施，应当符合河湖保护与管理规划。
规划方案核对
-/
def check_3ecf2e2ebba4_10 : Rule := ⟨.planning, "修建开发水利、防治水害、整治河湖的各类工程和跨河、穿河、穿堤、临河的码头、道路、桥梁、渡口、管道、缆线等建（构）筑物和设施，", "符合", "河湖保护与管理规划", []⟩
theorem rule_3ecf2e2ebba4_10 (e : Evidence) :
    review check_3ecf2e2ebba4_10 e = .unmet ↔ gap check_3ecf2e2ebba4_10 e :=
  gap_iff check_3ecf2e2ebba4_10 e
example : tests check_3ecf2e2ebba4_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
