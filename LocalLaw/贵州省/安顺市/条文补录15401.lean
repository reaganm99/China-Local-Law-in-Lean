import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第十二条（节选）　城镇绿地建设责任按照下列规定确定：（一）公园绿地、广场绿地、防护绿地、公共管理与公用设施用地附属绿地、道路与交通设施用地附属绿地和区域绿地建设责任不明确的绿地，由县级以上人民政府确定的部门负责；（二）生产绿地、居住用地附属绿地、商业服务业设施附属绿地、工业用地附属绿地和物流仓储用地附属绿地，由土地使用权人负责。
连续编号分项核对·列举事项的分项归属
-/
def check_f5f96acfdd47_12 : Rule :=
  ⟨"城镇绿地建设责任按照下列规定确定：", .candidate, ["公园绿地、广场绿地、防护绿地、公共管理与公用设施用地附属绿地、道路与交通设施用地附属绿地和区域绿地建设责任不明确的绿地，由县级以上人民政府确定的部门负责", "生产绿地、居住用地附属绿地、商业服务业设施附属绿地、工业用地附属绿地和物流仓储用地附属绿地，由土地使用权人负责"]⟩
theorem rule_f5f96acfdd47_12 (e : Evidence) :
    confirmed check_f5f96acfdd47_12 e = true ↔ e.sameCase = true ∧ e.common check_f5f96acfdd47_12.head = .yes ∧
      (∃ s ∈ check_f5f96acfdd47_12.items, matched check_f5f96acfdd47_12 e s = true) ∧
      (requiresAll check_f5f96acfdd47_12.mode = true → ∀ s ∈ check_f5f96acfdd47_12.items, accounted check_f5f96acfdd47_12 e s = true) :=
  confirmed_iff check_f5f96acfdd47_12 e
set_option maxRecDepth 4096 in
example : tests check_f5f96acfdd47_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十六条（节选）　公民应当遵守下列乡村文明行为规范：（一）遵守村规民约，发扬邻里互助，维护乡村良俗，养成文明健康生活方式；（二）保护传统民居，培育文明乡风，传承乡土文化，建设生态宜居环境；（三）不私搭、乱建建（构）筑物；（四）不占用公路或者公共活动场所堆放、晾晒农作物以及操办婚丧酒席等；（五）注重室内整洁和房前屋后环境卫生；（六）不乱丢弃农药、化肥、兽药等包装物及农用塑料薄膜等农业生产废弃物；（七）禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质；（八）其他乡村文明的行为规范。
连续编号分项核对·逐项要求的履行记录
-/
def check_edc6d03ca419_16 : Rule :=
  ⟨"公民应当遵守下列乡村文明行为规范：", .duty, ["遵守村规民约，发扬邻里互助，维护乡村良俗，养成文明健康生活方式", "保护传统民居，培育文明乡风，传承乡土文化，建设生态宜居环境", "不私搭、乱建建（构）筑物", "不占用公路或者公共活动场所堆放、晾晒农作物以及操办婚丧酒席等", "注重室内整洁和房前屋后环境卫生", "不乱丢弃农药、化肥、兽药等包装物及农用塑料薄膜等农业生产废弃物", "禁止在人口集中地区、机场周围、交通干线附近以及省级以上人民政府划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质", "其他乡村文明的行为规范"]⟩
theorem rule_edc6d03ca419_16 (e : Evidence) :
    confirmed check_edc6d03ca419_16 e = true ↔ e.sameCase = true ∧ e.common check_edc6d03ca419_16.head = .yes ∧
      (∃ s ∈ check_edc6d03ca419_16.items, matched check_edc6d03ca419_16 e s = true) ∧
      (requiresAll check_edc6d03ca419_16.mode = true → ∀ s ∈ check_edc6d03ca419_16.items, accounted check_edc6d03ca419_16 e s = true) :=
  confirmed_iff check_edc6d03ca419_16 e
set_option maxRecDepth 4096 in
example : tests check_edc6d03ca419_16 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十六条（节选）　在校园方面，重点治理下列不文明行为：（一）破坏校园卫生环境、生态环境；（二）校园霸凌、欺凌；（三）侮辱、谩骂、威胁、体罚学生或者扰乱校园教育教学秩序；（四）校园内其他的不文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_edc6d03ca419_26 : Rule :=
  ⟨"在校园方面，重点治理下列不文明行为：", .candidate, ["破坏校园卫生环境、生态环境", "校园霸凌、欺凌", "侮辱、谩骂、威胁、体罚学生或者扰乱校园教育教学秩序", "校园内其他的不文明行为"]⟩
theorem rule_edc6d03ca419_26 (e : Evidence) :
    confirmed check_edc6d03ca419_26 e = true ↔ e.sameCase = true ∧ e.common check_edc6d03ca419_26.head = .yes ∧
      (∃ s ∈ check_edc6d03ca419_26.items, matched check_edc6d03ca419_26 e s = true) ∧
      (requiresAll check_edc6d03ca419_26.mode = true → ∀ s ∈ check_edc6d03ca419_26.items, accounted check_edc6d03ca419_26 e s = true) :=
  confirmed_iff check_edc6d03ca419_26 e
set_option maxRecDepth 4096 in
example : tests check_edc6d03ca419_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
