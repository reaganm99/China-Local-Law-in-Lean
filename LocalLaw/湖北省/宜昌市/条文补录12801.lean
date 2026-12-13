import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第二十条（节选）　在公共卫生方面，重点治理下列不文明行为：（一）随地吐痰、随处便溺；（二）乱丢烟头、纸屑、塑料袋、废弃口罩等废弃物；（三）在室内公共场所、公共交通工具内等禁止吸烟场所吸烟；（四）在树木、地面、建筑物、构筑物或者其他公共设施设备上刻画、涂写、张贴；（五）在城市道路以及其他公共场所的护栏、电线杆、箱体、树木等处乱牵乱挂、晾晒衣物或者悬挂横幅、条幅；（六）机动车车辆污损、车身不洁、带泥上路、抛洒滴漏；（七）违反法律、法规的规定在城市道路以及其他公共场所占道经营。
列举事项的分项归属
-/
def check_ac409b269bea_20 : Rule :=
  ⟨"在公共卫生方面，重点治理下列不文明行为：", .candidate, ["随地吐痰、随处便溺", "乱丢烟头、纸屑、塑料袋、废弃口罩等废弃物", "在室内公共场所、公共交通工具内等禁止吸烟场所吸烟", "在树木、地面、建筑物、构筑物或者其他公共设施设备上刻画、涂写、张贴", "在城市道路以及其他公共场所的护栏、电线杆、箱体、树木等处乱牵乱挂、晾晒衣物或者悬挂横幅、条幅", "机动车车辆污损、车身不洁、带泥上路、抛洒滴漏", "违反法律、法规的规定在城市道路以及其他公共场所占道经营"]⟩
theorem rule_ac409b269bea_20 (e : Evidence) :
    confirmed check_ac409b269bea_20 e = true ↔ e.sameCase = true ∧ e.common check_ac409b269bea_20.head = .yes ∧
      (∃ s ∈ check_ac409b269bea_20.items, matched check_ac409b269bea_20 e s = true) ∧
      (requiresAll check_ac409b269bea_20.mode = true → ∀ s ∈ check_ac409b269bea_20.items, accounted check_ac409b269bea_20 e s = true) :=
  confirmed_iff check_ac409b269bea_20 e
set_option maxRecDepth 4096 in
example : tests check_ac409b269bea_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第二十一条（节选）　在公共场所秩序方面，重点治理下列不文明行为：（一）在公共场所大声喧哗、争吵谩骂，妨碍他人正常生活、学习和工作；（二）在公共交通工具上进食、嬉戏打闹，妨碍驾驶人安全驾驶，外放电子设备音量过大；（三）违反规定饲养烈性犬、大型犬，遛犬不牵绳，犬便不清理，随意遗弃犬只，干扰他人正常生活；（四）从建筑物、构筑物向外抛掷物品。
列举事项的分项归属
-/
def check_ac409b269bea_21 : Rule :=
  ⟨"在公共场所秩序方面，重点治理下列不文明行为：", .candidate, ["在公共场所大声喧哗、争吵谩骂，妨碍他人正常生活、学习和工作", "在公共交通工具上进食、嬉戏打闹，妨碍驾驶人安全驾驶，外放电子设备音量过大", "违反规定饲养烈性犬、大型犬，遛犬不牵绳，犬便不清理，随意遗弃犬只，干扰他人正常生活", "从建筑物、构筑物向外抛掷物品"]⟩
theorem rule_ac409b269bea_21 (e : Evidence) :
    confirmed check_ac409b269bea_21 e = true ↔ e.sameCase = true ∧ e.common check_ac409b269bea_21.head = .yes ∧
      (∃ s ∈ check_ac409b269bea_21.items, matched check_ac409b269bea_21 e s = true) ∧
      (requiresAll check_ac409b269bea_21.mode = true → ∀ s ∈ check_ac409b269bea_21.items, accounted check_ac409b269bea_21 e s = true) :=
  confirmed_iff check_ac409b269bea_21 e
set_option maxRecDepth 4096 in
example : tests check_ac409b269bea_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第二十二条（节选）　在生态环境方面，重点治理下列不文明行为：（一）违法生产、销售和使用不可降解塑料袋等一次性塑料制品；（二）攀折花木，践踏公共绿地，损坏草坪、树木；（三）在设限的公共区域内露天烧烤食品；（四）随意倾倒垃圾，不按照规定进行生活垃圾分类；（五）在露天场地和垃圾收集容器内焚烧秸秆、垃圾或者其他废弃物；（六）向江河、湖泊、运河、渠道、水库、水塘等水域和林地、草地、湿地等区域排放排泄物、废弃物以及未达到排放标准的污染物。
列举事项的分项归属
-/
def check_ac409b269bea_22 : Rule :=
  ⟨"在生态环境方面，重点治理下列不文明行为：", .candidate, ["违法生产、销售和使用不可降解塑料袋等一次性塑料制品", "攀折花木，践踏公共绿地，损坏草坪、树木", "在设限的公共区域内露天烧烤食品", "随意倾倒垃圾，不按照规定进行生活垃圾分类", "在露天场地和垃圾收集容器内焚烧秸秆、垃圾或者其他废弃物", "向江河、湖泊、运河、渠道、水库、水塘等水域和林地、草地、湿地等区域排放排泄物、废弃物以及未达到排放标准的污染物"]⟩
theorem rule_ac409b269bea_22 (e : Evidence) :
    confirmed check_ac409b269bea_22 e = true ↔ e.sameCase = true ∧ e.common check_ac409b269bea_22.head = .yes ∧
      (∃ s ∈ check_ac409b269bea_22.items, matched check_ac409b269bea_22 e s = true) ∧
      (requiresAll check_ac409b269bea_22.mode = true → ∀ s ∈ check_ac409b269bea_22.items, accounted check_ac409b269bea_22 e s = true) :=
  confirmed_iff check_ac409b269bea_22 e
set_option maxRecDepth 4096 in
example : tests check_ac409b269bea_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
