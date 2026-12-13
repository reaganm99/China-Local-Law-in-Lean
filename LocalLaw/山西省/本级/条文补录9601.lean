import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十一条（节选）　代表大会会议举行的三十日前，常务委员会应当公布开会的日期和建议议程，并通知代表。
核对同一事项的多项行动记录
-/
def check_0e2a86c0d302_11 : Rule :=
  ⟨"代表大会会议举行的三十日前，常务委员会应当", ["公布开会的日期和建议议程", "并通知代表"]⟩
theorem rule_0e2a86c0d302_11 (e : Evidence) :
    (review check_0e2a86c0d302_11 e = .supported ↔
      check_0e2a86c0d302_11.actions ≠ [] ∧ e.scope check_0e2a86c0d302_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0e2a86c0d302_11.actions, e.action s = .yes) ∧
    (review check_0e2a86c0d302_11 e = .gap ↔
      check_0e2a86c0d302_11.actions ≠ [] ∧ e.scope check_0e2a86c0d302_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0e2a86c0d302_11.actions, e.action s = .no) :=
  outcomes check_0e2a86c0d302_11 e
example : tests check_0e2a86c0d302_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第四十二条（节选）　对实行相对集中行政许可权改革的事项，应当加强审批和监管衔接，确定具体部门负责监管。
核对同一事项的多项行动记录
-/
def check_1d01b2bea735_42 : Rule :=
  ⟨"对实行相对集中行政许可权改革的事项，应当", ["加强审批和监管衔接", "确定具体部门负责监管"]⟩
theorem rule_1d01b2bea735_42 (e : Evidence) :
    (review check_1d01b2bea735_42 e = .supported ↔
      check_1d01b2bea735_42.actions ≠ [] ∧ e.scope check_1d01b2bea735_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1d01b2bea735_42.actions, e.action s = .yes) ∧
    (review check_1d01b2bea735_42 e = .gap ↔
      check_1d01b2bea735_42.actions ≠ [] ∧ e.scope check_1d01b2bea735_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1d01b2bea735_42.actions, e.action s = .no) :=
  outcomes check_1d01b2bea735_42 e
example : tests check_1d01b2bea735_42 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
原文节选
第二十二条（节选）　科学技术协会、学会等应当发挥促进科技成果转化的纽带作用，制定科技成果转化服务规范，提供信息、技术等服务。
核对同一事项的多项行动记录
-/
def check_fdba6997c789_22 : Rule :=
  ⟨"科学技术协会、学会等应当", ["发挥促进科技成果转化的纽带作用", "制定科技成果转化服务规范", "提供信息、技术等服务"]⟩
theorem rule_fdba6997c789_22 (e : Evidence) :
    (review check_fdba6997c789_22 e = .supported ↔
      check_fdba6997c789_22.actions ≠ [] ∧ e.scope check_fdba6997c789_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fdba6997c789_22.actions, e.action s = .yes) ∧
    (review check_fdba6997c789_22 e = .gap ↔
      check_fdba6997c789_22.actions ≠ [] ∧ e.scope check_fdba6997c789_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fdba6997c789_22.actions, e.action s = .no) :=
  outcomes check_fdba6997c789_22 e
example : tests check_fdba6997c789_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第四条（节选）　开展备案审查工作，应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法和法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一。
核对同一事项的多项行动记录
-/
def check_53cb005f1437_4 : Rule :=
  ⟨"开展备案审查工作，应当", ["坚持以习近平新时代中国特色社会主义思想为指导", "贯彻习近平法治思想", "坚持党的领导、人民当家作主、依法治国有机统一", "坚持有件必备、有备必审、有错必纠", "保证党中央决策部署贯彻落实", "保障宪法和法律实施", "保护公民、法人和其他组织的合法权益", "维护国家法制统一"]⟩
theorem rule_53cb005f1437_4 (e : Evidence) :
    (review check_53cb005f1437_4 e = .supported ↔
      check_53cb005f1437_4.actions ≠ [] ∧ e.scope check_53cb005f1437_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_53cb005f1437_4.actions, e.action s = .yes) ∧
    (review check_53cb005f1437_4 e = .gap ↔
      check_53cb005f1437_4.actions ≠ [] ∧ e.scope check_53cb005f1437_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_53cb005f1437_4.actions, e.action s = .no) :=
  outcomes check_53cb005f1437_4 e
example : tests check_53cb005f1437_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第六条（节选）　地方立法应当坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_5801dd930fe3_6 : Rule :=
  ⟨"地方立法应当", ["坚持和发展全过程人民民主", "尊重和保障人权", "保障和促进社会公平正义"]⟩
theorem rule_5801dd930fe3_6 (e : Evidence) :
    (review check_5801dd930fe3_6 e = .supported ↔
      check_5801dd930fe3_6.actions ≠ [] ∧ e.scope check_5801dd930fe3_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5801dd930fe3_6.actions, e.action s = .yes) ∧
    (review check_5801dd930fe3_6 e = .gap ↔
      check_5801dd930fe3_6.actions ≠ [] ∧ e.scope check_5801dd930fe3_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5801dd930fe3_6.actions, e.action s = .no) :=
  outcomes check_5801dd930fe3_6 e
example : tests check_5801dd930fe3_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
原文节选
第四条（节选）　职业教育必须坚持中国共产党的领导，坚持社会主义办学方向，贯彻国家的教育方针，坚持立德树人、德技并修，坚持产教融合、校企合作，坚持面向市场、促进就业，坚持面向实践、强化能力，坚持面向人人、因材施教。
核对同一事项的多项行动记录
-/
def check_aece02b685da_4 : Rule :=
  ⟨"职业教育必须", ["坚持中国共产党的领导", "坚持社会主义办学方向", "贯彻国家的教育方针", "坚持立德树人、德技并修", "坚持产教融合、校企合作", "坚持面向市场、促进就业", "坚持面向实践、强化能力", "坚持面向人人、因材施教"]⟩
theorem rule_aece02b685da_4 (e : Evidence) :
    (review check_aece02b685da_4 e = .supported ↔
      check_aece02b685da_4.actions ≠ [] ∧ e.scope check_aece02b685da_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_aece02b685da_4.actions, e.action s = .yes) ∧
    (review check_aece02b685da_4 e = .gap ↔
      check_aece02b685da_4.actions ≠ [] ∧ e.scope check_aece02b685da_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_aece02b685da_4.actions, e.action s = .no) :=
  outcomes check_aece02b685da_4 e
example : tests check_aece02b685da_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十一条（节选）　整沟治理中开展生态保护修复，应当坚持山水林田湖草沙一体化保护与修复，实行自然恢复为主、自然恢复与人工修复相结合的系统治理。
核对同一事项的多项行动记录
-/
def check_7fc4d16f0a1f_11 : Rule :=
  ⟨"整沟治理中开展生态保护修复，应当", ["坚持山水林田湖草沙一体化保护与修复", "实行自然恢复为主、自然恢复与人工修复相结合的系统治理"]⟩
theorem rule_7fc4d16f0a1f_11 (e : Evidence) :
    (review check_7fc4d16f0a1f_11 e = .supported ↔
      check_7fc4d16f0a1f_11.actions ≠ [] ∧ e.scope check_7fc4d16f0a1f_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7fc4d16f0a1f_11.actions, e.action s = .yes) ∧
    (review check_7fc4d16f0a1f_11 e = .gap ↔
      check_7fc4d16f0a1f_11.actions ≠ [] ∧ e.scope check_7fc4d16f0a1f_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7fc4d16f0a1f_11.actions, e.action s = .no) :=
  outcomes check_7fc4d16f0a1f_11 e
example : tests check_7fc4d16f0a1f_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第四条（节选）　开发、利用、节约、保护水资源应当全面规划、节水优先、严格保护、系统治理、综合利用，科学配置生活、生产经营和生态环境用水。
核对同一事项的多项行动记录
-/
def check_1afa8a0a96d5_4 : Rule :=
  ⟨"开发、利用、节约、保护水资源应当", ["全面规划、节水优先、严格保护、系统治理、综合利用", "科学配置生活、生产经营和生态环境用水"]⟩
theorem rule_1afa8a0a96d5_4 (e : Evidence) :
    (review check_1afa8a0a96d5_4 e = .supported ↔
      check_1afa8a0a96d5_4.actions ≠ [] ∧ e.scope check_1afa8a0a96d5_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1afa8a0a96d5_4.actions, e.action s = .yes) ∧
    (review check_1afa8a0a96d5_4 e = .gap ↔
      check_1afa8a0a96d5_4.actions ≠ [] ∧ e.scope check_1afa8a0a96d5_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1afa8a0a96d5_4.actions, e.action s = .no) :=
  outcomes check_1afa8a0a96d5_4 e
example : tests check_1afa8a0a96d5_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第四十一条（节选）　农业灌溉应当推行节水灌溉方式和先进灌溉技术，完善灌溉工程的改造配套和渠系防渗设施，提高用水效率。
核对同一事项的多项行动记录
-/
def check_1afa8a0a96d5_41 : Rule :=
  ⟨"农业灌溉应当", ["推行节水灌溉方式和先进灌溉技术", "完善灌溉工程的改造配套和渠系防渗设施", "提高用水效率"]⟩
theorem rule_1afa8a0a96d5_41 (e : Evidence) :
    (review check_1afa8a0a96d5_41 e = .supported ↔
      check_1afa8a0a96d5_41.actions ≠ [] ∧ e.scope check_1afa8a0a96d5_41.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1afa8a0a96d5_41.actions, e.action s = .yes) ∧
    (review check_1afa8a0a96d5_41 e = .gap ↔
      check_1afa8a0a96d5_41.actions ≠ [] ∧ e.scope check_1afa8a0a96d5_41.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1afa8a0a96d5_41.actions, e.action s = .no) :=
  outcomes check_1afa8a0a96d5_41 e
example : tests check_1afa8a0a96d5_41 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第二十条（节选）　以泉域水资源为灌溉水源的地区，县级以上人民政府应当发展高效节水农业，推行节水灌溉方式和先进灌溉技术，提高农业灌溉用水效率。
核对同一事项的多项行动记录
-/
def check_24e5e4512db4_20 : Rule :=
  ⟨"以泉域水资源为灌溉水源的地区，县级以上人民政府应当", ["发展高效节水农业", "推行节水灌溉方式和先进灌溉技术", "提高农业灌溉用水效率"]⟩
theorem rule_24e5e4512db4_20 (e : Evidence) :
    (review check_24e5e4512db4_20 e = .supported ↔
      check_24e5e4512db4_20.actions ≠ [] ∧ e.scope check_24e5e4512db4_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_24e5e4512db4_20.actions, e.action s = .yes) ∧
    (review check_24e5e4512db4_20 e = .gap ↔
      check_24e5e4512db4_20.actions ≠ [] ∧ e.scope check_24e5e4512db4_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_24e5e4512db4_20.actions, e.action s = .no) :=
  outcomes check_24e5e4512db4_20 e
example : tests check_24e5e4512db4_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第七条（节选）　行政执法所需经费应当纳入同级财政预算，保障行政执法机关依法履行职责。
核对同一事项的多项行动记录
-/
def check_c7eb78371378_7 : Rule :=
  ⟨"行政执法所需经费应当", ["纳入同级财政预算", "保障行政执法机关依法履行职责"]⟩
theorem rule_c7eb78371378_7 (e : Evidence) :
    (review check_c7eb78371378_7 e = .supported ↔
      check_c7eb78371378_7.actions ≠ [] ∧ e.scope check_c7eb78371378_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c7eb78371378_7.actions, e.action s = .yes) ∧
    (review check_c7eb78371378_7 e = .gap ↔
      check_c7eb78371378_7.actions ≠ [] ∧ e.scope check_c7eb78371378_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c7eb78371378_7.actions, e.action s = .no) :=
  outcomes check_c7eb78371378_7 e
example : tests check_c7eb78371378_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
