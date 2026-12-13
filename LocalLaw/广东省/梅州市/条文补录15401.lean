import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第二十七条（节选）　市、县（市、区）人民政府及其有关部门结合本地资源实际，在以下方面培育孵化可持续运营的文体产业品牌：（一）客家山歌、广东汉剧、烧火龙、杯花舞等非遗表演；（二）客家菜、茶、酒等非遗饮食；（三）陶瓷、木雕等传统工艺与文创；（四）客家围龙屋等古民居活化利用；（五）客家文化博物馆、非遗街区等文旅体验；（六）足球赛事、青少年足球培训等体育活动。
连续编号分项核对·列举事项的分项归属
-/
def check_ca920355f6b8_27 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门结合本地资源实际，在以下方面培育孵化可持续运营的文体产业品牌：", .candidate, ["客家山歌、广东汉剧、烧火龙、杯花舞等非遗表演", "客家菜、茶、酒等非遗饮食", "陶瓷、木雕等传统工艺与文创", "客家围龙屋等古民居活化利用", "客家文化博物馆、非遗街区等文旅体验", "足球赛事、青少年足球培训等体育活动"]⟩
theorem rule_ca920355f6b8_27 (e : Evidence) :
    confirmed check_ca920355f6b8_27 e = true ↔ e.sameCase = true ∧ e.common check_ca920355f6b8_27.head = .yes ∧
      (∃ s ∈ check_ca920355f6b8_27.items, matched check_ca920355f6b8_27 e s = true) ∧
      (requiresAll check_ca920355f6b8_27.mode = true → ∀ s ∈ check_ca920355f6b8_27.items, accounted check_ca920355f6b8_27 e s = true) :=
  confirmed_iff check_ca920355f6b8_27 e
set_option maxRecDepth 4096 in
example : tests check_ca920355f6b8_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第二十四条（节选）　在崇尚绿色健康生活方面，倡导下列行为：（一）低碳生活，节约水、电、燃油、燃气等资源，优先使用环保产品、清洁能源，践行绿色节能的生活方式，减少使用不可降解塑料袋、一次性餐具等；（二）出行优先选择步行、使用非机动车或者乘坐公共交通工具；（三）理性消费，爱惜粮食，拒绝铺张浪费，聚餐使用公筷公勺，鼓励分餐制；（四）实施绿色殡葬，丧事从简，推行节地生态安葬，采取文明低碳祭祀；（五）婚事新办，破除大操大办、人情攀比等不良习俗；（六）尊重自然、爱护自然，保护生态环境，革除滥食野生动物的陋习；（七）其他绿色健康文明行为。
连续编号分项核对·列举事项的分项归属
-/
def check_33f646c2e048_24 : Rule :=
  ⟨"在崇尚绿色健康生活方面，倡导下列行为：", .candidate, ["低碳生活，节约水、电、燃油、燃气等资源，优先使用环保产品、清洁能源，践行绿色节能的生活方式，减少使用不可降解塑料袋、一次性餐具等", "出行优先选择步行、使用非机动车或者乘坐公共交通工具", "理性消费，爱惜粮食，拒绝铺张浪费，聚餐使用公筷公勺，鼓励分餐制", "实施绿色殡葬，丧事从简，推行节地生态安葬，采取文明低碳祭祀", "婚事新办，破除大操大办、人情攀比等不良习俗", "尊重自然、爱护自然，保护生态环境，革除滥食野生动物的陋习", "其他绿色健康文明行为"]⟩
theorem rule_33f646c2e048_24 (e : Evidence) :
    confirmed check_33f646c2e048_24 e = true ↔ e.sameCase = true ∧ e.common check_33f646c2e048_24.head = .yes ∧
      (∃ s ∈ check_33f646c2e048_24.items, matched check_33f646c2e048_24 e s = true) ∧
      (requiresAll check_33f646c2e048_24.mode = true → ∀ s ∈ check_33f646c2e048_24.items, accounted check_33f646c2e048_24 e s = true) :=
  confirmed_iff check_33f646c2e048_24 e
set_option maxRecDepth 4096 in
example : tests check_33f646c2e048_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第七条（节选）　市人民政府依法组织有关部门制定、完善以下海绵城市建设标准或者规范：（一）海绵城市建设相关的规划设计、工程施工、竣工验收、运营维护的地方标准规范，施工图审查要点等；（二）本市海绵城市设计方法、关键参数、植物选型指引等；（三）本市海绵城市建设规划设计、材料、施工、运营维护定额标准等。
连续编号分项核对·列举事项的分项归属
-/
def check_28e0f18d3994_7 : Rule :=
  ⟨"市人民政府依法组织有关部门制定、完善以下海绵城市建设标准或者规范：", .candidate, ["海绵城市建设相关的规划设计、工程施工、竣工验收、运营维护的地方标准规范，施工图审查要点等", "本市海绵城市设计方法、关键参数、植物选型指引等", "本市海绵城市建设规划设计、材料、施工、运营维护定额标准等"]⟩
theorem rule_28e0f18d3994_7 (e : Evidence) :
    confirmed check_28e0f18d3994_7 e = true ↔ e.sameCase = true ∧ e.common check_28e0f18d3994_7.head = .yes ∧
      (∃ s ∈ check_28e0f18d3994_7.items, matched check_28e0f18d3994_7 e s = true) ∧
      (requiresAll check_28e0f18d3994_7.mode = true → ∀ s ∈ check_28e0f18d3994_7.items, accounted check_28e0f18d3994_7 e s = true) :=
  confirmed_iff check_28e0f18d3994_7 e
set_option maxRecDepth 4096 in
example : tests check_28e0f18d3994_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
