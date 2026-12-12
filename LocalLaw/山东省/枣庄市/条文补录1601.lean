import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第十七条（节选）　校车服务提供者和使用校车的学校应当建立健全校车安全管理制度，
建立与健全事项
-/
def check_97450335b7fc_17 : Rule := ⟨.both, "校车服务提供者和使用校车的学校", "校车安全管理制度"⟩
theorem rule_97450335b7fc_17 (e : Evidence) :
    review check_97450335b7fc_17 e = .missing ↔ gap check_97450335b7fc_17 e :=
  gap_iff check_97450335b7fc_17 e
example : tests check_97450335b7fc_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第三十六条（节选）　政府有关部门应当建立涉企政策辅导机制，
建立或设立事项
-/
def check_41a42e14d482_36 : Rule := ⟨.establish, "政府有关部门", "涉企政策辅导机制"⟩
theorem rule_41a42e14d482_36 (e : Evidence) :
    review check_41a42e14d482_36 e = .missing ↔ gap check_41a42e14d482_36 e :=
  gap_iff check_41a42e14d482_36 e
example : tests check_41a42e14d482_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第四条（节选）　市、区（市）人民政府应当将传统村落保护经费列入本级财政预算，
纳入或列入事项
-/
def check_0d3a89d2005b_4 : Rule := ⟨.includeIn "本级财政预算", "市、区（市）人民政府", "传统村落保护经费"⟩
theorem rule_0d3a89d2005b_4 (e : Evidence) :
    review check_0d3a89d2005b_4 e = .missing ↔ gap check_0d3a89d2005b_4 e :=
  gap_iff check_0d3a89d2005b_4 e
example : tests check_0d3a89d2005b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第四条（节选）　区（市）人民政府是本行政区域内农村公路建设、管理、养护的责任主体，应当将农村公路工作纳入政府工作目标，
纳入或列入事项
-/
def check_896bd4a8338d_4 : Rule := ⟨.includeIn "政府工作目标", "区（市）人民政府是本行政区域内农村公路建设、管理、养护的责任主体，", "农村公路工作"⟩
theorem rule_896bd4a8338d_4 (e : Evidence) :
    review check_896bd4a8338d_4 e = .missing ↔ gap check_896bd4a8338d_4 e :=
  gap_iff check_896bd4a8338d_4 e
example : tests check_896bd4a8338d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第三十二条（节选）　区（市）交通运输主管部门和镇人民政府、街道办事处应当建立农村公路养护管理制度，
建立或设立事项
-/
def check_896bd4a8338d_32 : Rule := ⟨.establish, "区（市）交通运输主管部门和镇人民政府、街道办事处", "农村公路养护管理制度"⟩
theorem rule_896bd4a8338d_32 (e : Evidence) :
    review check_896bd4a8338d_32 e = .missing ↔ gap check_896bd4a8338d_32 e :=
  gap_iff check_896bd4a8338d_32 e
example : tests check_896bd4a8338d_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第七条（节选）　市、区（市）人民政府应当将大运河文化遗产保护所需经费纳入同级财政预算，
纳入或列入事项
-/
def check_fbddfb168f8a_7 : Rule := ⟨.includeIn "同级财政预算", "市、区（市）人民政府", "大运河文化遗产保护所需经费"⟩
theorem rule_fbddfb168f8a_7 (e : Evidence) :
    review check_fbddfb168f8a_7 e = .missing ↔ gap check_fbddfb168f8a_7 e :=
  gap_iff check_fbddfb168f8a_7 e
example : tests check_fbddfb168f8a_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第二十一条（节选）　负责河湖长制工作的机构应当将大运河河道保护纳入工作范围，
纳入或列入事项
-/
def check_fbddfb168f8a_21 : Rule := ⟨.includeIn "工作范围", "负责河湖长制工作的机构", "大运河河道保护"⟩
theorem rule_fbddfb168f8a_21 (e : Evidence) :
    review check_fbddfb168f8a_21 e = .missing ↔ gap check_fbddfb168f8a_21 e :=
  gap_iff check_fbddfb168f8a_21 e
example : tests check_fbddfb168f8a_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十一条（节选）　市人民政府应当将山体保护纳入区（市）人民政府、枣庄高新区管委会年度生态保护工作考核内容。
纳入或列入事项
-/
def check_0970d1bafc92_31 : Rule := ⟨.includeIn "区（市）人民政府、枣庄高新区管委会年度生态保护工作考核内容", "市人民政府", "山体保护"⟩
theorem rule_0970d1bafc92_31 (e : Evidence) :
    review check_0970d1bafc92_31 e = .missing ↔ gap check_0970d1bafc92_31 e :=
  gap_iff check_0970d1bafc92_31 e
example : tests check_0970d1bafc92_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第三十二条（节选）　市、区（市）人民政府、枣庄高新区管委会应当建立山体保护联席会议和联合执法制度，
建立或设立事项
-/
def check_0970d1bafc92_32 : Rule := ⟨.establish, "市、区（市）人民政府、枣庄高新区管委会", "山体保护联席会议和联合执法制度"⟩
theorem rule_0970d1bafc92_32 (e : Evidence) :
    review check_0970d1bafc92_32 e = .missing ↔ gap check_0970d1bafc92_32 e :=
  gap_iff check_0970d1bafc92_32 e
example : tests check_0970d1bafc92_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第四条（节选）　市、区（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_47f0f1481999_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "文明行为促进工作"⟩
theorem rule_47f0f1481999_4 (e : Evidence) :
    review check_47f0f1481999_4 e = .missing ↔ gap check_47f0f1481999_4 e :=
  gap_iff check_47f0f1481999_4 e
example : tests check_47f0f1481999_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十八条（节选）　国家机关、企事业单位、社会团体以及其他组织应当将文明行为规范纳入本单位职业规范要求和岗位培训内容。
纳入或列入事项
-/
def check_47f0f1481999_28 : Rule := ⟨.includeIn "本单位职业规范要求和岗位培训内容", "国家机关、企事业单位、社会团体以及其他组织", "文明行为规范"⟩
theorem rule_47f0f1481999_28 (e : Evidence) :
    review check_47f0f1481999_28 e = .missing ↔ gap check_47f0f1481999_28 e :=
  gap_iff check_47f0f1481999_28 e
example : tests check_47f0f1481999_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第二十三条（节选）　单位燃气用户应当建立健全燃气安全管理制度，
建立与健全事项
-/
def check_82a418a2be96_23 : Rule := ⟨.both, "单位燃气用户", "燃气安全管理制度"⟩
theorem rule_82a418a2be96_23 (e : Evidence) :
    review check_82a418a2be96_23 e = .missing ↔ gap check_82a418a2be96_23 e :=
  gap_iff check_82a418a2be96_23 e
example : tests check_82a418a2be96_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第四条（节选）　市、区（市）人民政府应当将电梯安全工作经费列入本级财政预算，
纳入或列入事项
-/
def check_89b9dfa76827_4 : Rule := ⟨.includeIn "本级财政预算", "市、区（市）人民政府", "电梯安全工作经费"⟩
theorem rule_89b9dfa76827_4 (e : Evidence) :
    review check_89b9dfa76827_4 e = .missing ↔ gap check_89b9dfa76827_4 e :=
  gap_iff check_89b9dfa76827_4 e
example : tests check_89b9dfa76827_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第五条（节选）　镇人民政府、街道办事处应当将电梯安全纳入安全生产检查范围，
纳入或列入事项
-/
def check_89b9dfa76827_5 : Rule := ⟨.includeIn "安全生产检查范围", "镇人民政府、街道办事处", "电梯安全"⟩
theorem rule_89b9dfa76827_5 (e : Evidence) :
    review check_89b9dfa76827_5 e = .missing ↔ gap check_89b9dfa76827_5 e :=
  gap_iff check_89b9dfa76827_5 e
example : tests check_89b9dfa76827_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第七条（节选）　市、区（市）人民政府应当建立电梯质量安全评价机制和追溯机制。
建立或设立事项
-/
def check_89b9dfa76827_7 : Rule := ⟨.establish, "市、区（市）人民政府", "电梯质量安全评价机制和追溯机制"⟩
theorem rule_89b9dfa76827_7 (e : Evidence) :
    review check_89b9dfa76827_7 e = .missing ↔ gap check_89b9dfa76827_7 e :=
  gap_iff check_89b9dfa76827_7 e
example : tests check_89b9dfa76827_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文节选
第二十四条（节选）　市、区（市）人民政府应当建立健全网格化服务管理工作培训机制。
建立与健全事项
-/
def check_6cfade724379_24 : Rule := ⟨.both, "市、区（市）人民政府", "网格化服务管理工作培训机制"⟩
theorem rule_6cfade724379_24 (e : Evidence) :
    review check_6cfade724379_24 e = .missing ↔ gap check_6cfade724379_24 e :=
  gap_iff check_6cfade724379_24 e
example : tests check_6cfade724379_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第二十三条（节选）　市、区（市）人民政府应当建立锂电产业集聚发展服务机制，
建立或设立事项
-/
def check_b0b9e1d36b95_23 : Rule := ⟨.establish, "市、区（市）人民政府", "锂电产业集聚发展服务机制"⟩
theorem rule_b0b9e1d36b95_23 (e : Evidence) :
    review check_b0b9e1d36b95_23 e = .missing ↔ gap check_b0b9e1d36b95_23 e :=
  gap_iff check_b0b9e1d36b95_23 e
example : tests check_b0b9e1d36b95_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第二十七条（节选）　市、区（市）应当制定人才引进优惠政策，
制定文件
-/
def check_b0b9e1d36b95_27 : Rule := ⟨.formulate, "市、区（市）", "人才引进优惠政策"⟩
theorem rule_b0b9e1d36b95_27 (e : Evidence) :
    review check_b0b9e1d36b95_27 e = .missing ↔ gap check_b0b9e1d36b95_27 e :=
  gap_iff check_b0b9e1d36b95_27 e
example : tests check_b0b9e1d36b95_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第二十四条（节选）　市、区（市）人民政府应当建立饮用水水源保护联席会议和联合执法制度，
建立或设立事项
-/
def check_c4070f56d359_24 : Rule := ⟨.establish, "市、区（市）人民政府", "饮用水水源保护联席会议和联合执法制度"⟩
theorem rule_c4070f56d359_24 (e : Evidence) :
    review check_c4070f56d359_24 e = .missing ↔ gap check_c4070f56d359_24 e :=
  gap_iff check_c4070f56d359_24 e
example : tests check_c4070f56d359_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
