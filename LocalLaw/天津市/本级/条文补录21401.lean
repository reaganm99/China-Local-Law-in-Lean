import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第五十五条（节选）　区内各类市场主体在监管、税收和政府采购等方面享有公平待遇。
特定人享有权益或待遇的条件
-/
def check_fa197034e485_55 : Rule :=
  ⟨"区内各类市场主体在监管、税收和政府采购等方面", "本分句依上下文确定的适用主体", "", "公平待遇", .right⟩
theorem rule_fa197034e485_55 (e : Evidence) :
    review check_fa197034e485_55 e = outcome check_fa197034e485_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa197034e485_55.context = .yes ∧ e.party check_fa197034e485_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa197034e485_55.action = .yes ∧ qualification check_fa197034e485_55 e = .yes :=
  review_iff check_fa197034e485_55 e
example : tests check_fa197034e485_55 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十四条（节选）　华侨在本市登记设立的纳税人依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_afcb3a1cbe7d_24 : Rule :=
  ⟨"华侨在本市登记设立的纳税人依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_afcb3a1cbe7d_24 (e : Evidence) :
    review check_afcb3a1cbe7d_24 e = outcome check_afcb3a1cbe7d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_afcb3a1cbe7d_24.context = .yes ∧ e.party check_afcb3a1cbe7d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_afcb3a1cbe7d_24.action = .yes ∧ qualification check_afcb3a1cbe7d_24 e = .yes :=
  review_iff check_afcb3a1cbe7d_24 e
example : tests check_afcb3a1cbe7d_24 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第二十五条（节选）　退休人员按照有关规定继续享受基本养老金以外的待遇。
特定人享有权益或待遇的条件
-/
def check_8f06f2d45a09_25 : Rule :=
  ⟨"退休人员按照有关规定继续", "本分句依上下文确定的适用主体", "", "基本养老金以外的待遇", .right⟩
theorem rule_8f06f2d45a09_25 (e : Evidence) :
    review check_8f06f2d45a09_25 e = outcome check_8f06f2d45a09_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f06f2d45a09_25.context = .yes ∧ e.party check_8f06f2d45a09_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f06f2d45a09_25.action = .yes ∧ qualification check_8f06f2d45a09_25 e = .yes :=
  review_iff check_8f06f2d45a09_25 e
example : tests check_8f06f2d45a09_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第三条（节选）　适龄儿童、少年，不分性别、民族、种族、家庭财产状况、宗教信仰等，依法享有平等接受义务教育的权利，并履行接受义务教育的义务。
特定人享有权益或待遇的条件
-/
def check_a5d0d9d206bc_3 : Rule :=
  ⟨"适龄儿童、少年，不分性别、民族、种族、家庭财产状况、宗教信仰等，依法", "本分句依上下文确定的适用主体", "", "平等接受义务教育的权利", .right⟩
theorem rule_a5d0d9d206bc_3 (e : Evidence) :
    review check_a5d0d9d206bc_3 e = outcome check_a5d0d9d206bc_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5d0d9d206bc_3.context = .yes ∧ e.party check_a5d0d9d206bc_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5d0d9d206bc_3.action = .yes ∧ qualification check_a5d0d9d206bc_3 e = .yes :=
  review_iff check_a5d0d9d206bc_3 e
example : tests check_a5d0d9d206bc_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十三条（节选）　台湾同胞投资者及其随行眷属以及受聘于台湾同胞投资企业的台湾职工，在交通、通信、旅游、酒店住宿、子女入托入学等方面，与本市市民享受同等待遇。
特定人享有权益或待遇的条件
-/
def check_4b8fd15e81d3_13 : Rule :=
  ⟨"台湾同胞投资者及其随行眷属以及受聘于台湾同胞投资企业的台湾职工，在交通、通信、旅游、酒店住宿、子女入托入学等方面，与本市市民", "本分句依上下文确定的适用主体", "", "同等待遇", .right⟩
theorem rule_4b8fd15e81d3_13 (e : Evidence) :
    review check_4b8fd15e81d3_13 e = outcome check_4b8fd15e81d3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b8fd15e81d3_13.context = .yes ∧ e.party check_4b8fd15e81d3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b8fd15e81d3_13.action = .yes ∧ qualification check_4b8fd15e81d3_13 e = .yes :=
  review_iff check_4b8fd15e81d3_13 e
example : tests check_4b8fd15e81d3_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十三条（节选）　本市特殊教育教师和从事残疾人工作的手语翻译享受特殊教育津贴。
特定人享有权益或待遇的条件
-/
def check_f1feda06fcc4_23 : Rule :=
  ⟨"本市特殊教育教师和从事残疾人工作的手语翻译", "本分句依上下文确定的适用主体", "", "特殊教育津贴", .right⟩
theorem rule_f1feda06fcc4_23 (e : Evidence) :
    review check_f1feda06fcc4_23 e = outcome check_f1feda06fcc4_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1feda06fcc4_23.context = .yes ∧ e.party check_f1feda06fcc4_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1feda06fcc4_23.action = .yes ∧ qualification check_f1feda06fcc4_23 e = .yes :=
  review_iff check_f1feda06fcc4_23 e
example : tests check_f1feda06fcc4_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十七条（节选）　出资人要求取得合理回报的民办学校享受国家规定的税收优惠政策。
特定人享有权益或待遇的条件
-/
def check_34d0618c519f_37 : Rule :=
  ⟨"本条适用范围与共同条件", "出资人要求取得合理回报的民办学校", "", "国家规定的税收优惠政策", .right⟩
theorem rule_34d0618c519f_37 (e : Evidence) :
    review check_34d0618c519f_37 e = outcome check_34d0618c519f_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_34d0618c519f_37.context = .yes ∧ e.party check_34d0618c519f_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34d0618c519f_37.action = .yes ∧ qualification check_34d0618c519f_37 e = .yes :=
  review_iff check_34d0618c519f_37 e
example : tests check_34d0618c519f_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第三条（节选）　消费者享有《中华人民共和国消费者权益保护法》和有关法律、法规规定的各项权利。
特定人享有权益或待遇的条件
-/
def check_25aa9dd86caf_3 : Rule :=
  ⟨"消费者", "本分句依上下文确定的适用主体", "", "《中华人民共和国消费者权益保护法》和有关法律、法规规定的各项权利", .right⟩
theorem rule_25aa9dd86caf_3 (e : Evidence) :
    review check_25aa9dd86caf_3 e = outcome check_25aa9dd86caf_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_25aa9dd86caf_3.context = .yes ∧ e.party check_25aa9dd86caf_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_25aa9dd86caf_3.action = .yes ∧ qualification check_25aa9dd86caf_3 e = .yes :=
  review_iff check_25aa9dd86caf_3 e
example : tests check_25aa9dd86caf_3 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二条（节选）　村民委员会、居民委员会和公民有义务如实提供国家统计调查所需要的情况。
特定人义务与承担记录
-/
def check_4f213ae6c14b_2 : Rule :=
  ⟨"本条适用范围与共同条件", "村民委员会、居民委员会和公民", "", "如实提供国家统计调查所需要的情况", .duty⟩
theorem rule_4f213ae6c14b_2 (e : Evidence) :
    review check_4f213ae6c14b_2 e = outcome check_4f213ae6c14b_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f213ae6c14b_2.context = .yes ∧ e.party check_4f213ae6c14b_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f213ae6c14b_2.action = .yes ∧ qualification check_4f213ae6c14b_2 e = .yes :=
  review_iff check_4f213ae6c14b_2 e
example : tests check_4f213ae6c14b_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第三十七条（节选）　国内外科技人员到园区工作或者兴办企业，享受国家和本市规定的优惠待遇。
特定人享有权益或待遇的条件
-/
def check_680d457bf860_37 : Rule :=
  ⟨"国内外科技人员到园区工作或者兴办企业，", "本分句依上下文确定的适用主体", "", "国家和本市规定的优惠待遇", .right⟩
theorem rule_680d457bf860_37 (e : Evidence) :
    review check_680d457bf860_37 e = outcome check_680d457bf860_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_680d457bf860_37.context = .yes ∧ e.party check_680d457bf860_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_680d457bf860_37.action = .yes ∧ qualification check_680d457bf860_37 e = .yes :=
  review_iff check_680d457bf860_37 e
example : tests check_680d457bf860_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
