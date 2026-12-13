import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十一条（节选）　在公共秩序方面，重点治理下列不文明行为：（一）跳广场舞、抽打陀螺、甩响鞭等，超过音量限制标准，影响他人正常工作、学习、生活；（二）破坏公共设施；（三）占用公共场地、绿地、通道、设施停放车辆或者堆放物品；（四）携带犬只等宠物出户，未束链牵领、未及时清理排泄物、未主动避让他人；（五）其他应当重点治理损害公共秩序的不文明行为。
列举事项的分项归属
-/
def check_edc6d03ca419_21 : Rule :=
  ⟨"在公共秩序方面，重点治理下列不文明行为：", .candidate, ["跳广场舞、抽打陀螺、甩响鞭等，超过音量限制标准，影响他人正常工作、学习、生活", "破坏公共设施", "占用公共场地、绿地、通道、设施停放车辆或者堆放物品", "携带犬只等宠物出户，未束链牵领、未及时清理排泄物、未主动避让他人", "其他应当重点治理损害公共秩序的不文明行为"]⟩
theorem rule_edc6d03ca419_21 (e : Evidence) :
    confirmed check_edc6d03ca419_21 e = true ↔ e.sameCase = true ∧ e.common check_edc6d03ca419_21.head = .yes ∧
      (∃ s ∈ check_edc6d03ca419_21.items, matched check_edc6d03ca419_21 e s = true) ∧
      (requiresAll check_edc6d03ca419_21.mode = true → ∀ s ∈ check_edc6d03ca419_21.items, accounted check_edc6d03ca419_21 e s = true) :=
  confirmed_iff check_edc6d03ca419_21 e
set_option maxRecDepth 4096 in
example : tests check_edc6d03ca419_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十四条（节选）　在经营活动方面，重点治理下列不文明行为：（一）占用道路、河道（滩）、公共场所、绿地、生态廊道等从事经营活动；（二）提供不实的经营、服务信息，纠缠、辱骂顾客，争抢客源；（三）强买强卖；（四）超过音量限制标准叫卖商品或者播放商业广告；（五）其他应当重点治理的不文明经营行为。
列举事项的分项归属
-/
def check_edc6d03ca419_24 : Rule :=
  ⟨"在经营活动方面，重点治理下列不文明行为：", .candidate, ["占用道路、河道（滩）、公共场所、绿地、生态廊道等从事经营活动", "提供不实的经营、服务信息，纠缠、辱骂顾客，争抢客源", "强买强卖", "超过音量限制标准叫卖商品或者播放商业广告", "其他应当重点治理的不文明经营行为"]⟩
theorem rule_edc6d03ca419_24 (e : Evidence) :
    confirmed check_edc6d03ca419_24 e = true ↔ e.sameCase = true ∧ e.common check_edc6d03ca419_24.head = .yes ∧
      (∃ s ∈ check_edc6d03ca419_24.items, matched check_edc6d03ca419_24 e s = true) ∧
      (requiresAll check_edc6d03ca419_24.mode = true → ∀ s ∈ check_edc6d03ca419_24.items, accounted check_edc6d03ca419_24 e s = true) :=
  confirmed_iff check_edc6d03ca419_24 e
set_option maxRecDepth 4096 in
example : tests check_edc6d03ca419_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十五条（节选）　在旅游方面，重点治理下列不文明行为：（一）不按照景区标识标牌的指示、引导，进入未开放、未开发区域旅游；（二）采摘花果、钉拴林木、挖掘花草树根；（三）在文物、景物、树木或者设施上刻划、涂写、张贴、攀爬；（四）在景区拍摄低俗影像；（五）其他应当重点治理的不文明旅游行为。
列举事项的分项归属
-/
def check_edc6d03ca419_25 : Rule :=
  ⟨"在旅游方面，重点治理下列不文明行为：", .candidate, ["不按照景区标识标牌的指示、引导，进入未开放、未开发区域旅游", "采摘花果、钉拴林木、挖掘花草树根", "在文物、景物、树木或者设施上刻划、涂写、张贴、攀爬", "在景区拍摄低俗影像", "其他应当重点治理的不文明旅游行为"]⟩
theorem rule_edc6d03ca419_25 (e : Evidence) :
    confirmed check_edc6d03ca419_25 e = true ↔ e.sameCase = true ∧ e.common check_edc6d03ca419_25.head = .yes ∧
      (∃ s ∈ check_edc6d03ca419_25.items, matched check_edc6d03ca419_25 e s = true) ∧
      (requiresAll check_edc6d03ca419_25.mode = true → ∀ s ∈ check_edc6d03ca419_25.items, accounted check_edc6d03ca419_25 e s = true) :=
  confirmed_iff check_edc6d03ca419_25 e
set_option maxRecDepth 4096 in
example : tests check_edc6d03ca419_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十七条（节选）　在婚丧祭祀方面，重点治理下列不文明行为：（一）以婚嫁丧葬之名大操大办酒席；（二）迎亲时，在街道、公园、小区等处随意抛砸鸡蛋、油漆等低俗闹婚的；（三）以过生日、搬家、升学、满月等名目滥办酒席，索要收受财物；（四）在道路、城区河堤、居民小区、公园等公共场所焚烧冥纸、逝者遗物和其他丧葬祭奠物品；（五）其他应当重点治理的不文明行为。
列举事项的分项归属
-/
def check_edc6d03ca419_27 : Rule :=
  ⟨"在婚丧祭祀方面，重点治理下列不文明行为：", .candidate, ["以婚嫁丧葬之名大操大办酒席", "迎亲时，在街道、公园、小区等处随意抛砸鸡蛋、油漆等低俗闹婚的", "以过生日、搬家、升学、满月等名目滥办酒席，索要收受财物", "在道路、城区河堤、居民小区、公园等公共场所焚烧冥纸、逝者遗物和其他丧葬祭奠物品", "其他应当重点治理的不文明行为"]⟩
theorem rule_edc6d03ca419_27 (e : Evidence) :
    confirmed check_edc6d03ca419_27 e = true ↔ e.sameCase = true ∧ e.common check_edc6d03ca419_27.head = .yes ∧
      (∃ s ∈ check_edc6d03ca419_27.items, matched check_edc6d03ca419_27 e s = true) ∧
      (requiresAll check_edc6d03ca419_27.mode = true → ∀ s ∈ check_edc6d03ca419_27.items, accounted check_edc6d03ca419_27 e s = true) :=
  confirmed_iff check_edc6d03ca419_27 e
set_option maxRecDepth 4096 in
example : tests check_edc6d03ca419_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
