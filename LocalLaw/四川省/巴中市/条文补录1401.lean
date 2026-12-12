import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第九条（节选）　乡村清洁设施建设和配备应当遵循布局合理、美观自然、标识易懂、规格适宜、质量合格的原则，
并列原则核对
-/
def check_d3b3ec594ca7_9 : Rule := ⟨.principles, "乡村清洁设施建设和配备", "遵循", "布局合理", ["美观自然", "标识易懂", "规格适宜", "质量合格"]⟩
theorem rule_d3b3ec594ca7_9 (e : Evidence) :
    review check_d3b3ec594ca7_9 e = .unmet ↔ gap check_d3b3ec594ca7_9 e :=
  gap_iff check_d3b3ec594ca7_9 e
example : tests check_d3b3ec594ca7_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十二条（节选）　地方性法规的起草、修改等工作，应当遵守立法技术规范。
标准规范核对
-/
def check_a86a5b2b49ea_62 : Rule := ⟨.technical, "地方性法规的起草、修改等工作，", "遵守", "立法技术规范", []⟩
theorem rule_a86a5b2b49ea_62 (e : Evidence) :
    review check_a86a5b2b49ea_62 e = .unmet ↔ gap check_a86a5b2b49ea_62 e :=
  gap_iff check_a86a5b2b49ea_62 e
example : tests check_a86a5b2b49ea_62 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a245872d27402
原文节选
第三条（节选）　优化涉企服务应当遵循公开透明、公平公正、高效便捷的原则，
并列原则核对
-/
def check_d43d648e1cc1_3 : Rule := ⟨.principles, "优化涉企服务", "遵循", "公开透明", ["公平公正", "高效便捷"]⟩
theorem rule_d43d648e1cc1_3 (e : Evidence) :
    review check_d43d648e1cc1_3 e = .unmet ↔ gap check_d43d648e1cc1_3 e :=
  gap_iff check_d43d648e1cc1_3 e
example : tests check_d43d648e1cc1_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十条（节选）　城乡污水处理设施的建设工程，以及其他与污水处理相关的建设工程，应当符合国土空间、污水处理等规划，
规划方案核对
-/
def check_fde7b61664bb_20 : Rule := ⟨.planning, "城乡污水处理设施的建设工程，以及其他与污水处理相关的建设工程，", "符合", "国土空间、污水处理等规划", []⟩
theorem rule_fde7b61664bb_20 (e : Evidence) :
    review check_fde7b61664bb_20 e = .unmet ↔ gap check_fde7b61664bb_20 e :=
  gap_iff check_fde7b61664bb_20 e
example : tests check_fde7b61664bb_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第二十一条（节选）　再生水利用应当符合再生水利用相关规范和标准。
标准规范核对
-/
def check_fde7b61664bb_21 : Rule := ⟨.technical, "再生水利用", "符合", "再生水利用相关规范和标准", []⟩
theorem rule_fde7b61664bb_21 (e : Evidence) :
    review check_fde7b61664bb_21 e = .unmet ↔ gap check_fde7b61664bb_21 e :=
  gap_iff check_fde7b61664bb_21 e
example : tests check_fde7b61664bb_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第十三条（节选）　市、县级人民政府自然资源和规划、交通运输、住房和城乡建设、公安机关交通管理等部门，应当遵循人车安全、交通顺畅、换乘方便的原则，
并列原则核对
-/
def check_489506208185_13 : Rule := ⟨.principles, "市、县级人民政府自然资源和规划、交通运输、住房和城乡建设、公安机关交通管理等部门，", "遵循", "人车安全", ["交通顺畅", "换乘方便"]⟩
theorem rule_489506208185_13 (e : Evidence) :
    review check_489506208185_13 e = .unmet ↔ gap check_489506208185_13 e :=
  gap_iff check_489506208185_13 e
example : tests check_489506208185_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第二十五条（节选）　邮政、快递、送餐等行业从事社区配送服务使用车辆，应当符合国家标准，
标准规范核对
-/
def check_489506208185_25 : Rule := ⟨.technical, "邮政、快递、送餐等行业从事社区配送服务使用车辆，", "符合", "国家标准", []⟩
theorem rule_489506208185_25 (e : Evidence) :
    review check_489506208185_25 e = .unmet ↔ gap check_489506208185_25 e :=
  gap_iff check_489506208185_25 e
example : tests check_489506208185_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
原文节选
第十二条（节选）　城市饮用水水源的水质应当符合国家相关标准。
标准规范核对
-/
def check_c5f5dd99b720_12 : Rule := ⟨.technical, "城市饮用水水源的水质", "符合", "国家相关标准", []⟩
theorem rule_c5f5dd99b720_12 (e : Evidence) :
    review check_c5f5dd99b720_12 e = .unmet ↔ gap check_c5f5dd99b720_12 e :=
  gap_iff check_c5f5dd99b720_12 e
example : tests check_c5f5dd99b720_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第十六条（节选）　在英雄烈士纪念园（馆）、爱国主义教育基地等场所瞻仰、祭扫、参观时，应当遵守祭扫制度和礼仪规范，
规定要求核对
-/
def check_fcefaa2f431f_16 : Rule := ⟨.provisions, "在英雄烈士纪念园（馆）、爱国主义教育基地等场所瞻仰、祭扫、参观时，", "遵守", "祭扫制度和礼仪规范", []⟩
theorem rule_fcefaa2f431f_16 (e : Evidence) :
    review check_fcefaa2f431f_16 e = .unmet ↔ gap check_fcefaa2f431f_16 e :=
  gap_iff check_fcefaa2f431f_16 e
example : tests check_fcefaa2f431f_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第十一条（节选）　相关行政主管部门在编制、审查、批准和实施城乡规划、土地利用规划、环境保护规划、旅游发展规划以及其他规划时，涉及石窟保护的，应当遵循石窟保护规划，
规划方案核对
-/
def check_8a715ae5fc2c_11 : Rule := ⟨.planning, "相关行政主管部门在编制、审查、批准和实施城乡规划、土地利用规划、环境保护规划、旅游发展规划以及其他规划时，涉及石窟保护的，", "遵循", "石窟保护规划", []⟩
theorem rule_8a715ae5fc2c_11 (e : Evidence) :
    review check_8a715ae5fc2c_11 e = .unmet ↔ gap check_8a715ae5fc2c_11 e :=
  gap_iff check_8a715ae5fc2c_11 e
example : tests check_8a715ae5fc2c_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第十四条（节选）　涉及石窟保护环境协调区的城乡规划应当符合石窟保护规划有关要求，
规定要求核对
-/
def check_8a715ae5fc2c_14 : Rule := ⟨.provisions, "涉及石窟保护环境协调区的城乡规划", "符合", "石窟保护规划有关要求", []⟩
theorem rule_8a715ae5fc2c_14 (e : Evidence) :
    review check_8a715ae5fc2c_14 e = .unmet ↔ gap check_8a715ae5fc2c_14 e :=
  gap_iff check_8a715ae5fc2c_14 e
example : tests check_8a715ae5fc2c_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第二十条（节选）　在红军文物保护单位建设控制地带内进行的建设工程，应当符合红军文物保护规划的要求，
规划方案核对
-/
def check_05d6aa0fa83f_20 : Rule := ⟨.planning, "在红军文物保护单位建设控制地带内进行的建设工程，", "符合", "红军文物保护规划的要求", []⟩
theorem rule_05d6aa0fa83f_20 (e : Evidence) :
    review check_05d6aa0fa83f_20 e = .unmet ↔ gap check_05d6aa0fa83f_20 e :=
  gap_iff check_05d6aa0fa83f_20 e
example : tests check_05d6aa0fa83f_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
原文节选
第三十二条（节选）　馆藏红军文物的修复、复制、拓印，以及其他可移动红军文物的修复，应当遵守法律法规的规定和相关技术规范。
标准规范核对
-/
def check_05d6aa0fa83f_32 : Rule := ⟨.technical, "馆藏红军文物的修复、复制、拓印，以及其他可移动红军文物的修复，", "遵守", "法律法规的规定和相关技术规范", []⟩
theorem rule_05d6aa0fa83f_32 (e : Evidence) :
    review check_05d6aa0fa83f_32 e = .unmet ↔ gap check_05d6aa0fa83f_32 e :=
  gap_iff check_05d6aa0fa83f_32 e
example : tests check_05d6aa0fa83f_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
