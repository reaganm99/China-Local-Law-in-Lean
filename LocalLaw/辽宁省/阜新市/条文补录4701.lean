import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第九条（节选）　市、县人民政府应当引进和培养查海文化遗址文物研究、宣传推广、文化创意、旅游开发、经营管理等人才。
层级履行核对
-/
def check_f1358fea9ff0_9 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "引进和培养查海文化遗址文物研究、宣传推广、文化创意、旅游开发、经营管理等人才"⟩
theorem rule_f1358fea9ff0_9 (e : Evidence) :
    review check_f1358fea9ff0_9 e = .differentLevel ↔
    (e check_f1358fea9ff0_9).area = .yes ∧ ∃ k, (e check_f1358fea9ff0_9).category = some k ∧
      k ∉ check_f1358fea9ff0_9.named := other_level_iff check_f1358fea9ff0_9 e
example : tests check_f1358fea9ff0_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第十三条（节选）　市、县人民政府应当对在查海文化遗址保护和利用工作中有突出贡献的单位或者个人，给予表彰或者奖励。
层级履行核对
-/
def check_f1358fea9ff0_13 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "对在查海文化遗址保护和利用工作中有突出贡献的单位或者个人，给予表彰或者奖励"⟩
theorem rule_f1358fea9ff0_13 (e : Evidence) :
    review check_f1358fea9ff0_13 e = .differentLevel ↔
    (e check_f1358fea9ff0_13).area = .yes ∧ ∃ k, (e check_f1358fea9ff0_13).category = some k ∧
      k ∉ check_f1358fea9ff0_13.named := other_level_iff check_f1358fea9ff0_13 e
example : tests check_f1358fea9ff0_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阜新市气象灾害防御与气候资源利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241
原文节选
第二十一条（节选）　市、县人民政府及有关部门应当依据当地风能、太阳能等可利用程度和资源区划，科学规划和合理布局大型风力和光伏发电等项目，促进风能、太阳能等资源规范有序利用。
层级履行核对
-/
def check_8191661c3847_21 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "有关部门"), true, .duty, "依据当地风能、太阳能等可利用程度和资源区划，科学规划和合理布局大型风力和光伏发电等项目，促进风能、太阳能等资源规范有序利用"⟩
theorem rule_8191661c3847_21 (e : Evidence) :
    review check_8191661c3847_21 e = .differentLevel ↔
    (e check_8191661c3847_21).area = .yes ∧ ∃ k, (e check_8191661c3847_21).category = some k ∧
      k ∉ check_8191661c3847_21.named := other_level_iff check_8191661c3847_21 e
example : tests check_8191661c3847_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《阜新市清洁取暖促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
原文节选
第十三条（节选）　市、县人民政府应当指定有关部门或者单位，对实施分散式清洁取暖项目的单位履行合同情况进行监管。
层级履行核对
-/
def check_272fcc10bcc2_13 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "指定有关部门或者单位，对实施分散式清洁取暖项目的单位履行合同情况进行监管"⟩
theorem rule_272fcc10bcc2_13 (e : Evidence) :
    review check_272fcc10bcc2_13 e = .differentLevel ↔
    (e check_272fcc10bcc2_13).area = .yes ∧ ∃ k, (e check_272fcc10bcc2_13).category = some k ∧
      k ∉ check_272fcc10bcc2_13.named := other_level_iff check_272fcc10bcc2_13 e
example : tests check_272fcc10bcc2_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《阜新市辽代城址塔墓葬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439
原文节选
第九条（节选）　市、县人民政府应当对在辽代城址、塔、墓葬保护工作中作出突出贡献的单位或者个人，给予表彰或者奖励。
层级履行核对
-/
def check_4552e5af0e39_9 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "对在辽代城址、塔、墓葬保护工作中作出突出贡献的单位或者个人，给予表彰或者奖励"⟩
theorem rule_4552e5af0e39_9 (e : Evidence) :
    review check_4552e5af0e39_9 e = .differentLevel ↔
    (e check_4552e5af0e39_9).area = .yes ∧ ∃ k, (e check_4552e5af0e39_9).category = some k ∧
      k ∉ check_4552e5af0e39_9.named := other_level_iff check_4552e5af0e39_9 e
example : tests check_4552e5af0e39_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
