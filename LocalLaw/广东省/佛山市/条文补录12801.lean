import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十二条（节选）　践行绿色发展理念，培养低碳生活方式：（一）理性消费，不攀比，拒绝铺张浪费；（二）合理配餐，适量取餐，文明节约用餐，践行光盘行动；（三）绿色出行，尽量使用公共交通工具；（四）其他绿色环保的生活方式。
列举事项的分项归属
-/
def check_8449a2a20fc1_22 : Rule :=
  ⟨"践行绿色发展理念，培养低碳生活方式：", .candidate, ["理性消费，不攀比，拒绝铺张浪费", "合理配餐，适量取餐，文明节约用餐，践行光盘行动", "绿色出行，尽量使用公共交通工具", "其他绿色环保的生活方式"]⟩
theorem rule_8449a2a20fc1_22 (e : Evidence) :
    confirmed check_8449a2a20fc1_22 e = true ↔ e.sameCase = true ∧ e.common check_8449a2a20fc1_22.head = .yes ∧
      (∃ s ∈ check_8449a2a20fc1_22.items, matched check_8449a2a20fc1_22 e s = true) ∧
      (requiresAll check_8449a2a20fc1_22.mode = true → ∀ s ∈ check_8449a2a20fc1_22.items, accounted check_8449a2a20fc1_22 e s = true) :=
  confirmed_iff check_8449a2a20fc1_22 e
set_option maxRecDepth 4096 in
example : tests check_8449a2a20fc1_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第二十三条（节选）　推行移风易俗，培养文明健康的生活方式：（一）文明用餐，推行分餐制、使用公筷公勺；（二）不过度饮酒、不强行劝酒；（三）喜事新办简办，不收红包、礼金，不恶俗闹婚；（四）厚养薄葬，实施绿色生态殡葬，环保祭祀，不在城市道路、住宅小区、公园、广场、河堤等区域焚烧纸钱和祭品；（五）友善互助，尊重他人隐私和生活方式；（六）其他文明健康的生活方式。
列举事项的分项归属
-/
def check_8449a2a20fc1_23 : Rule :=
  ⟨"推行移风易俗，培养文明健康的生活方式：", .candidate, ["文明用餐，推行分餐制、使用公筷公勺", "不过度饮酒、不强行劝酒", "喜事新办简办，不收红包、礼金，不恶俗闹婚", "厚养薄葬，实施绿色生态殡葬，环保祭祀，不在城市道路、住宅小区、公园、广场、河堤等区域焚烧纸钱和祭品", "友善互助，尊重他人隐私和生活方式", "其他文明健康的生活方式"]⟩
theorem rule_8449a2a20fc1_23 (e : Evidence) :
    confirmed check_8449a2a20fc1_23 e = true ↔ e.sameCase = true ∧ e.common check_8449a2a20fc1_23.head = .yes ∧
      (∃ s ∈ check_8449a2a20fc1_23.items, matched check_8449a2a20fc1_23 e s = true) ∧
      (requiresAll check_8449a2a20fc1_23.mode = true → ∀ s ∈ check_8449a2a20fc1_23.items, accounted check_8449a2a20fc1_23 e s = true) :=
  confirmed_iff check_8449a2a20fc1_23 e
set_option maxRecDepth 4096 in
example : tests check_8449a2a20fc1_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
