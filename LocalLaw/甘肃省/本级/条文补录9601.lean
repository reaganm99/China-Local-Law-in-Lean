import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《甘肃省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d6bb34de1
原文节选
第三条（节选）　常务委员会讨论、决定重大事项，必须坚持民主集中制原则，严格遵守法定程序。
核对同一事项的多项行动记录
-/
def check_b167f1712d38_3 : Rule :=
  ⟨"常务委员会讨论、决定重大事项，必须", ["坚持民主集中制原则", "严格遵守法定程序"]⟩
theorem rule_b167f1712d38_3 (e : Evidence) :
    (review check_b167f1712d38_3 e = .supported ↔
      check_b167f1712d38_3.actions ≠ [] ∧ e.scope check_b167f1712d38_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b167f1712d38_3.actions, e.action s = .yes) ∧
    (review check_b167f1712d38_3 e = .gap ↔
      check_b167f1712d38_3.actions ≠ [] ∧ e.scope check_b167f1712d38_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b167f1712d38_3.actions, e.action s = .no) :=
  outcomes check_b167f1712d38_3 e
example : tests check_b167f1712d38_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第十五条（节选）　少数民族聚居区应当注重发掘和整理少数民族传统体育项目，开展少数民族传统体育健身活动。
核对同一事项的多项行动记录
-/
def check_646e60b1800d_15 : Rule :=
  ⟨"少数民族聚居区应当", ["注重发掘和整理少数民族传统体育项目", "开展少数民族传统体育健身活动"]⟩
theorem rule_646e60b1800d_15 (e : Evidence) :
    (review check_646e60b1800d_15 e = .supported ↔
      check_646e60b1800d_15.actions ≠ [] ∧ e.scope check_646e60b1800d_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_646e60b1800d_15.actions, e.action s = .yes) ∧
    (review check_646e60b1800d_15 e = .gap ↔
      check_646e60b1800d_15.actions ≠ [] ∧ e.scope check_646e60b1800d_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_646e60b1800d_15.actions, e.action s = .no) :=
  outcomes check_646e60b1800d_15 e
example : tests check_646e60b1800d_15 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四条（节选）　公路的发展应当坚持以人民为中心的发展思想，遵循全面规划、合理布局、确保质量、便捷通畅、绿色环保、开放融合、建养并重的原则，加强公路安全保护，充分提高公路利用效率。
核对同一事项的多项行动记录
-/
def check_85b302223cfa_4 : Rule :=
  ⟨"公路的发展应当", ["坚持以人民为中心的发展思想", "遵循全面规划、合理布局、确保质量、便捷通畅、绿色环保、开放融合、建养并重的原则", "加强公路安全保护", "充分提高公路利用效率"]⟩
theorem rule_85b302223cfa_4 (e : Evidence) :
    (review check_85b302223cfa_4 e = .supported ↔
      check_85b302223cfa_4.actions ≠ [] ∧ e.scope check_85b302223cfa_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_85b302223cfa_4.actions, e.action s = .yes) ∧
    (review check_85b302223cfa_4 e = .gap ↔
      check_85b302223cfa_4.actions ≠ [] ∧ e.scope check_85b302223cfa_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_85b302223cfa_4.actions, e.action s = .no) :=
  outcomes check_85b302223cfa_4 e
example : tests check_85b302223cfa_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第五十四条（节选）　全社会应当共同营造安全、健康、文明、有序的网络环境，加强未成年人网络素养宣传教育，增强未成年人科学、文明、安全、合理使用网络的意识和能力，保障未成年人在网络空间的合法权益。
核对同一事项的多项行动记录
-/
def check_48f5db816f89_54 : Rule :=
  ⟨"全社会应当", ["共同营造安全、健康、文明、有序的网络环境", "加强未成年人网络素养宣传教育", "增强未成年人科学、文明、安全、合理使用网络的意识和能力", "保障未成年人在网络空间的合法权益"]⟩
theorem rule_48f5db816f89_54 (e : Evidence) :
    (review check_48f5db816f89_54 e = .supported ↔
      check_48f5db816f89_54.actions ≠ [] ∧ e.scope check_48f5db816f89_54.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48f5db816f89_54.actions, e.action s = .yes) ∧
    (review check_48f5db816f89_54 e = .gap ↔
      check_48f5db816f89_54.actions ≠ [] ∧ e.scope check_48f5db816f89_54.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48f5db816f89_54.actions, e.action s = .no) :=
  outcomes check_48f5db816f89_54 e
example : tests check_48f5db816f89_54 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420f5aab0a3c
原文节选
第十七条（节选）　在规划期内不具备治理条件的以及因保护生态的需要不宜开发利用的连片沙化土地，应当依法规划为沙化土地封禁保护区，实行封禁保护。
核对同一事项的多项行动记录
-/
def check_1355fee6d584_17 : Rule :=
  ⟨"在规划期内不具备治理条件的以及因保护生态的需要不宜开发利用的连片沙化土地，应当", ["依法规划为沙化土地封禁保护区", "实行封禁保护"]⟩
theorem rule_1355fee6d584_17 (e : Evidence) :
    (review check_1355fee6d584_17 e = .supported ↔
      check_1355fee6d584_17.actions ≠ [] ∧ e.scope check_1355fee6d584_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1355fee6d584_17.actions, e.action s = .yes) ∧
    (review check_1355fee6d584_17 e = .gap ↔
      check_1355fee6d584_17.actions ≠ [] ∧ e.scope check_1355fee6d584_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1355fee6d584_17.actions, e.action s = .no) :=
  outcomes check_1355fee6d584_17 e
example : tests check_1355fee6d584_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第三条（节选）　开展平安建设，应当坚持党的领导，坚持人民至上，落实总体国家安全观，统筹发展与安全，坚持依法治理、系统治理、源头治理、综合治理、专项治理。
核对同一事项的多项行动记录
-/
def check_977271dc10d2_3 : Rule :=
  ⟨"开展平安建设，应当", ["坚持党的领导", "坚持人民至上", "落实总体国家安全观", "统筹发展与安全", "坚持依法治理、系统治理、源头治理、综合治理、专项治理"]⟩
theorem rule_977271dc10d2_3 (e : Evidence) :
    (review check_977271dc10d2_3 e = .supported ↔
      check_977271dc10d2_3.actions ≠ [] ∧ e.scope check_977271dc10d2_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_977271dc10d2_3.actions, e.action s = .yes) ∧
    (review check_977271dc10d2_3 e = .gap ↔
      check_977271dc10d2_3.actions ≠ [] ∧ e.scope check_977271dc10d2_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_977271dc10d2_3.actions, e.action s = .no) :=
  outcomes check_977271dc10d2_3 e
example : tests check_977271dc10d2_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第十九条（节选）　县级以上人民政府应当完善开发区基础服务设施，提升对开发区内企业的供水、供电、供气、供热等服务的保障水平。
核对同一事项的多项行动记录
-/
def check_a2f21c192f35_19 : Rule :=
  ⟨"县级以上人民政府应当", ["完善开发区基础服务设施", "提升对开发区内企业的供水、供电、供气、供热等服务的保障水平"]⟩
theorem rule_a2f21c192f35_19 (e : Evidence) :
    (review check_a2f21c192f35_19 e = .supported ↔
      check_a2f21c192f35_19.actions ≠ [] ∧ e.scope check_a2f21c192f35_19.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a2f21c192f35_19.actions, e.action s = .yes) ∧
    (review check_a2f21c192f35_19 e = .gap ↔
      check_a2f21c192f35_19.actions ≠ [] ∧ e.scope check_a2f21c192f35_19.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a2f21c192f35_19.actions, e.action s = .no) :=
  outcomes check_a2f21c192f35_19 e
example : tests check_a2f21c192f35_19 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501d88085490
原文节选
第二十八条（节选）　开发区应当建设发展与主导产业相配套的科技创新平台、新型研发机构和成果转移转化平台等，引导企业与高等学校、科研机构联合开展共性关键技术、前沿引领技术、现代工程技术攻关和科技成果产业化应用，推动主导产业高端化发展。
核对同一事项的多项行动记录
-/
def check_a2f21c192f35_28 : Rule :=
  ⟨"开发区应当", ["建设发展与主导产业相配套的科技创新平台、新型研发机构和成果转移转化平台等", "引导企业与高等学校、科研机构联合开展共性关键技术、前沿引领技术、现代工程技术攻关和科技成果产业化应用", "推动主导产业高端化发展"]⟩
theorem rule_a2f21c192f35_28 (e : Evidence) :
    (review check_a2f21c192f35_28 e = .supported ↔
      check_a2f21c192f35_28.actions ≠ [] ∧ e.scope check_a2f21c192f35_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a2f21c192f35_28.actions, e.action s = .yes) ∧
    (review check_a2f21c192f35_28 e = .gap ↔
      check_a2f21c192f35_28.actions ≠ [] ∧ e.scope check_a2f21c192f35_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a2f21c192f35_28.actions, e.action s = .no) :=
  outcomes check_a2f21c192f35_28 e
example : tests check_a2f21c192f35_28 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第七条（节选）　从事测绘活动，应当使用国家规定的测绘基准和测绘系统，执行国家规定的测绘技术规范和标准。
核对同一事项的多项行动记录
-/
def check_7426b1d4b6c0_7 : Rule :=
  ⟨"从事测绘活动，应当", ["使用国家规定的测绘基准和测绘系统", "执行国家规定的测绘技术规范和标准"]⟩
theorem rule_7426b1d4b6c0_7 (e : Evidence) :
    (review check_7426b1d4b6c0_7 e = .supported ↔
      check_7426b1d4b6c0_7.actions ≠ [] ∧ e.scope check_7426b1d4b6c0_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7426b1d4b6c0_7.actions, e.action s = .yes) ∧
    (review check_7426b1d4b6c0_7 e = .gap ↔
      check_7426b1d4b6c0_7.actions ≠ [] ∧ e.scope check_7426b1d4b6c0_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7426b1d4b6c0_7.actions, e.action s = .no) :=
  outcomes check_7426b1d4b6c0_7 e
example : tests check_7426b1d4b6c0_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三条（节选）　开发、利用、节约和保护流域水资源，应当全面规划、统筹兼顾、标本兼治、综合利用、讲求效益，发挥流域水资源的多种功能，协调好生活、生产经营和生态环境用水。
核对同一事项的多项行动记录
-/
def check_ae6cbba6408a_3 : Rule :=
  ⟨"开发、利用、节约和保护流域水资源，应当", ["全面规划、统筹兼顾、标本兼治、综合利用、讲求效益", "发挥流域水资源的多种功能", "协调好生活、生产经营和生态环境用水"]⟩
theorem rule_ae6cbba6408a_3 (e : Evidence) :
    (review check_ae6cbba6408a_3 e = .supported ↔
      check_ae6cbba6408a_3.actions ≠ [] ∧ e.scope check_ae6cbba6408a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ae6cbba6408a_3.actions, e.action s = .yes) ∧
    (review check_ae6cbba6408a_3 e = .gap ↔
      check_ae6cbba6408a_3.actions ≠ [] ∧ e.scope check_ae6cbba6408a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ae6cbba6408a_3.actions, e.action s = .no) :=
  outcomes check_ae6cbba6408a_3 e
example : tests check_ae6cbba6408a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《甘肃省陇剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917ccea9f77378
原文节选
第四条（节选）　陇剧保护传承应当坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持保护、传承、发展并重的工作方针，坚持政府负责、部门协同、社会参与的原则。
核对同一事项的多项行动记录
-/
def check_41afca0ff24d_4 : Rule :=
  ⟨"陇剧保护传承应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持以社会主义核心价值观为引领", "坚持保护、传承、发展并重的工作方针", "坚持政府负责、部门协同、社会参与的原则"]⟩
theorem rule_41afca0ff24d_4 (e : Evidence) :
    (review check_41afca0ff24d_4 e = .supported ↔
      check_41afca0ff24d_4.actions ≠ [] ∧ e.scope check_41afca0ff24d_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_41afca0ff24d_4.actions, e.action s = .yes) ∧
    (review check_41afca0ff24d_4 e = .gap ↔
      check_41afca0ff24d_4.actions ≠ [] ∧ e.scope check_41afca0ff24d_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_41afca0ff24d_4.actions, e.action s = .no) :=
  outcomes check_41afca0ff24d_4 e
example : tests check_41afca0ff24d_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
