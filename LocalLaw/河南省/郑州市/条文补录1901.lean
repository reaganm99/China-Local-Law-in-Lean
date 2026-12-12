import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第九条（节选）　鼓励单位和个人通过开展研究、捐赠资金、捐献文物、志愿服务等方式，依法参与郑州商代都城遗址保护工作。
政策表述与事项
-/
def check_842378fc4b13_9 : Rule := ⟨"", [.encourage], .none, "单位和个人通过开展研究、捐赠资金、捐献文物、志愿服务等方式，依法参与郑州商代都城遗址保护工作"⟩
theorem rule_842378fc4b13_9 (e : Evidence) (cs : List Claim) :
    review check_842378fc4b13_9 e cs = .matchesText ↔ applies check_842378fc4b13_9 e cs :=
  matches_iff check_842378fc4b13_9 e cs
example : tests check_842378fc4b13_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第二十三条（节选）　鼓励利用郑州商代都城遗址文物资源开展多种形式的文化传承、教育、研学等活动，增强公众对郑州商代都城遗址的认识和了解，提升郑州商都文化的传播力、影响力。
政策表述与事项
-/
def check_842378fc4b13_23 : Rule := ⟨"", [.encourage], .none, "利用郑州商代都城遗址文物资源开展多种形式的文化传承、教育、研学等活动，增强公众对郑州商代都城遗址的认识和了解，提升郑州商都文化的传播力、影响力"⟩
theorem rule_842378fc4b13_23 (e : Evidence) (cs : List Claim) :
    review check_842378fc4b13_23 e cs = .matchesText ↔ applies check_842378fc4b13_23 e cs :=
  matches_iff check_842378fc4b13_23 e cs
example : tests check_842378fc4b13_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第二十五条（节选）　鼓励开展与郑州商都文化相关的文艺创作、文化创意等活动，开发文化创意产品及衍生产品，打造郑州商都特色文化标识，推进郑州商代都城遗址文物资源的活化利用。
政策表述与事项
-/
def check_842378fc4b13_25 : Rule := ⟨"", [.encourage], .none, "开展与郑州商都文化相关的文艺创作、文化创意等活动，开发文化创意产品及衍生产品，打造郑州商都特色文化标识，推进郑州商代都城遗址文物资源的活化利用"⟩
theorem rule_842378fc4b13_25 (e : Evidence) (cs : List Claim) :
    review check_842378fc4b13_25 e cs = .matchesText ↔ applies check_842378fc4b13_25 e cs :=
  matches_iff check_842378fc4b13_25 e cs
example : tests check_842378fc4b13_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第二十六条（节选）　鼓励以郑州商都为主题，打造特色文旅项目、设计特色旅游路线、开发特色文旅产品，推动文旅深度融合。
政策表述与事项
-/
def check_842378fc4b13_26 : Rule := ⟨"", [.encourage], .none, "以郑州商都为主题，打造特色文旅项目、设计特色旅游路线、开发特色文旅产品，推动文旅深度融合"⟩
theorem rule_842378fc4b13_26 (e : Evidence) (cs : List Claim) :
    review check_842378fc4b13_26 e cs = .matchesText ↔ applies check_842378fc4b13_26 e cs :=
  matches_iff check_842378fc4b13_26 e cs
example : tests check_842378fc4b13_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第十五条（节选）　支持医疗机构开展中医特色康复服务，促进中医技术与康复医学融合，提升中医特色康复服务能力和水平。
政策表述与事项
-/
def check_43a6e3d02a74_15 : Rule := ⟨"", [.support], .none, "医疗机构开展中医特色康复服务，促进中医技术与康复医学融合，提升中医特色康复服务能力和水平"⟩
theorem rule_43a6e3d02a74_15 (e : Evidence) (cs : List Claim) :
    review check_43a6e3d02a74_15 e cs = .matchesText ↔ applies check_43a6e3d02a74_15 e cs :=
  matches_iff check_43a6e3d02a74_15 e cs
example : tests check_43a6e3d02a74_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第二十四条（节选）　支持医疗机构或者具有相应资质的单位运用互联网等现代信息技术，建立智慧共享中药房，提供中药调剂、包装、代煎、配送等服务。
政策表述与事项
-/
def check_43a6e3d02a74_24 : Rule := ⟨"", [.support], .none, "医疗机构或者具有相应资质的单位运用互联网等现代信息技术，建立智慧共享中药房，提供中药调剂、包装、代煎、配送等服务"⟩
theorem rule_43a6e3d02a74_24 (e : Evidence) (cs : List Claim) :
    review check_43a6e3d02a74_24 e cs = .matchesText ↔ applies check_43a6e3d02a74_24 e cs :=
  matches_iff check_43a6e3d02a74_24 e cs
example : tests check_43a6e3d02a74_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第三十一条（节选）　鼓励职业院校开设中医药专业课程，建设中医药实践教学基地，培养中医药技能人才。
政策表述与事项
-/
def check_43a6e3d02a74_31 : Rule := ⟨"", [.encourage], .none, "职业院校开设中医药专业课程，建设中医药实践教学基地，培养中医药技能人才"⟩
theorem rule_43a6e3d02a74_31 (e : Evidence) (cs : List Claim) :
    review check_43a6e3d02a74_31 e cs = .matchesText ↔ applies check_43a6e3d02a74_31 e cs :=
  matches_iff check_43a6e3d02a74_31 e cs
example : tests check_43a6e3d02a74_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十三条（节选）　支持有实力的会展企业境外办展，加大对外宣传推广力度，提升本市会展业的国际影响力。
政策表述与事项
-/
def check_a8758115b564_13 : Rule := ⟨"", [.support], .none, "有实力的会展企业境外办展，加大对外宣传推广力度，提升本市会展业的国际影响力"⟩
theorem rule_a8758115b564_13 (e : Evidence) (cs : List Claim) :
    review check_a8758115b564_13 e cs = .matchesText ↔ applies check_a8758115b564_13 e cs :=
  matches_iff check_a8758115b564_13 e cs
example : tests check_a8758115b564_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十六条（节选）　支持引进符合本市需求的高层次、紧缺会展业人才，根据规定在住房、子女就学等方面给予保障。
政策表述与事项
-/
def check_a8758115b564_16 : Rule := ⟨"", [.support], .none, "引进符合本市需求的高层次、紧缺会展业人才，根据规定在住房、子女就学等方面给予保障"⟩
theorem rule_a8758115b564_16 (e : Evidence) (cs : List Claim) :
    review check_a8758115b564_16 e cs = .matchesText ↔ applies check_a8758115b564_16 e cs :=
  matches_iff check_a8758115b564_16 e cs
example : tests check_a8758115b564_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十七条（节选）　鼓励会展业态创新和模式创新，推动传统会展项目数字化转型升级。
政策表述与事项
-/
def check_a8758115b564_17 : Rule := ⟨"", [.encourage], .none, "会展业态创新和模式创新，推动传统会展项目数字化转型升级"⟩
theorem rule_a8758115b564_17 (e : Evidence) (cs : List Claim) :
    review check_a8758115b564_17 e cs = .matchesText ↔ applies check_a8758115b564_17 e cs :=
  matches_iff check_a8758115b564_17 e cs
example : tests check_a8758115b564_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市双槐树遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919b9aae062675
原文节选
第八条（节选）　鼓励单位和个人通过开展研究、捐赠资金、捐献文物、投资建设、志愿服务等方式，依法参与双槐树遗址保护工作。
政策表述与事项
-/
def check_999762774db8_8 : Rule := ⟨"", [.encourage], .none, "单位和个人通过开展研究、捐赠资金、捐献文物、投资建设、志愿服务等方式，依法参与双槐树遗址保护工作"⟩
theorem rule_999762774db8_8 (e : Evidence) (cs : List Claim) :
    review check_999762774db8_8 e cs = .matchesText ↔ applies check_999762774db8_8 e cs :=
  matches_iff check_999762774db8_8 e cs
example : tests check_999762774db8_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第六条（节选）　鼓励、支持对古树名木及古树后备资源保护的科学研究，推广应用科研成果，普及保护知识，提高保护和管理水平。
政策表述与事项
-/
def check_c7ab1e3d7b23_6 : Rule := ⟨"", [.encourage, .support], .none, "对古树名木及古树后备资源保护的科学研究，推广应用科研成果，普及保护知识，提高保护和管理水平"⟩
theorem rule_c7ab1e3d7b23_6 (e : Evidence) (cs : List Claim) :
    review check_c7ab1e3d7b23_6 e cs = .matchesText ↔ applies check_c7ab1e3d7b23_6 e cs :=
  matches_iff check_c7ab1e3d7b23_6 e cs
example : tests check_c7ab1e3d7b23_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第七条（节选）　鼓励和支持城市供水的科学研究和技术开发，引进和推广先进技术和设备，提高城市供水的现代化水平。
政策表述与事项
-/
def check_9ce0e58db64b_7 : Rule := ⟨"", [.encourage, .support], .none, "城市供水的科学研究和技术开发，引进和推广先进技术和设备，提高城市供水的现代化水平"⟩
theorem rule_9ce0e58db64b_7 (e : Evidence) (cs : List Claim) :
    review check_9ce0e58db64b_7 e cs = .matchesText ↔ applies check_9ce0e58db64b_7 e cs :=
  matches_iff check_9ce0e58db64b_7 e cs
example : tests check_9ce0e58db64b_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第八条（节选）　鼓励城市公共供水管网向周边地区延伸，逐步实现城乡供水一体化、区域供水一体化。
政策表述与事项
-/
def check_9ce0e58db64b_8 : Rule := ⟨"", [.encourage], .none, "城市公共供水管网向周边地区延伸，逐步实现城乡供水一体化、区域供水一体化"⟩
theorem rule_9ce0e58db64b_8 (e : Evidence) (cs : List Claim) :
    review check_9ce0e58db64b_8 e cs = .matchesText ↔ applies check_9ce0e58db64b_8 e cs :=
  matches_iff check_9ce0e58db64b_8 e cs
example : tests check_9ce0e58db64b_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第七条（节选）　鼓励、支持市容和环境卫生的科学技术研究，推广、运用先进技术，提高城市市容和环境卫生水平。
政策表述与事项
-/
def check_6c397e3ba8c3_7 : Rule := ⟨"", [.encourage, .support], .none, "市容和环境卫生的科学技术研究，推广、运用先进技术，提高城市市容和环境卫生水平"⟩
theorem rule_6c397e3ba8c3_7 (e : Evidence) (cs : List Claim) :
    review check_6c397e3ba8c3_7 e cs = .matchesText ↔ applies check_6c397e3ba8c3_7 e cs :=
  matches_iff check_6c397e3ba8c3_7 e cs
example : tests check_6c397e3ba8c3_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第十七条（节选）　鼓励具备规划设计、改造施工、物业管理、后期运营等能力的市场主体，作为实施主体依法参与城市更新活动。
政策表述与事项
-/
def check_acfc08276f16_17 : Rule := ⟨"", [.encourage], .none, "具备规划设计、改造施工、物业管理、后期运营等能力的市场主体，作为实施主体依法参与城市更新活动"⟩
theorem rule_acfc08276f16_17 (e : Evidence) (cs : List Claim) :
    review check_acfc08276f16_17 e cs = .matchesText ↔ applies check_acfc08276f16_17 e cs :=
  matches_iff check_acfc08276f16_17 e cs
example : tests check_acfc08276f16_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十七条（节选）　支持社会资本参与城市更新项目，畅通资本参与渠道，依法保障其合法权益。
政策表述与事项
-/
def check_acfc08276f16_27 : Rule := ⟨"", [.support], .none, "社会资本参与城市更新项目，畅通资本参与渠道，依法保障其合法权益"⟩
theorem rule_acfc08276f16_27 (e : Evidence) (cs : List Claim) :
    review check_acfc08276f16_27 e cs = .matchesText ↔ applies check_acfc08276f16_27 e cs :=
  matches_iff check_acfc08276f16_27 e cs
example : tests check_acfc08276f16_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三十六条（节选）　鼓励发展小排量、低能耗和新能源车与清洁能源车，加快新能源车与清洁能源车的配套设施建设。
政策表述与事项
-/
def check_9879d3c21ec6_36 : Rule := ⟨"", [.encourage], .none, "发展小排量、低能耗和新能源车与清洁能源车，加快新能源车与清洁能源车的配套设施建设"⟩
theorem rule_9879d3c21ec6_36 (e : Evidence) (cs : List Claim) :
    review check_9879d3c21ec6_36 e cs = .matchesText ↔ applies check_9879d3c21ec6_36 e cs :=
  matches_iff check_9879d3c21ec6_36 e cs
example : tests check_9879d3c21ec6_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十七条（节选）　鼓励和支持建设家风馆、家风文化广场、家风文化廊道等家风家教场所，开展家风家教宣传教育和实践活动。
政策表述与事项
-/
def check_b447e5185fd3_17 : Rule := ⟨"", [.encourage, .support], .none, "建设家风馆、家风文化广场、家风文化廊道等家风家教场所，开展家风家教宣传教育和实践活动"⟩
theorem rule_b447e5185fd3_17 (e : Evidence) (cs : List Claim) :
    review check_b447e5185fd3_17 e cs = .matchesText ↔ applies check_b447e5185fd3_17 e cs :=
  matches_iff check_b447e5185fd3_17 e cs
example : tests check_b447e5185fd3_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第十七条（节选）　鼓励运用房屋安全动态监测新技术、新设备，开展房屋安全动态监测预警和防范治理。
政策表述与事项
-/
def check_46296775661d_17 : Rule := ⟨"", [.encourage], .none, "运用房屋安全动态监测新技术、新设备，开展房屋安全动态监测预警和防范治理"⟩
theorem rule_46296775661d_17 (e : Evidence) (cs : List Claim) :
    review check_46296775661d_17 e cs = .matchesText ↔ applies check_46296775661d_17 e cs :=
  matches_iff check_46296775661d_17 e cs
example : tests check_46296775661d_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十二条（节选）　倡导学习急救知识。
政策表述与事项
-/
def check_e743afd45c70_22 : Rule := ⟨"", [.advocate], .none, "学习急救知识"⟩
theorem rule_e743afd45c70_22 (e : Evidence) (cs : List Claim) :
    review check_e743afd45c70_22 e cs = .matchesText ↔ applies check_e743afd45c70_22 e cs :=
  matches_iff check_e743afd45c70_22 e cs
example : tests check_e743afd45c70_22 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十三条（节选）　鼓励和支持志愿服务活动，推动依法建立各类志愿服务组织，拓宽志愿服务领域，创新志愿服务方式，推动全社会广泛参与志愿服务活动。
政策表述与事项
-/
def check_e743afd45c70_23 : Rule := ⟨"", [.encourage, .support], .none, "志愿服务活动，推动依法建立各类志愿服务组织，拓宽志愿服务领域，创新志愿服务方式，推动全社会广泛参与志愿服务活动"⟩
theorem rule_e743afd45c70_23 (e : Evidence) (cs : List Claim) :
    review check_e743afd45c70_23 e cs = .matchesText ↔ applies check_e743afd45c70_23 e cs :=
  matches_iff check_e743afd45c70_23 e cs
example : tests check_e743afd45c70_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十四条（节选）　鼓励用人单位在招聘时，在同等条件下优先录用和聘用道德模范、文明市民、优秀志愿者等先进人物。
政策表述与事项
-/
def check_e743afd45c70_24 : Rule := ⟨"", [.encourage], .none, "用人单位在招聘时，在同等条件下优先录用和聘用道德模范、文明市民、优秀志愿者等先进人物"⟩
theorem rule_e743afd45c70_24 (e : Evidence) (cs : List Claim) :
    review check_e743afd45c70_24 e cs = .matchesText ↔ applies check_e743afd45c70_24 e cs :=
  matches_iff check_e743afd45c70_24 e cs
example : tests check_e743afd45c70_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第二十五条（节选）　鼓励和支持国家机关、人民团体、基层群众性自治组织、企业事业单位和社会组织利用本单位场所、设施设立公益服务点，为需要帮助的环卫工人和其他户外工作人员提供饮用茶水、加热饭菜、遮风避雨等便利服务。
政策表述与事项
-/
def check_e743afd45c70_25 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、人民团体、基层群众性自治组织、企业事业单位和社会组织利用本单位场所、设施设立公益服务点，为需要帮助的环卫工人和其他户外工作人员提供饮用茶水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_e743afd45c70_25 (e : Evidence) (cs : List Claim) :
    review check_e743afd45c70_25 e cs = .matchesText ↔ applies check_e743afd45c70_25 e cs :=
  matches_iff check_e743afd45c70_25 e cs
example : tests check_e743afd45c70_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第八条（节选）　鼓励和支持互联网、大数据、人工智能等信息技术手段在物业服务与管理中的应用，建设智慧物业管理服务平台，提高智慧物业服务品质，推进社区治理能力现代化建设。
政策表述与事项
-/
def check_b41c2e8766ba_8 : Rule := ⟨"", [.encourage, .support], .none, "互联网、大数据、人工智能等信息技术手段在物业服务与管理中的应用，建设智慧物业管理服务平台，提高智慧物业服务品质，推进社区治理能力现代化建设"⟩
theorem rule_b41c2e8766ba_8 (e : Evidence) (cs : List Claim) :
    review check_b41c2e8766ba_8 e cs = .matchesText ↔ applies check_b41c2e8766ba_8 e cs :=
  matches_iff check_b41c2e8766ba_8 e cs
example : tests check_b41c2e8766ba_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十八条（节选）　鼓励和支持业主中的中国共产党党员通过法定程序成为业主代表、业主委员会或者物业管理委员会成员，发挥模范带头作用，依法履行职责。
政策表述与事项
-/
def check_b41c2e8766ba_28 : Rule := ⟨"", [.encourage, .support], .none, "业主中的中国共产党党员通过法定程序成为业主代表、业主委员会或者物业管理委员会成员，发挥模范带头作用，依法履行职责"⟩
theorem rule_b41c2e8766ba_28 (e : Evidence) (cs : List Claim) :
    review check_b41c2e8766ba_28 e cs = .matchesText ↔ applies check_b41c2e8766ba_28 e cs :=
  matches_iff check_b41c2e8766ba_28 e cs
example : tests check_b41c2e8766ba_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三条（节选）　引导、鼓励企业事业组织增加科学技术投入，使其逐步成为科学技术投入的主体。
政策表述与事项
-/
def check_f1bcee1d83e9_3 : Rule := ⟨"", [.guide, .encourage], .none, "企业事业组织增加科学技术投入，使其逐步成为科学技术投入的主体"⟩
theorem rule_f1bcee1d83e9_3 (e : Evidence) (cs : List Claim) :
    review check_f1bcee1d83e9_3 e cs = .matchesText ↔ applies check_f1bcee1d83e9_3 e cs :=
  matches_iff check_f1bcee1d83e9_3 e cs
example : tests check_f1bcee1d83e9_3 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第十六条（节选）　鼓励非银行金融机构依法开展科学技术投入项目保险、租赁等业务，逐步完善科技发展风险投资机制。
政策表述与事项
-/
def check_f1bcee1d83e9_16 : Rule := ⟨"", [.encourage], .none, "非银行金融机构依法开展科学技术投入项目保险、租赁等业务，逐步完善科技发展风险投资机制"⟩
theorem rule_f1bcee1d83e9_16 (e : Evidence) (cs : List Claim) :
    review check_f1bcee1d83e9_16 e cs = .matchesText ↔ applies check_f1bcee1d83e9_16 e cs :=
  matches_iff check_f1bcee1d83e9_16 e cs
example : tests check_f1bcee1d83e9_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第二十一条（节选）　鼓励、支持节约用水科学技术研究和节约用水设施、设备、器具的研制开发，推广应用先进技术，提高节约用水科学技术水平。
政策表述与事项
-/
def check_93431f97273a_21 : Rule := ⟨"", [.encourage, .support], .none, "节约用水科学技术研究和节约用水设施、设备、器具的研制开发，推广应用先进技术，提高节约用水科学技术水平"⟩
theorem rule_93431f97273a_21 (e : Evidence) (cs : List Claim) :
    review check_93431f97273a_21 e cs = .matchesText ↔ applies check_93431f97273a_21 e cs :=
  matches_iff check_93431f97273a_21 e cs
example : tests check_93431f97273a_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四十八条（节选）　鼓励、支持旅游经营者将文化资源与乡村振兴、旅游发展相结合，开发旅游产品，创建旅游品牌，发展文化旅游、红色旅游等特色旅游项目，促进文化资源合理利用。
政策表述与事项
-/
def check_630ed554cab9_48 : Rule := ⟨"", [.encourage, .support], .none, "旅游经营者将文化资源与乡村振兴、旅游发展相结合，开发旅游产品，创建旅游品牌，发展文化旅游、红色旅游等特色旅游项目，促进文化资源合理利用"⟩
theorem rule_630ed554cab9_48 (e : Evidence) (cs : List Claim) :
    review check_630ed554cab9_48 e cs = .matchesText ↔ applies check_630ed554cab9_48 e cs :=
  matches_iff check_630ed554cab9_48 e cs
example : tests check_630ed554cab9_48 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第十二条（节选）　鼓励老干部、老教师、老模范和楼栋长、志愿者等参与网格化服务管理，协助网格长（员）开展有关工作。
政策表述与事项
-/
def check_a143e5bd4fff_12 : Rule := ⟨"", [.encourage], .none, "老干部、老教师、老模范和楼栋长、志愿者等参与网格化服务管理，协助网格长（员）开展有关工作"⟩
theorem rule_a143e5bd4fff_12 (e : Evidence) (cs : List Claim) :
    review check_a143e5bd4fff_12 e cs = .matchesText ↔ applies check_a143e5bd4fff_12 e cs :=
  matches_iff check_a143e5bd4fff_12 e cs
example : tests check_a143e5bd4fff_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
