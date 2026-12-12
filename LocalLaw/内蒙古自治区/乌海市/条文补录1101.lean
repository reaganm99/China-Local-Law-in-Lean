import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第十二条（节选）　市、区人民政府行业主管部门应当执行本行业用水定额标准，做好本行业节约用水工作。
并列两项任务
-/
def check_219fd1f3191a_12 : Rule := ⟨"市、区人民政府行业主管部门", "执行本行业用水定额标准", "做好本行业节约用水工作", []⟩
theorem rule_219fd1f3191a_12 (x : Record) :
    review check_219fd1f3191a_12 x = .missing ↔ gap check_219fd1f3191a_12 x :=
  missing_iff check_219fd1f3191a_12 x
example : tests check_219fd1f3191a_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文节选
第四条（节选）　市、区人民政府应当加强对工业用地土壤污染防治工作的领导，组织、协调、督促有关部门依法履行工业用地土壤污染防治监督管理职责。
并列两项任务
-/
def check_f521d3dd0251_4 : Rule := ⟨"市、区人民政府", "加强对工业用地土壤污染防治工作的领导", "组织、协调、督促有关部门依法履行工业用地土壤污染防治监督管理职责", []⟩
theorem rule_f521d3dd0251_4 (x : Record) :
    review check_f521d3dd0251_4 x = .missing ↔ gap check_f521d3dd0251_4 x :=
  missing_iff check_f521d3dd0251_4 x
example : tests check_f521d3dd0251_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第十四条（节选）　市、区人民政府应当统筹实施矿权整合，推动相邻矿山集中连片治理，制定集中连片治理方案，推动矿渣外排转内排。
并列四项任务
-/
def check_57ba10c74ad3_14 : Rule := ⟨"市、区人民政府", "统筹实施矿权整合", "推动相邻矿山集中连片治理", ["制定集中连片治理方案", "推动矿渣外排转内排"]⟩
theorem rule_57ba10c74ad3_14 (x : Record) :
    review check_57ba10c74ad3_14 x = .missing ↔ gap check_57ba10c74ad3_14 x :=
  missing_iff check_57ba10c74ad3_14 x
example : tests check_57ba10c74ad3_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二十三条（节选）　煤炭开采和洗选企业应当制定煤矸石综合利用方案，鼓励采取井下充填、发电、生产建筑材料、制取化工产品、筑路等方式对煤矸石进行科学合理利用。
并列两项任务
-/
def check_57ba10c74ad3_23 : Rule := ⟨"煤炭开采和洗选企业", "制定煤矸石综合利用方案", "鼓励采取井下充填、发电、生产建筑材料、制取化工产品、筑路等方式对煤矸石进行科学合理利用", []⟩
theorem rule_57ba10c74ad3_23 (x : Record) :
    review check_57ba10c74ad3_23 x = .missing ↔ gap check_57ba10c74ad3_23 x :=
  missing_iff check_57ba10c74ad3_23 x
example : tests check_57ba10c74ad3_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第二十四条（节选）　矿山企业应当强化企业节水、用水管理，加快节水及水循环利用设施建设，推进工业节水技术改造，提高用水效率。
并列四项任务
-/
def check_57ba10c74ad3_24 : Rule := ⟨"矿山企业", "强化企业节水、用水管理", "加快节水及水循环利用设施建设", ["推进工业节水技术改造", "提高用水效率"]⟩
theorem rule_57ba10c74ad3_24 (x : Record) :
    review check_57ba10c74ad3_24 x = .missing ↔ gap check_57ba10c74ad3_24 x :=
  missing_iff check_57ba10c74ad3_24 x
example : tests check_57ba10c74ad3_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第三十一条（节选）　矿山企业、焦化企业、燃煤电厂等企业应当配合市人民政府开展煤炭等大宗货物运输标准化、集装化、新能源化转型升级，推广使用氢燃料电池汽车、纯电动汽车等新能源汽车进行进出厂物料运输和厂内转运。
并列两项任务
-/
def check_57ba10c74ad3_31 : Rule := ⟨"矿山企业、焦化企业、燃煤电厂等企业", "配合市人民政府开展煤炭等大宗货物运输标准化、集装化、新能源化转型升级", "推广使用氢燃料电池汽车、纯电动汽车等新能源汽车进行进出厂物料运输和厂内转运", []⟩
theorem rule_57ba10c74ad3_31 (x : Record) :
    review check_57ba10c74ad3_31 x = .missing ↔ gap check_57ba10c74ad3_31 x :=
  missing_iff check_57ba10c74ad3_31 x
example : tests check_57ba10c74ad3_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第五条（节选）　市、区人民政府及其有关部门应当组织开展节约用水宣传教育活动，普及节约用水知识，提高全社会节约用水、保护水资源的意识。
并列三项任务
-/
def check_8e3948ef8961_5 : Rule := ⟨"市、区人民政府及其有关部门", "组织开展节约用水宣传教育活动", "普及节约用水知识", ["提高全社会节约用水、保护水资源的意识"]⟩
theorem rule_8e3948ef8961_5 (x : Record) :
    review check_8e3948ef8961_5 x = .missing ↔ gap check_8e3948ef8961_5 x :=
  missing_iff check_8e3948ef8961_5 x
example : tests check_8e3948ef8961_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第十八条（节选）　市、区人民政府应当持续推进耕地轮作休耕制度，制定配套政策，鼓励合理轮作倒茬。
并列三项任务
-/
def check_8e3948ef8961_18 : Rule := ⟨"市、区人民政府", "持续推进耕地轮作休耕制度", "制定配套政策", ["鼓励合理轮作倒茬"]⟩
theorem rule_8e3948ef8961_18 (x : Record) :
    review check_8e3948ef8961_18 x = .missing ↔ gap check_8e3948ef8961_18 x :=
  missing_iff check_8e3948ef8961_18 x
example : tests check_8e3948ef8961_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第二十七条（节选）　市、区人民政府应当加强对矿井水综合利用设施的管理，推进矿井水综合利用。
并列两项任务
-/
def check_8e3948ef8961_27 : Rule := ⟨"市、区人民政府", "加强对矿井水综合利用设施的管理", "推进矿井水综合利用", []⟩
theorem rule_8e3948ef8961_27 (x : Record) :
    review check_8e3948ef8961_27 x = .missing ↔ gap check_8e3948ef8961_27 x :=
  missing_iff check_8e3948ef8961_27 x
example : tests check_8e3948ef8961_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第二十八条（节选）　市、区人民政府水行政主管部门应当做好应急生态补水和分洪（凌）水分配、储蓄、调度工作，统筹规划使用应急生态补水和分洪（凌）水，组织建设抗旱应急水源工程，探索错峰引水、冬蓄春用等合理利用方式，提高应急生态补水和分洪（凌）水利用效率。
并列五项任务
-/
def check_8e3948ef8961_28 : Rule := ⟨"市、区人民政府水行政主管部门", "做好应急生态补水和分洪（凌）水分配、储蓄、调度工作", "统筹规划使用应急生态补水和分洪（凌）水", ["组织建设抗旱应急水源工程", "探索错峰引水、冬蓄春用等合理利用方式", "提高应急生态补水和分洪（凌）水利用效率"]⟩
theorem rule_8e3948ef8961_28 (x : Record) :
    review check_8e3948ef8961_28 x = .missing ↔ gap check_8e3948ef8961_28 x :=
  missing_iff check_8e3948ef8961_28 x
example : tests check_8e3948ef8961_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第三十条（节选）　市、区人民政府应当建立健全节约用水投入机制，构建多元化投融资渠道，引导、鼓励社会资本投入节约用水工作；
并列三项任务
-/
def check_8e3948ef8961_30 : Rule := ⟨"市、区人民政府", "建立健全节约用水投入机制", "构建多元化投融资渠道", ["引导、鼓励社会资本投入节约用水工作"]⟩
theorem rule_8e3948ef8961_30 (x : Record) :
    review check_8e3948ef8961_30 x = .missing ↔ gap check_8e3948ef8961_30 x :=
  missing_iff check_8e3948ef8961_30 x
example : tests check_8e3948ef8961_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
