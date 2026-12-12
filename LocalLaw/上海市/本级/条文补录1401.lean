import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十七条（节选）　中药材的种植、养殖、采集、贮存、运输和初加工，应当符合国家有关技术规范、标准和管理规定，
规定要求核对
-/
def check_081afdb5775d_27 : Rule := ⟨.provisions, "中药材的种植、养殖、采集、贮存、运输和初加工，", "符合", "国家有关技术规范、标准和管理规定", []⟩
theorem rule_081afdb5775d_27 (e : Evidence) :
    review check_081afdb5775d_27 e = .unmet ↔ gap check_081afdb5775d_27 e :=
  gap_iff check_081afdb5775d_27 e
example : tests check_081afdb5775d_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第六条（节选）　学生应当遵守学校的规章制度。
规定要求核对
-/
def check_911c981b2ee7_6 : Rule := ⟨.provisions, "学生", "遵守", "学校的规章制度", []⟩
theorem rule_911c981b2ee7_6 (e : Evidence) :
    review check_911c981b2ee7_6 e = .unmet ↔ gap check_911c981b2ee7_6 e :=
  gap_iff check_911c981b2ee7_6 e
example : tests check_911c981b2ee7_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第七条（节选）　活动场所和设施应当符合国家和本市的安全标准。
标准规范核对
-/
def check_911c981b2ee7_7 : Rule := ⟨.technical, "活动场所和设施", "符合", "国家和本市的安全标准", []⟩
theorem rule_911c981b2ee7_7 (e : Evidence) :
    review check_911c981b2ee7_7 e = .unmet ↔ gap check_911c981b2ee7_7 e :=
  gap_iff check_911c981b2ee7_7 e
example : tests check_911c981b2ee7_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第二十一条（节选）　经营者应当遵守价格法律、法规和规章，
规定要求核对
-/
def check_af5ba4684db7_21 : Rule := ⟨.provisions, "经营者", "遵守", "价格法律、法规和规章", []⟩
theorem rule_af5ba4684db7_21 (e : Evidence) :
    review check_af5ba4684db7_21 e = .unmet ↔ gap check_af5ba4684db7_21 e :=
  gap_iff check_af5ba4684db7_21 e
example : tests check_af5ba4684db7_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第五条（节选）　供用电应当遵循安全可靠、高效有序、保障民生、节能减排、服务便利的原则，
并列原则核对
-/
def check_bcdf40d25b74_5 : Rule := ⟨.principles, "供用电", "遵循", "安全可靠", ["高效有序", "保障民生", "节能减排", "服务便利"]⟩
theorem rule_bcdf40d25b74_5 (e : Evidence) :
    review check_bcdf40d25b74_5 e = .unmet ↔ gap check_bcdf40d25b74_5 e :=
  gap_iff check_bcdf40d25b74_5 e
example : tests check_bcdf40d25b74_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第十一条（节选）　安装安全保护装置应当符合相关技术标准。
标准规范核对
-/
def check_bcdf40d25b74_11 : Rule := ⟨.technical, "安装安全保护装置", "符合", "相关技术标准", []⟩
theorem rule_bcdf40d25b74_11 (e : Evidence) :
    review check_bcdf40d25b74_11 e = .unmet ↔ gap check_bcdf40d25b74_11 e :=
  gap_iff check_bcdf40d25b74_11 e
example : tests check_bcdf40d25b74_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十三条（节选）　咨询专家应当遵循独立、客观、公正的原则，
并列原则核对
-/
def check_6fc2556db1f8_33 : Rule := ⟨.principles, "咨询专家", "遵循", "独立", ["客观", "公正"]⟩
theorem rule_6fc2556db1f8_33 (e : Evidence) :
    review check_6fc2556db1f8_33 e = .unmet ↔ gap check_6fc2556db1f8_33 e :=
  gap_iff check_6fc2556db1f8_33 e
example : tests check_6fc2556db1f8_33 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第十九条（节选）　青浦区国土空间详细规划、国土空间相关专项规划应当符合示范区国土空间总体规划。
规划方案核对
-/
def check_5179785fa92b_19 : Rule := ⟨.planning, "青浦区国土空间详细规划、国土空间相关专项规划", "符合", "示范区国土空间总体规划", []⟩
theorem rule_5179785fa92b_19 (e : Evidence) :
    review check_5179785fa92b_19 e = .unmet ↔ gap check_5179785fa92b_19 e :=
  gap_iff check_5179785fa92b_19 e
example : tests check_5179785fa92b_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第十四条（节选）　电力企业和电力用户应当执行有序用电的方案。
规划方案核对
-/
def check_6db54d7417f6_14 : Rule := ⟨.planning, "电力企业和电力用户", "执行", "有序用电的方案", []⟩
theorem rule_6db54d7417f6_14 (e : Evidence) :
    review check_6db54d7417f6_14 e = .unmet ↔ gap check_6db54d7417f6_14 e :=
  gap_iff check_6db54d7417f6_14 e
example : tests check_6db54d7417f6_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十二条（节选）　公共图书馆建设应当符合国家相关标准和设计规范要求；
规定要求核对
-/
def check_c502f98652d6_12 : Rule := ⟨.provisions, "公共图书馆建设", "符合", "国家相关标准和设计规范要求", []⟩
theorem rule_c502f98652d6_12 (e : Evidence) :
    review check_c502f98652d6_12 e = .unmet ↔ gap check_c502f98652d6_12 e :=
  gap_iff check_c502f98652d6_12 e
example : tests check_c502f98652d6_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第十五条（节选）　政府设立的公共图书馆的馆藏文献总量和新增馆藏文献量应当符合本市基本公共服务实施标准。
标准规范核对
-/
def check_c502f98652d6_15 : Rule := ⟨.technical, "政府设立的公共图书馆的馆藏文献总量和新增馆藏文献量", "符合", "本市基本公共服务实施标准", []⟩
theorem rule_c502f98652d6_15 (e : Evidence) :
    review check_c502f98652d6_15 e = .unmet ↔ gap check_c502f98652d6_15 e :=
  gap_iff check_c502f98652d6_15 e
example : tests check_c502f98652d6_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十三条（节选）　政府设立的公共图书馆开放时间应当符合本市基本公共服务实施标准。
标准规范核对
-/
def check_c502f98652d6_23 : Rule := ⟨.technical, "政府设立的公共图书馆开放时间", "符合", "本市基本公共服务实施标准", []⟩
theorem rule_c502f98652d6_23 (e : Evidence) :
    review check_c502f98652d6_23 e = .unmet ↔ gap check_c502f98652d6_23 e :=
  gap_iff check_c502f98652d6_23 e
example : tests check_c502f98652d6_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第六条（节选）　本市公共汽车和电车客运的经营活动，应当遵循服从规划、公平竞争、安全营运、规范服务、便利乘客的原则。
并列原则核对
-/
def check_af824487afce_6 : Rule := ⟨.principles, "本市公共汽车和电车客运的经营活动，", "遵循", "服从规划", ["公平竞争", "安全营运", "规范服务", "便利乘客"]⟩
theorem rule_af824487afce_6 (e : Evidence) :
    review check_af824487afce_6 e = .unmet ↔ gap check_af824487afce_6 e :=
  gap_iff check_af824487afce_6 e
example : tests check_af824487afce_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第十九条（节选）　经营者在营运中应当执行取得线路经营权时确定的客运服务、行车安全等方面的营运管理制度。
规定要求核对
-/
def check_af824487afce_19 : Rule := ⟨.provisions, "经营者在营运中", "执行", "取得线路经营权时确定的客运服务、行车安全等方面的营运管理制度", []⟩
theorem rule_af824487afce_19 (e : Evidence) :
    review check_af824487afce_19 e = .unmet ↔ gap check_af824487afce_19 e :=
  gap_iff check_af824487afce_19 e
example : tests check_af824487afce_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第三十八条（节选）　进入站点营运的驾驶员、乘务员，应当遵守站点管理制度。
规定要求核对
-/
def check_af824487afce_38 : Rule := ⟨.provisions, "进入站点营运的驾驶员、乘务员，", "遵守", "站点管理制度", []⟩
theorem rule_af824487afce_38 (e : Evidence) :
    review check_af824487afce_38 e = .unmet ↔ gap check_af824487afce_38 e :=
  gap_iff check_af824487afce_38 e
example : tests check_af824487afce_38 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第九条（节选）　新建公园的总体规划根据本市公园发展规划和建设计划编制，其各项用地比例应当符合国家的有关规定。
规定要求核对
-/
def check_90f9289fdf52_9 : Rule := ⟨.provisions, "新建公园的总体规划根据本市公园发展规划和建设计划编制，其各项用地比例", "符合", "国家的有关规定", []⟩
theorem rule_90f9289fdf52_9 (e : Evidence) :
    review check_90f9289fdf52_9 e = .unmet ↔ gap check_90f9289fdf52_9 e :=
  gap_iff check_90f9289fdf52_9 e
example : tests check_90f9289fdf52_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第四条（节选）　辅警管理工作应当遵循依法规范、分类管理、权责明晰、合理使用、保障有力的原则。
并列原则核对
-/
def check_69c4d6e20a33_4 : Rule := ⟨.principles, "辅警管理工作", "遵循", "依法规范", ["分类管理", "权责明晰", "合理使用", "保障有力"]⟩
theorem rule_69c4d6e20a33_4 (e : Evidence) :
    review check_69c4d6e20a33_4 e = .unmet ↔ gap check_69c4d6e20a33_4 e :=
  gap_iff check_69c4d6e20a33_4 e
example : tests check_69c4d6e20a33_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第二十一条（节选）　养犬人饲养犬只应当遵守有关法律、法规和规章，
规定要求核对
-/
def check_bd4abe27c286_21 : Rule := ⟨.provisions, "养犬人饲养犬只", "遵守", "有关法律、法规和规章", []⟩
theorem rule_bd4abe27c286_21 (e : Evidence) :
    review check_bd4abe27c286_21 e = .unmet ↔ gap check_bd4abe27c286_21 e :=
  gap_iff check_bd4abe27c286_21 e
example : tests check_bd4abe27c286_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第十九条（节选）　各级行政管理部门、提供公共服务的机构和企业，在为老年人提供公共信息服务时，应当符合无障碍环境建设标准，
标准规范核对
-/
def check_47edc0560861_19 : Rule := ⟨.technical, "各级行政管理部门、提供公共服务的机构和企业，在为老年人提供公共信息服务时，", "符合", "无障碍环境建设标准", []⟩
theorem rule_47edc0560861_19 (e : Evidence) :
    review check_47edc0560861_19 e = .unmet ↔ gap check_47edc0560861_19 e :=
  gap_iff check_47edc0560861_19 e
example : tests check_47edc0560861_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第十九条（节选）　经营者及其从业人员应当执行由市物价部门批准的收费标准，
标准规范核对
-/
def check_b73823c17155_19 : Rule := ⟨.technical, "经营者及其从业人员", "执行", "由市物价部门批准的收费标准", []⟩
theorem rule_b73823c17155_19 (e : Evidence) :
    review check_b73823c17155_19 e = .unmet ↔ gap check_b73823c17155_19 e :=
  gap_iff check_b73823c17155_19 e
example : tests check_b73823c17155_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五条（节选）　订立和变更劳动合同，应当遵循平等自愿、协商一致的原则，
并列原则核对
-/
def check_0c5515efa38c_5 : Rule := ⟨.principles, "订立和变更劳动合同，", "遵循", "平等自愿", ["协商一致"]⟩
theorem rule_0c5515efa38c_5 (e : Evidence) :
    review check_0c5515efa38c_5 e = .unmet ↔ gap check_0c5515efa38c_5 e :=
  gap_iff check_0c5515efa38c_5 e
example : tests check_0c5515efa38c_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第二十五条（节选）　医疗保障基金使用应当符合国家和本市规定的支付范围、支付项目和标准，
标准规范核对
-/
def check_ce5b2d44e722_25 : Rule := ⟨.technical, "医疗保障基金使用", "符合", "国家和本市规定的支付范围、支付项目和标准", []⟩
theorem rule_ce5b2d44e722_25 (e : Evidence) :
    review check_ce5b2d44e722_25 e = .unmet ↔ gap check_ce5b2d44e722_25 e :=
  gap_iff check_ce5b2d44e722_25 e
example : tests check_ce5b2d44e722_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第三条（节选）　单用途卡管理应当坚持规范发展、风险防范、行业监管、部门协同、社会共治的原则。
并列原则核对
-/
def check_99fe222c87bb_3 : Rule := ⟨.principles, "单用途卡管理", "坚持", "规范发展", ["风险防范", "行业监管", "部门协同", "社会共治"]⟩
theorem rule_99fe222c87bb_3 (e : Evidence) :
    review check_99fe222c87bb_3 e = .unmet ↔ gap check_99fe222c87bb_3 e :=
  gap_iff check_99fe222c87bb_3 e
example : tests check_99fe222c87bb_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第六条（节选）　经营者在单用途卡经营活动中应当遵守国家和本市有关规定，
规定要求核对
-/
def check_99fe222c87bb_6 : Rule := ⟨.provisions, "经营者在单用途卡经营活动中", "遵守", "国家和本市有关规定", []⟩
theorem rule_99fe222c87bb_6 (e : Evidence) :
    review check_99fe222c87bb_6 e = .unmet ↔ gap check_99fe222c87bb_6 e :=
  gap_iff check_99fe222c87bb_6 e
example : tests check_99fe222c87bb_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第三条（节选）　本市历史文化名镇保护应当遵循科学规划、严格保护、合理利用、特色发展、共治共享的原则。
并列原则核对
-/
def check_7bb476508a3b_3 : Rule := ⟨.principles, "本市历史文化名镇保护", "遵循", "科学规划", ["严格保护", "合理利用", "特色发展", "共治共享"]⟩
theorem rule_7bb476508a3b_3 (e : Evidence) :
    review check_7bb476508a3b_3 e = .unmet ↔ gap check_7bb476508a3b_3 e :=
  gap_iff check_7bb476508a3b_3 e
example : tests check_7bb476508a3b_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四条（节选）　历史风貌区和优秀历史建筑的保护，应当遵循统一规划、分类管理、有效保护、合理利用、利用服从保护的原则。
并列原则核对
-/
def check_2fb566997ab1_4 : Rule := ⟨.principles, "历史风貌区和优秀历史建筑的保护，", "遵循", "统一规划", ["分类管理", "有效保护", "合理利用", "利用服从保护"]⟩
theorem rule_2fb566997ab1_4 (e : Evidence) :
    review check_2fb566997ab1_4 e = .unmet ↔ gap check_2fb566997ab1_4 e :=
  gap_iff check_2fb566997ab1_4 e
example : tests check_2fb566997ab1_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十二条（节选）　历史风貌区保护规划范围内的建设活动，应当符合规划和技术规定的要求。
规定要求核对
-/
def check_2fb566997ab1_22 : Rule := ⟨.provisions, "历史风貌区保护规划范围内的建设活动，", "符合", "规划和技术规定的要求", []⟩
theorem rule_2fb566997ab1_22 (e : Evidence) :
    review check_2fb566997ab1_22 e = .unmet ↔ gap check_2fb566997ab1_22 e :=
  gap_iff check_2fb566997ab1_22 e
example : tests check_2fb566997ab1_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第四十四条（节选）　企业在生产、销售、寄递物品时，应当遵守国家和本市有关清洁生产、避免过度包装等规定，
规定要求核对
-/
def check_0805a830aefd_44 : Rule := ⟨.provisions, "企业在生产、销售、寄递物品时，", "遵守", "国家和本市有关清洁生产、避免过度包装等规定", []⟩
theorem rule_0805a830aefd_44 (e : Evidence) :
    review check_0805a830aefd_44 e = .unmet ↔ gap check_0805a830aefd_44 e :=
  gap_iff check_0805a830aefd_44 e
example : tests check_0805a830aefd_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第十四条（节选）　商品交易市场内部布局和设施的配置应当符合国家和本市的有关标准和规范，
规定要求核对
-/
def check_4f1af66b8aff_14 : Rule := ⟨.provisions, "商品交易市场内部布局和设施的配置", "符合", "国家和本市的有关标准和规范", []⟩
theorem rule_4f1af66b8aff_14 (e : Evidence) :
    review check_4f1af66b8aff_14 e = .unmet ↔ gap check_4f1af66b8aff_14 e :=
  gap_iff check_4f1af66b8aff_14 e
example : tests check_4f1af66b8aff_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第十六条（节选）　建设地铁、隧道、综合管沟、地下道路等市政基础设施以及单建式地下工程，应当符合国家有关地下工程建设兼顾民防需要的标准。
标准规范核对
-/
def check_4e0a855a74b7_16 : Rule := ⟨.technical, "建设地铁、隧道、综合管沟、地下道路等市政基础设施以及单建式地下工程，", "符合", "国家有关地下工程建设兼顾民防需要的标准", []⟩
theorem rule_4e0a855a74b7_16 (e : Evidence) :
    review check_4e0a855a74b7_16 e = .unmet ↔ gap check_4e0a855a74b7_16 e :=
  gap_iff check_4e0a855a74b7_16 e
example : tests check_4e0a855a74b7_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十四条（节选）　地下工程建设应当符合工程建设安全和质量标准，
标准规范核对
-/
def check_4e0a855a74b7_24 : Rule := ⟨.technical, "地下工程建设", "符合", "工程建设安全和质量标准", []⟩
theorem rule_4e0a855a74b7_24 (e : Evidence) :
    review check_4e0a855a74b7_24 e = .unmet ↔ gap check_4e0a855a74b7_24 e :=
  gap_iff check_4e0a855a74b7_24 e
example : tests check_4e0a855a74b7_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第三条（节选）　本市地方金融监督管理工作，应当遵循安全审慎、有序规范、创新发展的原则，
并列原则核对
-/
def check_973b23b2ff80_3 : Rule := ⟨.principles, "本市地方金融监督管理工作，", "遵循", "安全审慎", ["有序规范", "创新发展"]⟩
theorem rule_973b23b2ff80_3 (e : Evidence) :
    review check_973b23b2ff80_3 e = .unmet ↔ gap check_973b23b2ff80_3 e :=
  gap_iff check_973b23b2ff80_3 e
example : tests check_973b23b2ff80_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01739da7ab0c1862
原文节选
第十三条（节选）　地方金融组织的董事、监事和高级管理人员应当遵守国家和本市监管要求，
规定要求核对
-/
def check_973b23b2ff80_13 : Rule := ⟨.provisions, "地方金融组织的董事、监事和高级管理人员", "遵守", "国家和本市监管要求", []⟩
theorem rule_973b23b2ff80_13 (e : Evidence) :
    review check_973b23b2ff80_13 e = .unmet ↔ gap check_973b23b2ff80_13 e :=
  gap_iff check_973b23b2ff80_13 e
example : tests check_973b23b2ff80_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第四十四条（节选）　建设工程竣工资料的编制，应当符合国家和本市城市建设档案管理的有关规定。
规定要求核对
-/
def check_f9563f9fdfd6_44 : Rule := ⟨.provisions, "建设工程竣工资料的编制，", "符合", "国家和本市城市建设档案管理的有关规定", []⟩
theorem rule_f9563f9fdfd6_44 (e : Evidence) :
    review check_f9563f9fdfd6_44 e = .unmet ↔ gap check_f9563f9fdfd6_44 e :=
  gap_iff check_f9563f9fdfd6_44 e
example : tests check_f9563f9fdfd6_44 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第四十六条（节选）　在建成区范围内，确因社会经济发展、产业布局调整、城市区域功能调整而需要改变一定区域内建筑物使用性质的，必须符合控制性详细规划的建设用地适建范围规定；
规定要求核对
-/
def check_f9563f9fdfd6_46 : Rule := ⟨.provisions, "在建成区范围内，确因社会经济发展、产业布局调整、城市区域功能调整而需要改变一定区域内建筑物使用性质的，", "符合", "控制性详细规划的建设用地适建范围规定", []⟩
theorem rule_f9563f9fdfd6_46 (e : Evidence) :
    review check_f9563f9fdfd6_46 e = .unmet ↔ gap check_f9563f9fdfd6_46 e :=
  gap_iff check_f9563f9fdfd6_46 e
example : tests check_f9563f9fdfd6_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第八条（节选）　城市道路的设计、施工应当符合国家和本市有关技术规范和规程，
标准规范核对
-/
def check_228b198d9dc6_8 : Rule := ⟨.technical, "城市道路的设计、施工", "符合", "国家和本市有关技术规范和规程", []⟩
theorem rule_228b198d9dc6_8 (e : Evidence) :
    review check_228b198d9dc6_8 e = .unmet ↔ gap check_228b198d9dc6_8 e :=
  gap_iff check_228b198d9dc6_8 e
example : tests check_228b198d9dc6_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第二十九条（节选）　公共汽车、电车以及其他固定线路的客运车辆的站点设置应当符合国家有关城市道路技术规范。
标准规范核对
-/
def check_228b198d9dc6_29 : Rule := ⟨.technical, "公共汽车、电车以及其他固定线路的客运车辆的站点设置", "符合", "国家有关城市道路技术规范", []⟩
theorem rule_228b198d9dc6_29 (e : Evidence) :
    review check_228b198d9dc6_29 e = .unmet ↔ gap check_228b198d9dc6_29 e :=
  gap_iff check_228b198d9dc6_29 e
example : tests check_228b198d9dc6_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第四十条（节选）　外国投资者在外商投资准入特别管理措施（负面清单）规定限制投资的领域投资的，应当符合股权、高级管理人员等特别管理措施的要求，
规定要求核对
-/
def check_c9d2e14e3855_40 : Rule := ⟨.provisions, "外国投资者在外商投资准入特别管理措施（负面清单）规定限制投资的领域投资的，", "符合", "股权、高级管理人员等特别管理措施的要求", []⟩
theorem rule_c9d2e14e3855_40 (e : Evidence) :
    review check_c9d2e14e3855_40 e = .unmet ↔ gap check_c9d2e14e3855_40 e :=
  gap_iff check_c9d2e14e3855_40 e
example : tests check_c9d2e14e3855_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第二十五条（节选）　接受委托的第三方机构，应当遵守环境保护法律、法规和相关技术规范的要求。
规定要求核对
-/
def check_8cf39f0bccc5_25 : Rule := ⟨.provisions, "接受委托的第三方机构，", "遵守", "环境保护法律、法规和相关技术规范的要求", []⟩
theorem rule_8cf39f0bccc5_25 (e : Evidence) :
    review check_8cf39f0bccc5_25 e = .unmet ↔ gap check_8cf39f0bccc5_25 e :=
  gap_iff check_8cf39f0bccc5_25 e
example : tests check_8cf39f0bccc5_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第三十九条（节选）　公办幼儿园教职工配备应当符合有关机构编制标准。
标准规范核对
-/
def check_c1af9d7fab8a_39 : Rule := ⟨.technical, "公办幼儿园教职工配备", "符合", "有关机构编制标准", []⟩
theorem rule_c1af9d7fab8a_39 (e : Evidence) :
    review check_c1af9d7fab8a_39 e = .unmet ↔ gap check_c1af9d7fab8a_39 e :=
  gap_iff check_c1af9d7fab8a_39 e
example : tests check_c1af9d7fab8a_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第三十六条（节选）　互联网宗教信息服务的内容应当符合有关法律、法规、规章和宗教事务管理的相关规定。
规定要求核对
-/
def check_d24e8c610dab_36 : Rule := ⟨.provisions, "互联网宗教信息服务的内容", "符合", "有关法律、法规、规章和宗教事务管理的相关规定", []⟩
theorem rule_d24e8c610dab_36 (e : Evidence) :
    review check_d24e8c610dab_36 e = .unmet ↔ gap check_d24e8c610dab_36 e :=
  gap_iff check_d24e8c610dab_36 e
example : tests check_d24e8c610dab_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十三条（节选）　本市宗教组织、宗教界人士与外国人在开展友好往来和文化学术交流活动中，应当坚持独立自主、相互尊重、互不干涉、平等友好的原则。
并列原则核对
-/
def check_d24e8c610dab_53 : Rule := ⟨.principles, "本市宗教组织、宗教界人士与外国人在开展友好往来和文化学术交流活动中，", "坚持", "独立自主", ["相互尊重", "互不干涉", "平等友好"]⟩
theorem rule_d24e8c610dab_53 (e : Evidence) :
    review check_d24e8c610dab_53 e = .unmet ↔ gap check_d24e8c610dab_53 e :=
  gap_iff check_d24e8c610dab_53 e
example : tests check_d24e8c610dab_53 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三条（节选）　下级国土空间规划应当符合上级国土空间规划；
规划方案核对
-/
def check_0a5e96b40015_3 : Rule := ⟨.planning, "下级国土空间规划", "符合", "上级国土空间规划", []⟩
theorem rule_0a5e96b40015_3 (e : Evidence) :
    review check_0a5e96b40015_3 e = .unmet ↔ gap check_0a5e96b40015_3 e :=
  gap_iff check_0a5e96b40015_3 e
example : tests check_0a5e96b40015_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第二十三条（节选）　农村村民建住宅，应当符合国家有关规定，
规定要求核对
-/
def check_0a5e96b40015_23 : Rule := ⟨.provisions, "农村村民建住宅，", "符合", "国家有关规定", []⟩
theorem rule_0a5e96b40015_23 (e : Evidence) :
    review check_0a5e96b40015_23 e = .unmet ↔ gap check_0a5e96b40015_23 e :=
  gap_iff check_0a5e96b40015_23 e
example : tests check_0a5e96b40015_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第五十条（节选）　新建、改建、扩建道路、公共建筑、公共交通设施、居住建筑、居住区，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_017a46b6a220_50 : Rule := ⟨.technical, "新建、改建、扩建道路、公共建筑、公共交通设施、居住建筑、居住区，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_017a46b6a220_50 (e : Evidence) :
    review check_017a46b6a220_50 e = .unmet ↔ gap check_017a46b6a220_50 e :=
  gap_iff check_017a46b6a220_50 e
example : tests check_017a46b6a220_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第七条（节选）　大型居住区等建设项目按照控制性详细规划需要配套建设的邮政营业场所、邮件处理场所，应当符合有关公共服务设施设置标准，
标准规范核对
-/
def check_363926a23f66_7 : Rule := ⟨.technical, "大型居住区等建设项目按照控制性详细规划需要配套建设的邮政营业场所、邮件处理场所，", "符合", "有关公共服务设施设置标准", []⟩
theorem rule_363926a23f66_7 (e : Evidence) :
    review check_363926a23f66_7 e = .unmet ↔ gap check_363926a23f66_7 e :=
  gap_iff check_363926a23f66_7 e
example : tests check_363926a23f66_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国邮政法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed3c942cfd
原文节选
第二十二条（节选）　快递企业提供快递服务，应当符合国家法律、法规和规章的规定，
规定要求核对
-/
def check_363926a23f66_22 : Rule := ⟨.provisions, "快递企业提供快递服务，", "符合", "国家法律、法规和规章的规定", []⟩
theorem rule_363926a23f66_22 (e : Evidence) :
    review check_363926a23f66_22 e = .unmet ↔ gap check_363926a23f66_22 e :=
  gap_iff check_363926a23f66_22 e
example : tests check_363926a23f66_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0fb68d7710
原文节选
第十八条（节选）　建设单位、勘察单位、设计单位、施工单位、工程监理单位，应当遵守有关建设工程抗震设防的法律、法规和工程建设强制性标准的规定，
规定要求核对
-/
def check_5883591698f6_18 : Rule := ⟨.provisions, "建设单位、勘察单位、设计单位、施工单位、工程监理单位，", "遵守", "有关建设工程抗震设防的法律、法规和工程建设强制性标准的规定", []⟩
theorem rule_5883591698f6_18 (e : Evidence) :
    review check_5883591698f6_18 e = .unmet ↔ gap check_5883591698f6_18 e :=
  gap_iff check_5883591698f6_18 e
example : tests check_5883591698f6_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第二十七条（节选）　经批准拆除后重新建设的公共体育设施，应当符合规划要求，
规划方案核对
-/
def check_35b03af98b37_27 : Rule := ⟨.planning, "经批准拆除后重新建设的公共体育设施，", "符合", "规划要求", []⟩
theorem rule_35b03af98b37_27 (e : Evidence) :
    review check_35b03af98b37_27 e = .unmet ↔ gap check_35b03af98b37_27 e :=
  gap_iff check_35b03af98b37_27 e
example : tests check_35b03af98b37_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第四条（节选）　从事建筑市场活动应当遵循依法合规、诚实守信、有序竞争的原则；
并列原则核对
-/
def check_0520e5e1d2ae_4 : Rule := ⟨.principles, "从事建筑市场活动", "遵循", "依法合规", ["诚实守信", "有序竞争"]⟩
theorem rule_0520e5e1d2ae_4 (e : Evidence) :
    review check_0520e5e1d2ae_4 e = .unmet ↔ gap check_0520e5e1d2ae_4 e :=
  gap_iff check_0520e5e1d2ae_4 e
example : tests check_0520e5e1d2ae_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第二十三条（节选）　勘察文件应当满足国家规定的深度要求，
规定要求核对
-/
def check_d7062fcb715b_23 : Rule := ⟨.provisions, "勘察文件", "满足", "国家规定的深度要求", []⟩
theorem rule_d7062fcb715b_23 (e : Evidence) :
    review check_d7062fcb715b_23 e = .unmet ↔ gap check_d7062fcb715b_23 e :=
  gap_iff check_d7062fcb715b_23 e
example : tests check_d7062fcb715b_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三条（节选）　开展慈善活动，应当遵循合法、自愿、诚信、非营利的原则，
并列原则核对
-/
def check_c72788648042_3 : Rule := ⟨.principles, "开展慈善活动，", "遵循", "合法", ["自愿", "诚信", "非营利"]⟩
theorem rule_c72788648042_3 (e : Evidence) :
    review check_c72788648042_3 e = .unmet ↔ gap check_c72788648042_3 e :=
  gap_iff check_c72788648042_3 e
example : tests check_c72788648042_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十二条（节选）　慈善组织的章程应当符合法律、法规规定，
规定要求核对
-/
def check_c72788648042_12 : Rule := ⟨.provisions, "慈善组织的章程", "符合", "法律、法规规定", []⟩
theorem rule_c72788648042_12 (e : Evidence) :
    review check_c72788648042_12 e = .unmet ↔ gap check_c72788648042_12 e :=
  gap_iff check_c72788648042_12 e
example : tests check_c72788648042_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第十一条（节选）　技术交易涉及国家安全、社会公共利益、国家重大经济利益、环境保护，应当遵守有关法律、法规的规定。
规定要求核对
-/
def check_2c0142faf49a_11 : Rule := ⟨.provisions, "技术交易涉及国家安全、社会公共利益、国家重大经济利益、环境保护，", "遵守", "有关法律、法规的规定", []⟩
theorem rule_2c0142faf49a_11 (e : Evidence) :
    review check_2c0142faf49a_11 e = .unmet ↔ gap check_2c0142faf49a_11 e :=
  gap_iff check_2c0142faf49a_11 e
example : tests check_2c0142faf49a_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第四条（节选）　排水与污水处理应当遵循尊重自然、统筹规划、配套建设、保障安全、综合利用的原则。
并列原则核对
-/
def check_efc9d9465cf8_4 : Rule := ⟨.principles, "排水与污水处理", "遵循", "尊重自然", ["统筹规划", "配套建设", "保障安全", "综合利用"]⟩
theorem rule_efc9d9465cf8_4 (e : Evidence) :
    review check_efc9d9465cf8_4 e = .unmet ↔ gap check_efc9d9465cf8_4 e :=
  gap_iff check_efc9d9465cf8_4 e
example : tests check_efc9d9465cf8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二十九条（节选）　排水户委托第三方机构实施污水治理的，接受委托的第三方机构应当遵守相关法律、法规和技术规范的要求，
规定要求核对
-/
def check_efc9d9465cf8_29 : Rule := ⟨.provisions, "排水户委托第三方机构实施污水治理的，接受委托的第三方机构", "遵守", "相关法律、法规和技术规范的要求", []⟩
theorem rule_efc9d9465cf8_29 (e : Evidence) :
    review check_efc9d9465cf8_29 e = .unmet ↔ gap check_efc9d9465cf8_29 e :=
  gap_iff check_efc9d9465cf8_29 e
example : tests check_efc9d9465cf8_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第三十四条（节选）　农村生活污水处理设施的出水水质应当符合国家和本市标准。
标准规范核对
-/
def check_efc9d9465cf8_34 : Rule := ⟨.technical, "农村生活污水处理设施的出水水质", "符合", "国家和本市标准", []⟩
theorem rule_efc9d9465cf8_34 (e : Evidence) :
    review check_efc9d9465cf8_34 e = .unmet ↔ gap check_efc9d9465cf8_34 e :=
  gap_iff check_efc9d9465cf8_34 e
example : tests check_efc9d9465cf8_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十四条（节选）　利用个人信息进行自动化决策，应当遵循合法、正当、必要、诚信的原则，
并列原则核对
-/
def check_73ae098bb7c2_24 : Rule := ⟨.principles, "利用个人信息进行自动化决策，", "遵循", "合法", ["正当", "必要", "诚信"]⟩
theorem rule_73ae098bb7c2_24 (e : Evidence) :
    review check_73ae098bb7c2_24 e = .unmet ↔ gap check_73ae098bb7c2_24 e :=
  gap_iff check_73ae098bb7c2_24 e
example : tests check_73ae098bb7c2_24 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十五条（节选）　授权运营的数据涉及个人隐私、个人信息、商业秘密、保密商务信息的，处理该数据应当符合相关法律、法规的规定。
规定要求核对
-/
def check_73ae098bb7c2_45 : Rule := ⟨.provisions, "授权运营的数据涉及个人隐私、个人信息、商业秘密、保密商务信息的，处理该数据", "符合", "相关法律、法规的规定", []⟩
theorem rule_73ae098bb7c2_45 (e : Evidence) :
    review check_73ae098bb7c2_45 e = .unmet ↔ gap check_73ae098bb7c2_45 e :=
  gap_iff check_73ae098bb7c2_45 e
example : tests check_73ae098bb7c2_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第五十二条（节选）　市场主体对数据的使用应当遵守反垄断、反不正当竞争、消费者权益保护等法律、法规的规定。
规定要求核对
-/
def check_73ae098bb7c2_52 : Rule := ⟨.provisions, "市场主体对数据的使用", "遵守", "反垄断、反不正当竞争、消费者权益保护等法律、法规的规定", []⟩
theorem rule_73ae098bb7c2_52 (e : Evidence) :
    review check_73ae098bb7c2_52 e = .unmet ↔ gap check_73ae098bb7c2_52 e :=
  gap_iff check_73ae098bb7c2_52 e
example : tests check_73ae098bb7c2_52 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第十三条（节选）　国有旅游资源经营权经批准有偿出让的，应当遵循公开、公平、公正和诚实信用的原则，
并列原则核对
-/
def check_e522a675232f_13 : Rule := ⟨.principles, "国有旅游资源经营权经批准有偿出让的，", "遵循", "公开", ["公平", "公正和诚实信用"]⟩
theorem rule_e522a675232f_13 (e : Evidence) :
    review check_e522a675232f_13 e = .unmet ↔ gap check_e522a675232f_13 e :=
  gap_iff check_e522a675232f_13 e
example : tests check_e522a675232f_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第二十九条（节选）　旅游经营者提供的产品、服务和设施，有强制性标准的，应当符合强制性标准。
标准规范核对
-/
def check_e522a675232f_29 : Rule := ⟨.technical, "旅游经营者提供的产品、服务和设施，有强制性标准的，", "符合", "强制性标准", []⟩
theorem rule_e522a675232f_29 (e : Evidence) :
    review check_e522a675232f_29 e = .unmet ↔ gap check_e522a675232f_29 e :=
  gap_iff check_e522a675232f_29 e
example : tests check_e522a675232f_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十七条（节选）　利用历史文化风貌区和优秀历史建筑以及其他历史人文资源开发旅游项目，应当遵守法律、法规、规章的规定，
规定要求核对
-/
def check_e522a675232f_37 : Rule := ⟨.provisions, "利用历史文化风貌区和优秀历史建筑以及其他历史人文资源开发旅游项目，", "遵守", "法律、法规、规章的规定", []⟩
theorem rule_e522a675232f_37 (e : Evidence) :
    review check_e522a675232f_37 e = .unmet ↔ gap check_e522a675232f_37 e :=
  gap_iff check_e522a675232f_37 e
example : tests check_e522a675232f_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十六条（节选）　旅馆的设施设备应当符合国家和本市规定的标准。
标准规范核对
-/
def check_e522a675232f_56 : Rule := ⟨.technical, "旅馆的设施设备", "符合", "国家和本市规定的标准", []⟩
theorem rule_e522a675232f_56 (e : Evidence) :
    review check_e522a675232f_56 e = .unmet ↔ gap check_e522a675232f_56 e :=
  gap_iff check_e522a675232f_56 e
example : tests check_e522a675232f_56 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第十八条（节选）　新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、道路等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_8ffd735b1987_18 : Rule := ⟨.technical, "新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、道路等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_8ffd735b1987_18 (e : Evidence) :
    review check_8ffd735b1987_18 e = .unmet ↔ gap check_8ffd735b1987_18 e :=
  gap_iff check_8ffd735b1987_18 e
example : tests check_8ffd735b1987_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十六条（节选）　客运船舶、公共汽电车、轨道交通车辆等公共交通运输工具应当符合无障碍技术标准。
标准规范核对
-/
def check_8ffd735b1987_26 : Rule := ⟨.technical, "客运船舶、公共汽电车、轨道交通车辆等公共交通运输工具", "符合", "无障碍技术标准", []⟩
theorem rule_8ffd735b1987_26 (e : Evidence) :
    review check_8ffd735b1987_26 e = .unmet ↔ gap check_8ffd735b1987_26 e :=
  gap_iff check_8ffd735b1987_26 e
example : tests check_8ffd735b1987_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第四十条（节选）　本市国家机关的互联网门户网站、公共服务平台和法律、法规授权的具有管理公共事务职能的组织的互联网网站、服务平台，应当符合无障碍网站设计标准。
标准规范核对
-/
def check_8ffd735b1987_40 : Rule := ⟨.technical, "本市国家机关的互联网门户网站、公共服务平台和法律、法规授权的具有管理公共事务职能的组织的互联网网站、服务平台，", "符合", "无障碍网站设计标准", []⟩
theorem rule_8ffd735b1987_40 (e : Evidence) :
    review check_8ffd735b1987_40 e = .unmet ↔ gap check_8ffd735b1987_40 e :=
  gap_iff check_8ffd735b1987_40 e
example : tests check_8ffd735b1987_40 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第五十条（节选）　养老机构、居家社区养老服务机构以及其他提供养老服务的机构、场所，应当符合无障碍标准，
标准规范核对
-/
def check_8ffd735b1987_50 : Rule := ⟨.technical, "养老机构、居家社区养老服务机构以及其他提供养老服务的机构、场所，", "符合", "无障碍标准", []⟩
theorem rule_8ffd735b1987_50 (e : Evidence) :
    review check_8ffd735b1987_50 e = .unmet ↔ gap check_8ffd735b1987_50 e :=
  gap_iff check_8ffd735b1987_50 e
example : tests check_8ffd735b1987_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第五条（节选）　各级机关应当执行机关运行保障制度和标准，
标准规范核对
-/
def check_374ee63cd649_5 : Rule := ⟨.technical, "各级机关", "执行", "机关运行保障制度和标准", []⟩
theorem rule_374ee63cd649_5 (e : Evidence) :
    review check_374ee63cd649_5 e = .unmet ↔ gap check_374ee63cd649_5 e :=
  gap_iff check_374ee63cd649_5 e
example : tests check_374ee63cd649_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四条（节选）　档案工作应当遵循统一领导、分级管理的原则，
并列原则核对
-/
def check_d5645e67f5b6_4 : Rule := ⟨.principles, "档案工作", "遵循", "统一领导", ["分级管理"]⟩
theorem rule_d5645e67f5b6_4 (e : Evidence) :
    review check_d5645e67f5b6_4 e = .unmet ↔ gap check_d5645e67f5b6_4 e :=
  gap_iff check_d5645e67f5b6_4 e
example : tests check_d5645e67f5b6_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第四条（节选）　从事检验检测活动，应当遵循守法诚信、客观独立、科学准确、公平公正的原则。
并列原则核对
-/
def check_7efc45a17005_4 : Rule := ⟨.principles, "从事检验检测活动，", "遵循", "守法诚信", ["客观独立", "科学准确", "公平公正"]⟩
theorem rule_7efc45a17005_4 (e : Evidence) :
    review check_7efc45a17005_4 e = .unmet ↔ gap check_7efc45a17005_4 e :=
  gap_iff check_7efc45a17005_4 e
example : tests check_7efc45a17005_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第二十六条（节选）　墓穴占地面积、配套面积以及公墓绿化覆盖率应当符合国家和本市有关规定。
规定要求核对
-/
def check_39929d89fc2b_26 : Rule := ⟨.provisions, "墓穴占地面积、配套面积以及公墓绿化覆盖率", "符合", "国家和本市有关规定", []⟩
theorem rule_39929d89fc2b_26 (e : Evidence) :
    review check_39929d89fc2b_26 e = .unmet ↔ gap check_39929d89fc2b_26 e :=
  gap_iff check_39929d89fc2b_26 e
example : tests check_39929d89fc2b_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第五条（节选）　机场地区的管理应当遵循统一、安全、高效、规范的原则。
并列原则核对
-/
def check_a263785f8cf4_5 : Rule := ⟨.principles, "机场地区的管理", "遵循", "统一", ["安全", "高效", "规范"]⟩
theorem rule_a263785f8cf4_5 (e : Evidence) :
    review check_a263785f8cf4_5 e = .unmet ↔ gap check_a263785f8cf4_5 e :=
  gap_iff check_a263785f8cf4_5 e
example : tests check_a263785f8cf4_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十四条（节选）　授权运营的公共气象数据范围应当符合国家和本市公共数据分类分级标准等要求。
规定要求核对
-/
def check_3d1bc764b829_34 : Rule := ⟨.provisions, "授权运营的公共气象数据范围", "符合", "国家和本市公共数据分类分级标准等要求", []⟩
theorem rule_3d1bc764b829_34 (e : Evidence) :
    review check_3d1bc764b829_34 e = .unmet ↔ gap check_3d1bc764b829_34 e :=
  gap_iff check_3d1bc764b829_34 e
example : tests check_3d1bc764b829_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第十七条（节选）　排水户排放的污水应当符合国家和本市污水排放的相关标准。
标准规范核对
-/
def check_fd9a52212196_17 : Rule := ⟨.technical, "排水户排放的污水", "符合", "国家和本市污水排放的相关标准", []⟩
theorem rule_fd9a52212196_17 (e : Evidence) :
    review check_fd9a52212196_17 e = .unmet ↔ gap check_fd9a52212196_17 e :=
  gap_iff check_fd9a52212196_17 e
example : tests check_fd9a52212196_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第三十一条（节选）　自有客运站的设施必须符合国家规定的标准。
标准规范核对
-/
def check_8e8be50d9280_31 : Rule := ⟨.technical, "自有客运站的设施", "符合", "国家规定的标准", []⟩
theorem rule_8e8be50d9280_31 (e : Evidence) :
    review check_8e8be50d9280_31 e = .unmet ↔ gap check_8e8be50d9280_31 e :=
  gap_iff check_8e8be50d9280_31 e
example : tests check_8e8be50d9280_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十条（节选）　本市河道专业规划应当符合流域水利规划、区域水利综合规划和城市总体规划的要求，
规划方案核对
-/
def check_b15b03ef2e8b_10 : Rule := ⟨.planning, "本市河道专业规划", "符合", "流域水利规划、区域水利综合规划和城市总体规划的要求", []⟩
theorem rule_b15b03ef2e8b_10 (e : Evidence) :
    review check_b15b03ef2e8b_10 e = .unmet ↔ gap check_b15b03ef2e8b_10 e :=
  gap_iff check_b15b03ef2e8b_10 e
example : tests check_b15b03ef2e8b_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十九条（节选）　电器产品、燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测，应当符合国家和本市的消防技术标准和管理规定。
规定要求核对
-/
def check_7fa2c991aff9_39 : Rule := ⟨.provisions, "电器产品、燃气用具的安装、使用及其线路、管路的设计、敷设、维护保养、检测，", "符合", "国家和本市的消防技术标准和管理规定", []⟩
theorem rule_7fa2c991aff9_39 (e : Evidence) :
    review check_7fa2c991aff9_39 e = .unmet ↔ gap check_7fa2c991aff9_39 e :=
  gap_iff check_7fa2c991aff9_39 e
example : tests check_7fa2c991aff9_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第十四条（节选）　燃气设施的建设，应当符合燃气发展规划和燃气设施专项规划，
规划方案核对
-/
def check_177d5a71248a_14 : Rule := ⟨.planning, "燃气设施的建设，", "符合", "燃气发展规划和燃气设施专项规划", []⟩
theorem rule_177d5a71248a_14 (e : Evidence) :
    review check_177d5a71248a_14 e = .unmet ↔ gap check_177d5a71248a_14 e :=
  gap_iff check_177d5a71248a_14 e
example : tests check_177d5a71248a_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三十五条（节选）　安装、维修活动应当符合国家有关标准、规范和燃气安全使用要求。
规定要求核对
-/
def check_177d5a71248a_35 : Rule := ⟨.provisions, "安装、维修活动", "符合", "国家有关标准、规范和燃气安全使用要求", []⟩
theorem rule_177d5a71248a_35 (e : Evidence) :
    review check_177d5a71248a_35 e = .unmet ↔ gap check_177d5a71248a_35 e :=
  gap_iff check_177d5a71248a_35 e
example : tests check_177d5a71248a_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十五条（节选）　改动方案应当符合燃气发展规划和燃气设施专项规划，
规划方案核对
-/
def check_177d5a71248a_45 : Rule := ⟨.planning, "改动方案", "符合", "燃气发展规划和燃气设施专项规划", []⟩
theorem rule_177d5a71248a_45 (e : Evidence) :
    review check_177d5a71248a_45 e = .unmet ↔ gap check_177d5a71248a_45 e :=
  gap_iff check_177d5a71248a_45 e
example : tests check_177d5a71248a_45 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第二十九条（节选）　医疗机构医疗临床用血应当执行输血技术规范，
标准规范核对
-/
def check_467b73f31d73_29 : Rule := ⟨.technical, "医疗机构医疗临床用血", "执行", "输血技术规范", []⟩
theorem rule_467b73f31d73_29 (e : Evidence) :
    review check_467b73f31d73_29 e = .unmet ↔ gap check_467b73f31d73_29 e :=
  gap_iff check_467b73f31d73_29 e
example : tests check_467b73f31d73_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第三十四条（节选）　排污单位应当遵守总量管理相关规定，
规定要求核对
-/
def check_5065a928fc91_34 : Rule := ⟨.provisions, "排污单位", "遵守", "总量管理相关规定", []⟩
theorem rule_5065a928fc91_34 (e : Evidence) :
    review check_5065a928fc91_34 e = .unmet ↔ gap check_5065a928fc91_34 e :=
  gap_iff check_5065a928fc91_34 e
example : tests check_5065a928fc91_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第五十五条（节选）　建筑工地、堆场、码头、混凝土搅拌站等单位应当遵守本市扬尘控制标准。
标准规范核对
-/
def check_5065a928fc91_55 : Rule := ⟨.technical, "建筑工地、堆场、码头、混凝土搅拌站等单位", "遵守", "本市扬尘控制标准", []⟩
theorem rule_5065a928fc91_55 (e : Evidence) :
    review check_5065a928fc91_55 e = .unmet ↔ gap check_5065a928fc91_55 e :=
  gap_iff check_5065a928fc91_55 e
example : tests check_5065a928fc91_55 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三十二条（节选）　转运设施的设置应当符合环保要求和技术规范，
标准规范核对
-/
def check_247de5fb2342_32 : Rule := ⟨.technical, "转运设施的设置", "符合", "环保要求和技术规范", []⟩
theorem rule_247de5fb2342_32 (e : Evidence) :
    review check_247de5fb2342_32 e = .unmet ↔ gap check_247de5fb2342_32 e :=
  gap_iff check_247de5fb2342_32 e
example : tests check_247de5fb2342_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第六条（节选）　社会信用信息的归集、采集、共享和使用等活动，应当遵循合法、客观、必要的原则，
并列原则核对
-/
def check_a75a1106ebe2_6 : Rule := ⟨.principles, "社会信用信息的归集、采集、共享和使用等活动，", "遵循", "合法", ["客观", "必要"]⟩
theorem rule_a75a1106ebe2_6 (e : Evidence) :
    review check_a75a1106ebe2_6 e = .unmet ↔ gap check_a75a1106ebe2_6 e :=
  gap_iff check_a75a1106ebe2_6 e
example : tests check_a75a1106ebe2_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第四十条（节选）　信用服务机构收集、处理社会信用信息、提供信用产品，应当遵循客观、公正和审慎的原则，
并列原则核对
-/
def check_a75a1106ebe2_40 : Rule := ⟨.principles, "信用服务机构收集、处理社会信用信息、提供信用产品，", "遵循", "客观", ["公正和审慎"]⟩
theorem rule_a75a1106ebe2_40 (e : Evidence) :
    review check_a75a1106ebe2_40 e = .unmet ↔ gap check_a75a1106ebe2_40 e :=
  gap_iff check_a75a1106ebe2_40 e
example : tests check_a75a1106ebe2_40 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第七条（节选）　社区公共文化设施的设计和建设，应当符合实用、安全、科学、美观等要求，
规定要求核对
-/
def check_4634fbdddd88_7 : Rule := ⟨.provisions, "社区公共文化设施的设计和建设，", "符合", "实用、安全、科学、美观等要求", []⟩
theorem rule_4634fbdddd88_7 (e : Evidence) :
    review check_4634fbdddd88_7 e = .unmet ↔ gap check_4634fbdddd88_7 e :=
  gap_iff check_4634fbdddd88_7 e
example : tests check_4634fbdddd88_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第十五条（节选）　本市广播电视、电影、新闻出版、互联网信息服务提供者、文艺团体及相关单位，制作广播电视节目、举办文艺演出、播出、发布电影、电视剧、广播电视节目以及商业广告的，应当遵守国家对有吸毒等违法犯罪行为人员的限制性规定。
规定要求核对
-/
def check_65323869b786_15 : Rule := ⟨.provisions, "本市广播电视、电影、新闻出版、互联网信息服务提供者、文艺团体及相关单位，制作广播电视节目、举办文艺演出、播出、发布电影、电视剧、广播电视节目以及商业广告的，", "遵守", "国家对有吸毒等违法犯罪行为人员的限制性规定", []⟩
theorem rule_65323869b786_15 (e : Evidence) :
    review check_65323869b786_15 e = .unmet ↔ gap check_65323869b786_15 e :=
  gap_iff check_65323869b786_15 e
example : tests check_65323869b786_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第四十三条（节选）　开展科技活动应当遵守法律法规和科技伦理规范，
规定要求核对
-/
def check_c4b09f2502ad_43 : Rule := ⟨.provisions, "开展科技活动", "遵守", "法律法规和科技伦理规范", []⟩
theorem rule_c4b09f2502ad_43 (e : Evidence) :
    review check_c4b09f2502ad_43 e = .unmet ↔ gap check_c4b09f2502ad_43 e :=
  gap_iff check_c4b09f2502ad_43 e
example : tests check_c4b09f2502ad_43 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第八条（节选）　从事粮食生产、收购、储存、运输、加工、销售等活动的生产经营者，应当遵守相关法律、法规、规章的规定，
规定要求核对
-/
def check_184b7bdb6999_8 : Rule := ⟨.provisions, "从事粮食生产、收购、储存、运输、加工、销售等活动的生产经营者，", "遵守", "相关法律、法规、规章的规定", []⟩
theorem rule_184b7bdb6999_8 (e : Evidence) :
    review check_184b7bdb6999_8 e = .unmet ↔ gap check_184b7bdb6999_8 e :=
  gap_iff check_184b7bdb6999_8 e
example : tests check_184b7bdb6999_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三十九条（节选）　征集、收购应当遵循公平、自愿的原则。
并列原则核对
-/
def check_37432314a98e_39 : Rule := ⟨.principles, "征集、收购", "遵循", "公平", ["自愿"]⟩
theorem rule_37432314a98e_39 (e : Evidence) :
    review check_37432314a98e_39 e = .unmet ↔ gap check_37432314a98e_39 e :=
  gap_iff check_37432314a98e_39 e
example : tests check_37432314a98e_39 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第十八条（节选）　绿化工程的设计、施工、监理，应当符合国家和本市有关设计、施工、监理的技术标准和规范，
规定要求核对
-/
def check_56ed3d6c96c9_18 : Rule := ⟨.provisions, "绿化工程的设计、施工、监理，", "符合", "国家和本市有关设计、施工、监理的技术标准和规范", []⟩
theorem rule_56ed3d6c96c9_18 (e : Evidence) :
    review check_56ed3d6c96c9_18 e = .unmet ↔ gap check_56ed3d6c96c9_18 e :=
  gap_iff check_56ed3d6c96c9_18 e
example : tests check_56ed3d6c96c9_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第三十三条（节选）　确需调整已建成的公共绿地内部布局，增设建筑物、构筑物的，应当符合城市规划和有关设计规范要求，
规定要求核对
-/
def check_56ed3d6c96c9_33 : Rule := ⟨.provisions, "确需调整已建成的公共绿地内部布局，增设建筑物、构筑物的，", "符合", "城市规划和有关设计规范要求", []⟩
theorem rule_56ed3d6c96c9_33 (e : Evidence) :
    review check_56ed3d6c96c9_33 e = .unmet ↔ gap check_56ed3d6c96c9_33 e :=
  gap_iff check_56ed3d6c96c9_33 e
example : tests check_56ed3d6c96c9_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db6c95980c74
原文节选
第八条（节选）　市和区教育行政、人力资源社会保障、财政等部门安排使用职业教育经费，应当遵循公开、公平、合理的原则。
并列原则核对
-/
def check_e2b9ecad8a81_8 : Rule := ⟨.principles, "市和区教育行政、人力资源社会保障、财政等部门安排使用职业教育经费，", "遵循", "公开", ["公平", "合理"]⟩
theorem rule_e2b9ecad8a81_8 (e : Evidence) :
    review check_e2b9ecad8a81_8 e = .unmet ↔ gap check_e2b9ecad8a81_8 e :=
  gap_iff check_e2b9ecad8a81_8 e
example : tests check_e2b9ecad8a81_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十三条（节选）　本市航道建设工程项目，建设单位应当遵守国家和本市有关规定，
规定要求核对
-/
def check_3b2b686147cd_13 : Rule := ⟨.provisions, "本市航道建设工程项目，建设单位", "遵守", "国家和本市有关规定", []⟩
theorem rule_3b2b686147cd_13 (e : Evidence) :
    review check_3b2b686147cd_13 e = .unmet ↔ gap check_3b2b686147cd_13 e :=
  gap_iff check_3b2b686147cd_13 e
example : tests check_3b2b686147cd_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第二十五条（节选）　燃油供应单位供应的燃油，以及在管理水域航行、停泊、作业的船舶使用的燃油，应当符合国家和本市规定的质量标准。
标准规范核对
-/
def check_9a97b3fe4cc8_25 : Rule := ⟨.technical, "燃油供应单位供应的燃油，以及在管理水域航行、停泊、作业的船舶使用的燃油，", "符合", "国家和本市规定的质量标准", []⟩
theorem rule_9a97b3fe4cc8_25 (e : Evidence) :
    review check_9a97b3fe4cc8_25 e = .unmet ↔ gap check_9a97b3fe4cc8_25 e :=
  gap_iff check_9a97b3fe4cc8_25 e
example : tests check_9a97b3fe4cc8_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第四条（节选）　本市节水工作应当遵循统筹规划、综合施策、因地制宜、分类指导的原则，
并列原则核对
-/
def check_00e95d6e8d64_4 : Rule := ⟨.principles, "本市节水工作", "遵循", "统筹规划", ["综合施策", "因地制宜", "分类指导"]⟩
theorem rule_00e95d6e8d64_4 (e : Evidence) :
    review check_00e95d6e8d64_4 e = .unmet ↔ gap check_00e95d6e8d64_4 e :=
  gap_iff check_00e95d6e8d64_4 e
example : tests check_00e95d6e8d64_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十六条（节选）　本市建筑工程的建设、设计、施工和监理活动，应当遵守建筑节能标准。
标准规范核对
-/
def check_0ed908e1adff_36 : Rule := ⟨.technical, "本市建筑工程的建设、设计、施工和监理活动，", "遵守", "建筑节能标准", []⟩
theorem rule_0ed908e1adff_36 (e : Evidence) :
    review check_0ed908e1adff_36 e = .unmet ↔ gap check_0ed908e1adff_36 e :=
  gap_iff check_0ed908e1adff_36 e
example : tests check_0ed908e1adff_36 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第五条（节选）　从事计量活动，应当遵循科学规范、诚实信用的原则，
并列原则核对
-/
def check_65e3201e740e_5 : Rule := ⟨.principles, "从事计量活动，", "遵循", "科学规范", ["诚实信用"]⟩
theorem rule_65e3201e740e_5 (e : Evidence) :
    review check_65e3201e740e_5 e = .unmet ↔ gap check_65e3201e740e_5 e :=
  gap_iff check_65e3201e740e_5 e
example : tests check_65e3201e740e_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第二十七条（节选）　向社会出具检测数据的各类检测机构，应当符合设备、人员、制度、环境等方面的国家计量技术规范要求，
规定要求核对
-/
def check_65e3201e740e_27 : Rule := ⟨.provisions, "向社会出具检测数据的各类检测机构，", "符合", "设备、人员、制度、环境等方面的国家计量技术规范要求", []⟩
theorem rule_65e3201e740e_27 (e : Evidence) :
    review check_65e3201e740e_27 e = .unmet ↔ gap check_65e3201e740e_27 e :=
  gap_iff check_65e3201e740e_27 e
example : tests check_65e3201e740e_27 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第十四条（节选）　轨道交通勘察、设计、施工、监理等活动应当符合有关法律、法规和技术标准的规定。
规定要求核对
-/
def check_a0188ff8101d_14 : Rule := ⟨.provisions, "轨道交通勘察、设计、施工、监理等活动", "符合", "有关法律、法规和技术标准的规定", []⟩
theorem rule_a0188ff8101d_14 (e : Evidence) :
    review check_a0188ff8101d_14 e = .unmet ↔ gap check_a0188ff8101d_14 e :=
  gap_iff check_a0188ff8101d_14 e
example : tests check_a0188ff8101d_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十二条（节选）　建设项目的交通设计应当符合国家和本市相关技术标准。
标准规范核对
-/
def check_6554fedcb342_12 : Rule := ⟨.technical, "建设项目的交通设计", "符合", "国家和本市相关技术标准", []⟩
theorem rule_6554fedcb342_12 (e : Evidence) :
    review check_6554fedcb342_12 e = .unmet ↔ gap check_6554fedcb342_12 e :=
  gap_iff check_6554fedcb342_12 e
example : tests check_6554fedcb342_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第四条（节选）　遗体捐献应当遵循自愿、无偿的原则。
并列原则核对
-/
def check_ab8a3b0368e8_4 : Rule := ⟨.principles, "遗体捐献", "遵循", "自愿", ["无偿"]⟩
theorem rule_ab8a3b0368e8_4 (e : Evidence) :
    review check_ab8a3b0368e8_4 e = .unmet ↔ gap check_ab8a3b0368e8_4 e :=
  gap_iff check_ab8a3b0368e8_4 e
example : tests check_ab8a3b0368e8_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第十二条（节选）　铁路建设工程的建设、勘察、设计、施工、监理、检测等单位，应当遵守法律、法规、规章关于建设工程质量和安全管理的规定，
规定要求核对
-/
def check_3e5067337c17_12 : Rule := ⟨.provisions, "铁路建设工程的建设、勘察、设计、施工、监理、检测等单位，", "遵守", "法律、法规、规章关于建设工程质量和安全管理的规定", []⟩
theorem rule_3e5067337c17_12 (e : Evidence) :
    review check_3e5067337c17_12 e = .unmet ↔ gap check_3e5067337c17_12 e :=
  gap_iff check_3e5067337c17_12 e
example : tests check_3e5067337c17_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三条（节选）　城乡建设和管理应当符合防汛安全的总体要求。
规定要求核对
-/
def check_80cb2a349fed_3 : Rule := ⟨.provisions, "城乡建设和管理", "符合", "防汛安全的总体要求", []⟩
theorem rule_80cb2a349fed_3 (e : Evidence) :
    review check_80cb2a349fed_3 e = .unmet ↔ gap check_80cb2a349fed_3 e :=
  gap_iff check_80cb2a349fed_3 e
example : tests check_80cb2a349fed_3 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第十条（节选）　本市编制港口、河道、航道、排水、岸线利用等专项规划，应当符合防汛安全要求。
规定要求核对
-/
def check_80cb2a349fed_10 : Rule := ⟨.provisions, "本市编制港口、河道、航道、排水、岸线利用等专项规划，", "符合", "防汛安全要求", []⟩
theorem rule_80cb2a349fed_10 (e : Evidence) :
    review check_80cb2a349fed_10 e = .unmet ↔ gap check_80cb2a349fed_10 e :=
  gap_iff check_80cb2a349fed_10 e
example : tests check_80cb2a349fed_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十五条（节选）　建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、排（取）水等工程设施，应当符合防汛标准、岸线规划、航运要求和其他技术要求，
标准规范核对
-/
def check_80cb2a349fed_25 : Rule := ⟨.technical, "建设跨河、穿河、穿堤、临河的桥梁、码头、道路、渡口、管道、缆线、排（取）水等工程设施，", "符合", "防汛标准、岸线规划、航运要求和其他技术要求", []⟩
theorem rule_80cb2a349fed_25 (e : Evidence) :
    review check_80cb2a349fed_25 e = .unmet ↔ gap check_80cb2a349fed_25 e :=
  gap_iff check_80cb2a349fed_25 e
example : tests check_80cb2a349fed_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第三条（节选）　非机动车安全管理应当遵循源头管理、防治结合、协同共治、保障安全的原则。
并列原则核对
-/
def check_6ce655c35f24_3 : Rule := ⟨.principles, "非机动车安全管理", "遵循", "源头管理", ["防治结合", "协同共治", "保障安全"]⟩
theorem rule_6ce655c35f24_3 (e : Evidence) :
    review check_6ce655c35f24_3 e = .unmet ↔ gap check_6ce655c35f24_3 e :=
  gap_iff check_6ce655c35f24_3 e
example : tests check_6ce655c35f24_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第十条（节选）　在本市生产、销售的非机动车以及电动自行车的蓄电池、充电器等产品，应当符合有关国家标准。
标准规范核对
-/
def check_6ce655c35f24_10 : Rule := ⟨.technical, "在本市生产、销售的非机动车以及电动自行车的蓄电池、充电器等产品，", "符合", "有关国家标准", []⟩
theorem rule_6ce655c35f24_10 (e : Evidence) :
    review check_6ce655c35f24_10 e = .unmet ↔ gap check_6ce655c35f24_10 e :=
  gap_iff check_6ce655c35f24_10 e
example : tests check_6ce655c35f24_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed0404001
原文节选
第十五条（节选）　评审工作应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_866ab8169fa6_15 : Rule := ⟨.principles, "评审工作", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_866ab8169fa6_15 (e : Evidence) :
    review check_866ab8169fa6_15 e = .unmet ↔ gap check_866ab8169fa6_15 e :=
  gap_iff check_866ab8169fa6_15 e
example : tests check_866ab8169fa6_15 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第二十八条（节选）　预制菜的生产、销售、贮存、运输等环节应当符合法律、法规、规章和食品安全标准的要求。
规定要求核对
-/
def check_aabc3adf7d85_28 : Rule := ⟨.provisions, "预制菜的生产、销售、贮存、运输等环节", "符合", "法律、法规、规章和食品安全标准的要求", []⟩
theorem rule_aabc3adf7d85_28 (e : Evidence) :
    review check_aabc3adf7d85_28 e = .unmet ↔ gap check_aabc3adf7d85_28 e :=
  gap_iff check_aabc3adf7d85_28 e
example : tests check_aabc3adf7d85_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第五十六条（节选）　从事网络交易食品配送的网络食品经营者、网络食品交易第三方平台提供者、物流配送企业应当遵守有关法律、法规对贮存、运输食品以及餐具、饮具、容器和包装材料的要求，
规定要求核对
-/
def check_aabc3adf7d85_56 : Rule := ⟨.provisions, "从事网络交易食品配送的网络食品经营者、网络食品交易第三方平台提供者、物流配送企业", "遵守", "有关法律、法规对贮存、运输食品以及餐具、饮具、容器和包装材料的要求", []⟩
theorem rule_aabc3adf7d85_56 (e : Evidence) :
    review check_aabc3adf7d85_56 e = .unmet ↔ gap check_aabc3adf7d85_56 e :=
  gap_iff check_aabc3adf7d85_56 e
example : tests check_aabc3adf7d85_56 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第六十三条（节选）　食品生产加工小作坊对生产加工的食品进行预包装的，还应当符合食品安全法律、法规、规章和标准对预包装食品标签的要求。
规定要求核对
-/
def check_aabc3adf7d85_63 : Rule := ⟨.provisions, "食品生产加工小作坊对生产加工的食品进行预包装的，还", "符合", "食品安全法律、法规、规章和标准对预包装食品标签的要求", []⟩
theorem rule_aabc3adf7d85_63 (e : Evidence) :
    review check_aabc3adf7d85_63 e = .unmet ↔ gap check_aabc3adf7d85_63 e :=
  gap_iff check_aabc3adf7d85_63 e
example : tests check_aabc3adf7d85_63 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第九条（节选）　饮用水水源保护区和饮用水水源准保护区的划定应当符合有关饮用水水源保护区划分技术规范。
标准规范核对
-/
def check_7cffcf441d6c_9 : Rule := ⟨.technical, "饮用水水源保护区和饮用水水源准保护区的划定", "符合", "有关饮用水水源保护区划分技术规范", []⟩
theorem rule_7cffcf441d6c_9 (e : Evidence) :
    review check_7cffcf441d6c_9 e = .unmet ↔ gap check_7cffcf441d6c_9 e :=
  gap_iff check_7cffcf441d6c_9 e
example : tests check_7cffcf441d6c_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第二十条（节选）　滨水公共空间内的相关建设活动，应当符合国家和本市规定的建设程序、标准和规范。
规定要求核对
-/
def check_4eb9d9312d05_20 : Rule := ⟨.provisions, "滨水公共空间内的相关建设活动，", "符合", "国家和本市规定的建设程序、标准和规范", []⟩
theorem rule_4eb9d9312d05_20 (e : Evidence) :
    review check_4eb9d9312d05_20 e = .unmet ↔ gap check_4eb9d9312d05_20 e :=
  gap_iff check_4eb9d9312d05_20 e
example : tests check_4eb9d9312d05_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第三十三条（节选）　滨水公共空间内设置的户外广告、户外招牌等设施，应当符合户外广告设施设置规划、滨水公共空间户外招牌设置导则以及相关技术规范的要求，
规定要求核对
-/
def check_4eb9d9312d05_33 : Rule := ⟨.provisions, "滨水公共空间内设置的户外广告、户外招牌等设施，", "符合", "户外广告设施设置规划、滨水公共空间户外招牌设置导则以及相关技术规范的要求", []⟩
theorem rule_4eb9d9312d05_33 (e : Evidence) :
    review check_4eb9d9312d05_33 e = .unmet ↔ gap check_4eb9d9312d05_33 e :=
  gap_iff check_4eb9d9312d05_33 e
example : tests check_4eb9d9312d05_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第三十七条（节选）　滨水公共空间水域应当符合水域市容环境卫生管理的要求，
规定要求核对
-/
def check_4eb9d9312d05_37 : Rule := ⟨.provisions, "滨水公共空间水域", "符合", "水域市容环境卫生管理的要求", []⟩
theorem rule_4eb9d9312d05_37 (e : Evidence) :
    review check_4eb9d9312d05_37 e = .unmet ↔ gap check_4eb9d9312d05_37 e :=
  gap_iff check_4eb9d9312d05_37 e
example : tests check_4eb9d9312d05_37 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第四条（节选）　上海港口管理应当遵循一港一政、科学规划、统一管理、规范服务的原则。
并列原则核对
-/
def check_f3a39d0f87f2_4 : Rule := ⟨.principles, "上海港口管理", "遵循", "一港一政", ["科学规划", "统一管理", "规范服务"]⟩
theorem rule_f3a39d0f87f2_4 (e : Evidence) :
    review check_f3a39d0f87f2_4 e = .unmet ↔ gap check_f3a39d0f87f2_4 e :=
  gap_iff check_f3a39d0f87f2_4 e
example : tests check_f3a39d0f87f2_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第五条（节选）　港口设施建设应当符合上海港口总体规划和港区控制性详细规划。
规划方案核对
-/
def check_f3a39d0f87f2_5 : Rule := ⟨.planning, "港口设施建设", "符合", "上海港口总体规划和港区控制性详细规划", []⟩
theorem rule_f3a39d0f87f2_5 (e : Evidence) :
    review check_f3a39d0f87f2_5 e = .unmet ↔ gap check_f3a39d0f87f2_5 e :=
  gap_iff check_f3a39d0f87f2_5 e
example : tests check_f3a39d0f87f2_5 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十二条（节选）　编制港口设施建设项目勘察、设计文件，应当符合国家、行业和本市有关港口设施建设标准的要求。
规定要求核对
-/
def check_f3a39d0f87f2_12 : Rule := ⟨.provisions, "编制港口设施建设项目勘察、设计文件，", "符合", "国家、行业和本市有关港口设施建设标准的要求", []⟩
theorem rule_f3a39d0f87f2_12 (e : Evidence) :
    review check_f3a39d0f87f2_12 e = .unmet ↔ gap check_f3a39d0f87f2_12 e :=
  gap_iff check_f3a39d0f87f2_12 e
example : tests check_f3a39d0f87f2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十八条（节选）　港口行政管理部门实施港口经营许可，应当遵循公开、公平、公正的原则。
并列原则核对
-/
def check_f3a39d0f87f2_18 : Rule := ⟨.principles, "港口行政管理部门实施港口经营许可，", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_f3a39d0f87f2_18 (e : Evidence) :
    review check_f3a39d0f87f2_18 e = .unmet ↔ gap check_f3a39d0f87f2_18 e :=
  gap_iff check_f3a39d0f87f2_18 e
example : tests check_f3a39d0f87f2_18 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第十九条（节选）　港口经营人从事经营活动，应当遵守法律、法规和国务院交通主管部门制定的有关港口作业规则以及市港口行政管理部门制定的有关规范。
规定要求核对
-/
def check_f3a39d0f87f2_19 : Rule := ⟨.provisions, "港口经营人从事经营活动，", "遵守", "法律、法规和国务院交通主管部门制定的有关港口作业规则以及市港口行政管理部门制定的有关规范", []⟩
theorem rule_f3a39d0f87f2_19 (e : Evidence) :
    review check_f3a39d0f87f2_19 e = .unmet ↔ gap check_f3a39d0f87f2_19 e :=
  gap_iff check_f3a39d0f87f2_19 e
example : tests check_f3a39d0f87f2_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三十五条（节选）　港区道路交通信号灯、交通标志、交通标线应当符合道路交通安全、畅通的要求和国家标准，
标准规范核对
-/
def check_f3a39d0f87f2_35 : Rule := ⟨.technical, "港区道路交通信号灯、交通标志、交通标线", "符合", "道路交通安全、畅通的要求和国家标准", []⟩
theorem rule_f3a39d0f87f2_35 (e : Evidence) :
    review check_f3a39d0f87f2_35 e = .unmet ↔ gap check_f3a39d0f87f2_35 e :=
  gap_iff check_f3a39d0f87f2_35 e
example : tests check_f3a39d0f87f2_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
