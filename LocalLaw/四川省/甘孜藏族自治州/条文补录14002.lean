import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第十六条（节选）　传统村落保护应当尊重村民的生活习惯和生产方式，改善传统村落生产生活条件，保障原住村民在原址居住的权利，合理开发利用，促进村落原有形态、生活方式的延续传承。
同一义务下的连续要求记录
-/
def check_1a9fd1a0ccfc_16 : Rule :=
  ⟨"传统村落保护", ["尊重村民的生活习惯和生产方式", "改善传统村落生产生活条件", "保障原住村民在原址居住的权利", "合理开发利用", "促进村落原有形态、生活方式的延续传承"]⟩
theorem rule_1a9fd1a0ccfc_16 (e : Evidence) :
    complete check_1a9fd1a0ccfc_16 e = true ↔ e.sameCase = true ∧ e.context check_1a9fd1a0ccfc_16.subject = .yes ∧
      (∃ a ∈ check_1a9fd1a0ccfc_16.actions, documented check_1a9fd1a0ccfc_16 e a = true) ∧
      ∀ a ∈ check_1a9fd1a0ccfc_16.actions, e.applicable a = .no ∨ documented check_1a9fd1a0ccfc_16 e a = true :=
  complete_iff check_1a9fd1a0ccfc_16 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十八条（节选）　自治州、县（市）人民政府住房城乡建设主管部门应当会同有关部门对传统村落保护状况、保护与利用规划编制及实施情况开展监督检查，并组织专家对传统村落的保护与利用情况进行评估。
同一义务下的连续要求记录
-/
def check_1a9fd1a0ccfc_28 : Rule :=
  ⟨"自治州、县（市）人民政府住房城乡建设主管部门", ["会同有关部门对传统村落保护状况、保护与利用规划编制及实施情况开展监督检查", "并组织专家对传统村落的保护与利用情况进行评估"]⟩
theorem rule_1a9fd1a0ccfc_28 (e : Evidence) :
    complete check_1a9fd1a0ccfc_28 e = true ↔ e.sameCase = true ∧ e.context check_1a9fd1a0ccfc_28.subject = .yes ∧
      (∃ a ∈ check_1a9fd1a0ccfc_28.actions, documented check_1a9fd1a0ccfc_28 e a = true) ∧
      ∀ a ∈ check_1a9fd1a0ccfc_28.actions, e.applicable a = .no ∨ documented check_1a9fd1a0ccfc_28 e a = true :=
  complete_iff check_1a9fd1a0ccfc_28 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第二十九条（节选）　自治州、县（市）人民政府应当组织培训传统建筑工匠，提高技术水平，鼓励开展技艺传承活动。
同一义务下的连续要求记录
-/
def check_1a9fd1a0ccfc_29 : Rule :=
  ⟨"自治州、县（市）人民政府", ["组织培训传统建筑工匠", "提高技术水平", "鼓励开展技艺传承活动"]⟩
theorem rule_1a9fd1a0ccfc_29 (e : Evidence) :
    complete check_1a9fd1a0ccfc_29 e = true ↔ e.sameCase = true ∧ e.context check_1a9fd1a0ccfc_29.subject = .yes ∧
      (∃ a ∈ check_1a9fd1a0ccfc_29.actions, documented check_1a9fd1a0ccfc_29 e a = true) ∧
      ∀ a ∈ check_1a9fd1a0ccfc_29.actions, e.applicable a = .no ∨ documented check_1a9fd1a0ccfc_29 e a = true :=
  complete_iff check_1a9fd1a0ccfc_29 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十六条（节选）　自治州、县（市）人民政府应当采取措施，鼓励和引导社会资本投入传统村落保护与利用。
同一义务下的连续要求记录
-/
def check_1a9fd1a0ccfc_36 : Rule :=
  ⟨"自治州、县（市）人民政府", ["采取措施", "鼓励和引导社会资本投入传统村落保护与利用"]⟩
theorem rule_1a9fd1a0ccfc_36 (e : Evidence) :
    complete check_1a9fd1a0ccfc_36 e = true ↔ e.sameCase = true ∧ e.context check_1a9fd1a0ccfc_36.subject = .yes ∧
      (∃ a ∈ check_1a9fd1a0ccfc_36.actions, documented check_1a9fd1a0ccfc_36 e a = true) ∧
      ∀ a ∈ check_1a9fd1a0ccfc_36.actions, e.applicable a = .no ∨ documented check_1a9fd1a0ccfc_36 e a = true :=
  complete_iff check_1a9fd1a0ccfc_36 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第三十七条（节选）　自治州、县（市）人民政府应当加强对传统村落集中连片区域的保护和建设，加快对传统村落的现代化改造，创新传统建筑活化利用方式，在政策、资金、基础设施建设等方面优先支持。
同一义务下的连续要求记录
-/
def check_1a9fd1a0ccfc_37 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对传统村落集中连片区域的保护和建设", "加快对传统村落的现代化改造", "创新传统建筑活化利用方式", "在政策、资金、基础设施建设等方面优先支持"]⟩
theorem rule_1a9fd1a0ccfc_37 (e : Evidence) :
    complete check_1a9fd1a0ccfc_37 e = true ↔ e.sameCase = true ∧ e.context check_1a9fd1a0ccfc_37.subject = .yes ∧
      (∃ a ∈ check_1a9fd1a0ccfc_37.actions, documented check_1a9fd1a0ccfc_37 e a = true) ∧
      ∀ a ∈ check_1a9fd1a0ccfc_37.actions, e.applicable a = .no ∨ documented check_1a9fd1a0ccfc_37 e a = true :=
  complete_iff check_1a9fd1a0ccfc_37 e
set_option maxRecDepth 4096 in
example : tests check_1a9fd1a0ccfc_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十五条（节选）　自治州、县（市）人民政府应当加强城乡建设规划管理，保护历史文化和特色风貌，创造美丽整洁的生活环境、规范有序的社会秩序、丰富多彩的文化生活，提供便捷高效的公共服务，促进和谐宜居。
同一义务下的连续要求记录
-/
def check_dbdef0fec394_25 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强城乡建设规划管理", "保护历史文化和特色风貌", "创造美丽整洁的生活环境、规范有序的社会秩序、丰富多彩的文化生活", "提供便捷高效的公共服务", "促进和谐宜居"]⟩
theorem rule_dbdef0fec394_25 (e : Evidence) :
    complete check_dbdef0fec394_25 e = true ↔ e.sameCase = true ∧ e.context check_dbdef0fec394_25.subject = .yes ∧
      (∃ a ∈ check_dbdef0fec394_25.actions, documented check_dbdef0fec394_25 e a = true) ∧
      ∀ a ∈ check_dbdef0fec394_25.actions, e.applicable a = .no ∨ documented check_dbdef0fec394_25 e a = true :=
  complete_iff check_dbdef0fec394_25 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第三十条（节选）　自治州、县（市）人民政府及有关部门应当鼓励和支持公民、法人和其他组织参与公益慈善活动，依法保护公益慈善组织和从事慈善活动人员的合法权益。
同一义务下的连续要求记录
-/
def check_dbdef0fec394_30 : Rule :=
  ⟨"自治州、县（市）人民政府及有关部门", ["鼓励和支持公民、法人和其他组织参与公益慈善活动", "依法保护公益慈善组织和从事慈善活动人员的合法权益"]⟩
theorem rule_dbdef0fec394_30 (e : Evidence) :
    complete check_dbdef0fec394_30 e = true ↔ e.sameCase = true ∧ e.context check_dbdef0fec394_30.subject = .yes ∧
      (∃ a ∈ check_dbdef0fec394_30.actions, documented check_dbdef0fec394_30 e a = true) ∧
      ∀ a ∈ check_dbdef0fec394_30.actions, e.applicable a = .no ∨ documented check_dbdef0fec394_30 e a = true :=
  complete_iff check_dbdef0fec394_30 e
set_option maxRecDepth 4096 in
example : tests check_dbdef0fec394_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第三十一条（节选）　无民事行为能力人和限制民事行为能力人的监护人应当加强对被监护人的防火教育，采取措施防止被监护人野外用火、玩火。
同一义务下的连续要求记录
-/
def check_e735523eaed2_31 : Rule :=
  ⟨"无民事行为能力人和限制民事行为能力人的监护人", ["加强对被监护人的防火教育", "采取措施防止被监护人野外用火、玩火"]⟩
theorem rule_e735523eaed2_31 (e : Evidence) :
    complete check_e735523eaed2_31 e = true ↔ e.sameCase = true ∧ e.context check_e735523eaed2_31.subject = .yes ∧
      (∃ a ∈ check_e735523eaed2_31.actions, documented check_e735523eaed2_31 e a = true) ∧
      ∀ a ∈ check_e735523eaed2_31.actions, e.applicable a = .no ∨ documented check_e735523eaed2_31 e a = true :=
  complete_iff check_e735523eaed2_31 e
set_option maxRecDepth 4096 in
example : tests check_e735523eaed2_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第十五条（节选）　集中式饮用水水源保护区和分散式饮用水水源保护区域的划定和调整方案应当充分论证，公开征求所在地有关单位和村（居）民的意见。
同一义务下的连续要求记录
-/
def check_723ccc214c44_15 : Rule :=
  ⟨"集中式饮用水水源保护区和分散式饮用水水源保护区域的划定和调整方案", ["充分论证", "公开征求所在地有关单位和村（居）民的意见"]⟩
theorem rule_723ccc214c44_15 (e : Evidence) :
    complete check_723ccc214c44_15 e = true ↔ e.sameCase = true ∧ e.context check_723ccc214c44_15.subject = .yes ∧
      (∃ a ∈ check_723ccc214c44_15.actions, documented check_723ccc214c44_15 e a = true) ∧
      ∀ a ∈ check_723ccc214c44_15.actions, e.applicable a = .no ∨ documented check_723ccc214c44_15 e a = true :=
  complete_iff check_723ccc214c44_15 e
set_option maxRecDepth 4096 in
example : tests check_723ccc214c44_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
