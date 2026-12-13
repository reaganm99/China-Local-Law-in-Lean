import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第七条（节选）　自治州、县（市）人民政府及其有关部门应当鼓励和支持公民、法人和其他组织通过研究、教学、收藏、展示、传承、捐赠、志愿服务以及开发文化旅游产品等方式参与非物质文化遗产保护工作，并对作出显著成绩的公民、法人和其他组织给予表彰。
同一义务下的连续要求记录
-/
def check_5ec0b2def8e8_7 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["鼓励和支持公民、法人和其他组织通过研究、教学、收藏、展示、传承、捐赠、志愿服务以及开发文化旅游产品等方式参与非物质文化遗产保护工作", "并对作出显著成绩的公民、法人和其他组织给予表彰"]⟩
theorem rule_5ec0b2def8e8_7 (e : Evidence) :
    complete check_5ec0b2def8e8_7 e = true ↔ e.sameCase = true ∧ e.context check_5ec0b2def8e8_7.subject = .yes ∧
      (∃ a ∈ check_5ec0b2def8e8_7.actions, documented check_5ec0b2def8e8_7 e a = true) ∧
      ∀ a ∈ check_5ec0b2def8e8_7.actions, e.applicable a = .no ∨ documented check_5ec0b2def8e8_7 e a = true :=
  complete_iff check_5ec0b2def8e8_7 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十一条（节选）　自治州、县（市）文化主管部门应当建立和完善非物质文化遗产档案及相关数据库，防止档案及数据损毁、流失。
同一义务下的连续要求记录
-/
def check_5ec0b2def8e8_11 : Rule :=
  ⟨"自治州、县（市）文化主管部门", ["建立和完善非物质文化遗产档案及相关数据库", "防止档案及数据损毁、流失"]⟩
theorem rule_5ec0b2def8e8_11 (e : Evidence) :
    complete check_5ec0b2def8e8_11 e = true ↔ e.sameCase = true ∧ e.context check_5ec0b2def8e8_11.subject = .yes ∧
      (∃ a ∈ check_5ec0b2def8e8_11.actions, documented check_5ec0b2def8e8_11 e a = true) ∧
      ∀ a ∈ check_5ec0b2def8e8_11.actions, e.applicable a = .no ∨ documented check_5ec0b2def8e8_11 e a = true :=
  complete_iff check_5ec0b2def8e8_11 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十八条（节选）　自治州、县（市）文化主管部门应当建立非物质文化遗产保护评估制度，并组织对代表性传承人履行义务的情况进行评估。
同一义务下的连续要求记录
-/
def check_5ec0b2def8e8_18 : Rule :=
  ⟨"自治州、县（市）文化主管部门", ["建立非物质文化遗产保护评估制度", "并组织对代表性传承人履行义务的情况进行评估"]⟩
theorem rule_5ec0b2def8e8_18 (e : Evidence) :
    complete check_5ec0b2def8e8_18 e = true ↔ e.sameCase = true ∧ e.context check_5ec0b2def8e8_18.subject = .yes ∧
      (∃ a ∈ check_5ec0b2def8e8_18.actions, documented check_5ec0b2def8e8_18 e a = true) ∧
      ∀ a ∈ check_5ec0b2def8e8_18.actions, e.applicable a = .no ∨ documented check_5ec0b2def8e8_18 e a = true :=
  complete_iff check_5ec0b2def8e8_18 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十二条（节选）　自治州、县（市）文化主管部门应当将非物质文化遗产列入本行政区域旅游形象宣传内容，促进文化和旅游深度融合，支持、指导传承基地和代表性传承人、保护责任单位参与开发文化旅游、乡村旅游项目，鼓励、引导旅游经营者开发非物质文化遗产特色旅游项目。
同一义务下的连续要求记录
-/
def check_5ec0b2def8e8_22 : Rule :=
  ⟨"自治州、县（市）文化主管部门", ["将非物质文化遗产列入本行政区域旅游形象宣传内容", "促进文化和旅游深度融合", "支持、指导传承基地和代表性传承人、保护责任单位参与开发文化旅游、乡村旅游项目", "鼓励、引导旅游经营者开发非物质文化遗产特色旅游项目"]⟩
theorem rule_5ec0b2def8e8_22 (e : Evidence) :
    complete check_5ec0b2def8e8_22 e = true ↔ e.sameCase = true ∧ e.context check_5ec0b2def8e8_22.subject = .yes ∧
      (∃ a ∈ check_5ec0b2def8e8_22.actions, documented check_5ec0b2def8e8_22 e a = true) ∧
      ∀ a ∈ check_5ec0b2def8e8_22.actions, e.applicable a = .no ∨ documented check_5ec0b2def8e8_22 e a = true :=
  complete_iff check_5ec0b2def8e8_22 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十三条（节选）　公共文化机构以及广播、电视、报刊、网络等媒体应当做好非物质文化遗产保护的知识普及和宣传工作，提高全社会的保护意识。
同一义务下的连续要求记录
-/
def check_5ec0b2def8e8_23 : Rule :=
  ⟨"公共文化机构以及广播、电视、报刊、网络等媒体", ["做好非物质文化遗产保护的知识普及和宣传工作", "提高全社会的保护意识"]⟩
theorem rule_5ec0b2def8e8_23 (e : Evidence) :
    complete check_5ec0b2def8e8_23 e = true ↔ e.sameCase = true ∧ e.context check_5ec0b2def8e8_23.subject = .yes ∧
      (∃ a ∈ check_5ec0b2def8e8_23.actions, documented check_5ec0b2def8e8_23 e a = true) ∧
      ∀ a ∈ check_5ec0b2def8e8_23.actions, e.applicable a = .no ∨ documented check_5ec0b2def8e8_23 e a = true :=
  complete_iff check_5ec0b2def8e8_23 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第二十六条（节选）　自治州人民政府应当按照国家级文化生态保护区建设的相关要求，以保护非物质文化遗产为核心，对历史文化积淀丰厚、存续状态良好、具有重要价值和鲜明特色的文化形态进行区域性整体保护。
同一义务下的连续要求记录
-/
def check_5ec0b2def8e8_26 : Rule :=
  ⟨"自治州人民政府", ["按照国家级文化生态保护区建设的相关要求", "以保护非物质文化遗产为核心", "对历史文化积淀丰厚、存续状态良好、具有重要价值和鲜明特色的文化形态进行区域性整体保护"]⟩
theorem rule_5ec0b2def8e8_26 (e : Evidence) :
    complete check_5ec0b2def8e8_26 e = true ↔ e.sameCase = true ∧ e.context check_5ec0b2def8e8_26.subject = .yes ∧
      (∃ a ∈ check_5ec0b2def8e8_26.actions, documented check_5ec0b2def8e8_26 e a = true) ∧
      ∀ a ∈ check_5ec0b2def8e8_26.actions, e.applicable a = .no ∨ documented check_5ec0b2def8e8_26 e a = true :=
  complete_iff check_5ec0b2def8e8_26 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第七条（节选）　城市规划的编制和修订应当尊重历史，体现民族文化、地域特色，实现人口、产业、空间、土地利用和城市文化遗产等规划的有效整合，促进人与自然和谐统一。
同一义务下的连续要求记录
-/
def check_1d9ccb0f1607_7 : Rule :=
  ⟨"城市规划的编制和修订", ["尊重历史", "体现民族文化、地域特色", "实现人口、产业、空间、土地利用和城市文化遗产等规划的有效整合", "促进人与自然和谐统一"]⟩
theorem rule_1d9ccb0f1607_7 (e : Evidence) :
    complete check_1d9ccb0f1607_7 e = true ↔ e.sameCase = true ∧ e.context check_1d9ccb0f1607_7.subject = .yes ∧
      (∃ a ∈ check_1d9ccb0f1607_7.actions, documented check_1d9ccb0f1607_7 e a = true) ∧
      ∀ a ∈ check_1d9ccb0f1607_7.actions, e.applicable a = .no ∨ documented check_1d9ccb0f1607_7 e a = true :=
  complete_iff check_1d9ccb0f1607_7 e
set_option maxRecDepth 4096 in
example : tests check_1d9ccb0f1607_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第九条（节选）　国有建设用地应当按照批准用途使用，并在两年内进行建设。
同一义务下的连续要求记录
-/
def check_1d9ccb0f1607_9 : Rule :=
  ⟨"国有建设用地", ["按照批准用途使用", "并在两年内进行建设"]⟩
theorem rule_1d9ccb0f1607_9 (e : Evidence) :
    complete check_1d9ccb0f1607_9 e = true ↔ e.sameCase = true ∧ e.context check_1d9ccb0f1607_9.subject = .yes ∧
      (∃ a ∈ check_1d9ccb0f1607_9.actions, documented check_1d9ccb0f1607_9 e a = true) ∧
      ∀ a ∈ check_1d9ccb0f1607_9.actions, e.applicable a = .no ∨ documented check_1d9ccb0f1607_9 e a = true :=
  complete_iff check_1d9ccb0f1607_9 e
set_option maxRecDepth 4096 in
example : tests check_1d9ccb0f1607_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
