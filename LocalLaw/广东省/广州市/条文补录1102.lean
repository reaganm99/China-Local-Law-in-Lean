import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第九条（节选）　市、区人民政府应当优化科技研发和产业的空间布局，支持科技产业园区、战略性新兴产业基地、高新技术产业化基地等园区和基地建设，支持广州国家高新技术产业开发区建成世界一流高科技园区。
并列三项任务
-/
def check_ff3556877d73_9 : Rule := ⟨"市、区人民政府", "优化科技研发和产业的空间布局", "支持科技产业园区、战略性新兴产业基地、高新技术产业化基地等园区和基地建设", ["支持广州国家高新技术产业开发区建成世界一流高科技园区"]⟩
theorem rule_ff3556877d73_9 (x : Record) :
    review check_ff3556877d73_9 x = .missing ↔ gap check_ff3556877d73_9 x :=
  missing_iff check_ff3556877d73_9 x
example : tests check_ff3556877d73_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第二十五条（节选）　市、区人民政府应当建立健全科技人才培养、引进、使用、评价、激励等工作机制，扩大用人单位人事自主权。
并列两项任务
-/
def check_ff3556877d73_25 : Rule := ⟨"市、区人民政府", "建立健全科技人才培养、引进、使用、评价、激励等工作机制", "扩大用人单位人事自主权", []⟩
theorem rule_ff3556877d73_25 (x : Record) :
    review check_ff3556877d73_25 x = .missing ↔ gap check_ff3556877d73_25 x :=
  missing_iff check_ff3556877d73_25 x
example : tests check_ff3556877d73_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三十二条（节选）　市人力资源和社会保障行政管理部门应当建设科技人才大数据平台，构建全市统一、线上线下相结合的一站式智能化人才综合服务平台，推进人力资源服务产业发展。
并列三项任务
-/
def check_ff3556877d73_32 : Rule := ⟨"市人力资源和社会保障行政管理部门", "建设科技人才大数据平台", "构建全市统一、线上线下相结合的一站式智能化人才综合服务平台", ["推进人力资源服务产业发展"]⟩
theorem rule_ff3556877d73_32 (x : Record) :
    review check_ff3556877d73_32 x = .missing ↔ gap check_ff3556877d73_32 x :=
  missing_iff check_ff3556877d73_32 x
example : tests check_ff3556877d73_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三十三条（节选）　市、区人民政府及其相关部门应当加强科技创新重点人才项目监测考核和绩效评估，建立并实施人才退出机制。
并列两项任务
-/
def check_ff3556877d73_33 : Rule := ⟨"市、区人民政府及其相关部门", "加强科技创新重点人才项目监测考核和绩效评估", "建立并实施人才退出机制", []⟩
theorem rule_ff3556877d73_33 (x : Record) :
    review check_ff3556877d73_33 x = .missing ↔ gap check_ff3556877d73_33 x :=
  missing_iff check_ff3556877d73_33 x
example : tests check_ff3556877d73_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三十八条（节选）　市人民政府应当建立和完善国有投资基金的种子期、初创期、成长期、并购重组期投资机制和符合科技创新创业投资规律的国有资产绩效考核机制，充分发挥国有投资基金对科技创新的引领和推动作用。
并列两项任务
-/
def check_ff3556877d73_38 : Rule := ⟨"市人民政府", "建立和完善国有投资基金的种子期、初创期、成长期、并购重组期投资机制和符合科技创新创业投资规律的国有资产绩效考核机制", "充分发挥国有投资基金对科技创新的引领和推动作用", []⟩
theorem rule_ff3556877d73_38 (x : Record) :
    review check_ff3556877d73_38 x = .missing ↔ gap check_ff3556877d73_38 x :=
  missing_iff check_ff3556877d73_38 x
example : tests check_ff3556877d73_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第四十五条（节选）　市人民政府应当编制创新产品目录，推进创新产品首台套示范应用。
并列两项任务
-/
def check_ff3556877d73_45 : Rule := ⟨"市人民政府", "编制创新产品目录", "推进创新产品首台套示范应用", []⟩
theorem rule_ff3556877d73_45 (x : Record) :
    review check_ff3556877d73_45 x = .missing ↔ gap check_ff3556877d73_45 x :=
  missing_iff check_ff3556877d73_45 x
example : tests check_ff3556877d73_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第五十五条（节选）　市、区人民政府应当实施专利等知识产权质量提升工程，引导企业加强知识产权储备，提高知识产权的价值。
并列三项任务
-/
def check_ff3556877d73_55 : Rule := ⟨"市、区人民政府", "实施专利等知识产权质量提升工程", "引导企业加强知识产权储备", ["提高知识产权的价值"]⟩
theorem rule_ff3556877d73_55 (x : Record) :
    review check_ff3556877d73_55 x = .missing ↔ gap check_ff3556877d73_55 x :=
  missing_iff check_ff3556877d73_55 x
example : tests check_ff3556877d73_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六十六条（节选）　市、区人民政府应当鼓励和支持高等学校、科研机构、企业等通过建设科技合作园区、公共创新平台、合作开展重大科技项目、专利实施许可合作等形式，开展国际和港澳台科技合作。
并列两项任务
-/
def check_ff3556877d73_66 : Rule := ⟨"市、区人民政府", "鼓励和支持高等学校、科研机构、企业等通过建设科技合作园区、公共创新平台、合作开展重大科技项目、专利实施许可合作等形式", "开展国际和港澳台科技合作", []⟩
theorem rule_ff3556877d73_66 (x : Record) :
    review check_ff3556877d73_66 x = .missing ↔ gap check_ff3556877d73_66 x :=
  missing_iff check_ff3556877d73_66 x
example : tests check_ff3556877d73_66 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第七十四条（节选）　市、区人民政府应当建立完善科技企业孵化器和众创空间建设发展奖励等财政资金支持制度，引导科技企业、孵化器、众创空间等孵化育成机构科学发展，支持在孵企业自主创新活动，完善创业孵化功能环境。
并列四项任务
-/
def check_ff3556877d73_74 : Rule := ⟨"市、区人民政府", "建立完善科技企业孵化器和众创空间建设发展奖励等财政资金支持制度", "引导科技企业、孵化器、众创空间等孵化育成机构科学发展", ["支持在孵企业自主创新活动", "完善创业孵化功能环境"]⟩
theorem rule_ff3556877d73_74 (x : Record) :
    review check_ff3556877d73_74 x = .missing ↔ gap check_ff3556877d73_74 x :=
  missing_iff check_ff3556877d73_74 x
example : tests check_ff3556877d73_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第七十五条（节选）　市、区人民政府应当建立科技创新服务机构引导扶持制度，推进科技创新服务机构的市场化、专业化、规范化、国际化，加大对科技创新服务机构的资金支持力度，重点支持研究开发、工业设计、科技成果转化、技术服务外包、检验检测、试验验证、科技咨询、知识产权服务、信息服务等领域的科技创新服务机构。
并列四项任务
-/
def check_ff3556877d73_75 : Rule := ⟨"市、区人民政府", "建立科技创新服务机构引导扶持制度", "推进科技创新服务机构的市场化、专业化、规范化、国际化", ["加大对科技创新服务机构的资金支持力度", "重点支持研究开发、工业设计、科技成果转化、技术服务外包、检验检测、试验验证、科技咨询、知识产权服务、信息服务等领域的科技创新服务机构"]⟩
theorem rule_ff3556877d73_75 (x : Record) :
    review check_ff3556877d73_75 x = .missing ↔ gap check_ff3556877d73_75 x :=
  missing_iff check_ff3556877d73_75 x
example : tests check_ff3556877d73_75 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第八十六条（节选）　市、区科技行政主管部门应当健全科技报告制度，推进科技成果的完整保存、持续积累、开放共享和转化应用。
并列两项任务
-/
def check_ff3556877d73_86 : Rule := ⟨"市、区科技行政主管部门", "健全科技报告制度", "推进科技成果的完整保存、持续积累、开放共享和转化应用", []⟩
theorem rule_ff3556877d73_86 (x : Record) :
    review check_ff3556877d73_86 x = .missing ↔ gap check_ff3556877d73_86 x :=
  missing_iff check_ff3556877d73_86 x
example : tests check_ff3556877d73_86 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第四条（节选）　各级绿化委员会应当充分发挥组织领导、宣传发动、协调指导等作用，指导监督全民义务植树活动，推动绿化宣传教育，提高公众绿化意识。
并列四项任务
-/
def check_68e198947cb1_4 : Rule := ⟨"各级绿化委员会", "充分发挥组织领导、宣传发动、协调指导等作用", "指导监督全民义务植树活动", ["推动绿化宣传教育", "提高公众绿化意识"]⟩
theorem rule_68e198947cb1_4 (x : Record) :
    review check_68e198947cb1_4 x = .missing ↔ gap check_68e198947cb1_4 x :=
  missing_iff check_68e198947cb1_4 x
example : tests check_68e198947cb1_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第八条（节选）　市、区人民政府应当加强绿化专业人才培养，推动绿化科学技术研究，推广应用绿化先进技术，保护生物多样性，发展特色乡土植物。
并列五项任务
-/
def check_68e198947cb1_8 : Rule := ⟨"市、区人民政府", "加强绿化专业人才培养", "推动绿化科学技术研究", ["推广应用绿化先进技术", "保护生物多样性", "发展特色乡土植物"]⟩
theorem rule_68e198947cb1_8 (x : Record) :
    review check_68e198947cb1_8 x = .missing ↔ gap check_68e198947cb1_8 x :=
  missing_iff check_68e198947cb1_8 x
example : tests check_68e198947cb1_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第九条（节选）　市、区人民政府应当组织建设高水平、专业化、开放共享的产教融合实习实训基地，支持职业学校与企业合作共建实习实训基地。
并列两项任务
-/
def check_3b41dc34f9c9_9 : Rule := ⟨"市、区人民政府", "组织建设高水平、专业化、开放共享的产教融合实习实训基地", "支持职业学校与企业合作共建实习实训基地", []⟩
theorem rule_3b41dc34f9c9_9 (x : Record) :
    review check_3b41dc34f9c9_9 x = .missing ↔ gap check_3b41dc34f9c9_9 x :=
  missing_iff check_3b41dc34f9c9_9 x
example : tests check_3b41dc34f9c9_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十六条（节选）　市教育、人力资源和社会保障、规划和自然资源、交通运输、卫生健康等行政管理部门以及增城区人民政府应当推动广州科技教育城发展，建设完善广州科技教育城的公共交通、医疗卫生等城市公共服务设施。
并列两项任务
-/
def check_3b41dc34f9c9_16 : Rule := ⟨"市教育、人力资源和社会保障、规划和自然资源、交通运输、卫生健康等行政管理部门以及增城区人民政府", "推动广州科技教育城发展", "建设完善广州科技教育城的公共交通、医疗卫生等城市公共服务设施", []⟩
theorem rule_3b41dc34f9c9_16 (x : Record) :
    review check_3b41dc34f9c9_16 x = .missing ↔ gap check_3b41dc34f9c9_16 x :=
  missing_iff check_3b41dc34f9c9_16 x
example : tests check_3b41dc34f9c9_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第五条（节选）　环境保护、餐饮等行业组织应当加强行业自律管理，制定餐饮行业相关自律公约和团体标准，推广餐饮污染防治先进技术和方法，督促会员采取有效措施防止和减少餐饮场所污染。
并列四项任务
-/
def check_daa0d0b27457_5 : Rule := ⟨"环境保护、餐饮等行业组织", "加强行业自律管理", "制定餐饮行业相关自律公约和团体标准", ["推广餐饮污染防治先进技术和方法", "督促会员采取有效措施防止和减少餐饮场所污染"]⟩
theorem rule_daa0d0b27457_5 (x : Record) :
    review check_daa0d0b27457_5 x = .missing ↔ gap check_daa0d0b27457_5 x :=
  missing_iff check_daa0d0b27457_5 x
example : tests check_daa0d0b27457_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第七条（节选）　市、区人民政府应当建立与饮用水水源污染防治工作相适应的资金投入和保障机制，采取有效对策和措施，提高饮用水水源环境质量。
并列三项任务
-/
def check_3f6dbab5c7fe_7 : Rule := ⟨"市、区人民政府", "建立与饮用水水源污染防治工作相适应的资金投入和保障机制", "采取有效对策和措施", ["提高饮用水水源环境质量"]⟩
theorem rule_3f6dbab5c7fe_7 (x : Record) :
    review check_3f6dbab5c7fe_7 x = .missing ↔ gap check_3f6dbab5c7fe_7 x :=
  missing_iff check_3f6dbab5c7fe_7 x
example : tests check_3f6dbab5c7fe_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
