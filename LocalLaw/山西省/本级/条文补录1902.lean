import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第二十四条（节选）　鼓励已建成的工业集聚区开展以节水为重点内容的绿色高质量转型升级和循环化改造，加快节水和水循环利用设施建设。
政策表述与事项
-/
def check_5aade6f0fe33_24 : Rule := ⟨"", [.encourage], .none, "已建成的工业集聚区开展以节水为重点内容的绿色高质量转型升级和循环化改造，加快节水和水循环利用设施建设"⟩
theorem rule_5aade6f0fe33_24 (e : Evidence) (cs : List Claim) :
    review check_5aade6f0fe33_24 e cs = .matchesText ↔ applies check_5aade6f0fe33_24 e cs :=
  matches_iff check_5aade6f0fe33_24 e cs
example : tests check_5aade6f0fe33_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第二十七条（节选）　鼓励城乡居民使用节水器具，养成节水型生活方式。
政策表述与事项
-/
def check_5aade6f0fe33_27 : Rule := ⟨"", [.encourage], .none, "城乡居民使用节水器具，养成节水型生活方式"⟩
theorem rule_5aade6f0fe33_27 (e : Evidence) (cs : List Claim) :
    review check_5aade6f0fe33_27 e cs = .matchesText ↔ applies check_5aade6f0fe33_27 e cs :=
  matches_iff check_5aade6f0fe33_27 e cs
example : tests check_5aade6f0fe33_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4
原文节选
第三十八条（节选）　鼓励节水服务机构创新节水服务模式，开展节水咨询、设计、检测、水平衡测试、计量、技术改造、运行管理、产品认证等服务，提高节水服务市场化、专业化、规范化能力。
政策表述与事项
-/
def check_5aade6f0fe33_38 : Rule := ⟨"", [.encourage], .none, "节水服务机构创新节水服务模式，开展节水咨询、设计、检测、水平衡测试、计量、技术改造、运行管理、产品认证等服务，提高节水服务市场化、专业化、规范化能力"⟩
theorem rule_5aade6f0fe33_38 (e : Evidence) (cs : List Claim) :
    review check_5aade6f0fe33_38 e cs = .matchesText ↔ applies check_5aade6f0fe33_38 e cs :=
  matches_iff check_5aade6f0fe33_38 e cs
example : tests check_5aade6f0fe33_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第三十一条（节选）　鼓励通信、运算、存储、传输等新型基础设施用能单位，使用高效制冷、先进通风、余热利用、智能化控制等技术，提高设施能效水平。
政策表述与事项
-/
def check_97994a3462b1_31 : Rule := ⟨"", [.encourage], .none, "通信、运算、存储、传输等新型基础设施用能单位，使用高效制冷、先进通风、余热利用、智能化控制等技术，提高设施能效水平"⟩
theorem rule_97994a3462b1_31 (e : Evidence) (cs : List Claim) :
    review check_97994a3462b1_31 e cs = .matchesText ↔ applies check_97994a3462b1_31 e cs :=
  matches_iff check_97994a3462b1_31 e cs
example : tests check_97994a3462b1_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352
原文节选
第三十七条（节选）　鼓励电力用户合理调整用电负荷，落实国家高耗能行业阶梯电价制度。
政策表述与事项
-/
def check_97994a3462b1_37 : Rule := ⟨"", [.encourage], .none, "电力用户合理调整用电负荷，落实国家高耗能行业阶梯电价制度"⟩
theorem rule_97994a3462b1_37 (e : Evidence) (cs : List Claim) :
    review check_97994a3462b1_37 e cs = .matchesText ↔ applies check_97994a3462b1_37 e cs :=
  matches_iff check_97994a3462b1_37 e cs
example : tests check_97994a3462b1_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d
原文节选
第十条（节选）　鼓励发挥通信设施在推动技术创新、发展数字经济等方面的支撑和引领作用，促进信息技术与经济社会深度融合。
政策表述与事项
-/
def check_c877cf91a0ca_10 : Rule := ⟨"", [.encourage], .none, "发挥通信设施在推动技术创新、发展数字经济等方面的支撑和引领作用，促进信息技术与经济社会深度融合"⟩
theorem rule_c877cf91a0ca_10 (e : Evidence) (cs : List Claim) :
    review check_c877cf91a0ca_10 e cs = .matchesText ↔ applies check_c877cf91a0ca_10 e cs :=
  matches_iff check_c877cf91a0ca_10 e cs
example : tests check_c877cf91a0ca_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587
原文节选
第七条（节选）　鼓励和支持地震科学研究，推广应用新科技成果，增强防御地震灾害的能力。
政策表述与事项
-/
def check_b45f786b6136_7 : Rule := ⟨"", [.encourage, .support], .none, "地震科学研究，推广应用新科技成果，增强防御地震灾害的能力"⟩
theorem rule_b45f786b6136_7 (e : Evidence) (cs : List Claim) :
    review check_b45f786b6136_7 e cs = .matchesText ↔ applies check_b45f786b6136_7 e cs :=
  matches_iff check_b45f786b6136_7 e cs
example : tests check_b45f786b6136_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第六条（节选）　鼓励和支持公民、法人和其他组织通过研究、收藏、展示、传承、传播、志愿服务等方式，参与非物质文化遗产保护工作。
政策表述与事项
-/
def check_44f8e6b58630_6 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过研究、收藏、展示、传承、传播、志愿服务等方式，参与非物质文化遗产保护工作"⟩
theorem rule_44f8e6b58630_6 (e : Evidence) (cs : List Claim) :
    review check_44f8e6b58630_6 e cs = .matchesText ↔ applies check_44f8e6b58630_6 e cs :=
  matches_iff check_44f8e6b58630_6 e cs
example : tests check_44f8e6b58630_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第二十五条（节选）　鼓励公民、法人和其他组织有效保护、合理利用非物质文化遗产资源，开发具有地方特色和市场潜力的文化产品和文化服务。
政策表述与事项
-/
def check_44f8e6b58630_25 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织有效保护、合理利用非物质文化遗产资源，开发具有地方特色和市场潜力的文化产品和文化服务"⟩
theorem rule_44f8e6b58630_25 (e : Evidence) (cs : List Claim) :
    review check_44f8e6b58630_25 e cs = .matchesText ↔ applies check_44f8e6b58630_25 e cs :=
  matches_iff check_44f8e6b58630_25 e cs
example : tests check_44f8e6b58630_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第二十六条（节选）　鼓励和支持公民、法人和其他组织运用数字化技术对非物质文化遗产进行保护，提升文化产品和服务的数字化体验。
政策表述与事项
-/
def check_44f8e6b58630_26 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织运用数字化技术对非物质文化遗产进行保护，提升文化产品和服务的数字化体验"⟩
theorem rule_44f8e6b58630_26 (e : Evidence) (cs : List Claim) :
    review check_44f8e6b58630_26 e cs = .matchesText ↔ applies check_44f8e6b58630_26 e cs :=
  matches_iff check_44f8e6b58630_26 e cs
example : tests check_44f8e6b58630_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第三十三条（节选）　鼓励和支持非物质文化遗产代表性项目保护单位、代表性传承人通过申请专利、注册商标、申报地理标志、登记版权等方式，开展非物质文化遗产知识产权保护。
政策表述与事项
-/
def check_44f8e6b58630_33 : Rule := ⟨"", [.encourage, .support], .none, "非物质文化遗产代表性项目保护单位、代表性传承人通过申请专利、注册商标、申报地理标志、登记版权等方式，开展非物质文化遗产知识产权保护"⟩
theorem rule_44f8e6b58630_33 (e : Evidence) (cs : List Claim) :
    review check_44f8e6b58630_33 e cs = .matchesText ↔ applies check_44f8e6b58630_33 e cs :=
  matches_iff check_44f8e6b58630_33 e cs
example : tests check_44f8e6b58630_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771
原文节选
第三十四条（节选）　鼓励公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠给公共文化机构收藏，或者委托公共文化机构保管、展出。
政策表述与事项
-/
def check_44f8e6b58630_34 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠给公共文化机构收藏，或者委托公共文化机构保管、展出"⟩
theorem rule_44f8e6b58630_34 (e : Evidence) (cs : List Claim) :
    review check_44f8e6b58630_34 e cs = .matchesText ↔ applies check_44f8e6b58630_34 e cs :=
  matches_iff check_44f8e6b58630_34 e cs
example : tests check_44f8e6b58630_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第十三条（节选）　鼓励在确保安全的情况下，将临近保质期的餐饮食材进行捐赠、分发或者降价处理。
政策表述与事项
-/
def check_d1ab33cc2c2b_13 : Rule := ⟨"", [.encourage], .none, "在确保安全的情况下，将临近保质期的餐饮食材进行捐赠、分发或者降价处理"⟩
theorem rule_d1ab33cc2c2b_13 (e : Evidence) (cs : List Claim) :
    review check_d1ab33cc2c2b_13 e cs = .matchesText ↔ applies check_d1ab33cc2c2b_13 e cs :=
  matches_iff check_d1ab33cc2c2b_13 e cs
example : tests check_d1ab33cc2c2b_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第八条（节选）　鼓励公民、法人和其他组织参与预防未成年人犯罪工作，为未成年人健康成长营造良好的社会环境。
政策表述与事项
-/
def check_e2e5ce352c7f_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与预防未成年人犯罪工作，为未成年人健康成长营造良好的社会环境"⟩
theorem rule_e2e5ce352c7f_8 (e : Evidence) (cs : List Claim) :
    review check_e2e5ce352c7f_8 e cs = .matchesText ↔ applies check_e2e5ce352c7f_8 e cs :=
  matches_iff check_e2e5ce352c7f_8 e cs
example : tests check_e2e5ce352c7f_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第四十七条（节选）　鼓励和支持高等院校、科研院所等机构开展预防未成年人犯罪相关学科建设、专业设置、人才培养以及科学研究，开展国际交流与合作。
政策表述与事项
-/
def check_e2e5ce352c7f_47 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所等机构开展预防未成年人犯罪相关学科建设、专业设置、人才培养以及科学研究，开展国际交流与合作"⟩
theorem rule_e2e5ce352c7f_47 (e : Evidence) (cs : List Claim) :
    review check_e2e5ce352c7f_47 e cs = .matchesText ↔ applies check_e2e5ce352c7f_47 e cs :=
  matches_iff check_e2e5ce352c7f_47 e cs
example : tests check_e2e5ce352c7f_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省预防职务犯罪工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
原文节选
第二十二条（节选）　鼓励和引导利用信息网络及其他方式开展预防职务犯罪宣传教育。
政策表述与事项
-/
def check_cbf45a24c78a_22 : Rule := ⟨"", [.encourage, .guide], .none, "利用信息网络及其他方式开展预防职务犯罪宣传教育"⟩
theorem rule_cbf45a24c78a_22 (e : Evidence) (cs : List Claim) :
    review check_cbf45a24c78a_22 e cs = .matchesText ↔ applies check_cbf45a24c78a_22 e cs :=
  matches_iff check_cbf45a24c78a_22 e cs
example : tests check_cbf45a24c78a_22 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第六条（节选）　鼓励开展高速公路科学技术研究，推广使用数字信息、人工智能等技术，推动高速公路基础设施数字化、智能化建设和升级。
政策表述与事项
-/
def check_bc3d1024eb4a_6 : Rule := ⟨"", [.encourage], .none, "开展高速公路科学技术研究，推广使用数字信息、人工智能等技术，推动高速公路基础设施数字化、智能化建设和升级"⟩
theorem rule_bc3d1024eb4a_6 (e : Evidence) (cs : List Claim) :
    review check_bc3d1024eb4a_6 e cs = .matchesText ↔ applies check_bc3d1024eb4a_6 e cs :=
  matches_iff check_bc3d1024eb4a_6 e cs
example : tests check_bc3d1024eb4a_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《山西省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
原文节选
第七十二条（节选）　鼓励和支持高等院校、科研院所以及其他社会组织开展黄河流域生态保护与修复、水资源节约集约利用、水污染防治、应对气候变化、绿色低碳发展等方面的科学技术研究，推广应用先进适用技术。
政策表述与事项
-/
def check_e0ce3311300c_72 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所以及其他社会组织开展黄河流域生态保护与修复、水资源节约集约利用、水污染防治、应对气候变化、绿色低碳发展等方面的科学技术研究，推广应用先进适用技术"⟩
theorem rule_e0ce3311300c_72 (e : Evidence) (cs : List Claim) :
    review check_e0ce3311300c_72 e cs = .matchesText ↔ applies check_e0ce3311300c_72 e cs :=
  matches_iff check_e0ce3311300c_72 e cs
example : tests check_e0ce3311300c_72 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
