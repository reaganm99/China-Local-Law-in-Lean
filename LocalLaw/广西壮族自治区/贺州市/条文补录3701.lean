import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第二十三条（节选）　因保护管理需要，确需调整的，应当经原批准用地的人民政府批准。
条件履责分支核对
-/
def check_cea88217bc4f_23 : Rule := ⟨"因保护管理需要，确需调整的", .caseFact, "", .duty, "经原批准用地的人民政府批准"⟩
theorem rule_cea88217bc4f_23 (e : Evidence) :
    favorable (review check_cea88217bc4f_23 e) ↔ supported check_cea88217bc4f_23 e :=
  review_iff check_cea88217bc4f_23 e
example : tests check_cea88217bc4f_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第十五条（节选）　地下管线工程覆土前，地下管线工程建设单位应当委托具备相应资质的测绘单位进行竣工测量，形成准确的竣工测量数据文件和管线工程测量图；
事前履责分支核对
-/
def check_aff1c7d77bbf_15 : Rule := ⟨"地下管线工程覆土前", .before, "地下管线工程建设单位", .duty, "委托具备相应资质的测绘单位进行竣工测量，形成准确的竣工测量数据文件和管线工程测量图"⟩
theorem rule_aff1c7d77bbf_15 (e : Evidence) :
    favorable (review check_aff1c7d77bbf_15 e) ↔ supported check_aff1c7d77bbf_15 e :=
  review_iff check_aff1c7d77bbf_15 e
example : tests check_aff1c7d77bbf_15 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第十二条（节选）　城市立交桥、过街天桥、道路隔离带等市政公用设施以及高架道路下用地，适宜绿化的，应当实施绿化。
条件履责分支核对
-/
def check_0905b5692c5c_12 : Rule := ⟨"城市立交桥、过街天桥、道路隔离带等市政公用设施以及高架道路下用地，适宜绿化的", .caseFact, "", .duty, "实施绿化"⟩
theorem rule_0905b5692c5c_12 (e : Evidence) :
    favorable (review check_0905b5692c5c_12 e) ↔ supported check_0905b5692c5c_12 e :=
  review_iff check_0905b5692c5c_12 e
example : tests check_0905b5692c5c_12 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第二十四条（节选）　经批准临时占用城市绿地或者砍伐城市树木的，实施单位应当在现场设立告示牌，注明批准机关、批准项目、批准期限、实施单位以及监督电话等，接受公众监督。
条件履责分支核对
-/
def check_0905b5692c5c_24 : Rule := ⟨"经批准临时占用城市绿地或者砍伐城市树木的", .caseFact, "实施单位", .duty, "在现场设立告示牌，注明批准机关、批准项目、批准期限、实施单位以及监督电话等，接受公众监督"⟩
theorem rule_0905b5692c5c_24 (e : Evidence) :
    favorable (review check_0905b5692c5c_24 e) ↔ supported check_0905b5692c5c_24 e :=
  review_iff check_0905b5692c5c_24 e
example : tests check_0905b5692c5c_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第十七条（节选）　起草单位在起草法规草案时，应当深入调查研究，广泛听取各方面的意见。
当时履责分支核对
-/
def check_89df44f09412_17 : Rule := ⟨"起草单位在起草法规草案时", .atEvent, "", .duty, "深入调查研究，广泛听取各方面的意见"⟩
theorem rule_89df44f09412_17 (e : Evidence) :
    favorable (review check_89df44f09412_17 e) ↔ supported check_89df44f09412_17 e :=
  review_iff check_89df44f09412_17 e
example : tests check_89df44f09412_17 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第四十四条（节选）　拟提请常务委员会会议审议通过的法规案，在法制监察司法委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题进行评估。
事前授权分支核对
-/
def check_89df44f09412_44 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制监察司法委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题进行评估"⟩
theorem rule_89df44f09412_44 (e : Evidence) :
    favorable (review check_89df44f09412_44 e) ↔ supported check_89df44f09412_44 e :=
  review_iff check_89df44f09412_44 e
example : tests check_89df44f09412_44 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
