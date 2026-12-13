import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第三条（节选）　省人大常委会讨论、决定重大事项，应当坚持党的领导、人民当家做主、依法治国有机统一，坚持围绕中心服务大局，坚持从实际出发的原则。
核对同一事项的多项行动记录
-/
def check_cd7700c51e5c_3 : Rule :=
  ⟨"省人大常委会讨论、决定重大事项，应当", ["坚持党的领导、人民当家做主、依法治国有机统一", "坚持围绕中心服务大局", "坚持从实际出发的原则"]⟩
theorem rule_cd7700c51e5c_3 (e : Evidence) :
    (review check_cd7700c51e5c_3 e = .supported ↔
      check_cd7700c51e5c_3.actions ≠ [] ∧ e.scope check_cd7700c51e5c_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cd7700c51e5c_3.actions, e.action s = .yes) ∧
    (review check_cd7700c51e5c_3 e = .gap ↔
      check_cd7700c51e5c_3.actions ≠ [] ∧ e.scope check_cd7700c51e5c_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cd7700c51e5c_3.actions, e.action s = .no) :=
  outcomes check_cd7700c51e5c_3 e
example : tests check_cd7700c51e5c_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第十八条（节选）　省人民政府应当构建全省统一开放、运行高效的公共资源交易体系，推行公共资源全程电子化交易。
核对同一事项的多项行动记录
-/
def check_b0874dab98fa_18 : Rule :=
  ⟨"省人民政府应当", ["构建全省统一开放、运行高效的公共资源交易体系", "推行公共资源全程电子化交易"]⟩
theorem rule_b0874dab98fa_18 (e : Evidence) :
    (review check_b0874dab98fa_18 e = .supported ↔
      check_b0874dab98fa_18.actions ≠ [] ∧ e.scope check_b0874dab98fa_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b0874dab98fa_18.actions, e.action s = .yes) ∧
    (review check_b0874dab98fa_18 e = .gap ↔
      check_b0874dab98fa_18.actions ≠ [] ∧ e.scope check_b0874dab98fa_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b0874dab98fa_18.actions, e.action s = .no) :=
  outcomes check_b0874dab98fa_18 e
example : tests check_b0874dab98fa_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第三条（节选）　促进民族团结进步应当坚持中国共产党的领导，坚持中国特色社会主义道路，坚持维护祖国统一，坚持各民族一律平等，坚持和完善民族区域自治制度，坚持各民族共同团结奋斗、共同繁荣发展，坚持打牢中华民族共同体的思想基础，坚持依法治国。
核对同一事项的多项行动记录
-/
def check_6692b44af5fb_3 : Rule :=
  ⟨"促进民族团结进步应当", ["坚持中国共产党的领导", "坚持中国特色社会主义道路", "坚持维护祖国统一", "坚持各民族一律平等", "坚持和完善民族区域自治制度", "坚持各民族共同团结奋斗、共同繁荣发展", "坚持打牢中华民族共同体的思想基础", "坚持依法治国"]⟩
theorem rule_6692b44af5fb_3 (e : Evidence) :
    (review check_6692b44af5fb_3 e = .supported ↔
      check_6692b44af5fb_3.actions ≠ [] ∧ e.scope check_6692b44af5fb_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6692b44af5fb_3.actions, e.action s = .yes) ∧
    (review check_6692b44af5fb_3 e = .gap ↔
      check_6692b44af5fb_3.actions ≠ [] ∧ e.scope check_6692b44af5fb_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6692b44af5fb_3.actions, e.action s = .no) :=
  outcomes check_6692b44af5fb_3 e
example : tests check_6692b44af5fb_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第八条（节选）　广播、电视、报刊和新媒体等应当发挥舆论宣传引导监督作用，营造良好的社会诚信氛围。
核对同一事项的多项行动记录
-/
def check_5798ff94b3e4_8 : Rule :=
  ⟨"广播、电视、报刊和新媒体等应当", ["发挥舆论宣传引导监督作用", "营造良好的社会诚信氛围"]⟩
theorem rule_5798ff94b3e4_8 (e : Evidence) :
    (review check_5798ff94b3e4_8 e = .supported ↔
      check_5798ff94b3e4_8.actions ≠ [] ∧ e.scope check_5798ff94b3e4_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5798ff94b3e4_8.actions, e.action s = .yes) ∧
    (review check_5798ff94b3e4_8 e = .gap ↔
      check_5798ff94b3e4_8.actions ≠ [] ∧ e.scope check_5798ff94b3e4_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5798ff94b3e4_8.actions, e.action s = .no) :=
  outcomes check_5798ff94b3e4_8 e
example : tests check_5798ff94b3e4_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第十七条（节选）　宗教院校应当坚持正确的办学方向，建立健全内部管理和运行机制，合理设置课程，加强师资队伍建设和日常教学管理，开展宗教学术研究，提高办学质量。
核对同一事项的多项行动记录
-/
def check_f3c20823b84a_17 : Rule :=
  ⟨"宗教院校应当", ["坚持正确的办学方向", "建立健全内部管理和运行机制", "合理设置课程", "加强师资队伍建设和日常教学管理", "开展宗教学术研究", "提高办学质量"]⟩
theorem rule_f3c20823b84a_17 (e : Evidence) :
    (review check_f3c20823b84a_17 e = .supported ↔
      check_f3c20823b84a_17.actions ≠ [] ∧ e.scope check_f3c20823b84a_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f3c20823b84a_17.actions, e.action s = .yes) ∧
    (review check_f3c20823b84a_17 e = .gap ↔
      check_f3c20823b84a_17.actions ≠ [] ∧ e.scope check_f3c20823b84a_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f3c20823b84a_17.actions, e.action s = .no) :=
  outcomes check_f3c20823b84a_17 e
example : tests check_f3c20823b84a_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第三条（节选）　保护未成年人是全社会的共同责任，应当坚持最有利于未成年人的原则，依法保障未成年人平等享有生存权、发展权、受保护权、参与权等权利。
核对同一事项的多项行动记录
-/
def check_d6fcc620bbf9_3 : Rule :=
  ⟨"保护未成年人是全社会的共同责任，应当", ["坚持最有利于未成年人的原则", "依法保障未成年人平等享有生存权、发展权、受保护权、参与权等权利"]⟩
theorem rule_d6fcc620bbf9_3 (e : Evidence) :
    (review check_d6fcc620bbf9_3 e = .supported ↔
      check_d6fcc620bbf9_3.actions ≠ [] ∧ e.scope check_d6fcc620bbf9_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d6fcc620bbf9_3.actions, e.action s = .yes) ∧
    (review check_d6fcc620bbf9_3 e = .gap ↔
      check_d6fcc620bbf9_3.actions ≠ [] ∧ e.scope check_d6fcc620bbf9_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d6fcc620bbf9_3.actions, e.action s = .no) :=
  outcomes check_d6fcc620bbf9_3 e
example : tests check_d6fcc620bbf9_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
