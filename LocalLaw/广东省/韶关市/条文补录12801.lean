import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三十一条（节选）　在公共秩序方面，重点治理下列影响公共秩序的不文明行为：（一）开展商业、文体等活动时，产生噪音、造成交通拥堵干扰他人正常生活、工作和学习的；（二）中午和夜间在住宅区、居民集中区、文教区和疗养区从事产生噪声污染的室内装修、家具加工等活动。
列举事项的分项归属
-/
def check_f2c5ccbe066d_31 : Rule :=
  ⟨"在公共秩序方面，重点治理下列影响公共秩序的不文明行为：", .candidate, ["开展商业、文体等活动时，产生噪音、造成交通拥堵干扰他人正常生活、工作和学习的", "中午和夜间在住宅区、居民集中区、文教区和疗养区从事产生噪声污染的室内装修、家具加工等活动"]⟩
theorem rule_f2c5ccbe066d_31 (e : Evidence) :
    confirmed check_f2c5ccbe066d_31 e = true ↔ e.sameCase = true ∧ e.common check_f2c5ccbe066d_31.head = .yes ∧
      (∃ s ∈ check_f2c5ccbe066d_31.items, matched check_f2c5ccbe066d_31 e s = true) ∧
      (requiresAll check_f2c5ccbe066d_31.mode = true → ∀ s ∈ check_f2c5ccbe066d_31.items, accounted check_f2c5ccbe066d_31 e s = true) :=
  confirmed_iff check_f2c5ccbe066d_31 e
set_option maxRecDepth 4096 in
example : tests check_f2c5ccbe066d_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三十二条（节选）　在公共卫生方面，重点治理下列破坏公共环境的不文明行为：（一）乱扔垃圾，随地吐痰、便溺；（二）随意涂写刻画、张挂物品、张贴宣传品等；（三）驾驶或者乘坐机动车时，向车外抛物；（四）擅自占用城镇道路、广场、桥梁、人行天桥、地下通道或者景区景点等公共场所堆放物品、设置广告、兜售经营等。
列举事项的分项归属
-/
def check_f2c5ccbe066d_32 : Rule :=
  ⟨"在公共卫生方面，重点治理下列破坏公共环境的不文明行为：", .candidate, ["乱扔垃圾，随地吐痰、便溺", "随意涂写刻画、张挂物品、张贴宣传品等", "驾驶或者乘坐机动车时，向车外抛物", "擅自占用城镇道路、广场、桥梁、人行天桥、地下通道或者景区景点等公共场所堆放物品、设置广告、兜售经营等"]⟩
theorem rule_f2c5ccbe066d_32 (e : Evidence) :
    confirmed check_f2c5ccbe066d_32 e = true ↔ e.sameCase = true ∧ e.common check_f2c5ccbe066d_32.head = .yes ∧
      (∃ s ∈ check_f2c5ccbe066d_32.items, matched check_f2c5ccbe066d_32 e s = true) ∧
      (requiresAll check_f2c5ccbe066d_32.mode = true → ∀ s ∈ check_f2c5ccbe066d_32.items, accounted check_f2c5ccbe066d_32 e s = true) :=
  confirmed_iff check_f2c5ccbe066d_32 e
set_option maxRecDepth 4096 in
example : tests check_f2c5ccbe066d_32 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第三十三条（节选）　在公共安全方面，重点治理下列妨害公共安全的不文明行为：（一）乘坐公共交通车辆时与司机攀谈、争吵，拉扯打骂司机；（二）从建筑物或构筑物内向外抛掷物品；（三）遛狗时未用牵引绳牵领大型犬只或者未给烈性犬佩戴嘴套。
列举事项的分项归属
-/
def check_f2c5ccbe066d_33 : Rule :=
  ⟨"在公共安全方面，重点治理下列妨害公共安全的不文明行为：", .candidate, ["乘坐公共交通车辆时与司机攀谈、争吵，拉扯打骂司机", "从建筑物或构筑物内向外抛掷物品", "遛狗时未用牵引绳牵领大型犬只或者未给烈性犬佩戴嘴套"]⟩
theorem rule_f2c5ccbe066d_33 (e : Evidence) :
    confirmed check_f2c5ccbe066d_33 e = true ↔ e.sameCase = true ∧ e.common check_f2c5ccbe066d_33.head = .yes ∧
      (∃ s ∈ check_f2c5ccbe066d_33.items, matched check_f2c5ccbe066d_33 e s = true) ∧
      (requiresAll check_f2c5ccbe066d_33.mode = true → ∀ s ∈ check_f2c5ccbe066d_33.items, accounted check_f2c5ccbe066d_33 e s = true) :=
  confirmed_iff check_f2c5ccbe066d_33 e
set_option maxRecDepth 4096 in
example : tests check_f2c5ccbe066d_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
