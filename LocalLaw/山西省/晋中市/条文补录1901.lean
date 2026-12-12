import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《晋中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79
原文节选
第九条（节选）　鼓励单位和个人劝阻、举报和投诉违法养犬行为。
政策表述与事项
-/
def check_f11c667e11e8_9 : Rule := ⟨"", [.encourage], .none, "单位和个人劝阻、举报和投诉违法养犬行为"⟩
theorem rule_f11c667e11e8_9 (e : Evidence) (cs : List Claim) :
    review check_f11c667e11e8_9 e cs = .matchesText ↔ applies check_f11c667e11e8_9 e cs :=
  matches_iff check_f11c667e11e8_9 e cs
example : tests check_f11c667e11e8_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋中市农村自建房屋质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e
原文节选
第十七条（节选）　鼓励农民自建低层住宅采用绿色建筑技术，使用绿色建筑材料。
政策表述与事项
-/
def check_866070201625_17 : Rule := ⟨"", [.encourage], .none, "农民自建低层住宅采用绿色建筑技术，使用绿色建筑材料"⟩
theorem rule_866070201625_17 (e : Evidence) (cs : List Claim) :
    review check_866070201625_17 e cs = .matchesText ↔ applies check_866070201625_17 e cs :=
  matches_iff check_866070201625_17 e cs
example : tests check_866070201625_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第六条（节选）　鼓励利用清洁能源、可再生能源和工业余热发展供热事业，推广先进、节能、环保的供热新技术、新工艺、新材料、新设备。
政策表述与事项
-/
def check_68e3f826fcbd_6 : Rule := ⟨"", [.encourage], .none, "利用清洁能源、可再生能源和工业余热发展供热事业，推广先进、节能、环保的供热新技术、新工艺、新材料、新设备"⟩
theorem rule_68e3f826fcbd_6 (e : Evidence) (cs : List Claim) :
    review check_68e3f826fcbd_6 e cs = .matchesText ↔ applies check_68e3f826fcbd_6 e cs :=
  matches_iff check_68e3f826fcbd_6 e cs
example : tests check_68e3f826fcbd_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第十七条（节选）　鼓励和支持平遥牛肉生产经营者与科研机构、高等院校联合建立科技创新和成果转化机制，结合现代科技和市场需求，开发新产品，增强市场竞争力。
政策表述与事项
-/
def check_57375bba726f_17 : Rule := ⟨"", [.encourage, .support], .none, "平遥牛肉生产经营者与科研机构、高等院校联合建立科技创新和成果转化机制，结合现代科技和市场需求，开发新产品，增强市场竞争力"⟩
theorem rule_57375bba726f_17 (e : Evidence) (cs : List Claim) :
    review check_57375bba726f_17 e cs = .matchesText ↔ applies check_57375bba726f_17 e cs :=
  matches_iff check_57375bba726f_17 e cs
example : tests check_57375bba726f_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋中市平遥牛肉保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70
原文节选
第十八条（节选）　鼓励平遥牛肉生产经营者不断拓展市场，着力打造品牌矩阵，积极参加各类展会、展销活动，拓宽销售渠道，开拓国际市场。
政策表述与事项
-/
def check_57375bba726f_18 : Rule := ⟨"", [.encourage], .none, "平遥牛肉生产经营者不断拓展市场，着力打造品牌矩阵，积极参加各类展会、展销活动，拓宽销售渠道，开拓国际市场"⟩
theorem rule_57375bba726f_18 (e : Evidence) (cs : List Claim) :
    review check_57375bba726f_18 e cs = .matchesText ↔ applies check_57375bba726f_18 e cs :=
  matches_iff check_57375bba726f_18 e cs
example : tests check_57375bba726f_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f
原文节选
第七条（节选）　鼓励、引导扬尘污染防治新技术、新工艺、新设备的推广和应用。
政策表述与事项
-/
def check_8ae9c336785c_7 : Rule := ⟨"", [.encourage, .guide], .none, "扬尘污染防治新技术、新工艺、新设备的推广和应用"⟩
theorem rule_8ae9c336785c_7 (e : Evidence) (cs : List Claim) :
    review check_8ae9c336785c_7 e cs = .matchesText ↔ applies check_8ae9c336785c_7 e cs :=
  matches_iff check_8ae9c336785c_7 e cs
example : tests check_8ae9c336785c_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋中市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9
原文节选
第六条（节选）　鼓励和引导社会资本参与海绵城市建设和运行维护。
政策表述与事项
-/
def check_f015a54d8ddb_6 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与海绵城市建设和运行维护"⟩
theorem rule_f015a54d8ddb_6 (e : Evidence) (cs : List Claim) :
    review check_f015a54d8ddb_6 e cs = .matchesText ↔ applies check_f015a54d8ddb_6 e cs :=
  matches_iff check_f015a54d8ddb_6 e cs
example : tests check_f015a54d8ddb_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋中市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a
原文节选
第二十五条（节选）　鼓励电梯维护保养单位采用二维码、电子标签等信息化管理手段，对电梯维护保养过程和质量实施监控。
政策表述与事项
-/
def check_8d97717d95e4_25 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位采用二维码、电子标签等信息化管理手段，对电梯维护保养过程和质量实施监控"⟩
theorem rule_8d97717d95e4_25 (e : Evidence) (cs : List Claim) :
    review check_8d97717d95e4_25 e cs = .matchesText ↔ applies check_8d97717d95e4_25 e cs :=
  matches_iff check_8d97717d95e4_25 e cs
example : tests check_8d97717d95e4_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《晋中市餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1
原文节选
第六条（节选）　鼓励餐饮服务提供者在经营场所显著位置张贴本规定，主动接受社会公众监督。
政策表述与事项
-/
def check_855b6cf2819d_6 : Rule := ⟨"", [.encourage], .none, "餐饮服务提供者在经营场所显著位置张贴本规定，主动接受社会公众监督"⟩
theorem rule_855b6cf2819d_6 (e : Evidence) (cs : List Claim) :
    review check_855b6cf2819d_6 e cs = .matchesText ↔ applies check_855b6cf2819d_6 e cs :=
  matches_iff check_855b6cf2819d_6 e cs
example : tests check_855b6cf2819d_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
