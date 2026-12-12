import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《七台河市冰雪产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9c2554d5ac4
原文节选
第四条（节选）　文化和旅游主管部门负责冰雪旅游和冰雪文化产业发展的综合协调、行业指导、宣传推广等工作。
直接负责事项
-/
def check_eddd041e01e6_4 : Rule := ⟨.direct, "文化和旅游主管部门", "冰雪旅游和冰雪文化产业发展的综合协调、行业指导、宣传推广等工作"⟩
theorem rule_eddd041e01e6_4 (x : Record) :
    assess check_eddd041e01e6_4 x = .missing ↔
      x.inScope check_eddd041e01e6_4.office check_eddd041e01e6_4.matter = .yes ∧
      allocation check_eddd041e01e6_4 x = .yes ∧ x.performed check_eddd041e01e6_4.office check_eddd041e01e6_4.matter = .no :=
  missing_iff _ _
example : tests check_eddd041e01e6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第五条（节选）　市城市绿化行政主管部门负责全市城市绿化工作。
直接负责事项
-/
def check_3394170469fc_5 : Rule := ⟨.direct, "市城市绿化行政主管部门", "全市城市绿化工作"⟩
theorem rule_3394170469fc_5 (x : Record) :
    assess check_3394170469fc_5 x = .missing ↔
      x.inScope check_3394170469fc_5.office check_3394170469fc_5.matter = .yes ∧
      allocation check_3394170469fc_5 x = .yes ∧ x.performed check_3394170469fc_5.office check_3394170469fc_5.matter = .no :=
  missing_iff _ _
example : tests check_3394170469fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《七台河市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c2235f6425
原文节选
第六条（节选）　市场监督管理、城市管理综合执法、公安、林业和草原、消防救援、生态环境等部门按照各自职责做好祭祀管理的相关工作。
职责分工事项
-/
def check_5e45bb5eadd5_6 : Rule := ⟨.allocated, "市场监督管理、城市管理综合执法、公安、林业和草原、消防救援、生态环境等部门", "做好祭祀管理的相关工作"⟩
theorem rule_5e45bb5eadd5_6 (x : Record) :
    assess check_5e45bb5eadd5_6 x = .missing ↔
      x.inScope check_5e45bb5eadd5_6.office check_5e45bb5eadd5_6.matter = .yes ∧
      allocation check_5e45bb5eadd5_6 x = .yes ∧ x.performed check_5e45bb5eadd5_6.office check_5e45bb5eadd5_6.matter = .no :=
  missing_iff _ _
example : tests check_5e45bb5eadd5_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第五条（节选）　自然资源和规划、住房和城乡建设、交通运输、消防等部门按照各自职责，做好机动车停车管理相关工作。
职责分工事项
-/
def check_db33760e3529_5 : Rule := ⟨.allocated, "自然资源和规划、住房和城乡建设、交通运输、消防等部门", "做好机动车停车管理相关工作"⟩
theorem rule_db33760e3529_5 (x : Record) :
    assess check_db33760e3529_5 x = .missing ↔
      x.inScope check_db33760e3529_5.office check_db33760e3529_5.matter = .yes ∧
      allocation check_db33760e3529_5 x = .yes ∧ x.performed check_db33760e3529_5.office check_db33760e3529_5.matter = .no :=
  missing_iff _ _
example : tests check_db33760e3529_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第四条（节选）　乡（镇）人民政府负责本行政区域内美丽乡村建设具体工作。
直接负责事项
-/
def check_e0e6eb9a73f8_4 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内美丽乡村建设具体工作"⟩
theorem rule_e0e6eb9a73f8_4 (x : Record) :
    assess check_e0e6eb9a73f8_4 x = .missing ↔
      x.inScope check_e0e6eb9a73f8_4.office check_e0e6eb9a73f8_4.matter = .yes ∧
      allocation check_e0e6eb9a73f8_4 x = .yes ∧ x.performed check_e0e6eb9a73f8_4.office check_e0e6eb9a73f8_4.matter = .no :=
  missing_iff _ _
example : tests check_e0e6eb9a73f8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
