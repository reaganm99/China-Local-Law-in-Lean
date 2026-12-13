import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、科学技术协会、红十字会、关心下一代工作委员会以及有关社会组织，应当发挥各自优势，支持校外实践教育工作。
核对同一事项的多项行动记录
-/
def check_528fa7c693c3_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、科学技术协会、红十字会、关心下一代工作委员会以及有关社会组织，应当", ["发挥各自优势", "支持校外实践教育工作"]⟩
theorem rule_528fa7c693c3_6 (e : Evidence) :
    (review check_528fa7c693c3_6 e = .supported ↔
      check_528fa7c693c3_6.actions ≠ [] ∧ e.scope check_528fa7c693c3_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_528fa7c693c3_6.actions, e.action s = .yes) ∧
    (review check_528fa7c693c3_6 e = .gap ↔
      check_528fa7c693c3_6.actions ≠ [] ∧ e.scope check_528fa7c693c3_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_528fa7c693c3_6.actions, e.action s = .no) :=
  outcomes check_528fa7c693c3_6 e
example : tests check_528fa7c693c3_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市人民建议征集若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd9f82ac6129
原文节选
第七条（节选）　其他国家机关应当加强人民建议征集工作信息化建设，共同推动人民建议征集工作的规范、透明、高效。
核对同一事项的多项行动记录
-/
def check_0235666387e4_7 : Rule :=
  ⟨"其他国家机关应当", ["加强人民建议征集工作信息化建设", "共同推动人民建议征集工作的规范、透明、高效"]⟩
theorem rule_0235666387e4_7 (e : Evidence) :
    (review check_0235666387e4_7 e = .supported ↔
      check_0235666387e4_7.actions ≠ [] ∧ e.scope check_0235666387e4_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0235666387e4_7.actions, e.action s = .yes) ∧
    (review check_0235666387e4_7 e = .gap ↔
      check_0235666387e4_7.actions ≠ [] ∧ e.scope check_0235666387e4_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0235666387e4_7.actions, e.action s = .no) :=
  outcomes check_0235666387e4_7 e
example : tests check_0235666387e4_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十六条（节选）　各区、各部门应当建立涉企兜底服务机制，及时协调解决企业等经营主体办事过程中遇到的疑难事项和复杂问题。
核对同一事项的多项行动记录
-/
def check_9f983cac7d49_26 : Rule :=
  ⟨"各区、各部门应当", ["建立涉企兜底服务机制", "及时协调解决企业等经营主体办事过程中遇到的疑难事项和复杂问题"]⟩
theorem rule_9f983cac7d49_26 (e : Evidence) :
    (review check_9f983cac7d49_26 e = .supported ↔
      check_9f983cac7d49_26.actions ≠ [] ∧ e.scope check_9f983cac7d49_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9f983cac7d49_26.actions, e.action s = .yes) ∧
    (review check_9f983cac7d49_26 e = .gap ↔
      check_9f983cac7d49_26.actions ≠ [] ∧ e.scope check_9f983cac7d49_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9f983cac7d49_26.actions, e.action s = .no) :=
  outcomes check_9f983cac7d49_26 e
example : tests check_9f983cac7d49_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第五十一条（节选）　商务区管委会应当加快提升城市管理智能化水平，实施综合养护一体化管理，提升城市环境品质。
核对同一事项的多项行动记录
-/
def check_303415c401bf_51 : Rule :=
  ⟨"商务区管委会应当", ["加快提升城市管理智能化水平", "实施综合养护一体化管理", "提升城市环境品质"]⟩
theorem rule_303415c401bf_51 (e : Evidence) :
    (review check_303415c401bf_51 e = .supported ↔
      check_303415c401bf_51.actions ≠ [] ∧ e.scope check_303415c401bf_51.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_303415c401bf_51.actions, e.action s = .yes) ∧
    (review check_303415c401bf_51 e = .gap ↔
      check_303415c401bf_51.actions ≠ [] ∧ e.scope check_303415c401bf_51.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_303415c401bf_51.actions, e.action s = .no) :=
  outcomes check_303415c401bf_51 e
example : tests check_303415c401bf_51 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第三十条（节选）　公共图书馆应当解答读者有关文献信息的咨询，指导读者查找文献信息。
核对同一事项的多项行动记录
-/
def check_c502f98652d6_30 : Rule :=
  ⟨"公共图书馆应当", ["解答读者有关文献信息的咨询", "指导读者查找文献信息"]⟩
theorem rule_c502f98652d6_30 (e : Evidence) :
    (review check_c502f98652d6_30 e = .supported ↔
      check_c502f98652d6_30.actions ≠ [] ∧ e.scope check_c502f98652d6_30.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c502f98652d6_30.actions, e.action s = .yes) ∧
    (review check_c502f98652d6_30 e = .gap ↔
      check_c502f98652d6_30.actions ≠ [] ∧ e.scope check_c502f98652d6_30.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c502f98652d6_30.actions, e.action s = .no) :=
  outcomes check_c502f98652d6_30 e
example : tests check_c502f98652d6_30 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十一条（节选）　全社会应当弘扬中华民族养老、孝老、敬老的传统美德，积极践行社会主义核心价值观，树立尊重、关心、帮助老年人的社会风尚。
核对同一事项的多项行动记录
-/
def check_47edc0560861_11 : Rule :=
  ⟨"全社会应当", ["弘扬中华民族养老、孝老、敬老的传统美德", "积极践行社会主义核心价值观", "树立尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_47edc0560861_11 (e : Evidence) :
    (review check_47edc0560861_11 e = .supported ↔
      check_47edc0560861_11.actions ≠ [] ∧ e.scope check_47edc0560861_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_47edc0560861_11.actions, e.action s = .yes) ∧
    (review check_47edc0560861_11 e = .gap ↔
      check_47edc0560861_11.actions ≠ [] ∧ e.scope check_47edc0560861_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_47edc0560861_11.actions, e.action s = .no) :=
  outcomes check_47edc0560861_11 e
example : tests check_47edc0560861_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第七条（节选）　常务委员会行使监督职权，应当坚持和发展全过程人民民主，尊重和保障人权，维护和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_c63def2813fc_7 : Rule :=
  ⟨"常务委员会行使监督职权，应当", ["坚持和发展全过程人民民主", "尊重和保障人权", "维护和促进社会公平正义"]⟩
theorem rule_c63def2813fc_7 (e : Evidence) :
    (review check_c63def2813fc_7 e = .supported ↔
      check_c63def2813fc_7.actions ≠ [] ∧ e.scope check_c63def2813fc_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c63def2813fc_7.actions, e.action s = .yes) ∧
    (review check_c63def2813fc_7 e = .gap ↔
      check_c63def2813fc_7.actions ≠ [] ∧ e.scope check_c63def2813fc_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c63def2813fc_7.actions, e.action s = .no) :=
  outcomes check_c63def2813fc_7 e
example : tests check_c63def2813fc_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第十八条（节选）　本市在境外设立的投资促进机构应当加强与市、区有关部门以及园区的对接，加强与本市企业海外办事机构的联动，共同做好项目引进等服务工作。
核对同一事项的多项行动记录
-/
def check_c9d2e14e3855_18 : Rule :=
  ⟨"本市在境外设立的投资促进机构应当", ["加强与市、区有关部门以及园区的对接", "加强与本市企业海外办事机构的联动", "共同做好项目引进等服务工作"]⟩
theorem rule_c9d2e14e3855_18 (e : Evidence) :
    (review check_c9d2e14e3855_18 e = .supported ↔
      check_c9d2e14e3855_18.actions ≠ [] ∧ e.scope check_c9d2e14e3855_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c9d2e14e3855_18.actions, e.action s = .yes) ∧
    (review check_c9d2e14e3855_18 e = .gap ↔
      check_c9d2e14e3855_18.actions ≠ [] ∧ e.scope check_c9d2e14e3855_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c9d2e14e3855_18.actions, e.action s = .no) :=
  outcomes check_c9d2e14e3855_18 e
example : tests check_c9d2e14e3855_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第八条（节选）　本市各级人民政府及有关部门、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当加强无废城市建设的宣传教育和科学普及，营造人人参与无废城市建设的良好氛围。
核对同一事项的多项行动记录
-/
def check_041a6a6c507b_8 : Rule :=
  ⟨"本市各级人民政府及有关部门、社会团体、企业事业单位、基层群众性自治组织和新闻媒体应当", ["加强无废城市建设的宣传教育和科学普及", "营造人人参与无废城市建设的良好氛围"]⟩
theorem rule_041a6a6c507b_8 (e : Evidence) :
    (review check_041a6a6c507b_8 e = .supported ↔
      check_041a6a6c507b_8.actions ≠ [] ∧ e.scope check_041a6a6c507b_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_041a6a6c507b_8.actions, e.action s = .yes) ∧
    (review check_041a6a6c507b_8 e = .gap ↔
      check_041a6a6c507b_8.actions ≠ [] ∧ e.scope check_041a6a6c507b_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_041a6a6c507b_8.actions, e.action s = .no) :=
  outcomes check_041a6a6c507b_8 e
example : tests check_041a6a6c507b_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十五条（节选）　市消保委应当建立与消费者、经营者、行业组织的沟通机制，促进消费者与经营者的良性互动和行业的健康发展。
核对同一事项的多项行动记录
-/
def check_f4f5dee5a30b_55 : Rule :=
  ⟨"市消保委应当", ["建立与消费者、经营者、行业组织的沟通机制", "促进消费者与经营者的良性互动和行业的健康发展"]⟩
theorem rule_f4f5dee5a30b_55 (e : Evidence) :
    (review check_f4f5dee5a30b_55 e = .supported ↔
      check_f4f5dee5a30b_55.actions ≠ [] ∧ e.scope check_f4f5dee5a30b_55.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f4f5dee5a30b_55.actions, e.action s = .yes) ∧
    (review check_f4f5dee5a30b_55 e = .gap ↔
      check_f4f5dee5a30b_55.actions ≠ [] ∧ e.scope check_f4f5dee5a30b_55.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f4f5dee5a30b_55.actions, e.action s = .no) :=
  outcomes check_f4f5dee5a30b_55 e
example : tests check_f4f5dee5a30b_55 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第九条（节选）　市社会信用管理部门应当遵循合法、审慎、必要的原则，组织编制本市公共信用信息目录。
核对同一事项的多项行动记录
-/
def check_a75a1106ebe2_9 : Rule :=
  ⟨"市社会信用管理部门应当", ["遵循合法、审慎、必要的原则", "组织编制本市公共信用信息目录"]⟩
theorem rule_a75a1106ebe2_9 (e : Evidence) :
    (review check_a75a1106ebe2_9 e = .supported ↔
      check_a75a1106ebe2_9.actions ≠ [] ∧ e.scope check_a75a1106ebe2_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a75a1106ebe2_9.actions, e.action s = .yes) ∧
    (review check_a75a1106ebe2_9 e = .gap ↔
      check_a75a1106ebe2_9.actions ≠ [] ∧ e.scope check_a75a1106ebe2_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a75a1106ebe2_9.actions, e.action s = .no) :=
  outcomes check_a75a1106ebe2_9 e
example : tests check_a75a1106ebe2_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十二条（节选）　市科技行政、财政等部门应当开展使用财政性资金形成的科技成果管理制度改革，推进使用财政性资金设立的科学技术研究开发机构、高等学校建立科技成果披露以及职务科技成果单列管理等制度，促进科技成果转化应用。
核对同一事项的多项行动记录
-/
def check_c4b09f2502ad_12 : Rule :=
  ⟨"市科技行政、财政等部门应当", ["开展使用财政性资金形成的科技成果管理制度改革", "推进使用财政性资金设立的科学技术研究开发机构、高等学校建立科技成果披露以及职务科技成果单列管理等制度", "促进科技成果转化应用"]⟩
theorem rule_c4b09f2502ad_12 (e : Evidence) :
    (review check_c4b09f2502ad_12 e = .supported ↔
      check_c4b09f2502ad_12.actions ≠ [] ∧ e.scope check_c4b09f2502ad_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c4b09f2502ad_12.actions, e.action s = .yes) ∧
    (review check_c4b09f2502ad_12 e = .gap ↔
      check_c4b09f2502ad_12.actions ≠ [] ∧ e.scope check_c4b09f2502ad_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c4b09f2502ad_12.actions, e.action s = .no) :=
  outcomes check_c4b09f2502ad_12 e
example : tests check_c4b09f2502ad_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市职工代表大会条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
原文节选
第三条（节选）　推进职工代表大会制度建设，应当坚持中国共产党的领导，促进劳动关系和谐发展。
核对同一事项的多项行动记录
-/
def check_2e3e8cbd58a1_3 : Rule :=
  ⟨"推进职工代表大会制度建设，应当", ["坚持中国共产党的领导", "促进劳动关系和谐发展"]⟩
theorem rule_2e3e8cbd58a1_3 (e : Evidence) :
    (review check_2e3e8cbd58a1_3 e = .supported ↔
      check_2e3e8cbd58a1_3.actions ≠ [] ∧ e.scope check_2e3e8cbd58a1_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2e3e8cbd58a1_3.actions, e.action s = .yes) ∧
    (review check_2e3e8cbd58a1_3 e = .gap ↔
      check_2e3e8cbd58a1_3.actions ≠ [] ∧ e.scope check_2e3e8cbd58a1_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2e3e8cbd58a1_3.actions, e.action s = .no) :=
  outcomes check_2e3e8cbd58a1_3 e
example : tests check_2e3e8cbd58a1_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十六条（节选）　各级政府应当公开各类财税制度，逐步公开重大投资项目资金安排及使用情况、政府综合财务报告等。
核对同一事项的多项行动记录
-/
def check_9b22b1f1488f_16 : Rule :=
  ⟨"各级政府应当", ["公开各类财税制度", "逐步公开重大投资项目资金安排及使用情况、政府综合财务报告等"]⟩
theorem rule_9b22b1f1488f_16 (e : Evidence) :
    (review check_9b22b1f1488f_16 e = .supported ↔
      check_9b22b1f1488f_16.actions ≠ [] ∧ e.scope check_9b22b1f1488f_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9b22b1f1488f_16.actions, e.action s = .yes) ∧
    (review check_9b22b1f1488f_16 e = .gap ↔
      check_9b22b1f1488f_16.actions ≠ [] ∧ e.scope check_9b22b1f1488f_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9b22b1f1488f_16.actions, e.action s = .no) :=
  outcomes check_9b22b1f1488f_16 e
example : tests check_9b22b1f1488f_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
