import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十九条（节选）　下列水源可以作为再生水水源：（一）雨水；（二）生活污水；（三）符合标准、安全的工业排水和其他生产经营排水；（四）其他经处理达到标准排入市政管网的水。
列举事项的分项归属
-/
def check_c71cad8116bb_29 : Rule :=
  ⟨"下列水源可以作为再生水水源：", .candidate, ["雨水", "生活污水", "符合标准、安全的工业排水和其他生产经营排水", "其他经处理达到标准排入市政管网的水"]⟩
theorem rule_c71cad8116bb_29 (e : Evidence) :
    confirmed check_c71cad8116bb_29 e = true ↔ e.sameCase = true ∧ e.common check_c71cad8116bb_29.head = .yes ∧
      (∃ s ∈ check_c71cad8116bb_29.items, matched check_c71cad8116bb_29 e s = true) ∧
      (requiresAll check_c71cad8116bb_29.mode = true → ∀ s ∈ check_c71cad8116bb_29.items, accounted check_c71cad8116bb_29 e s = true) :=
  confirmed_iff check_c71cad8116bb_29 e
set_option maxRecDepth 4096 in
example : tests check_c71cad8116bb_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第二十九条（节选）　下列区域不得设置建筑垃圾消纳场：（一）基本农田和生态公益林地；（二）河流、湖泊、水库、渠道等保护区范围；（三）地下水集中供水水源地及补给区；（四）泄洪道及其周边区域；（五）尚未开采的地下蕴矿区、溶岩洞区；（六）法律法规规定的其他区域。
列举禁令的行为命中
-/
def check_d115a318d2bd_29 : Rule :=
  ⟨"下列区域不得设置建筑垃圾消纳场：", .prohibited, ["基本农田和生态公益林地", "河流、湖泊、水库、渠道等保护区范围", "地下水集中供水水源地及补给区", "泄洪道及其周边区域", "尚未开采的地下蕴矿区、溶岩洞区", "法律法规规定的其他区域"]⟩
theorem rule_d115a318d2bd_29 (e : Evidence) :
    confirmed check_d115a318d2bd_29 e = true ↔ e.sameCase = true ∧ e.common check_d115a318d2bd_29.head = .yes ∧
      (∃ s ∈ check_d115a318d2bd_29.items, matched check_d115a318d2bd_29 e s = true) ∧
      (requiresAll check_d115a318d2bd_29.mode = true → ∀ s ∈ check_d115a318d2bd_29.items, accounted check_d115a318d2bd_29 e s = true) :=
  confirmed_iff check_d115a318d2bd_29 e
set_option maxRecDepth 4096 in
example : tests check_d115a318d2bd_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二十条（节选）　利用第十九条规定以外的载体设置户外广告，申请人应当向户外广告设置行政主管部门提出申请，并提交下列资料：（一）户外广告设置申请书，内容包括申请设置户外广告的地点、位置、形式、材料、规格等；（二）营业执照或者其他证明主体资格合法有效的文件；（三）具备相应资质的专业设计机构出具的户外广告全景电脑设计效果图、设置地点实景图、结构设计图及设计使用年限说明、施工说明；（四）设置户外广告的建筑物、构筑物、场地、设施的所有权或者使用权证明；（五）户外广告设施安全证明材料、日常维护方案和安全责任承诺书；（六）法律法规规定的其他资料。
逐项要求的履行记录
-/
def check_99a294d7202d_20 : Rule :=
  ⟨"利用第十九条规定以外的载体设置户外广告，申请人应当向户外广告设置行政主管部门提出申请，并提交下列资料：", .duty, ["户外广告设置申请书，内容包括申请设置户外广告的地点、位置、形式、材料、规格等", "营业执照或者其他证明主体资格合法有效的文件", "具备相应资质的专业设计机构出具的户外广告全景电脑设计效果图、设置地点实景图、结构设计图及设计使用年限说明、施工说明", "设置户外广告的建筑物、构筑物、场地、设施的所有权或者使用权证明", "户外广告设施安全证明材料、日常维护方案和安全责任承诺书", "法律法规规定的其他资料"]⟩
theorem rule_99a294d7202d_20 (e : Evidence) :
    confirmed check_99a294d7202d_20 e = true ↔ e.sameCase = true ∧ e.common check_99a294d7202d_20.head = .yes ∧
      (∃ s ∈ check_99a294d7202d_20.items, matched check_99a294d7202d_20 e s = true) ∧
      (requiresAll check_99a294d7202d_20.mode = true → ∀ s ∈ check_99a294d7202d_20.items, accounted check_99a294d7202d_20 e s = true) :=
  confirmed_iff check_99a294d7202d_20 e
set_option maxRecDepth 4096 in
example : tests check_99a294d7202d_20 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第二十四条（节选）　其职权是：（一）组织实施董事会的决议，主持企业的生产经营工作；（二）拟订企业的发展规划、生产经营计划草案、年度预决算方案、利润分配方案和弥补亏损方案等；（三）拟订企业内部管理机构设置方案和企业的基本管理制度方案、制定企业具体规章制度；（四）提请聘任或者解聘企业副经理（副厂长）、财务负责人，聘任或者解聘除应由董事会聘任或者解聘以外的企业管理人员；（五）决定对本企业副经理（副厂长）以下职工的奖惩；（六）企业章程规定和董事会授予的其他职权。
列举事项的分项归属
-/
def check_76c98eb6d021_24 : Rule :=
  ⟨"其职权是：", .candidate, ["组织实施董事会的决议，主持企业的生产经营工作", "拟订企业的发展规划、生产经营计划草案、年度预决算方案、利润分配方案和弥补亏损方案等", "拟订企业内部管理机构设置方案和企业的基本管理制度方案、制定企业具体规章制度", "提请聘任或者解聘企业副经理（副厂长）、财务负责人，聘任或者解聘除应由董事会聘任或者解聘以外的企业管理人员", "决定对本企业副经理（副厂长）以下职工的奖惩", "企业章程规定和董事会授予的其他职权"]⟩
theorem rule_76c98eb6d021_24 (e : Evidence) :
    confirmed check_76c98eb6d021_24 e = true ↔ e.sameCase = true ∧ e.common check_76c98eb6d021_24.head = .yes ∧
      (∃ s ∈ check_76c98eb6d021_24.items, matched check_76c98eb6d021_24 e s = true) ∧
      (requiresAll check_76c98eb6d021_24.mode = true → ∀ s ∈ check_76c98eb6d021_24.items, accounted check_76c98eb6d021_24 e s = true) :=
  confirmed_iff check_76c98eb6d021_24 e
set_option maxRecDepth 4096 in
example : tests check_76c98eb6d021_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第七条（节选）　审查预算草案的重点：（一）预算编制的指导思想；（二）预算编制的合法性；（三）预算结构的合理性；（四）收支安排的平衡性；（五）预算收入的可靠性；（六）预算支出的可行性；（七）新增财力的分配。
列举事项的分项归属
-/
def check_e4794d8d1fb3_7 : Rule :=
  ⟨"审查预算草案的重点：", .candidate, ["预算编制的指导思想", "预算编制的合法性", "预算结构的合理性", "收支安排的平衡性", "预算收入的可靠性", "预算支出的可行性", "新增财力的分配"]⟩
theorem rule_e4794d8d1fb3_7 (e : Evidence) :
    confirmed check_e4794d8d1fb3_7 e = true ↔ e.sameCase = true ∧ e.common check_e4794d8d1fb3_7.head = .yes ∧
      (∃ s ∈ check_e4794d8d1fb3_7.items, matched check_e4794d8d1fb3_7 e s = true) ∧
      (requiresAll check_e4794d8d1fb3_7.mode = true → ∀ s ∈ check_e4794d8d1fb3_7.items, accounted check_e4794d8d1fb3_7 e s = true) :=
  confirmed_iff check_e4794d8d1fb3_7 e
set_option maxRecDepth 4096 in
example : tests check_e4794d8d1fb3_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第二十八条（节选）　市人大财经委员会初步审查的重点：（一）决算草案的合法性；（二）预算收支完成情况；（三）超收部分的收入来源和使用情况；（四）重点支出完成及其效益情况；（五）存在问题及其原因。
列举事项的分项归属
-/
def check_e4794d8d1fb3_28 : Rule :=
  ⟨"市人大财经委员会初步审查的重点：", .candidate, ["决算草案的合法性", "预算收支完成情况", "超收部分的收入来源和使用情况", "重点支出完成及其效益情况", "存在问题及其原因"]⟩
theorem rule_e4794d8d1fb3_28 (e : Evidence) :
    confirmed check_e4794d8d1fb3_28 e = true ↔ e.sameCase = true ∧ e.common check_e4794d8d1fb3_28.head = .yes ∧
      (∃ s ∈ check_e4794d8d1fb3_28.items, matched check_e4794d8d1fb3_28 e s = true) ∧
      (requiresAll check_e4794d8d1fb3_28.mode = true → ∀ s ∈ check_e4794d8d1fb3_28.items, accounted check_e4794d8d1fb3_28 e s = true) :=
  confirmed_iff check_e4794d8d1fb3_28 e
set_option maxRecDepth 4096 in
example : tests check_e4794d8d1fb3_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第八条（节选）　黑河引水系统的引水、蓄水设施保护区范围：（一）引水管渠及附属设施两侧外延五米的区域；（二）引水管渠经过河道的，河道上游一千米下游一千五百米的区域；（三）水库大坝两端及其配套的输水洞、泄洪洞等设施两侧外延一百米及水库大坝下游五百米的区域。
列举事项的分项归属
-/
def check_f1c3fa3435d7_8 : Rule :=
  ⟨"黑河引水系统的引水、蓄水设施保护区范围：", .candidate, ["引水管渠及附属设施两侧外延五米的区域", "引水管渠经过河道的，河道上游一千米下游一千五百米的区域", "水库大坝两端及其配套的输水洞、泄洪洞等设施两侧外延一百米及水库大坝下游五百米的区域"]⟩
theorem rule_f1c3fa3435d7_8 (e : Evidence) :
    confirmed check_f1c3fa3435d7_8 e = true ↔ e.sameCase = true ∧ e.common check_f1c3fa3435d7_8.head = .yes ∧
      (∃ s ∈ check_f1c3fa3435d7_8.items, matched check_f1c3fa3435d7_8 e s = true) ∧
      (requiresAll check_f1c3fa3435d7_8.mode = true → ∀ s ∈ check_f1c3fa3435d7_8.items, accounted check_f1c3fa3435d7_8 e s = true) :=
  confirmed_iff check_f1c3fa3435d7_8 e
set_option maxRecDepth 4096 in
example : tests check_f1c3fa3435d7_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
