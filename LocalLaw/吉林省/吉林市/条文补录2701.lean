import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第十八条（节选）　新建建筑和进行节能改造的既有建筑应当按照有关规定安装供热计量等设施，
遵照依据核对
-/
def check_2e87e7ba3a0c_18 : Rule := ⟨"新建建筑和进行节能改造的既有建筑", .source, "按照", "有关规定", "安装供热计量等设施"⟩
theorem rule_2e87e7ba3a0c_18 (e : Evidence) :
    review check_2e87e7ba3a0c_18 e = .met ↔ fulfilled check_2e87e7ba3a0c_18 e :=
  met_iff check_2e87e7ba3a0c_18 e
example : tests check_2e87e7ba3a0c_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第六条（节选）　客运出租汽车的营运定额和税费标准，应当按照国家、省和本市有关规定执行。
遵照依据核对
-/
def check_0c7313950453_6 : Rule := ⟨"客运出租汽车的营运定额和税费标准，", .source, "按照", "国家、省和本市有关规定", "执行"⟩
theorem rule_0c7313950453_6 (e : Evidence) :
    review check_0c7313950453_6 e = .met ↔ fulfilled check_0c7313950453_6 e :=
  met_iff check_0c7313950453_6 e
example : tests check_0c7313950453_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第十条（节选）　依附设施的建设计划，应当与市政设施专项规划和年度建设及维修计划相协调，
协调关系核对
-/
def check_0ecadfda04d0_10 : Rule := ⟨"依附设施的建设计划，", .relation, "与", "市政设施专项规划和年度建设及维修计划", "相协调"⟩
theorem rule_0ecadfda04d0_10 (e : Evidence) :
    review check_0ecadfda04d0_10 e = .met ↔ fulfilled check_0ecadfda04d0_10 e :=
  met_iff check_0ecadfda04d0_10 e
example : tests check_0ecadfda04d0_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b
原文节选
第四条（节选）　永吉县人民政府和管委会应当根据无疫区的自然、地理、生产和社会经济发展状况，制定各项规范、标准和制度等。
遵照依据核对
-/
def check_a3aea6a8be44_4 : Rule := ⟨"永吉县人民政府和管委会", .source, "根据", "无疫区的自然、地理、生产和社会经济发展状况", "制定各项规范、标准和制度等"⟩
theorem rule_a3aea6a8be44_4 (e : Evidence) :
    review check_a3aea6a8be44_4 e = .met ↔ fulfilled check_a3aea6a8be44_4 e :=
  met_iff check_a3aea6a8be44_4 e
example : tests check_a3aea6a8be44_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第二十四条（节选）　综合档案馆和专业档案馆应当按照规定定期公布开放档案的目录，简化查阅手续，
遵照依据核对
-/
def check_b19f1ba95a1e_24 : Rule := ⟨"综合档案馆和专业档案馆", .source, "按照", "规定定期公布开放档案的目录", "简化查阅手续"⟩
theorem rule_b19f1ba95a1e_24 (e : Evidence) :
    review check_b19f1ba95a1e_24 e = .met ↔ fulfilled check_b19f1ba95a1e_24 e :=
  met_iff check_b19f1ba95a1e_24 e
example : tests check_b19f1ba95a1e_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第二十二条（节选）　采伐林木的单位和个人，必须按照采伐许可证载明的地点、面积、树种、株数、采伐方式和期限进行采伐。
遵照依据核对
-/
def check_ccb04b3dc651_22 : Rule := ⟨"采伐林木的单位和个人，", .source, "按照", "采伐许可证载明的地点、面积、树种、株数、采伐方式和期限", "进行采伐"⟩
theorem rule_ccb04b3dc651_22 (e : Evidence) :
    review check_ccb04b3dc651_22 e = .met ↔ fulfilled check_ccb04b3dc651_22 e :=
  met_iff check_ccb04b3dc651_22 e
example : tests check_ccb04b3dc651_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第二十五条（节选）　民办学校应当按照办学宗旨和培养目标设置专业、开设课程、选用教材、开展教育教学和培训活动。
遵照依据核对
-/
def check_a3f4c0a03ef0_25 : Rule := ⟨"民办学校", .source, "按照", "办学宗旨和培养目标", "设置专业、开设课程、选用教材、开展教育教学和培训活动"⟩
theorem rule_a3f4c0a03ef0_25 (e : Evidence) :
    review check_a3f4c0a03ef0_25 e = .met ↔ fulfilled check_a3f4c0a03ef0_25 e :=
  met_iff check_a3f4c0a03ef0_25 e
example : tests check_a3f4c0a03ef0_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第四十八条（节选）　企业、事业单位应当按照国家、省、市的有关规定，对在研究开发、科学技术成果推广应用、科学管理、技术改造、技术引进吸收再创新等方面做出突出贡献的科学技术人员给予奖励。
遵照依据核对
-/
def check_86bf61c1e355_48 : Rule := ⟨"企业、事业单位", .source, "按照", "国家、省、市的有关规定", "对在研究开发、科学技术成果推广应用、科学管理、技术改造、技术引进吸收再创新等方面做出突出贡献的科学技术人员给予奖励"⟩
theorem rule_86bf61c1e355_48 (e : Evidence) :
    review check_86bf61c1e355_48 e = .met ↔ fulfilled check_86bf61c1e355_48 e :=
  met_iff check_86bf61c1e355_48 e
example : tests check_86bf61c1e355_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
