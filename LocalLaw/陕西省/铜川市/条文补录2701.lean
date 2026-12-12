import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文节选
第五条（节选）　市、县（区）人民政府及其相关部门、乡（镇）人民政府、街道办事处、村（居）民委员会应当通过多种形式开展依法养犬、文明养犬、狂犬病防治知识宣传教育。
明示途径核对
-/
def check_2ce4053916b3_5 : Rule := ⟨"市、县（区）人民政府及其相关部门、乡（镇）人民政府、街道办事处、村（居）民委员会", .means, "通过", "多种形式", "开展依法养犬、文明养犬、狂犬病防治知识宣传教育"⟩
theorem rule_2ce4053916b3_5 (e : Evidence) :
    review check_2ce4053916b3_5 e = .met ↔ fulfilled check_2ce4053916b3_5 e :=
  met_iff check_2ce4053916b3_5 e
example : tests check_2ce4053916b3_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第五十二条（节选）　市人民政府年度立法计划中涉及的市地方性法规项目应当与市人民代表大会常务委员会的立法规划、立法计划相衔接。
衔接关系核对
-/
def check_75f8636c416e_52 : Rule := ⟨"市人民政府年度立法计划中涉及的市地方性法规项目", .relation, "与", "市人民代表大会常务委员会的立法规划、立法计划", "相衔接"⟩
theorem rule_75f8636c416e_52 (e : Evidence) :
    review check_75f8636c416e_52 e = .met ↔ fulfilled check_75f8636c416e_52 e :=
  met_iff check_75f8636c416e_52 e
example : tests check_75f8636c416e_52 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第八十条（节选）　市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会应当按照规定要求，将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈，
遵照依据核对
-/
def check_75f8636c416e_80 : Rule := ⟨"市人民代表大会法制委员会、有关的委员会、常务委员会法制工作委员会", .source, "按照", "规定要求", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈"⟩
theorem rule_75f8636c416e_80 (e : Evidence) :
    review check_75f8636c416e_80 e = .met ↔ fulfilled check_75f8636c416e_80 e :=
  met_iff check_75f8636c416e_80 e
example : tests check_75f8636c416e_80 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第八十二条（节选）　对市地方性法规、市人民政府规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_75f8636c416e_82 : Rule := ⟨"对市地方性法规、市人民政府规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_75f8636c416e_82 (e : Evidence) :
    review check_75f8636c416e_82 e = .met ↔ fulfilled check_75f8636c416e_82 e :=
  met_iff check_75f8636c416e_82 e
example : tests check_75f8636c416e_82 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第九条（节选）　编制海绵城市专项规划，应当根据城市降雨、土壤、地形地貌等因素和经济社会发展条件，综合考虑水资源、水环境、水生态、水安全等方面的现状问题和建设需求，
遵照依据核对
-/
def check_68bf4bd9a833_9 : Rule := ⟨"编制海绵城市专项规划，", .source, "根据", "城市降雨、土壤、地形地貌等因素和经济社会发展条件", "综合考虑水资源、水环境、水生态、水安全等方面的现状问题和建设需求"⟩
theorem rule_68bf4bd9a833_9 (e : Evidence) :
    review check_68bf4bd9a833_9 e = .met ↔ fulfilled check_68bf4bd9a833_9 e :=
  met_iff check_68bf4bd9a833_9 e
example : tests check_68bf4bd9a833_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第十三条（节选）　市、县（区）人民政府应当按照国家有关规定，对在生活垃圾分类工作中成绩显著的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_b3e9e3a88205_13 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "国家有关规定", "对在生活垃圾分类工作中成绩显著的单位和个人给予表彰、奖励"⟩
theorem rule_b3e9e3a88205_13 (e : Evidence) :
    review check_b3e9e3a88205_13 e = .met ↔ fulfilled check_b3e9e3a88205_13 e :=
  met_iff check_b3e9e3a88205_13 e
example : tests check_b3e9e3a88205_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479
原文节选
第三十七条（节选）　环境卫生主管部门应当通过招标等公平竞争的方式确定生活垃圾收集、运输、处理的单位。
明示途径核对
-/
def check_b3e9e3a88205_37 : Rule := ⟨"环境卫生主管部门", .means, "通过", "招标等公平竞争的方式", "确定生活垃圾收集、运输、处理的单位"⟩
theorem rule_b3e9e3a88205_37 (e : Evidence) :
    review check_b3e9e3a88205_37 e = .met ↔ fulfilled check_b3e9e3a88205_37 e :=
  met_iff check_b3e9e3a88205_37 e
example : tests check_b3e9e3a88205_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
