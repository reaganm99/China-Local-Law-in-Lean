import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十三条（节选）　市、库区周边县（市）交通运输行政主管部门应当根据泾河岸线保护与利用规划，负责库区周边公路规划、建设、养护、路政管理及道路运输行业安全监管。
依明示要求办理
-/
def check_02bd70752234_13 : Rule := ⟨"市、库区周边县（市）交通运输行政主管部门", .instruction, "根据泾河岸线保护与利用规划", "负责库区周边公路规划、建设、养护、路政管理及道路运输行业安全监管"⟩
theorem rule_02bd70752234_13 (e : Evidence) :
    review check_02bd70752234_13 e = .missing ↔ gap check_02bd70752234_13 e :=
  gap_iff check_02bd70752234_13 e
example : tests check_02bd70752234_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第十四条（节选）　市、库区周边县（市）农业农村行政主管部门应当根据泾河岸线保护与利用规划，优化农业产业布局，
依明示要求办理
-/
def check_02bd70752234_14 : Rule := ⟨"市、库区周边县（市）农业农村行政主管部门", .instruction, "根据泾河岸线保护与利用规划", "优化农业产业布局"⟩
theorem rule_02bd70752234_14 (e : Evidence) :
    review check_02bd70752234_14 e = .missing ↔ gap check_02bd70752234_14 e :=
  gap_iff check_02bd70752234_14 e
example : tests check_02bd70752234_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第三十条（节选）　市、县（市、区）人民政府应当按照国家和省有关规定，建立健全电子证照共享服务体系和电子证照制发机制，
依明示要求办理
-/
def check_5ba6611f49a4_30 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家和省有关规定", "建立健全电子证照共享服务体系和电子证照制发机制"⟩
theorem rule_5ba6611f49a4_30 (e : Evidence) :
    review check_5ba6611f49a4_30 e = .missing ↔ gap check_5ba6611f49a4_30 e :=
  gap_iff check_5ba6611f49a4_30 e
example : tests check_5ba6611f49a4_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第四十条（节选）　市、县（市、区）人民政府及有关部门应当按照构建亲清新型政商关系的要求，建立政企沟通机制，
依明示要求办理
-/
def check_5ba6611f49a4_40 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .instruction, "按照构建亲清新型政商关系的要求", "建立政企沟通机制"⟩
theorem rule_5ba6611f49a4_40 (e : Evidence) :
    review check_5ba6611f49a4_40 e = .missing ↔ gap check_5ba6611f49a4_40 e :=
  gap_iff check_5ba6611f49a4_40 e
example : tests check_5ba6611f49a4_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市促进中医药发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
原文节选
第十七条（节选）　卫生健康、人力资源和社会保障等主管部门应当按照县级中医医院、社区卫生服务中心、镇卫生院中医药人才配备有关规定，加大中医药人才招聘力度。
依明示要求办理
-/
def check_40391aadfa6d_17 : Rule := ⟨"卫生健康、人力资源和社会保障等主管部门", .instruction, "按照县级中医医院、社区卫生服务中心、镇卫生院中医药人才配备有关规定", "加大中医药人才招聘力度"⟩
theorem rule_40391aadfa6d_17 (e : Evidence) :
    review check_40391aadfa6d_17 e = .missing ↔ gap check_40391aadfa6d_17 e :=
  gap_iff check_40391aadfa6d_17 e
example : tests check_40391aadfa6d_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第五条（节选）　发展改革、教育、工业和信息化、财政、人力资源和社会保障、自然资源、住建、农业农村、商务、卫生健康、国有资产、大数据、金融、市场监督管理等有关部门应当依照各自工作职责，做好科技成果转化相关工作。
依明示要求办理
-/
def check_736701d5a470_5 : Rule := ⟨"发展改革、教育、工业和信息化、财政、人力资源和社会保障、自然资源、住建、农业农村、商务、卫生健康、国有资产、大数据、金融、市场监督管理等有关部门", .instruction, "依照各自工作职责", "做好科技成果转化相关工作"⟩
theorem rule_736701d5a470_5 (e : Evidence) :
    review check_736701d5a470_5 e = .missing ↔ gap check_736701d5a470_5 e :=
  gap_iff check_736701d5a470_5 e
example : tests check_736701d5a470_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第十一条（节选）　市、县（市、区）生态环境主管部门应当按照大气环境质量限期达标规划，制定大气污染防治年度实施方案，
依明示要求办理
-/
def check_56768805f4ca_11 : Rule := ⟨"市、县（市、区）生态环境主管部门", .instruction, "按照大气环境质量限期达标规划", "制定大气污染防治年度实施方案"⟩
theorem rule_56768805f4ca_11 (e : Evidence) :
    review check_56768805f4ca_11 e = .missing ↔ gap check_56768805f4ca_11 e :=
  gap_iff check_56768805f4ca_11 e
example : tests check_56768805f4ca_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第二十五条（节选）　农村地区应当根据国家有关标准，配套建设符合生活垃圾分类要求的垃圾房，
依明示要求办理
-/
def check_ae5fe15a34b6_25 : Rule := ⟨"农村地区", .instruction, "根据国家有关标准", "配套建设符合生活垃圾分类要求的垃圾房"⟩
theorem rule_ae5fe15a34b6_25 (e : Evidence) :
    review check_ae5fe15a34b6_25 e = .missing ↔ gap check_ae5fe15a34b6_25 e :=
  gap_iff check_ae5fe15a34b6_25 e
example : tests check_ae5fe15a34b6_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第二十九条（节选）　政府采购应当按照规定，优先采购可循环利用的产品。
依明示要求办理
-/
def check_ae5fe15a34b6_29 : Rule := ⟨"政府采购", .instruction, "按照规定", "优先采购可循环利用的产品"⟩
theorem rule_ae5fe15a34b6_29 (e : Evidence) :
    review check_ae5fe15a34b6_29 e = .missing ↔ gap check_ae5fe15a34b6_29 e :=
  gap_iff check_ae5fe15a34b6_29 e
example : tests check_ae5fe15a34b6_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当按照有关规划及标准规范，组织建设与生活垃圾分类管理相适应的生活垃圾转运站、可回收物分拣和大件垃圾拆分中心、有害垃圾暂存点等设施。
依明示要求办理
-/
def check_ae5fe15a34b6_44 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照有关规划及标准规范", "组织建设与生活垃圾分类管理相适应的生活垃圾转运站、可回收物分拣和大件垃圾拆分中心、有害垃圾暂存点等设施"⟩
theorem rule_ae5fe15a34b6_44 (e : Evidence) :
    review check_ae5fe15a34b6_44 e = .missing ↔ gap check_ae5fe15a34b6_44 e :=
  gap_iff check_ae5fe15a34b6_44 e
example : tests check_ae5fe15a34b6_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
