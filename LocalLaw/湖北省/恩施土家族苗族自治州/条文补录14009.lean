import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第十五条（节选）　编制传统村落、民族村寨保护和利用方案应当包括下列内容：（一）保护原则、保护范围、保护对象、保护要求；（二）核心保护区、建设控制地带、风貌协调区的划定；（三）传统格局、历史风貌保护；（四）传统建筑、特色民居、历史环境要素、文物古迹保护；（五）非物质文化遗产保护传承；（六）基础设施、公共服务设施、生态环境改善；（七）利用与发展项目；（八）法律法规规定的其他内容。
逐项要求的履行记录
-/
def check_d877b82cdf5d_15 : Rule :=
  ⟨"编制传统村落、民族村寨保护和利用方案应当包括下列内容：", .duty, ["保护原则、保护范围、保护对象、保护要求", "核心保护区、建设控制地带、风貌协调区的划定", "传统格局、历史风貌保护", "传统建筑、特色民居、历史环境要素、文物古迹保护", "非物质文化遗产保护传承", "基础设施、公共服务设施、生态环境改善", "利用与发展项目", "法律法规规定的其他内容"]⟩
theorem rule_d877b82cdf5d_15 (e : Evidence) :
    confirmed check_d877b82cdf5d_15 e = true ↔ e.sameCase = true ∧ e.common check_d877b82cdf5d_15.head = .yes ∧
      (∃ s ∈ check_d877b82cdf5d_15.items, matched check_d877b82cdf5d_15 e s = true) ∧
      (requiresAll check_d877b82cdf5d_15.mode = true → ∀ s ∈ check_d877b82cdf5d_15.items, accounted check_d877b82cdf5d_15 e s = true) :=
  confirmed_iff check_d877b82cdf5d_15 e
set_option maxRecDepth 4096 in
example : tests check_d877b82cdf5d_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第十七条（节选）　传统村落、民族村寨的保护内容包括：（一）具有地域、民族特色的整体风貌；（二）传统建筑、特色民居、历史环境要素、文物古迹；（三）非物质文化遗产及其相关的实物、场所；（四）生态环境、人居环境；（五）法律法规规定的其他内容。
列举事项的分项归属
-/
def check_d877b82cdf5d_17 : Rule :=
  ⟨"传统村落、民族村寨的保护内容包括：", .candidate, ["具有地域、民族特色的整体风貌", "传统建筑、特色民居、历史环境要素、文物古迹", "非物质文化遗产及其相关的实物、场所", "生态环境、人居环境", "法律法规规定的其他内容"]⟩
theorem rule_d877b82cdf5d_17 (e : Evidence) :
    confirmed check_d877b82cdf5d_17 e = true ↔ e.sameCase = true ∧ e.common check_d877b82cdf5d_17.head = .yes ∧
      (∃ s ∈ check_d877b82cdf5d_17.items, matched check_d877b82cdf5d_17 e s = true) ∧
      (requiresAll check_d877b82cdf5d_17.mode = true → ∀ s ∈ check_d877b82cdf5d_17.items, accounted check_d877b82cdf5d_17 e s = true) :=
  confirmed_iff check_d877b82cdf5d_17 e
set_option maxRecDepth 4096 in
example : tests check_d877b82cdf5d_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十四条（节选）　农村环境卫生应当符合以下要求：（一）公路铁路沿线以及人员密集的公共区域无暴露的生活垃圾、建筑垃圾和农业投入品废弃物；（二）房前屋后整洁干净，无垃圾杂物和乱搭乱建；（三）河渠塘沟水面无漂浮垃圾，无黑臭水体；（四）其他农村环境卫生整治工作的要求。
逐项要求的履行记录
-/
def check_5dcd7165284e_14 : Rule :=
  ⟨"农村环境卫生应当符合以下要求：", .duty, ["公路铁路沿线以及人员密集的公共区域无暴露的生活垃圾、建筑垃圾和农业投入品废弃物", "房前屋后整洁干净，无垃圾杂物和乱搭乱建", "河渠塘沟水面无漂浮垃圾，无黑臭水体", "其他农村环境卫生整治工作的要求"]⟩
theorem rule_5dcd7165284e_14 (e : Evidence) :
    confirmed check_5dcd7165284e_14 e = true ↔ e.sameCase = true ∧ e.common check_5dcd7165284e_14.head = .yes ∧
      (∃ s ∈ check_5dcd7165284e_14.items, matched check_5dcd7165284e_14 e s = true) ∧
      (requiresAll check_5dcd7165284e_14.mode = true → ∀ s ∈ check_5dcd7165284e_14.items, accounted check_5dcd7165284e_14 e s = true) :=
  confirmed_iff check_5dcd7165284e_14 e
set_option maxRecDepth 4096 in
example : tests check_5dcd7165284e_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
