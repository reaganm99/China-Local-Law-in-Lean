import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第十六条（节选）　开办乡村民宿应当符合国家和本省有关规划、土地、建筑质量、消防安全、治安管理、公共卫生、设施设备等要求，
规定要求核对
-/
def check_c97512fdbe0e_16 : Rule := ⟨.provisions, "开办乡村民宿", "符合", "国家和本省有关规划、土地、建筑质量、消防安全、治安管理、公共卫生、设施设备等要求", []⟩
theorem rule_c97512fdbe0e_16 (e : Evidence) :
    review check_c97512fdbe0e_16 e = .unmet ↔ gap check_c97512fdbe0e_16 e :=
  gap_iff check_c97512fdbe0e_16 e
example : tests check_c97512fdbe0e_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第十三条（节选）　公园内的景观建设、相关设施配建等应当符合公园设计规范和安全标准要求，
规定要求核对
-/
def check_e0227a6c11db_13 : Rule := ⟨.provisions, "公园内的景观建设、相关设施配建等", "符合", "公园设计规范和安全标准要求", []⟩
theorem rule_e0227a6c11db_13 (e : Evidence) :
    review check_e0227a6c11db_13 e = .unmet ↔ gap check_e0227a6c11db_13 e :=
  gap_iff check_e0227a6c11db_13 e
example : tests check_e0227a6c11db_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第二十一条（节选）　公共信息标志的设置和维护应当符合国家、省和本市相关标准要求。
规定要求核对
-/
def check_e0227a6c11db_21 : Rule := ⟨.provisions, "公共信息标志的设置和维护", "符合", "国家、省和本市相关标准要求", []⟩
theorem rule_e0227a6c11db_21 (e : Evidence) :
    review check_e0227a6c11db_21 e = .unmet ↔ gap check_e0227a6c11db_21 e :=
  gap_iff check_e0227a6c11db_21 e
example : tests check_e0227a6c11db_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第三条（节选）　河道管理应当坚持科学规划、综合治理、保护优先、合理利用、服从防洪总体安排的原则。
并列原则核对
-/
def check_6dc159cc91c3_3 : Rule := ⟨.principles, "河道管理", "坚持", "科学规划", ["综合治理", "保护优先", "合理利用", "服从防洪总体安排"]⟩
theorem rule_6dc159cc91c3_3 (e : Evidence) :
    review check_6dc159cc91c3_3 e = .unmet ↔ gap check_6dc159cc91c3_3 e :=
  gap_iff check_6dc159cc91c3_3 e
example : tests check_6dc159cc91c3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第二十二条（节选）　在河道管理范围内开展水上旅游、水上运动等活动，应当符合法律、法规规定和相关规划要求，
规划方案核对
-/
def check_6dc159cc91c3_22 : Rule := ⟨.planning, "在河道管理范围内开展水上旅游、水上运动等活动，", "符合", "法律、法规规定和相关规划要求", []⟩
theorem rule_6dc159cc91c3_22 (e : Evidence) :
    review check_6dc159cc91c3_22 e = .unmet ↔ gap check_6dc159cc91c3_22 e :=
  gap_iff check_6dc159cc91c3_22 e
example : tests check_6dc159cc91c3_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第十三条（节选）　白鹭公园内开设的商业服务摊点应当符合白鹭公园规划。
规划方案核对
-/
def check_0ceddbb4cf84_13 : Rule := ⟨.planning, "白鹭公园内开设的商业服务摊点", "符合", "白鹭公园规划", []⟩
theorem rule_0ceddbb4cf84_13 (e : Evidence) :
    review check_0ceddbb4cf84_13 e = .unmet ↔ gap check_0ceddbb4cf84_13 e :=
  gap_iff check_0ceddbb4cf84_13 e
example : tests check_0ceddbb4cf84_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第九条（节选）　餐饮服务项目选址应当符合本市城市规划、环境功能和大气污染防治的要求，
规定要求核对
-/
def check_314e030b4cd6_9 : Rule := ⟨.provisions, "餐饮服务项目选址", "符合", "本市城市规划、环境功能和大气污染防治的要求", []⟩
theorem rule_314e030b4cd6_9 (e : Evidence) :
    review check_314e030b4cd6_9 e = .unmet ↔ gap check_314e030b4cd6_9 e :=
  gap_iff check_314e030b4cd6_9 e
example : tests check_314e030b4cd6_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
