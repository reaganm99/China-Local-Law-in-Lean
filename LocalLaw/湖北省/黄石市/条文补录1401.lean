import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第四条（节选）　停车场建设管理应当遵循政府主导、协同共治、科学规划、统筹建设、规范安全、智慧便民的原则。
并列原则核对
-/
def check_526414e6e088_4 : Rule := ⟨.principles, "停车场建设管理", "遵循", "政府主导", ["协同共治", "科学规划", "统筹建设", "规范安全", "智慧便民"]⟩
theorem rule_526414e6e088_4 (e : Evidence) :
    review check_526414e6e088_4 e = .unmet ↔ gap check_526414e6e088_4 e :=
  gap_iff check_526414e6e088_4 e
example : tests check_526414e6e088_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
原文节选
第十七条（节选）　设置道路停车泊位，应当符合国家、省有关标准和技术规范。
标准规范核对
-/
def check_526414e6e088_17 : Rule := ⟨.technical, "设置道路停车泊位，", "符合", "国家、省有关标准和技术规范", []⟩
theorem rule_526414e6e088_17 (e : Evidence) :
    review check_526414e6e088_17 e = .unmet ↔ gap check_526414e6e088_17 e :=
  gap_iff check_526414e6e088_17 e
example : tests check_526414e6e088_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第十六条（节选）　公共交通相邻站点之间的距离，同一站点上下行站点之间的距离，应当符合相关技术标准，
标准规范核对
-/
def check_80299e21f8eb_16 : Rule := ⟨.technical, "公共交通相邻站点之间的距离，同一站点上下行站点之间的距离，", "符合", "相关技术标准", []⟩
theorem rule_80299e21f8eb_16 (e : Evidence) :
    review check_80299e21f8eb_16 e = .unmet ↔ gap check_80299e21f8eb_16 e :=
  gap_iff check_80299e21f8eb_16 e
example : tests check_80299e21f8eb_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第十条（节选）　商业网点专项规划应当符合国民经济和社会发展规划、城市总体规划和土地利用总体规划。
规划方案核对
-/
def check_0b16ab7dc0c1_10 : Rule := ⟨.planning, "商业网点专项规划", "符合", "国民经济和社会发展规划、城市总体规划和土地利用总体规划", []⟩
theorem rule_0b16ab7dc0c1_10 (e : Evidence) :
    review check_0b16ab7dc0c1_10 e = .unmet ↔ gap check_0b16ab7dc0c1_10 e :=
  gap_iff check_0b16ab7dc0c1_10 e
example : tests check_0b16ab7dc0c1_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第十八条（节选）　商业网点的建设选址、规模、功能和业态等，应当符合商业网点专项规划、相关基础设施建设标准和环境保护的要求，
规定要求核对
-/
def check_0b16ab7dc0c1_18 : Rule := ⟨.provisions, "商业网点的建设选址、规模、功能和业态等，", "符合", "商业网点专项规划、相关基础设施建设标准和环境保护的要求", []⟩
theorem rule_0b16ab7dc0c1_18 (e : Evidence) :
    review check_0b16ab7dc0c1_18 e = .unmet ↔ gap check_0b16ab7dc0c1_18 e :=
  gap_iff check_0b16ab7dc0c1_18 e
example : tests check_0b16ab7dc0c1_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十一条（节选）　建设城镇排水管网、泵站及其附属设施，应当符合城镇排水规划要求，
规划方案核对
-/
def check_81ad4ce469b3_11 : Rule := ⟨.planning, "建设城镇排水管网、泵站及其附属设施，", "符合", "城镇排水规划要求", []⟩
theorem rule_81ad4ce469b3_11 (e : Evidence) :
    review check_81ad4ce469b3_11 e = .unmet ↔ gap check_81ad4ce469b3_11 e :=
  gap_iff check_81ad4ce469b3_11 e
example : tests check_81ad4ce469b3_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
原文节选
第四条（节选）　工业遗产的保护应当遵循科学规划、分类管理、有效保护、合理利用的原则。
并列原则核对
-/
def check_50efdab57984_4 : Rule := ⟨.principles, "工业遗产的保护", "遵循", "科学规划", ["分类管理", "有效保护", "合理利用"]⟩
theorem rule_50efdab57984_4 (e : Evidence) :
    review check_50efdab57984_4 e = .unmet ↔ gap check_50efdab57984_4 e :=
  gap_iff check_50efdab57984_4 e
example : tests check_50efdab57984_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第十九条（节选）　在建（构）筑物外立面安装防盗防护设施、空调外机、遮阳篷、排气排烟设施、太阳能设施和管网管线等，应当符合本市容貌标准和安全要求。
规定要求核对
-/
def check_87aa5a181f3a_19 : Rule := ⟨.provisions, "在建（构）筑物外立面安装防盗防护设施、空调外机、遮阳篷、排气排烟设施、太阳能设施和管网管线等，", "符合", "本市容貌标准和安全要求", []⟩
theorem rule_87aa5a181f3a_19 (e : Evidence) :
    review check_87aa5a181f3a_19 e = .unmet ↔ gap check_87aa5a181f3a_19 e :=
  gap_iff check_87aa5a181f3a_19 e
example : tests check_87aa5a181f3a_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第十八条（节选）　既有住宅加装电梯应当满足建筑结构安全、消防安全、应急安全等要求；
规定要求核对
-/
def check_5f2d3d3fe0f5_18 : Rule := ⟨.provisions, "既有住宅加装电梯", "满足", "建筑结构安全、消防安全、应急安全等要求", []⟩
theorem rule_5f2d3d3fe0f5_18 (e : Evidence) :
    review check_5f2d3d3fe0f5_18 e = .unmet ↔ gap check_5f2d3d3fe0f5_18 e :=
  gap_iff check_5f2d3d3fe0f5_18 e
example : tests check_5f2d3d3fe0f5_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第七条（节选）　本市行政区域内生产、销售的电动自行车应当符合国家安全技术标准，
标准规范核对
-/
def check_0f57e5f208ac_7 : Rule := ⟨.technical, "本市行政区域内生产、销售的电动自行车", "符合", "国家安全技术标准", []⟩
theorem rule_0f57e5f208ac_7 (e : Evidence) :
    review check_0f57e5f208ac_7 e = .unmet ↔ gap check_0f57e5f208ac_7 e :=
  gap_iff check_0f57e5f208ac_7 e
example : tests check_0f57e5f208ac_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
原文节选
第四条（节选）　饮用水水源地保护应当遵循属地管理、保护优先、科学规划、综合治理、确保安全的原则。
并列原则核对
-/
def check_915e26d67ffc_4 : Rule := ⟨.principles, "饮用水水源地保护", "遵循", "属地管理", ["保护优先", "科学规划", "综合治理", "确保安全"]⟩
theorem rule_915e26d67ffc_4 (e : Evidence) :
    review check_915e26d67ffc_4 e = .unmet ↔ gap check_915e26d67ffc_4 e :=
  gap_iff check_915e26d67ffc_4 e
example : tests check_915e26d67ffc_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
