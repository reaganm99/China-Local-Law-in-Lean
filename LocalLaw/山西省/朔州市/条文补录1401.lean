import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第三条（节选）　物业管理应当坚持党的领导、政府监管、属地管理、业主自治、专业服务的原则。
并列原则核对
-/
def check_038f39fadb8d_3 : Rule := ⟨.principles, "物业管理", "坚持", "党的领导", ["政府监管", "属地管理", "业主自治", "专业服务"]⟩
theorem rule_038f39fadb8d_3 (e : Evidence) :
    review check_038f39fadb8d_3 e = .unmet ↔ gap check_038f39fadb8d_3 e :=
  gap_iff check_038f39fadb8d_3 e
example : tests check_038f39fadb8d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第七条（节选）　物业管理区域的划分应当遵循规划优先、功能完善、物权清晰、相对集中、便于管理的原则。
并列原则核对
-/
def check_038f39fadb8d_7 : Rule := ⟨.principles, "物业管理区域的划分", "遵循", "规划优先", ["功能完善", "物权清晰", "相对集中", "便于管理"]⟩
theorem rule_038f39fadb8d_7 (e : Evidence) :
    review check_038f39fadb8d_7 e = .unmet ↔ gap check_038f39fadb8d_7 e :=
  gap_iff check_038f39fadb8d_7 e
example : tests check_038f39fadb8d_7 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第七条（节选）　农村自建房应当符合村庄规划，
规划方案核对
-/
def check_32cec86be6e9_7 : Rule := ⟨.planning, "农村自建房", "符合", "村庄规划", []⟩
theorem rule_32cec86be6e9_7 (e : Evidence) :
    review check_32cec86be6e9_7 e = .unmet ↔ gap check_32cec86be6e9_7 e :=
  gap_iff check_32cec86be6e9_7 e
example : tests check_32cec86be6e9_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市城市垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aaebdf474a9
原文节选
第二十二条（节选）　建设项目属于建设工程的，还应当遵守国家有关建设工程的规定。
规定要求核对
-/
def check_266a91480f88_22 : Rule := ⟨.provisions, "建设项目属于建设工程的，还", "遵守", "国家有关建设工程的规定", []⟩
theorem rule_266a91480f88_22 (e : Evidence) :
    review check_266a91480f88_22 e = .unmet ↔ gap check_266a91480f88_22 e :=
  gap_iff check_266a91480f88_22 e
example : tests check_266a91480f88_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十条（节选）　桑干河流域水量调度应当遵循总量控制、断面流量控制、分级管理的原则，
并列原则核对
-/
def check_adbd0f335c7d_30 : Rule := ⟨.principles, "桑干河流域水量调度", "遵循", "总量控制", ["断面流量控制", "分级管理"]⟩
theorem rule_adbd0f335c7d_30 (e : Evidence) :
    review check_adbd0f335c7d_30 e = .unmet ↔ gap check_adbd0f335c7d_30 e :=
  gap_iff check_adbd0f335c7d_30 e
example : tests check_adbd0f335c7d_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第二十七条（节选）　低质低效天然林改造应当遵守法律法规、相关政策和技术规程规定，
规定要求核对
-/
def check_dc6d3b0dbf17_27 : Rule := ⟨.provisions, "低质低效天然林改造", "遵守", "法律法规、相关政策和技术规程规定", []⟩
theorem rule_dc6d3b0dbf17_27 (e : Evidence) :
    review check_dc6d3b0dbf17_27 e = .unmet ↔ gap check_dc6d3b0dbf17_27 e :=
  gap_iff check_dc6d3b0dbf17_27 e
example : tests check_dc6d3b0dbf17_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第四条（节选）　湿地公园全部纳入生态红线保护范围，湿地公园保护应当坚持全面保护、生态优先、科学修复、合理利用、持续发展的原则。
并列原则核对
-/
def check_e0fcf0415bfe_4 : Rule := ⟨.principles, "湿地公园全部纳入生态红线保护范围，湿地公园保护", "坚持", "全面保护", ["生态优先", "科学修复", "合理利用", "持续发展"]⟩
theorem rule_e0fcf0415bfe_4 (e : Evidence) :
    review check_e0fcf0415bfe_4 e = .unmet ↔ gap check_e0fcf0415bfe_4 e :=
  gap_iff check_e0fcf0415bfe_4 e
example : tests check_e0fcf0415bfe_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第十三条（节选）　湿地公园范围内的建设项目应当符合湿地公园各项规划，
规划方案核对
-/
def check_e0fcf0415bfe_13 : Rule := ⟨.planning, "湿地公园范围内的建设项目", "符合", "湿地公园各项规划", []⟩
theorem rule_e0fcf0415bfe_13 (e : Evidence) :
    review check_e0fcf0415bfe_13 e = .unmet ↔ gap check_e0fcf0415bfe_13 e :=
  gap_iff check_e0fcf0415bfe_13 e
example : tests check_e0fcf0415bfe_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第九条（节选）　在本市行政区域内生产和销售的电动自行车应当符合国家安全技术标准。
标准规范核对
-/
def check_1ccf96265737_9 : Rule := ⟨.technical, "在本市行政区域内生产和销售的电动自行车", "符合", "国家安全技术标准", []⟩
theorem rule_1ccf96265737_9 (e : Evidence) :
    review check_1ccf96265737_9 e = .unmet ↔ gap check_1ccf96265737_9 e :=
  gap_iff check_1ccf96265737_9 e
example : tests check_1ccf96265737_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三条（节选）　神头泉域水资源保护应当遵循统一规划、全面保护、节水优先、合理开发、可持续利用的原则。
并列原则核对
-/
def check_06ea2ab4fc2d_3 : Rule := ⟨.principles, "神头泉域水资源保护", "遵循", "统一规划", ["全面保护", "节水优先", "合理开发", "可持续利用"]⟩
theorem rule_06ea2ab4fc2d_3 (e : Evidence) :
    review check_06ea2ab4fc2d_3 e = .unmet ↔ gap check_06ea2ab4fc2d_3 e :=
  gap_iff check_06ea2ab4fc2d_3 e
example : tests check_06ea2ab4fc2d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第十七条（节选）　神头泉域范围内农业灌溉用水应当符合国家相关水质标准。
标准规范核对
-/
def check_06ea2ab4fc2d_17 : Rule := ⟨.technical, "神头泉域范围内农业灌溉用水", "符合", "国家相关水质标准", []⟩
theorem rule_06ea2ab4fc2d_17 (e : Evidence) :
    review check_06ea2ab4fc2d_17 e = .unmet ↔ gap check_06ea2ab4fc2d_17 e :=
  gap_iff check_06ea2ab4fc2d_17 e
example : tests check_06ea2ab4fc2d_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第三十三条（节选）　在神头泉域范围内对水资源进行开发利用的产业项目，应当遵守有关法律法规的规定，
规定要求核对
-/
def check_06ea2ab4fc2d_33 : Rule := ⟨.provisions, "在神头泉域范围内对水资源进行开发利用的产业项目，", "遵守", "有关法律法规的规定", []⟩
theorem rule_06ea2ab4fc2d_33 (e : Evidence) :
    review check_06ea2ab4fc2d_33 e = .unmet ↔ gap check_06ea2ab4fc2d_33 e :=
  gap_iff check_06ea2ab4fc2d_33 e
example : tests check_06ea2ab4fc2d_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第三条（节选）　长城及古堡保护应当坚持科学规划、原状保护、合理利用、属地管理的原则，
并列原则核对
-/
def check_daef48505913_3 : Rule := ⟨.principles, "长城及古堡保护", "坚持", "科学规划", ["原状保护", "合理利用", "属地管理"]⟩
theorem rule_daef48505913_3 (e : Evidence) :
    review check_daef48505913_3 e = .unmet ↔ gap check_daef48505913_3 e :=
  gap_iff check_daef48505913_3 e
example : tests check_daef48505913_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第十八条（节选）　开采地下水作为饮用水水源的，应当遵守国家和省有关地下水保护和开采的规定，
规定要求核对
-/
def check_98f323d8612d_18 : Rule := ⟨.provisions, "开采地下水作为饮用水水源的，", "遵守", "国家和省有关地下水保护和开采的规定", []⟩
theorem rule_98f323d8612d_18 (e : Evidence) :
    review check_98f323d8612d_18 e = .unmet ↔ gap check_98f323d8612d_18 e :=
  gap_iff check_98f323d8612d_18 e
example : tests check_98f323d8612d_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
