import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第十七条（节选）　在化龙山保护区开展调查监测、科研观测、标本采集的单位和个人，应当按照化龙山保护区管理机构的要求，提交相关活动成果。
依明示要求办理
-/
def check_bc198767c740_17 : Rule := ⟨"在化龙山保护区开展调查监测、科研观测、标本采集的单位和个人，", .instruction, "按照化龙山保护区管理机构的要求", "提交相关活动成果"⟩
theorem rule_bc198767c740_17 (e : Evidence) :
    review check_bc198767c740_17 e = .missing ↔ gap check_bc198767c740_17 e :=
  gap_iff check_bc198767c740_17 e
example : tests check_bc198767c740_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市反餐饮浪费办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b
原文节选
第十条（节选）　机关、人民团体、国有企业事业单位应当按照有关规定，规范公务用餐管理，
依明示要求办理
-/
def check_c455d5cc0af8_10 : Rule := ⟨"机关、人民团体、国有企业事业单位", .instruction, "按照有关规定", "规范公务用餐管理"⟩
theorem rule_c455d5cc0af8_10 (e : Evidence) :
    review check_c455d5cc0af8_10 e = .missing ↔ gap check_c455d5cc0af8_10 e :=
  gap_iff check_c455d5cc0af8_10 e
example : tests check_c455d5cc0af8_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市城市排水与污水处理管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当根据当地水资源和水环境状况，合理确定再生水利用的规模，
根据实际情况办理
-/
def check_9aef9bf942a0_33 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据当地水资源和水环境状况", "合理确定再生水利用的规模"⟩
theorem rule_9aef9bf942a0_33 (e : Evidence) :
    review check_9aef9bf942a0_33 e = .missing ↔ gap check_9aef9bf942a0_33 e :=
  gap_iff check_9aef9bf942a0_33 e
example : tests check_9aef9bf942a0_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第六条（节选）　发展改革、财政、人力资源社会保障、卫生健康、自然资源、住房城乡建设、教育体育、工业和信息化、公安、司法行政、农业农村、文化旅游、市场监督管理、应急管理、医疗保障等部门应当按照各自职责，共同做好居家养老服务相关工作。
依明示要求办理
-/
def check_7b9186209e1a_6 : Rule := ⟨"发展改革、财政、人力资源社会保障、卫生健康、自然资源、住房城乡建设、教育体育、工业和信息化、公安、司法行政、农业农村、文化旅游、市场监督管理、应急管理、医疗保障等部门", .instruction, "按照各自职责", "共同做好居家养老服务相关工作"⟩
theorem rule_7b9186209e1a_6 (e : Evidence) :
    review check_7b9186209e1a_6 e = .missing ↔ gap check_7b9186209e1a_6 e :=
  gap_iff check_7b9186209e1a_6 e
example : tests check_7b9186209e1a_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第十九条（节选）　市、县（市、区）人民政府应当根据经济社会发展水平、财政状况、养老服务需求变化等情况，制定并适时调整本级基本养老服务清单和实施标准，
根据实际情况办理
-/
def check_7b9186209e1a_19 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据经济社会发展水平、财政状况、养老服务需求变化等情况", "制定并适时调整本级基本养老服务清单和实施标准"⟩
theorem rule_7b9186209e1a_19 (e : Evidence) :
    review check_7b9186209e1a_19 e = .missing ↔ gap check_7b9186209e1a_19 e :=
  gap_iff check_7b9186209e1a_19 e
example : tests check_7b9186209e1a_19 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当根据本地汉江流域水质保护和水污染防治需要，制定并组织实施养殖水域滩涂规划，
根据实际情况办理
-/
def check_cd8b0bce80e4_32 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "根据本地汉江流域水质保护和水污染防治需要", "制定并组织实施养殖水域滩涂规划"⟩
theorem rule_cd8b0bce80e4_32 (e : Evidence) :
    review check_cd8b0bce80e4_32 e = .missing ↔ gap check_cd8b0bce80e4_32 e :=
  gap_iff check_cd8b0bce80e4_32 e
example : tests check_cd8b0bce80e4_32 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第八条（节选）　市人民政府应当按照有关规定，统筹资金予以保障支持。
依明示要求办理
-/
def check_f31e7a2909a0_8 : Rule := ⟨"市人民政府", .instruction, "按照有关规定", "统筹资金予以保障支持"⟩
theorem rule_f31e7a2909a0_8 (e : Evidence) :
    review check_f31e7a2909a0_8 e = .missing ↔ gap check_f31e7a2909a0_8 e :=
  gap_iff check_f31e7a2909a0_8 e
example : tests check_f31e7a2909a0_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二十条（节选）　汉阴县人民政府及其有关部门、凤堰梯田管理机构应当按照全国重点文物保护单位的保护要求，做好凤堰梯田保护和管理工作。
依明示要求办理
-/
def check_f31e7a2909a0_20 : Rule := ⟨"汉阴县人民政府及其有关部门、凤堰梯田管理机构", .instruction, "按照全国重点文物保护单位的保护要求", "做好凤堰梯田保护和管理工作"⟩
theorem rule_f31e7a2909a0_20 (e : Evidence) :
    review check_f31e7a2909a0_20 e = .missing ↔ gap check_f31e7a2909a0_20 e :=
  gap_iff check_f31e7a2909a0_20 e
example : tests check_f31e7a2909a0_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二十八条（节选）　汉阴县人民政府有关部门、凤堰梯田管理机构应当按照凤堰梯田保护专项规划，科学合理划定自然和历史文化教育、生态科普、民宿旅居、特色休闲度假等活动的区域、线路，
依明示要求办理
-/
def check_f31e7a2909a0_28 : Rule := ⟨"汉阴县人民政府有关部门、凤堰梯田管理机构", .instruction, "按照凤堰梯田保护专项规划", "科学合理划定自然和历史文化教育、生态科普、民宿旅居、特色休闲度假等活动的区域、线路"⟩
theorem rule_f31e7a2909a0_28 (e : Evidence) :
    review check_f31e7a2909a0_28 e = .missing ↔ gap check_f31e7a2909a0_28 e :=
  gap_iff check_f31e7a2909a0_28 e
example : tests check_f31e7a2909a0_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当根据生态旅游发展规划，建设汉江亲水长廊、沿江环湖生态旅游精品线路、秦巴生态旅游廊道等，
依明示要求办理
-/
def check_4bfbf97d6eb8_25 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据生态旅游发展规划", "建设汉江亲水长廊、沿江环湖生态旅游精品线路、秦巴生态旅游廊道等"⟩
theorem rule_4bfbf97d6eb8_25 (e : Evidence) :
    review check_4bfbf97d6eb8_25 e = .missing ↔ gap check_4bfbf97d6eb8_25 e :=
  gap_iff check_4bfbf97d6eb8_25 e
example : tests check_4bfbf97d6eb8_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《安康市生态旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a
原文节选
第三十四条（节选）　市、县（市、区）旅游主管部门应当根据旅游市场主体和旅游从业人员的信用状况，实行分级分类管理，
根据实际情况办理
-/
def check_4bfbf97d6eb8_34 : Rule := ⟨"市、县（市、区）旅游主管部门", .circumstance, "根据旅游市场主体和旅游从业人员的信用状况", "实行分级分类管理"⟩
theorem rule_4bfbf97d6eb8_34 (e : Evidence) :
    review check_4bfbf97d6eb8_34 e = .missing ↔ gap check_4bfbf97d6eb8_34 e :=
  gap_iff check_4bfbf97d6eb8_34 e
example : tests check_4bfbf97d6eb8_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
