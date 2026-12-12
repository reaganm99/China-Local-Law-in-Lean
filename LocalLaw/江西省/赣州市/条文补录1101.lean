import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第十一条（节选）　市、县（市、区）果业管理机构应当推广赣南脐橙标准化生产技术，鼓励赣南脐橙生产经营按照标准生产管理，支持开展高品质脐橙栽培试点示范。
并列三项任务
-/
def check_b5b0f644db03_11 : Rule := ⟨"市、县（市、区）果业管理机构", "推广赣南脐橙标准化生产技术", "鼓励赣南脐橙生产经营按照标准生产管理", ["支持开展高品质脐橙栽培试点示范"]⟩
theorem rule_b5b0f644db03_11 (x : Record) :
    review check_b5b0f644db03_11 x = .missing ↔ gap check_b5b0f644db03_11 x :=
  missing_iff check_b5b0f644db03_11 x
example : tests check_b5b0f644db03_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当加强赣南脐橙品牌建设与保护工作，推动赣南脐橙生产经营者统一使用赣南脐橙品牌。
并列两项任务
-/
def check_b5b0f644db03_24 : Rule := ⟨"市、县（市、区）人民政府", "加强赣南脐橙品牌建设与保护工作", "推动赣南脐橙生产经营者统一使用赣南脐橙品牌", []⟩
theorem rule_b5b0f644db03_24 (x : Record) :
    review check_b5b0f644db03_24 x = .missing ↔ gap check_b5b0f644db03_24 x :=
  missing_iff check_b5b0f644db03_24 x
example : tests check_b5b0f644db03_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建立赣南脐橙品牌维护联合监管工作联席会议制度，协调相关部门履行维权打假、品牌维护等工作职责。
并列两项任务
-/
def check_b5b0f644db03_29 : Rule := ⟨"市、县（市、区）人民政府", "建立赣南脐橙品牌维护联合监管工作联席会议制度", "协调相关部门履行维权打假、品牌维护等工作职责", []⟩
theorem rule_b5b0f644db03_29 (x : Record) :
    review check_b5b0f644db03_29 x = .missing ↔ gap check_b5b0f644db03_29 x :=
  missing_iff check_b5b0f644db03_29 x
example : tests check_b5b0f644db03_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强赣南脐橙产业科研创新工作，推动产学研协同发展。
并列两项任务
-/
def check_b5b0f644db03_30 : Rule := ⟨"市、县（市、区）人民政府", "加强赣南脐橙产业科研创新工作", "推动产学研协同发展", []⟩
theorem rule_b5b0f644db03_30 (x : Record) :
    review check_b5b0f644db03_30 x = .missing ↔ gap check_b5b0f644db03_30 x :=
  missing_iff check_b5b0f644db03_30 x
example : tests check_b5b0f644db03_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三十三条（节选）　市、县（市、区）果业管理机构应当加强赣南脐橙生产经营者专业技术、营销业务、政策法规等方面的宣传培训，提高赣南脐橙生产经营者的技能和素质。
并列两项任务
-/
def check_b5b0f644db03_33 : Rule := ⟨"市、县（市、区）果业管理机构", "加强赣南脐橙生产经营者专业技术、营销业务、政策法规等方面的宣传培训", "提高赣南脐橙生产经营者的技能和素质", []⟩
theorem rule_b5b0f644db03_33 (x : Record) :
    review check_b5b0f644db03_33 x = .missing ↔ gap check_b5b0f644db03_33 x :=
  missing_iff check_b5b0f644db03_33 x
example : tests check_b5b0f644db03_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1b00d41c57791
原文节选
第八条（节选）　涉犬行业协会、动物保护组织等社会组织应当加强行业自律，引导依法文明养犬，协助有关部门做好养犬管理工作。
并列三项任务
-/
def check_49e04f2055dd_8 : Rule := ⟨"涉犬行业协会、动物保护组织等社会组织", "加强行业自律", "引导依法文明养犬", ["协助有关部门做好养犬管理工作"]⟩
theorem rule_49e04f2055dd_8 (x : Record) :
    review check_49e04f2055dd_8 x = .missing ↔ gap check_49e04f2055dd_8 x :=
  missing_iff check_49e04f2055dd_8 x
example : tests check_49e04f2055dd_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第二十一条（节选）　县（市、区）人民政府应当引导村民建设功能现代、结构安全、经济实用、绿色环保的宜居住房，推广使用绿色节能的新型建筑材料、技术，鼓励采用装配式钢结构等新型建造方式。
并列三项任务
-/
def check_714b3f54f059_21 : Rule := ⟨"县（市、区）人民政府", "引导村民建设功能现代、结构安全、经济实用、绿色环保的宜居住房", "推广使用绿色节能的新型建筑材料、技术", ["鼓励采用装配式钢结构等新型建造方式"]⟩
theorem rule_714b3f54f059_21 (x : Record) :
    review check_714b3f54f059_21 x = .missing ↔ gap check_714b3f54f059_21 x :=
  missing_iff check_714b3f54f059_21 x
example : tests check_714b3f54f059_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第四条（节选）　市、县（市、区）精神文明建设指导委员会应当统筹推进本行政区域内的文明行为促进工作，研究解决文明行为促进工作中的重大问题。
并列两项任务
-/
def check_f0eecf66679a_4 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会", "统筹推进本行政区域内的文明行为促进工作", "研究解决文明行为促进工作中的重大问题", []⟩
theorem rule_f0eecf66679a_4 (x : Record) :
    review check_f0eecf66679a_4 x = .missing ↔ gap check_f0eecf66679a_4 x :=
  missing_iff check_f0eecf66679a_4 x
example : tests check_f0eecf66679a_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第十四条（节选）　市、县（市、区）人民政府燃气主管部门应当建立健全燃气经营者诚信档案，记录燃气经营者的违法行为。
并列两项任务
-/
def check_0193af348d4b_14 : Rule := ⟨"市、县（市、区）人民政府燃气主管部门", "建立健全燃气经营者诚信档案", "记录燃气经营者的违法行为", []⟩
theorem rule_0193af348d4b_14 (x : Record) :
    review check_0193af348d4b_14 x = .missing ↔ gap check_0193af348d4b_14 x :=
  missing_iff check_0193af348d4b_14 x
example : tests check_0193af348d4b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十条（节选）　市、县（市、区）人民政府应当完善科技创新核心区、科技创新基地等空间布局，建设科技示范基地。
并列两项任务
-/
def check_ebc53005dcdc_10 : Rule := ⟨"市、县（市、区）人民政府", "完善科技创新核心区、科技创新基地等空间布局", "建设科技示范基地", []⟩
theorem rule_ebc53005dcdc_10 (x : Record) :
    review check_ebc53005dcdc_10 x = .missing ↔ gap check_ebc53005dcdc_10 x :=
  missing_iff check_ebc53005dcdc_10 x
example : tests check_ebc53005dcdc_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十三条（节选）　市、县（市、区）人民政府应当加强科研项目分类管理，扩大科学技术人员在调整研究方案、技术路线和预算调剂等方面的自主权。
并列两项任务
-/
def check_ebc53005dcdc_13 : Rule := ⟨"市、县（市、区）人民政府", "加强科研项目分类管理", "扩大科学技术人员在调整研究方案、技术路线和预算调剂等方面的自主权", []⟩
theorem rule_ebc53005dcdc_13 (x : Record) :
    review check_ebc53005dcdc_13 x = .missing ↔ gap check_ebc53005dcdc_13 x :=
  missing_iff check_ebc53005dcdc_13 x
example : tests check_ebc53005dcdc_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立健全引进科技创新人才的政策，制定、实施海内外科技人才和团队引进计划，支持其从事创新创业活动。
并列三项任务
-/
def check_ebc53005dcdc_21 : Rule := ⟨"市、县（市、区）人民政府", "建立健全引进科技创新人才的政策", "制定、实施海内外科技人才和团队引进计划", ["支持其从事创新创业活动"]⟩
theorem rule_ebc53005dcdc_21 (x : Record) :
    review check_ebc53005dcdc_21 x = .missing ↔ gap check_ebc53005dcdc_21 x :=
  missing_iff check_ebc53005dcdc_21 x
example : tests check_ebc53005dcdc_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当完善青年科技人才全链条培养制度，探索建立青年科技人才发现、遴选和培养机制。
并列两项任务
-/
def check_ebc53005dcdc_23 : Rule := ⟨"市、县（市、区）人民政府", "完善青年科技人才全链条培养制度", "探索建立青年科技人才发现、遴选和培养机制", []⟩
theorem rule_ebc53005dcdc_23 (x : Record) :
    review check_ebc53005dcdc_23 x = .missing ↔ gap check_ebc53005dcdc_23 x :=
  missing_iff check_ebc53005dcdc_23 x
example : tests check_ebc53005dcdc_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当完善知识产权的创造激励机制，培育高价值知识产权，鼓励优势产业自主知识产权的创造和储备。
并列三项任务
-/
def check_ebc53005dcdc_27 : Rule := ⟨"市、县（市、区）人民政府", "完善知识产权的创造激励机制", "培育高价值知识产权", ["鼓励优势产业自主知识产权的创造和储备"]⟩
theorem rule_ebc53005dcdc_27 (x : Record) :
    review check_ebc53005dcdc_27 x = .missing ↔ gap check_ebc53005dcdc_27 x :=
  missing_iff check_ebc53005dcdc_27 x
example : tests check_ebc53005dcdc_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
