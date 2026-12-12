import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第二十一条（节选）　传统村落保护范围内传统建筑的维护和修缮应当遵循真实性、完整性、最小干预、修旧如故的原则。
并列原则核对
-/
def check_820066c043cf_21 : Rule := ⟨.principles, "传统村落保护范围内传统建筑的维护和修缮", "遵循", "真实性", ["完整性", "最小干预", "修旧如故"]⟩
theorem rule_820066c043cf_21 (e : Evidence) :
    review check_820066c043cf_21 e = .unmet ↔ gap check_820066c043cf_21 e :=
  gap_iff check_820066c043cf_21 e
example : tests check_820066c043cf_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第三条（节选）　停车管理和服务应当遵循政府主导、统筹规划、社会共治、高效便民的原则。
并列原则核对
-/
def check_b1f0c753829c_3 : Rule := ⟨.principles, "停车管理和服务", "遵循", "政府主导", ["统筹规划", "社会共治", "高效便民"]⟩
theorem rule_b1f0c753829c_3 (e : Evidence) :
    review check_b1f0c753829c_3 e = .unmet ↔ gap check_b1f0c753829c_3 e :=
  gap_iff check_b1f0c753829c_3 e
example : tests check_b1f0c753829c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第三条（节选）　刘公岛的保护应当遵循科学规划、严格管理、合理利用、绿色发展的原则，
并列原则核对
-/
def check_c4c35e0d212c_3 : Rule := ⟨.principles, "刘公岛的保护", "遵循", "科学规划", ["严格管理", "合理利用", "绿色发展"]⟩
theorem rule_c4c35e0d212c_3 (e : Evidence) :
    review check_c4c35e0d212c_3 e = .unmet ↔ gap check_c4c35e0d212c_3 e :=
  gap_iff check_c4c35e0d212c_3 e
example : tests check_c4c35e0d212c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第十三条（节选）　新建、改建、扩建城乡供水工程应当符合城乡供水规划，
规划方案核对
-/
def check_0aad0ee87cbc_13 : Rule := ⟨.planning, "新建、改建、扩建城乡供水工程", "符合", "城乡供水规划", []⟩
theorem rule_0aad0ee87cbc_13 (e : Evidence) :
    review check_0aad0ee87cbc_13 e = .unmet ↔ gap check_0aad0ee87cbc_13 e :=
  gap_iff check_0aad0ee87cbc_13 e
example : tests check_0aad0ee87cbc_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二十七条（节选）　城乡供水水源水、出厂水、末梢水和自建设施供水以及二次供水的水质应当符合国家、省有关标准的规定。
规定要求核对
-/
def check_0aad0ee87cbc_27 : Rule := ⟨.provisions, "城乡供水水源水、出厂水、末梢水和自建设施供水以及二次供水的水质", "符合", "国家、省有关标准的规定", []⟩
theorem rule_0aad0ee87cbc_27 (e : Evidence) :
    review check_0aad0ee87cbc_27 e = .unmet ↔ gap check_0aad0ee87cbc_27 e :=
  gap_iff check_0aad0ee87cbc_27 e
example : tests check_0aad0ee87cbc_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第四条（节选）　城市风貌保护应当遵循科学规划、严格保护、合理利用、永续发展的原则，
并列原则核对
-/
def check_aa6d0d64f364_4 : Rule := ⟨.principles, "城市风貌保护", "遵循", "科学规划", ["严格保护", "合理利用", "永续发展"]⟩
theorem rule_aa6d0d64f364_4 (e : Evidence) :
    review check_aa6d0d64f364_4 e = .unmet ↔ gap check_aa6d0d64f364_4 e :=
  gap_iff check_aa6d0d64f364_4 e
example : tests check_aa6d0d64f364_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十五条（节选）　新建、改建、扩建住宅小区应当符合国家无障碍设施工程建设标准。
标准规范核对
-/
def check_f9d788f9021c_15 : Rule := ⟨.technical, "新建、改建、扩建住宅小区", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_f9d788f9021c_15 (e : Evidence) :
    review check_f9d788f9021c_15 e = .unmet ↔ gap check_f9d788f9021c_15 e :=
  gap_iff check_f9d788f9021c_15 e
example : tests check_f9d788f9021c_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第三条（节选）　山体保护应当坚持生态优先、科学规划、防治结合、合理利用的原则。
并列原则核对
-/
def check_59c3e7be575d_3 : Rule := ⟨.principles, "山体保护", "坚持", "生态优先", ["科学规划", "防治结合", "合理利用"]⟩
theorem rule_59c3e7be575d_3 (e : Evidence) :
    review check_59c3e7be575d_3 e = .unmet ↔ gap check_59c3e7be575d_3 e :=
  gap_iff check_59c3e7be575d_3 e
example : tests check_59c3e7be575d_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第二十三条（节选）　山体的开发利用应当坚持合法、有序、环保、适度的原则，
并列原则核对
-/
def check_59c3e7be575d_23 : Rule := ⟨.principles, "山体的开发利用", "坚持", "合法", ["有序", "环保", "适度"]⟩
theorem rule_59c3e7be575d_23 (e : Evidence) :
    review check_59c3e7be575d_23 e = .unmet ↔ gap check_59c3e7be575d_23 e :=
  gap_iff check_59c3e7be575d_23 e
example : tests check_59c3e7be575d_23 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第十九条（节选）　储存、装卸、运输气瓶应当符合安全技术规范和标准。
标准规范核对
-/
def check_1dd54055c470_19 : Rule := ⟨.technical, "储存、装卸、运输气瓶", "符合", "安全技术规范和标准", []⟩
theorem rule_1dd54055c470_19 (e : Evidence) :
    review check_1dd54055c470_19 e = .unmet ↔ gap check_1dd54055c470_19 e :=
  gap_iff check_1dd54055c470_19 e
example : tests check_1dd54055c470_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第四条（节选）　海岸带的保护、利用与管理应当遵循科学规划、海陆统筹、保护优先、永续发展、严格管理的原则。
并列原则核对
-/
def check_329ec2c4b1d8_4 : Rule := ⟨.principles, "海岸带的保护、利用与管理", "遵循", "科学规划", ["海陆统筹", "保护优先", "永续发展", "严格管理"]⟩
theorem rule_329ec2c4b1d8_4 (e : Evidence) :
    review check_329ec2c4b1d8_4 e = .unmet ↔ gap check_329ec2c4b1d8_4 e :=
  gap_iff check_329ec2c4b1d8_4 e
example : tests check_329ec2c4b1d8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第三条（节选）　海洋牧场的发展应当遵循科学规划、生态优先、合理利用和安全有序的原则。
并列原则核对
-/
def check_d5cae19aab85_3 : Rule := ⟨.principles, "海洋牧场的发展", "遵循", "科学规划", ["生态优先", "合理利用和安全有序"]⟩
theorem rule_d5cae19aab85_3 (e : Evidence) :
    review check_d5cae19aab85_3 e = .unmet ↔ gap check_d5cae19aab85_3 e :=
  gap_iff check_d5cae19aab85_3 e
example : tests check_d5cae19aab85_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第四条（节选）　温泉资源保护和开发利用应当坚持统一规划、保护优先、合理开发、综合利用的原则。
并列原则核对
-/
def check_5aebaae81f5b_4 : Rule := ⟨.principles, "温泉资源保护和开发利用", "坚持", "统一规划", ["保护优先", "合理开发", "综合利用"]⟩
theorem rule_5aebaae81f5b_4 (e : Evidence) :
    review check_5aebaae81f5b_4 e = .unmet ↔ gap check_5aebaae81f5b_4 e :=
  gap_iff check_5aebaae81f5b_4 e
example : tests check_5aebaae81f5b_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第十条（节选）　温泉资源保护利用规划应当符合国土空间总体规划、矿产资源规划，
规划方案核对
-/
def check_5aebaae81f5b_10 : Rule := ⟨.planning, "温泉资源保护利用规划", "符合", "国土空间总体规划、矿产资源规划", []⟩
theorem rule_5aebaae81f5b_10 (e : Evidence) :
    review check_5aebaae81f5b_10 e = .unmet ↔ gap check_5aebaae81f5b_10 e :=
  gap_iff check_5aebaae81f5b_10 e
example : tests check_5aebaae81f5b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第十一条（节选）　温泉资源的开发利用和管理等活动，应当符合温泉资源保护利用规划的要求。
规划方案核对
-/
def check_5aebaae81f5b_11 : Rule := ⟨.planning, "温泉资源的开发利用和管理等活动，", "符合", "温泉资源保护利用规划的要求", []⟩
theorem rule_5aebaae81f5b_11 (e : Evidence) :
    review check_5aebaae81f5b_11 e = .unmet ↔ gap check_5aebaae81f5b_11 e :=
  gap_iff check_5aebaae81f5b_11 e
example : tests check_5aebaae81f5b_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第十三条（节选）　勘查、开采温泉资源，应当遵守有关生态环境保护、安全生产等法律、法规的规定，
规定要求核对
-/
def check_5aebaae81f5b_13 : Rule := ⟨.provisions, "勘查、开采温泉资源，", "遵守", "有关生态环境保护、安全生产等法律、法规的规定", []⟩
theorem rule_5aebaae81f5b_13 (e : Evidence) :
    review check_5aebaae81f5b_13 e = .unmet ↔ gap check_5aebaae81f5b_13 e :=
  gap_iff check_5aebaae81f5b_13 e
example : tests check_5aebaae81f5b_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第十五条（节选）　城市应急避难场所规划应当符合安全可靠、交通便利、就近避难、平灾结合的要求，
规定要求核对
-/
def check_a351da003a05_15 : Rule := ⟨.provisions, "城市应急避难场所规划", "符合", "安全可靠、交通便利、就近避难、平灾结合的要求", []⟩
theorem rule_a351da003a05_15 (e : Evidence) :
    review check_a351da003a05_15 e = .unmet ↔ gap check_a351da003a05_15 e :=
  gap_iff check_a351da003a05_15 e
example : tests check_a351da003a05_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十条（节选）　城市建设应当遵循生态环保、绿色节能、节约集约、综合开发、配套建设的原则，
并列原则核对
-/
def check_a351da003a05_30 : Rule := ⟨.principles, "城市建设", "遵循", "生态环保", ["绿色节能", "节约集约", "综合开发", "配套建设"]⟩
theorem rule_a351da003a05_30 (e : Evidence) :
    review check_a351da003a05_30 e = .unmet ↔ gap check_a351da003a05_30 e :=
  gap_iff check_a351da003a05_30 e
example : tests check_a351da003a05_30 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第四十五条（节选）　新建、改建、扩建的道路、公共建筑、公共交通设施、居民小区、居住建筑，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_a351da003a05_45 : Rule := ⟨.technical, "新建、改建、扩建的道路、公共建筑、公共交通设施、居民小区、居住建筑，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_a351da003a05_45 (e : Evidence) :
    review check_a351da003a05_45 e = .unmet ↔ gap check_a351da003a05_45 e :=
  gap_iff check_a351da003a05_45 e
example : tests check_a351da003a05_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第四条（节选）　饮用水水源地保护应当遵循科学规划、综合治理、防治结合、确保安全的原则。
并列原则核对
-/
def check_ccbaa8488601_4 : Rule := ⟨.principles, "饮用水水源地保护", "遵循", "科学规划", ["综合治理", "防治结合", "确保安全"]⟩
theorem rule_ccbaa8488601_4 (e : Evidence) :
    review check_ccbaa8488601_4 e = .unmet ↔ gap check_ccbaa8488601_4 e :=
  gap_iff check_ccbaa8488601_4 e
example : tests check_ccbaa8488601_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
