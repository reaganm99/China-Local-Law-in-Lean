import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第四条（节选）　市人民政府负责苏州国家历史文化名城的保护工作，并将其纳入国民经济和社会发展规划。
层级职责核对
-/
def check_f0485f73fb01_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "苏州国家历史文化名城的保护工作，并将其纳入国民经济和社会发展规划"⟩
theorem rule_f0485f73fb01_4 (e : Evidence) :
    review check_f0485f73fb01_4 e = .differentLevel ↔
    (e check_f0485f73fb01_4).area = .yes ∧ ∃ k, (e check_f0485f73fb01_4).category = some k ∧
      k ∉ check_f0485f73fb01_4.named := other_level_iff check_f0485f73fb01_4 e
example : tests check_f0485f73fb01_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第十条（节选）　市、区人民政府及其有关部门应当加强与大运河沿线其他城市的信息互通、经验共享、合作共建，共同推进大运河文化保护传承利用。
层级履行核对
-/
def check_f080900bd144_10 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "加强与大运河沿线其他城市的信息互通、经验共享、合作共建，共同推进大运河文化保护传承利用"⟩
theorem rule_f080900bd144_10 (e : Evidence) :
    review check_f080900bd144_10 e = .differentLevel ↔
    (e check_f080900bd144_10).area = .yes ∧ ∃ k, (e check_f080900bd144_10).category = some k ∧
      k ∉ check_f080900bd144_10.named := other_level_iff check_f080900bd144_10 e
example : tests check_f080900bd144_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第十五条（节选）　市、区人民政府及其有关部门应当按照大运河国家文化公园建设保护实施规划要求，根据大运河文化遗产资源的整体布局、禀赋差异及其周边人居环境、自然条件、配套设施等情况，推进大运河国家文化公园建设，打造管控保护、主题展示、文旅融合、传统利用等功能区，完善文化传承、文化教育、公共服务、旅游观光、休闲娱乐、科学研究等功能。
层级履行核对
-/
def check_f080900bd144_15 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "按照大运河国家文化公园建设保护实施规划要求，根据大运河文化遗产资源的整体布局、禀赋差异及其周边人居环境、自然条件、配套设施等情况，推进大运河国家文化公园建设，打造管控保护、主题展示、文旅融合、传统利用等功能区，完善文化传承、文化教育、公共服务、旅游观光、休闲娱乐、科学研究等功能"⟩
theorem rule_f080900bd144_15 (e : Evidence) :
    review check_f080900bd144_15 e = .differentLevel ↔
    (e check_f080900bd144_15).area = .yes ∧ ∃ k, (e check_f080900bd144_15).category = some k ∧
      k ∉ check_f080900bd144_15.named := other_level_iff check_f080900bd144_15 e
example : tests check_f080900bd144_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第二十四条（节选）　市、区人民政府及其有关部门应当根据大运河沿线岸线功能分区和国土空间主导功能差异，加强空间形态、城乡风貌的引导和管控，保护城河共生、镇河共生的传统格局和独特历史风貌，优化城市天际线，控制城市景观视线走廊。
层级履行核对
-/
def check_f080900bd144_24 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "根据大运河沿线岸线功能分区和国土空间主导功能差异，加强空间形态、城乡风貌的引导和管控，保护城河共生、镇河共生的传统格局和独特历史风貌，优化城市天际线，控制城市景观视线走廊"⟩
theorem rule_f080900bd144_24 (e : Evidence) :
    review check_f080900bd144_24 e = .differentLevel ↔
    (e check_f080900bd144_24).area = .yes ∧ ∃ k, (e check_f080900bd144_24).category = some k ∧
      k ∉ check_f080900bd144_24.named := other_level_iff check_f080900bd144_24 e
example : tests check_f080900bd144_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第二十八条（节选）　市、区人民政府及其有关部门应当深入挖掘、全面阐释大运河所承载的历史文化内涵，提炼升华大运河文化的当代价值和时代精神，践行社会主义核心价值观，推进文化自信自强，优化活态传承、创新发展的社会环境和文化空间。
层级履行核对
-/
def check_f080900bd144_28 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "深入挖掘、全面阐释大运河所承载的历史文化内涵，提炼升华大运河文化的当代价值和时代精神，践行社会主义核心价值观，推进文化自信自强，优化活态传承、创新发展的社会环境和文化空间"⟩
theorem rule_f080900bd144_28 (e : Evidence) :
    review check_f080900bd144_28 e = .differentLevel ↔
    (e check_f080900bd144_28).area = .yes ∧ ∃ k, (e check_f080900bd144_28).category = some k ∧
      k ∉ check_f080900bd144_28.named := other_level_iff check_f080900bd144_28 e
example : tests check_f080900bd144_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
