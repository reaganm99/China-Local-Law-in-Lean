import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《鄂尔多斯市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a289f1d816be3
原文节选
第三条（节选）　中小学校、幼儿园的规划和建设应当以铸牢中华民族共同体意识为工作主线，遵循政府主导、属地管理、优先保障、科学规划、合理布局、统筹建设的原则。
多项原则分项复核
-/
def check_b76a7efce8a9_3 : Rule :=
  ⟨"中小学校、幼儿园的规划和建设应当以铸牢中华民族共同体意识为工作主线，", "遵循", "政府主导", "属地管理", ["优先保障", "科学规划", "合理布局", "统筹建设"]⟩
theorem rule_b76a7efce8a9_3 (e : Evidence) :
    review check_b76a7efce8a9_3 e = .met ↔ confirmed check_b76a7efce8a9_3 e :=
  met_iff check_b76a7efce8a9_3 e
example : tests check_b76a7efce8a9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
原文节选
第四十九条（节选）　本市与呼和浩特市、包头市、乌兰察布市实施大气污染联防联控联治，按照统一规划、统一标准、统一监测、统一防治措施的原则，
多项原则分项复核
-/
def check_b092dfed780c_49 : Rule :=
  ⟨"本市与呼和浩特市、包头市、乌兰察布市实施大气污染联防联控联治，", "按照", "统一规划", "统一标准", ["统一监测", "统一防治措施"]⟩
theorem rule_b092dfed780c_49 (e : Evidence) :
    review check_b092dfed780c_49 e = .met ↔ confirmed check_b092dfed780c_49 e :=
  met_iff check_b092dfed780c_49 e
example : tests check_b092dfed780c_49 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第三条（节选）　绿色矿山建设应当以铸牢中华民族共同体意识为主线，坚持生态优先、绿色发展，坚持党委领导、政府主导、企业建设、部门协作、分类指导的原则。
多项原则分项复核
-/
def check_4a2dd4f781f3_3 : Rule :=
  ⟨"绿色矿山建设应当以铸牢中华民族共同体意识为主线，坚持生态优先、绿色发展，", "坚持", "党委领导", "政府主导", ["企业建设", "部门协作", "分类指导"]⟩
theorem rule_4a2dd4f781f3_3 (e : Evidence) :
    review check_4a2dd4f781f3_3 e = .met ↔ confirmed check_4a2dd4f781f3_3 e :=
  met_iff check_4a2dd4f781f3_3 e
example : tests check_4a2dd4f781f3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第三条（节选）　集中式饮用水水源保护坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持科学规划、综合防治、属地管理、分级负责的原则。
多项原则分项复核
-/
def check_97982fe04933_3 : Rule :=
  ⟨"集中式饮用水水源保护坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，", "坚持", "科学规划", "综合防治", ["属地管理", "分级负责"]⟩
theorem rule_97982fe04933_3 (e : Evidence) :
    review check_97982fe04933_3 e = .met ↔ confirmed check_97982fe04933_3 e :=
  met_iff check_97982fe04933_3 e
example : tests check_97982fe04933_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第十二条（节选）　对黄河河道管理范围内的阻水障碍物，按照谁设障、谁清除的原则，
并列原则分项复核
-/
def check_149fc2916d13_12 : Rule :=
  ⟨"对黄河河道管理范围内的阻水障碍物，", "按照", "谁设障", "谁清除", []⟩
theorem rule_149fc2916d13_12 (e : Evidence) :
    review check_149fc2916d13_12 e = .met ↔ confirmed check_149fc2916d13_12 e :=
  met_iff check_149fc2916d13_12 e
example : tests check_149fc2916d13_12 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
