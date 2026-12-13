import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第三十三条（节选）　本市促进人工智能高质量发展，强化核心要素支撑，推动数据、算力、算法融合互促，推进人工智能与制造业融合创新发展。
工作措施与目标分列核对
-/
def check_d736eb92c986_33 : Rule :=
  ⟨"本市", ["促进"], "人工智能高质量发展，强化核心要素支撑，推动数据、算力、算法融合互促，推进人工智能与制造业融合创新发展"⟩
theorem rule_d736eb92c986_33 (e : Evidence) (f : String → Fact) :
    ((review check_d736eb92c986_33 e).1 = .recorded ↔
      check_d736eb92c986_33.verbs ≠ [] ∧ e.scope check_d736eb92c986_33.context = .yes ∧
      e.sameSubject check_d736eb92c986_33.subject = .yes ∧
      ∀ v ∈ check_d736eb92c986_33.verbs, e.measure v check_d736eb92c986_33.subject = .yes) ∧
    review check_d736eb92c986_33 {e with outcome := f} = ((review check_d736eb92c986_33 e).1, f check_d736eb92c986_33.subject) :=
  ⟨recorded_iff check_d736eb92c986_33 e, outcome_independent check_d736eb92c986_33 e f⟩
example : tests check_d736eb92c986_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，发挥在立法工作中的主导作用。
工作措施与目标分列核对
-/
def check_35f278c2ae71_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会", ["加强"], "对立法工作的组织协调，发挥在立法工作中的主导作用"⟩
theorem rule_35f278c2ae71_4 (e : Evidence) (f : String → Fact) :
    ((review check_35f278c2ae71_4 e).1 = .recorded ↔
      check_35f278c2ae71_4.verbs ≠ [] ∧ e.scope check_35f278c2ae71_4.context = .yes ∧
      e.sameSubject check_35f278c2ae71_4.subject = .yes ∧
      ∀ v ∈ check_35f278c2ae71_4.verbs, e.measure v check_35f278c2ae71_4.subject = .yes) ∧
    review check_35f278c2ae71_4 {e with outcome := f} = ((review check_35f278c2ae71_4 e).1, f check_35f278c2ae71_4.subject) :=
  ⟨recorded_iff check_35f278c2ae71_4 e, outcome_independent check_35f278c2ae71_4 e f⟩
example : tests check_35f278c2ae71_4 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第二十六条（节选）　鼓励企业事业单位、社会团体以及其他社会组织和个人，结合自身工作为开展劳动教育提供服务和支持。
工作措施与目标分列核对
-/
def check_7164a3c0e01f_26 : Rule :=
  ⟨"", ["鼓励"], "企业事业单位、社会团体以及其他社会组织和个人，结合自身工作为开展劳动教育提供服务和支持"⟩
theorem rule_7164a3c0e01f_26 (e : Evidence) (f : String → Fact) :
    ((review check_7164a3c0e01f_26 e).1 = .recorded ↔
      check_7164a3c0e01f_26.verbs ≠ [] ∧ e.scope check_7164a3c0e01f_26.context = .yes ∧
      e.sameSubject check_7164a3c0e01f_26.subject = .yes ∧
      ∀ v ∈ check_7164a3c0e01f_26.verbs, e.measure v check_7164a3c0e01f_26.subject = .yes) ∧
    review check_7164a3c0e01f_26 {e with outcome := f} = ((review check_7164a3c0e01f_26 e).1, f check_7164a3c0e01f_26.subject) :=
  ⟨recorded_iff check_7164a3c0e01f_26 e, outcome_independent check_7164a3c0e01f_26 e f⟩
example : tests check_7164a3c0e01f_26 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第六条（节选）　鼓励和加强城市绿化科学研究，推广应用适生植物品种和绿化先进技术，提高城市绿化的科学技术和艺术水平。
两项措施逐项核对
-/
def check_262b98132db9_6 : Rule :=
  ⟨"", ["鼓励", "加强"], "城市绿化科学研究，推广应用适生植物品种和绿化先进技术，提高城市绿化的科学技术和艺术水平"⟩
theorem rule_262b98132db9_6 (e : Evidence) (f : String → Fact) :
    ((review check_262b98132db9_6 e).1 = .recorded ↔
      check_262b98132db9_6.verbs ≠ [] ∧ e.scope check_262b98132db9_6.context = .yes ∧
      e.sameSubject check_262b98132db9_6.subject = .yes ∧
      ∀ v ∈ check_262b98132db9_6.verbs, e.measure v check_262b98132db9_6.subject = .yes) ∧
    review check_262b98132db9_6 {e with outcome := f} = ((review check_262b98132db9_6 e).1, f check_262b98132db9_6.subject) :=
  ⟨recorded_iff check_262b98132db9_6 e, outcome_independent check_262b98132db9_6 e f⟩
example : tests check_262b98132db9_6 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第十九条（节选）　本市实行永久性绿地保护制度。
工作措施与目标分列核对
-/
def check_262b98132db9_19 : Rule :=
  ⟨"本市", ["实行"], "永久性绿地保护制度"⟩
theorem rule_262b98132db9_19 (e : Evidence) (f : String → Fact) :
    ((review check_262b98132db9_19 e).1 = .recorded ↔
      check_262b98132db9_19.verbs ≠ [] ∧ e.scope check_262b98132db9_19.context = .yes ∧
      e.sameSubject check_262b98132db9_19.subject = .yes ∧
      ∀ v ∈ check_262b98132db9_19.verbs, e.measure v check_262b98132db9_19.subject = .yes) ∧
    review check_262b98132db9_19 {e with outcome := f} = ((review check_262b98132db9_19 e).1, f check_262b98132db9_19.subject) :=
  ⟨recorded_iff check_262b98132db9_19 e, outcome_independent check_262b98132db9_19 e f⟩
example : tests check_262b98132db9_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第三十六条（节选）　溧阳市人民政府及其相关部门和相关镇人民政府推行运用现代科技手段，加强对天目湖保护的监督管理。
工作措施与目标分列核对
-/
def check_766cd8f4d8c7_36 : Rule :=
  ⟨"溧阳市人民政府及其相关部门和相关镇人民政府", ["推行"], "运用现代科技手段，加强对天目湖保护的监督管理"⟩
theorem rule_766cd8f4d8c7_36 (e : Evidence) (f : String → Fact) :
    ((review check_766cd8f4d8c7_36 e).1 = .recorded ↔
      check_766cd8f4d8c7_36.verbs ≠ [] ∧ e.scope check_766cd8f4d8c7_36.context = .yes ∧
      e.sameSubject check_766cd8f4d8c7_36.subject = .yes ∧
      ∀ v ∈ check_766cd8f4d8c7_36.verbs, e.measure v check_766cd8f4d8c7_36.subject = .yes) ∧
    review check_766cd8f4d8c7_36 {e with outcome := f} = ((review check_766cd8f4d8c7_36 e).1, f check_766cd8f4d8c7_36.subject) :=
  ⟨recorded_iff check_766cd8f4d8c7_36 e, outcome_independent check_766cd8f4d8c7_36 e f⟩
example : tests check_766cd8f4d8c7_36 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第十条（节选）　本市加快推动能源绿色低碳转型，构建新能源产业体系，推进先进制造业和现代服务业深度融合。
工作措施与目标分列核对
-/
def check_5e1a84009411_10 : Rule :=
  ⟨"本市", ["加快"], "推动能源绿色低碳转型，构建新能源产业体系，推进先进制造业和现代服务业深度融合"⟩
theorem rule_5e1a84009411_10 (e : Evidence) (f : String → Fact) :
    ((review check_5e1a84009411_10 e).1 = .recorded ↔
      check_5e1a84009411_10.verbs ≠ [] ∧ e.scope check_5e1a84009411_10.context = .yes ∧
      e.sameSubject check_5e1a84009411_10.subject = .yes ∧
      ∀ v ∈ check_5e1a84009411_10.verbs, e.measure v check_5e1a84009411_10.subject = .yes) ∧
    review check_5e1a84009411_10 {e with outcome := f} = ((review check_5e1a84009411_10 e).1, f check_5e1a84009411_10.subject) :=
  ⟨recorded_iff check_5e1a84009411_10 e, outcome_independent check_5e1a84009411_10 e f⟩
example : tests check_5e1a84009411_10 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第四十条（节选）　支持旅游企业做大做强，支持有条件的旅游企业上市，支持培育和组建符合现代企业制度的旅游集团。
工作措施与目标分列核对
-/
def check_e3a47bcb1548_40 : Rule :=
  ⟨"", ["支持"], "旅游企业做大做强，支持有条件的旅游企业上市，支持培育和组建符合现代企业制度的旅游集团"⟩
theorem rule_e3a47bcb1548_40 (e : Evidence) (f : String → Fact) :
    ((review check_e3a47bcb1548_40 e).1 = .recorded ↔
      check_e3a47bcb1548_40.verbs ≠ [] ∧ e.scope check_e3a47bcb1548_40.context = .yes ∧
      e.sameSubject check_e3a47bcb1548_40.subject = .yes ∧
      ∀ v ∈ check_e3a47bcb1548_40.verbs, e.measure v check_e3a47bcb1548_40.subject = .yes) ∧
    review check_e3a47bcb1548_40 {e with outcome := f} = ((review check_e3a47bcb1548_40 e).1, f check_e3a47bcb1548_40.subject) :=
  ⟨recorded_iff check_e3a47bcb1548_40 e, outcome_independent check_e3a47bcb1548_40 e f⟩
example : tests check_e3a47bcb1548_40 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十九条（节选）　本市实行生活垃圾分类投放管理责任人（以下简称管理责任人）制度。
工作措施与目标分列核对
-/
def check_677d81819e91_19 : Rule :=
  ⟨"本市", ["实行"], "生活垃圾分类投放管理责任人（以下简称管理责任人）制度"⟩
theorem rule_677d81819e91_19 (e : Evidence) (f : String → Fact) :
    ((review check_677d81819e91_19 e).1 = .recorded ↔
      check_677d81819e91_19.verbs ≠ [] ∧ e.scope check_677d81819e91_19.context = .yes ∧
      e.sameSubject check_677d81819e91_19.subject = .yes ∧
      ∀ v ∈ check_677d81819e91_19.verbs, e.measure v check_677d81819e91_19.subject = .yes) ∧
    review check_677d81819e91_19 {e with outcome := f} = ((review check_677d81819e91_19 e).1, f check_677d81819e91_19.subject) :=
  ⟨recorded_iff check_677d81819e91_19 e, outcome_independent check_677d81819e91_19 e f⟩
example : tests check_677d81819e91_19 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十二条（节选）　本市培育和支持投资主体多元化、管理制度现代化、运行机制市场化、用人机制灵活的新型研发机构，为其开展科学研究、技术创新、研发服务和创业孵化提供必要保障。
两项措施逐项核对
-/
def check_b13862ed2e0b_32 : Rule :=
  ⟨"本市", ["培育", "支持"], "投资主体多元化、管理制度现代化、运行机制市场化、用人机制灵活的新型研发机构，为其开展科学研究、技术创新、研发服务和创业孵化提供必要保障"⟩
theorem rule_b13862ed2e0b_32 (e : Evidence) (f : String → Fact) :
    ((review check_b13862ed2e0b_32 e).1 = .recorded ↔
      check_b13862ed2e0b_32.verbs ≠ [] ∧ e.scope check_b13862ed2e0b_32.context = .yes ∧
      e.sameSubject check_b13862ed2e0b_32.subject = .yes ∧
      ∀ v ∈ check_b13862ed2e0b_32.verbs, e.measure v check_b13862ed2e0b_32.subject = .yes) ∧
    review check_b13862ed2e0b_32 {e with outcome := f} = ((review check_b13862ed2e0b_32 e).1, f check_b13862ed2e0b_32.subject) :=
  ⟨recorded_iff check_b13862ed2e0b_32 e, outcome_independent check_b13862ed2e0b_32 e f⟩
example : tests check_b13862ed2e0b_32 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第三十四条（节选）　本市制定和实施科技创新人才发展规划，完善科技创新人才的培养、发现、引进、使用、激励、评价、保障等制度，对符合条件的科技创新人才给予政策支持。
两项措施逐项核对
-/
def check_b13862ed2e0b_34 : Rule :=
  ⟨"本市", ["制定", "实施"], "科技创新人才发展规划，完善科技创新人才的培养、发现、引进、使用、激励、评价、保障等制度，对符合条件的科技创新人才给予政策支持"⟩
theorem rule_b13862ed2e0b_34 (e : Evidence) (f : String → Fact) :
    ((review check_b13862ed2e0b_34 e).1 = .recorded ↔
      check_b13862ed2e0b_34.verbs ≠ [] ∧ e.scope check_b13862ed2e0b_34.context = .yes ∧
      e.sameSubject check_b13862ed2e0b_34.subject = .yes ∧
      ∀ v ∈ check_b13862ed2e0b_34.verbs, e.measure v check_b13862ed2e0b_34.subject = .yes) ∧
    review check_b13862ed2e0b_34 {e with outcome := f} = ((review check_b13862ed2e0b_34 e).1, f check_b13862ed2e0b_34.subject) :=
  ⟨recorded_iff check_b13862ed2e0b_34 e, outcome_independent check_b13862ed2e0b_34 e f⟩
example : tests check_b13862ed2e0b_34 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .gap, .gap, .pending, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十七条（节选）　本市实施知识产权战略，打通知识产权创造、运用、保护、管理、服务全链条，健全知识产权综合管理体制，增强系统保护能力，充分发挥知识产权引导、激励、保障科技创新的作用。
工作措施与目标分列核对
-/
def check_b13862ed2e0b_57 : Rule :=
  ⟨"本市", ["实施"], "知识产权战略，打通知识产权创造、运用、保护、管理、服务全链条，健全知识产权综合管理体制，增强系统保护能力，充分发挥知识产权引导、激励、保障科技创新的作用"⟩
theorem rule_b13862ed2e0b_57 (e : Evidence) (f : String → Fact) :
    ((review check_b13862ed2e0b_57 e).1 = .recorded ↔
      check_b13862ed2e0b_57.verbs ≠ [] ∧ e.scope check_b13862ed2e0b_57.context = .yes ∧
      e.sameSubject check_b13862ed2e0b_57.subject = .yes ∧
      ∀ v ∈ check_b13862ed2e0b_57.verbs, e.measure v check_b13862ed2e0b_57.subject = .yes) ∧
    review check_b13862ed2e0b_57 {e with outcome := f} = ((review check_b13862ed2e0b_57 e).1, f check_b13862ed2e0b_57.subject) :=
  ⟨recorded_iff check_b13862ed2e0b_57 e, outcome_independent check_b13862ed2e0b_57 e f⟩
example : tests check_b13862ed2e0b_57 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第五十八条（节选）　本市支持重点产业核心技术发明专利等自主知识产权的创造和布局，实施高价值专利培育计划，引导企业、高等学校、科研机构加强自主创新，提升知识产权高质量创造能力。
工作措施与目标分列核对
-/
def check_b13862ed2e0b_58 : Rule :=
  ⟨"本市", ["支持"], "重点产业核心技术发明专利等自主知识产权的创造和布局，实施高价值专利培育计划，引导企业、高等学校、科研机构加强自主创新，提升知识产权高质量创造能力"⟩
theorem rule_b13862ed2e0b_58 (e : Evidence) (f : String → Fact) :
    ((review check_b13862ed2e0b_58 e).1 = .recorded ↔
      check_b13862ed2e0b_58.verbs ≠ [] ∧ e.scope check_b13862ed2e0b_58.context = .yes ∧
      e.sameSubject check_b13862ed2e0b_58.subject = .yes ∧
      ∀ v ∈ check_b13862ed2e0b_58.verbs, e.measure v check_b13862ed2e0b_58.subject = .yes) ∧
    review check_b13862ed2e0b_58 {e with outcome := f} = ((review check_b13862ed2e0b_58 e).1, f check_b13862ed2e0b_58.subject) :=
  ⟨recorded_iff check_b13862ed2e0b_58 e, outcome_independent check_b13862ed2e0b_58 e f⟩
example : tests check_b13862ed2e0b_58 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement
