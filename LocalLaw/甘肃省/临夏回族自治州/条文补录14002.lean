import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第七条（节选）　自治州、县（市）人民政府应当加强对古树名木保护和管理工作的组织领导，将古树名木保护纳入国土空间规划，并将古树名木保护经费列入本级财政预算。
同一义务下的连续要求记录
-/
def check_c4951651c347_7 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强对古树名木保护和管理工作的组织领导", "将古树名木保护纳入国土空间规划", "并将古树名木保护经费列入本级财政预算"]⟩
theorem rule_c4951651c347_7 (e : Evidence) :
    complete check_c4951651c347_7 e = true ↔ e.sameCase = true ∧ e.context check_c4951651c347_7.subject = .yes ∧
      (∃ a ∈ check_c4951651c347_7.actions, documented check_c4951651c347_7 e a = true) ∧
      ∀ a ∈ check_c4951651c347_7.actions, e.applicable a = .no ∨ documented check_c4951651c347_7 e a = true :=
  complete_iff check_c4951651c347_7 e
set_option maxRecDepth 4096 in
example : tests check_c4951651c347_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第十一条（节选）　自治州、县（市）人民政府自然资源主管部门应当保障公共停车场（库）建设用地，并将土地供应纳入建设用地供应计划。
同一义务下的连续要求记录
-/
def check_2801b7164ddf_11 : Rule :=
  ⟨"自治州、县（市）人民政府自然资源主管部门", ["保障公共停车场（库）建设用地", "并将土地供应纳入建设用地供应计划"]⟩
theorem rule_2801b7164ddf_11 (e : Evidence) :
    complete check_2801b7164ddf_11 e = true ↔ e.sameCase = true ∧ e.context check_2801b7164ddf_11.subject = .yes ∧
      (∃ a ∈ check_2801b7164ddf_11.actions, documented check_2801b7164ddf_11 e a = true) ∧
      ∀ a ∈ check_2801b7164ddf_11.actions, e.applicable a = .no ∨ documented check_2801b7164ddf_11 e a = true :=
  complete_iff check_2801b7164ddf_11 e
set_option maxRecDepth 4096 in
example : tests check_2801b7164ddf_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第七条（节选）　自治州、县（市）人民政府应当对在黄河文化保护传承弘扬工作中做出突出贡献的单位和个人，按照国家有关规定予以表彰和奖励。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_7 : Rule :=
  ⟨"自治州、县（市）人民政府", ["对在黄河文化保护传承弘扬工作中做出突出贡献的单位和个人", "按照国家有关规定予以表彰和奖励"]⟩
theorem rule_0ad06c494d1c_7 (e : Evidence) :
    complete check_0ad06c494d1c_7 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_7.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_7.actions, documented check_0ad06c494d1c_7 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_7.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_7 e a = true :=
  complete_iff check_0ad06c494d1c_7 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第九条（节选）　自治州、县（市）人民政府及其有关部门应当将黄河文化资源保护与生态环境保护修复、河道岸线治理管护、文化和旅游融合发展以及城乡区域统筹协调相结合，加强黄河文化的系统性、整体性保护。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_9 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["将黄河文化资源保护与生态环境保护修复、河道岸线治理管护、文化和旅游融合发展以及城乡区域统筹协调相结合", "加强黄河文化的系统性、整体性保护"]⟩
theorem rule_0ad06c494d1c_9 (e : Evidence) :
    complete check_0ad06c494d1c_9 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_9.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_9.actions, documented check_0ad06c494d1c_9 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_9.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_9 e a = true :=
  complete_iff check_0ad06c494d1c_9 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十四条（节选）　自治州、县（市）人民政府及其有关部门应当加强对古河道、古堤防、古灌溉工程、古渡口等水文化遗产的保护，将黄河水文化元素融入城乡建设和水利工程等基础设施建设，传承弘扬优秀水文化。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_14 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["加强对古河道、古堤防、古灌溉工程、古渡口等水文化遗产的保护", "将黄河水文化元素融入城乡建设和水利工程等基础设施建设", "传承弘扬优秀水文化"]⟩
theorem rule_0ad06c494d1c_14 (e : Evidence) :
    complete check_0ad06c494d1c_14 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_14.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_14.actions, documented check_0ad06c494d1c_14 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_14.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_14 e a = true :=
  complete_iff check_0ad06c494d1c_14 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十五条（节选）　自治州、县（市）人民政府及其有关部门应当将河州紫斑牡丹、唐汪杏子、和政啤特果、莲花花椒、永靖红枣、大河家蛋皮核桃产地等具有重要生态与农业价值的传统农耕文化区域打造成为传统品种的活态保护区，对相关的传统农耕知识、生产技艺和农业生态景观实施整体性、活态性保护。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_15 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["将河州紫斑牡丹、唐汪杏子、和政啤特果、莲花花椒、永靖红枣、大河家蛋皮核桃产地等具有重要生态与农业价值的传统农耕文化区域打造成为传统品种的活态保护区", "对相关的传统农耕知识、生产技艺和农业生态景观实施整体性、活态性保护"]⟩
theorem rule_0ad06c494d1c_15 (e : Evidence) :
    complete check_0ad06c494d1c_15 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_15.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_15.actions, documented check_0ad06c494d1c_15 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_15.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_15 e a = true :=
  complete_iff check_0ad06c494d1c_15 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十六条（节选）　自治州、县（市）人民政府及其有关部门应当加强对反映黄河文化特征的地名文化遗产的保护，注重保持地名的稳定性和延续性。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_16 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["加强对反映黄河文化特征的地名文化遗产的保护", "注重保持地名的稳定性和延续性"]⟩
theorem rule_0ad06c494d1c_16 (e : Evidence) :
    complete check_0ad06c494d1c_16 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_16.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_16.actions, documented check_0ad06c494d1c_16 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_16.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_16 e a = true :=
  complete_iff check_0ad06c494d1c_16 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_16 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第十九条（节选）　自治州、县（市）人民政府及其有关部门应当系统推进历史文化保护与城市更新协调发展，改善历史文化名城名镇名村、历史文化街区的基础设施、公共服务设施和人居环境，重点推进八坊十三巷、土门关、积石雄关、临津古渡等街巷和区域的保护整治，保持和强化其历史风貌完整性与历史文化延续性。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_19 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["系统推进历史文化保护与城市更新协调发展", "改善历史文化名城名镇名村、历史文化街区的基础设施、公共服务设施和人居环境", "重点推进八坊十三巷、土门关、积石雄关、临津古渡等街巷和区域的保护整治", "保持和强化其历史风貌完整性与历史文化延续性"]⟩
theorem rule_0ad06c494d1c_19 (e : Evidence) :
    complete check_0ad06c494d1c_19 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_19.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_19.actions, documented check_0ad06c494d1c_19 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_19.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_19 e a = true :=
  complete_iff check_0ad06c494d1c_19 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_19 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十三条（节选）　自治州、县（市）人民政府应当加强黄河文化国际传播能力建设，支持文化机构、学术团体、企业等开展国际文化合作。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_33 : Rule :=
  ⟨"自治州、县（市）人民政府", ["加强黄河文化国际传播能力建设", "支持文化机构、学术团体、企业等开展国际文化合作"]⟩
theorem rule_0ad06c494d1c_33 (e : Evidence) :
    complete check_0ad06c494d1c_33 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_33.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_33.actions, documented check_0ad06c494d1c_33 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_33.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_33 e a = true :=
  complete_iff check_0ad06c494d1c_33 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第三十四条（节选）　自治州、县（市）人民政府应当鼓励和支持开发临夏美食文化，将以“河州味道·临夏美食”为核心的本地多民族饮食文化、传统烹饪制作技艺、饮食民俗等纳入黄河文化整体保护体系，实施系统性保护、活态传承与创新发展。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_34 : Rule :=
  ⟨"自治州、县（市）人民政府", ["鼓励和支持开发临夏美食文化", "将以“河州味道·临夏美食”为核心的本地多民族饮食文化、传统烹饪制作技艺、饮食民俗等纳入黄河文化整体保护体系", "实施系统性保护、活态传承与创新发展"]⟩
theorem rule_0ad06c494d1c_34 (e : Evidence) :
    complete check_0ad06c494d1c_34 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_34.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_34.actions, documented check_0ad06c494d1c_34 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_34.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_34 e a = true :=
  complete_iff check_0ad06c494d1c_34 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_34 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十二条（节选）　自治州人民政府有关部门应当加强与三（州）人民政府有关部门的执法协作，建立跨区域执法协调机制，健全信息共享、线索互移、联合调查等协作方式，实现跨区域联合执法。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_42 : Rule :=
  ⟨"自治州人民政府有关部门", ["加强与三（州）人民政府有关部门的执法协作", "建立跨区域执法协调机制", "健全信息共享、线索互移、联合调查等协作方式", "实现跨区域联合执法"]⟩
theorem rule_0ad06c494d1c_42 (e : Evidence) :
    complete check_0ad06c494d1c_42 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_42.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_42.actions, documented check_0ad06c494d1c_42 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_42.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_42 e a = true :=
  complete_iff check_0ad06c494d1c_42 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_42 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十四条（节选）　自治州、县（市）人民政府应当根据黄河文化保护传承弘扬规划，建立符合本地实际的保护传承弘扬机制，加强统筹协调，推动黄河文化保护传承弘扬体系建设。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_44 : Rule :=
  ⟨"自治州、县（市）人民政府", ["根据黄河文化保护传承弘扬规划", "建立符合本地实际的保护传承弘扬机制", "加强统筹协调", "推动黄河文化保护传承弘扬体系建设"]⟩
theorem rule_0ad06c494d1c_44 (e : Evidence) :
    complete check_0ad06c494d1c_44 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_44.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_44.actions, documented check_0ad06c494d1c_44 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_44.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_44 e a = true :=
  complete_iff check_0ad06c494d1c_44 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_44 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第四十七条（节选）　自治州、县（市）人民政府及其有关部门应当在技术、场地、资金等方面给予支持，保证优质公共文化服务的提供。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_47 : Rule :=
  ⟨"自治州、县（市）人民政府及其有关部门", ["在技术、场地、资金等方面给予支持", "保证优质公共文化服务的提供"]⟩
theorem rule_0ad06c494d1c_47 (e : Evidence) :
    complete check_0ad06c494d1c_47 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_47.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_47.actions, documented check_0ad06c494d1c_47 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_47.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_47 e a = true :=
  complete_iff check_0ad06c494d1c_47 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_47 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第五十条（节选）　新闻媒体应当采取多种形式开展黄河文化宣传报道，加强舆论引导和监督。
同一义务下的连续要求记录
-/
def check_0ad06c494d1c_50 : Rule :=
  ⟨"新闻媒体", ["采取多种形式开展黄河文化宣传报道", "加强舆论引导和监督"]⟩
theorem rule_0ad06c494d1c_50 (e : Evidence) :
    complete check_0ad06c494d1c_50 e = true ↔ e.sameCase = true ∧ e.context check_0ad06c494d1c_50.subject = .yes ∧
      (∃ a ∈ check_0ad06c494d1c_50.actions, documented check_0ad06c494d1c_50 e a = true) ∧
      ∀ a ∈ check_0ad06c494d1c_50.actions, e.applicable a = .no ∨ documented check_0ad06c494d1c_50 e a = true :=
  complete_iff check_0ad06c494d1c_50 e
set_option maxRecDepth 4096 in
example : tests check_0ad06c494d1c_50 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement
