import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第二十四条（节选）　城市公共汽车客运的驾驶员、乘务员从事运营服务时，应当遵守以下规定：（一）佩戴服务标志，遵守服务规范，衣着整洁，语言文明，礼貌待客；（二）在规定的线路上运营，依次进出站点，不得到站不停、无故拒载、追抢客源、滞站揽客，不得在站点外上下乘客、中途甩客、中途调头；（三）行驶途中，不得吸烟、闲谈、打电话、浏览电子设备等；（四）维护城市公共汽车场站和车厢内的正常运营秩序，播报线路名称、走向和停靠站，提示安全注意事项；（五）为老、幼、病、残、孕乘客提供必要的帮助；（六）发生突发事件时应当及时处置，保护乘客安全，不得先于乘客弃车逃离；（七）适时开启车辆通风换气设备，装有空调的车辆按规定开启冷暖空调设备；（八）维持车内秩序，发现车内有盗窃、诈骗、侵犯乘客人身安全等违法犯罪行为，及时报警并协助公安机关调查处理；（九）依法应当遵守的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_a33f5a33cc2b_24 : Rule :=
  ⟨"城市公共汽车客运的驾驶员、乘务员从事运营服务时，应当遵守以下规定：", .duty, ["佩戴服务标志，遵守服务规范，衣着整洁，语言文明，礼貌待客", "在规定的线路上运营，依次进出站点，不得到站不停、无故拒载、追抢客源、滞站揽客，不得在站点外上下乘客、中途甩客、中途调头", "行驶途中，不得吸烟、闲谈、打电话、浏览电子设备等", "维护城市公共汽车场站和车厢内的正常运营秩序，播报线路名称、走向和停靠站，提示安全注意事项", "为老、幼、病、残、孕乘客提供必要的帮助", "发生突发事件时应当及时处置，保护乘客安全，不得先于乘客弃车逃离", "适时开启车辆通风换气设备，装有空调的车辆按规定开启冷暖空调设备", "维持车内秩序，发现车内有盗窃、诈骗、侵犯乘客人身安全等违法犯罪行为，及时报警并协助公安机关调查处理", "依法应当遵守的其他规定"]⟩
theorem rule_a33f5a33cc2b_24 (e : Evidence) :
    confirmed check_a33f5a33cc2b_24 e = true ↔ e.sameCase = true ∧ e.common check_a33f5a33cc2b_24.head = .yes ∧
      (∃ s ∈ check_a33f5a33cc2b_24.items, matched check_a33f5a33cc2b_24 e s = true) ∧
      (requiresAll check_a33f5a33cc2b_24.mode = true → ∀ s ∈ check_a33f5a33cc2b_24.items, accounted check_a33f5a33cc2b_24 e s = true) :=
  confirmed_iff check_a33f5a33cc2b_24 e
set_option maxRecDepth 4096 in
example : tests check_a33f5a33cc2b_24 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第十四条（节选）　绿地建设责任按照下列规定确定：（一）城市公共绿地、行道树、干道绿化带及滨河绿化带由城市绿化主管部门负责；（二）防护绿地由有关管理单位负责；（三）生产绿地由城市绿化主管部门或者有关建设单位负责；（四）居住区绿地由开发建设单位负责；（五）单位附属绿地由所属单位负责；（六）六个月内未开工建设的工程建设项目用地，由土地使用权人或者建设单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_7b62e7946981_14 : Rule :=
  ⟨"绿地建设责任按照下列规定确定：", .candidate, ["城市公共绿地、行道树、干道绿化带及滨河绿化带由城市绿化主管部门负责", "防护绿地由有关管理单位负责", "生产绿地由城市绿化主管部门或者有关建设单位负责", "居住区绿地由开发建设单位负责", "单位附属绿地由所属单位负责", "六个月内未开工建设的工程建设项目用地，由土地使用权人或者建设单位负责"]⟩
theorem rule_7b62e7946981_14 (e : Evidence) :
    confirmed check_7b62e7946981_14 e = true ↔ e.sameCase = true ∧ e.common check_7b62e7946981_14.head = .yes ∧
      (∃ s ∈ check_7b62e7946981_14.items, matched check_7b62e7946981_14 e s = true) ∧
      (requiresAll check_7b62e7946981_14.mode = true → ∀ s ∈ check_7b62e7946981_14.items, accounted check_7b62e7946981_14 e s = true) :=
  confirmed_iff check_7b62e7946981_14 e
set_option maxRecDepth 4096 in
example : tests check_7b62e7946981_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第三十九条（节选）　违反本条例第二十三条规定，分别给予下列处罚：（一）擅自占用绿地的，责令限期退还、恢复原状，并按照所占绿地面积处每平方米三千元罚款；（二）临时占用绿地未在所占绿地明显位置公示有关信息的，责令限期改正；逾期不改正的，处一千元罚款；（三）临时占用绿地期满后不恢复原状的，责令限期恢复；逾期不恢复的，从逾期之日起按照所占绿地面积处每日每平方米一百元罚款；（四）占用具有紧急避险功能的公共绿地的，责令限期退还、恢复原状，并按照占用面积处每平方米一万元罚款。
连续编号分项核对·列举事项的分项归属
-/
def check_7b62e7946981_39 : Rule :=
  ⟨"违反本条例第二十三条规定，分别给予下列处罚：", .candidate, ["擅自占用绿地的，责令限期退还、恢复原状，并按照所占绿地面积处每平方米三千元罚款", "临时占用绿地未在所占绿地明显位置公示有关信息的，责令限期改正；逾期不改正的，处一千元罚款", "临时占用绿地期满后不恢复原状的，责令限期恢复；逾期不恢复的，从逾期之日起按照所占绿地面积处每日每平方米一百元罚款", "占用具有紧急避险功能的公共绿地的，责令限期退还、恢复原状，并按照占用面积处每平方米一万元罚款"]⟩
theorem rule_7b62e7946981_39 (e : Evidence) :
    confirmed check_7b62e7946981_39 e = true ↔ e.sameCase = true ∧ e.common check_7b62e7946981_39.head = .yes ∧
      (∃ s ∈ check_7b62e7946981_39.items, matched check_7b62e7946981_39 e s = true) ∧
      (requiresAll check_7b62e7946981_39.mode = true → ∀ s ∈ check_7b62e7946981_39.items, accounted check_7b62e7946981_39 e s = true) :=
  confirmed_iff check_7b62e7946981_39 e
set_option maxRecDepth 4096 in
example : tests check_7b62e7946981_39 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
