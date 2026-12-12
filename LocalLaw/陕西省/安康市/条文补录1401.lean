import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第四条（节选）　化龙山保护区的保护和管理应当坚持全面规划、严格保护、科学管理、合理利用、持续发展的原则，
并列原则核对
-/
def check_bc198767c740_4 : Rule := ⟨.principles, "化龙山保护区的保护和管理", "坚持", "全面规划", ["严格保护", "科学管理", "合理利用", "持续发展"]⟩
theorem rule_bc198767c740_4 (e : Evidence) :
    review check_bc198767c740_4 e = .unmet ↔ gap check_bc198767c740_4 e :=
  gap_iff check_bc198767c740_4 e
example : tests check_bc198767c740_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第二十六条（节选）　在化龙山保护区内的单位、村（居）民和经批准进入化龙山保护区的人员，应当遵守化龙山保护区的各项管理制度，
规定要求核对
-/
def check_bc198767c740_26 : Rule := ⟨.provisions, "在化龙山保护区内的单位、村（居）民和经批准进入化龙山保护区的人员，", "遵守", "化龙山保护区的各项管理制度", []⟩
theorem rule_bc198767c740_26 (e : Evidence) :
    review check_bc198767c740_26 e = .unmet ↔ gap check_bc198767c740_26 e :=
  gap_iff check_bc198767c740_26 e
example : tests check_bc198767c740_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十七条（节选）　历史文化街区保护规划应当符合国土空间规划，
规划方案核对
-/
def check_32044757cabb_17 : Rule := ⟨.planning, "历史文化街区保护规划", "符合", "国土空间规划", []⟩
theorem rule_32044757cabb_17 (e : Evidence) :
    review check_32044757cabb_17 e = .unmet ↔ gap check_32044757cabb_17 e :=
  gap_iff check_32044757cabb_17 e
example : tests check_32044757cabb_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第十九条（节选）　在历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物的，应当符合保护规划确定的建设控制要求，
规定要求核对
-/
def check_32044757cabb_19 : Rule := ⟨.provisions, "在历史文化街区建设控制地带内新建、扩建、改建建筑物、构筑物的，", "符合", "保护规划确定的建设控制要求", []⟩
theorem rule_32044757cabb_19 (e : Evidence) :
    review check_32044757cabb_19 e = .unmet ↔ gap check_32044757cabb_19 e :=
  gap_iff check_32044757cabb_19 e
example : tests check_32044757cabb_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十三条（节选）　历史文化街区保护范围内的基础设施和公共服务设施配置应当符合国家、本省有关标准、规范。
规定要求核对
-/
def check_32044757cabb_23 : Rule := ⟨.provisions, "历史文化街区保护范围内的基础设施和公共服务设施配置", "符合", "国家、本省有关标准、规范", []⟩
theorem rule_32044757cabb_23 (e : Evidence) :
    review check_32044757cabb_23 e = .unmet ↔ gap check_32044757cabb_23 e :=
  gap_iff check_32044757cabb_23 e
example : tests check_32044757cabb_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf
原文节选
第二十五条（节选）　传承、利用历史文化街区应当符合保护规划，
规划方案核对
-/
def check_32044757cabb_25 : Rule := ⟨.planning, "传承、利用历史文化街区", "符合", "保护规划", []⟩
theorem rule_32044757cabb_25 (e : Evidence) :
    review check_32044757cabb_25 e = .unmet ↔ gap check_32044757cabb_25 e :=
  gap_iff check_32044757cabb_25 e
example : tests check_32044757cabb_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三条（节选）　城市排水与污水处理工作应当遵循尊重自然、统筹规划、配套建设、保障安全、综合利用、因地制宜的原则。
并列原则核对
-/
def check_9aef9bf942a0_3 : Rule := ⟨.principles, "城市排水与污水处理工作", "遵循", "尊重自然", ["统筹规划", "配套建设", "保障安全", "综合利用", "因地制宜"]⟩
theorem rule_9aef9bf942a0_3 (e : Evidence) :
    review check_9aef9bf942a0_3 e = .unmet ↔ gap check_9aef9bf942a0_3 e :=
  gap_iff check_9aef9bf942a0_3 e
example : tests check_9aef9bf942a0_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十二条（节选）　编制养老服务设施布局专项规划，应当坚持城乡统筹、就近便利、相对集中、医养康养结合的原则，
并列原则核对
-/
def check_7b9186209e1a_12 : Rule := ⟨.principles, "编制养老服务设施布局专项规划，", "坚持", "城乡统筹", ["就近便利", "相对集中", "医养康养结合"]⟩
theorem rule_7b9186209e1a_12 (e : Evidence) :
    review check_7b9186209e1a_12 e = .unmet ↔ gap check_7b9186209e1a_12 e :=
  gap_iff check_7b9186209e1a_12 e
example : tests check_7b9186209e1a_12 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第四条（节选）　设置户外广告设施和牌匾标识，应当遵循科学规划、合理布局、安全美观、环保节能的原则，
并列原则核对
-/
def check_551502af1f56_4 : Rule := ⟨.principles, "设置户外广告设施和牌匾标识，", "遵循", "科学规划", ["合理布局", "安全美观", "环保节能"]⟩
theorem rule_551502af1f56_4 (e : Evidence) :
    review check_551502af1f56_4 e = .unmet ↔ gap check_551502af1f56_4 e :=
  gap_iff check_551502af1f56_4 e
example : tests check_551502af1f56_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安康市户外广告设施和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a
原文节选
第七条（节选）　设置户外广告设施，应当符合户外广告设施设置规划规定的设置条件和要求。
规定要求核对
-/
def check_551502af1f56_7 : Rule := ⟨.provisions, "设置户外广告设施，", "符合", "户外广告设施设置规划规定的设置条件和要求", []⟩
theorem rule_551502af1f56_7 (e : Evidence) :
    review check_551502af1f56_7 e = .unmet ↔ gap check_551502af1f56_7 e :=
  gap_iff check_551502af1f56_7 e
example : tests check_551502af1f56_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第二十五条（节选）　实行市场调节价的，停车场经营者应当遵循公平、合法和诚实信用的原则，
并列原则核对
-/
def check_70263bde4585_25 : Rule := ⟨.principles, "实行市场调节价的，停车场经营者", "遵循", "公平", ["合法和诚实信用"]⟩
theorem rule_70263bde4585_25 (e : Evidence) :
    review check_70263bde4585_25 e = .unmet ↔ gap check_70263bde4585_25 e :=
  gap_iff check_70263bde4585_25 e
example : tests check_70263bde4585_25 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第四条（节选）　汉江流域江河湖库水质应当符合水功能区划划定的水质标准，
标准规范核对
-/
def check_cd8b0bce80e4_4 : Rule := ⟨.technical, "汉江流域江河湖库水质", "符合", "水功能区划划定的水质标准", []⟩
theorem rule_cd8b0bce80e4_4 (e : Evidence) :
    review check_cd8b0bce80e4_4 e = .unmet ↔ gap check_cd8b0bce80e4_4 e :=
  gap_iff check_cd8b0bce80e4_4 e
example : tests check_cd8b0bce80e4_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第四条（节选）　生态旅游应当坚持保护优先、合理利用、突出特色的原则，
并列原则核对
-/
def check_4bfbf97d6eb8_4 : Rule := ⟨.principles, "生态旅游", "坚持", "保护优先", ["合理利用", "突出特色"]⟩
theorem rule_4bfbf97d6eb8_4 (e : Evidence) :
    review check_4bfbf97d6eb8_4 e = .unmet ↔ gap check_4bfbf97d6eb8_4 e :=
  gap_iff check_4bfbf97d6eb8_4 e
example : tests check_4bfbf97d6eb8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安康市硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3
原文节选
第三条（节选）　硒资源的保护、利用与管理应当坚持统一规划、保护优先、合理利用、科学管理、可持续发展的原则。
并列原则核对
-/
def check_cb192b0190a6_3 : Rule := ⟨.principles, "硒资源的保护、利用与管理", "坚持", "统一规划", ["保护优先", "合理利用", "科学管理", "可持续发展"]⟩
theorem rule_cb192b0190a6_3 (e : Evidence) :
    review check_cb192b0190a6_3 e = .unmet ↔ gap check_cb192b0190a6_3 e :=
  gap_iff check_cb192b0190a6_3 e
example : tests check_cb192b0190a6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《安康市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c
原文节选
第十九条（节选）　其管理、保护、修复、借用、复制、拓印等应当遵守法律法规的规定和相关技术规范。
标准规范核对
-/
def check_279066df337a_19 : Rule := ⟨.technical, "其管理、保护、修复、借用、复制、拓印等", "遵守", "法律法规的规定和相关技术规范", []⟩
theorem rule_279066df337a_19 (e : Evidence) :
    review check_279066df337a_19 e = .unmet ↔ gap check_279066df337a_19 e :=
  gap_iff check_279066df337a_19 e
example : tests check_279066df337a_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
