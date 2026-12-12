import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第十三条（节选）　县（区）人民政府应当将农村垃圾处置设施、场所的建设用地、建设计划纳入土地利用年度计划、城乡规划年度实施计划。
纳入或列入事项
-/
def check_224267fe70b0_13 : Rule := ⟨.includeIn "土地利用年度计划、城乡规划年度实施计划", "县（区）人民政府", "农村垃圾处置设施、场所的建设用地、建设计划"⟩
theorem rule_224267fe70b0_13 (e : Evidence) :
    review check_224267fe70b0_13 e = .missing ↔ gap check_224267fe70b0_13 e :=
  gap_iff check_224267fe70b0_13 e
example : tests check_224267fe70b0_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第六条（节选）　干部培训学校、高等院校、中小学校、幼儿园等教育、培训机构应当把厉行节约、反对食品浪费纳入教育教学内容，
纳入或列入事项
-/
def check_a359bb679691_6 : Rule := ⟨.includeIn "教育教学内容", "干部培训学校、高等院校、中小学校、幼儿园等教育、培训机构", "厉行节约、反对食品浪费"⟩
theorem rule_a359bb679691_6 (e : Evidence) :
    review check_a359bb679691_6 e = .missing ↔ gap check_a359bb679691_6 e :=
  gap_iff check_a359bb679691_6 e
example : tests check_a359bb679691_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当建立健全投诉举报制度，
建立与健全事项
-/
def check_a359bb679691_24 : Rule := ⟨.both, "市、县（区）人民政府及其有关部门", "投诉举报制度"⟩
theorem rule_a359bb679691_24 (e : Evidence) :
    review check_a359bb679691_24 e = .missing ↔ gap check_a359bb679691_24 e :=
  gap_iff check_a359bb679691_24 e
example : tests check_a359bb679691_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第四条（节选）　市、县（区）人民政府应当将市容治理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_14f988fc7124_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "市容治理工作"⟩
theorem rule_14f988fc7124_4 (e : Evidence) :
    review check_14f988fc7124_4 e = .missing ↔ gap check_14f988fc7124_4 e :=
  gap_iff check_14f988fc7124_4 e
example : tests check_14f988fc7124_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十六条（节选）　市人民政府应当建立市、县（区）人民政府及城管、公安、市场监管、自然资源和规划、数据资源等市容治理相关部门之间的信息互通、资源共享、案情通报、案件移送、工作配合等协调、联动机制；
建立或设立事项
-/
def check_14f988fc7124_26 : Rule := ⟨.establish, "市人民政府", "市、县（区）人民政府及城管、公安、市场监管、自然资源和规划、数据资源等市容治理相关部门之间的信息互通、资源共享、案情通报、案件移送、工作配合等协调、联动机制"⟩
theorem rule_14f988fc7124_26 (e : Evidence) :
    review check_14f988fc7124_26 e = .missing ↔ gap check_14f988fc7124_26 e :=
  gap_iff check_14f988fc7124_26 e
example : tests check_14f988fc7124_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_144c768c5c3d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_144c768c5c3d_5 (e : Evidence) :
    review check_144c768c5c3d_5 e = .missing ↔ gap check_144c768c5c3d_5 e :=
  gap_iff check_144c768c5c3d_5 e
example : tests check_144c768c5c3d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第二十七条（节选）　市、县（区）人民政府及有关部门应当健全先进模范人物困难帮扶和礼遇机制，
健全或完善事项
-/
def check_144c768c5c3d_27 : Rule := ⟨.improve, "市、县（区）人民政府及有关部门", "先进模范人物困难帮扶和礼遇机制"⟩
theorem rule_144c768c5c3d_27 (e : Evidence) :
    review check_144c768c5c3d_27 e = .missing ↔ gap check_144c768c5c3d_27 e :=
  gap_iff check_144c768c5c3d_27 e
example : tests check_144c768c5c3d_27 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第六条（节选）　市、县（区）人民政府应当将淮海战役红色资源保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_194f2de6a466_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "淮海战役红色资源保护工作"⟩
theorem rule_194f2de6a466_6 (e : Evidence) :
    review check_194f2de6a466_6 e = .missing ↔ gap check_194f2de6a466_6 e :=
  gap_iff check_194f2de6a466_6 e
example : tests check_194f2de6a466_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十二条（节选）　市人民政府文化和旅游部门应当建立淮海战役红色资源名录数据库，
建立或设立事项
-/
def check_194f2de6a466_12 : Rule := ⟨.establish, "市人民政府文化和旅游部门", "淮海战役红色资源名录数据库"⟩
theorem rule_194f2de6a466_12 (e : Evidence) :
    review check_194f2de6a466_12 e = .missing ↔ gap check_194f2de6a466_12 e :=
  gap_iff check_194f2de6a466_12 e
example : tests check_194f2de6a466_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文节选
第十二条（节选）　市、埇桥区人民政府市场监管、农业农村等部门应当建立健全符离集烧鸡品牌培育、保护和运用机制。
建立与健全事项
-/
def check_0f1cb2e3f6ed_12 : Rule := ⟨.both, "市、埇桥区人民政府市场监管、农业农村等部门", "符离集烧鸡品牌培育、保护和运用机制"⟩
theorem rule_0f1cb2e3f6ed_12 (e : Evidence) :
    review check_0f1cb2e3f6ed_12 e = .missing ↔ gap check_0f1cb2e3f6ed_12 e :=
  gap_iff check_0f1cb2e3f6ed_12 e
example : tests check_0f1cb2e3f6ed_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十七条（节选）　市、县（区）人民政府国土资源行政主管部门应当建立本行政区域内采石场地质环境监测网络，
建立或设立事项
-/
def check_5c8d379578ef_17 : Rule := ⟨.establish, "市、县（区）人民政府国土资源行政主管部门", "本行政区域内采石场地质环境监测网络"⟩
theorem rule_5c8d379578ef_17 (e : Evidence) :
    review check_5c8d379578ef_17 e = .missing ↔ gap check_5c8d379578ef_17 e :=
  gap_iff check_5c8d379578ef_17 e
example : tests check_5c8d379578ef_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第五条（节选）　市、县（区）人民政府应当将饮用水水源地保护纳入国民经济和社会发展规划、土地利用总体规划、城乡规划、环境保护规划和水资源综合规划，
纳入或列入事项
-/
def check_3287b0b949c7_5 : Rule := ⟨.includeIn "国民经济和社会发展规划、土地利用总体规划、城乡规划、环境保护规划和水资源综合规划", "市、县（区）人民政府", "饮用水水源地保护"⟩
theorem rule_3287b0b949c7_5 (e : Evidence) :
    review check_3287b0b949c7_5 e = .missing ↔ gap check_3287b0b949c7_5 e :=
  gap_iff check_3287b0b949c7_5 e
example : tests check_3287b0b949c7_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第三十一条（节选）　市、县（区）人民政府应当建立健全饮用水水源生态保护补偿机制。
建立与健全事项
-/
def check_3287b0b949c7_31 : Rule := ⟨.both, "市、县（区）人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_3287b0b949c7_31 (e : Evidence) :
    review check_3287b0b949c7_31 e = .missing ↔ gap check_3287b0b949c7_31 e :=
  gap_iff check_3287b0b949c7_31 e
example : tests check_3287b0b949c7_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
