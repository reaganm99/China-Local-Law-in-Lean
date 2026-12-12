import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《庆阳市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904
原文节选
第三十二条（节选）　市、县（区）农业农村主管部门应当建立健全宅基地分配、使用、流转、违法用地查处等管理制度，完善宅基地用地标准，指导宅基地合理布局、闲置宅基地和闲置农房利用；
并列三项任务
-/
def check_f78c0f63a0fc_32 : Rule := ⟨"市、县（区）农业农村主管部门", "建立健全宅基地分配、使用、流转、违法用地查处等管理制度", "完善宅基地用地标准", ["指导宅基地合理布局、闲置宅基地和闲置农房利用"]⟩
theorem rule_f78c0f63a0fc_32 (x : Record) :
    review check_f78c0f63a0fc_32 x = .missing ↔ gap check_f78c0f63a0fc_32 x :=
  missing_iff check_f78c0f63a0fc_32 x
example : tests check_f78c0f63a0fc_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第二十二条（节选）　市、县（区）人民政府应当建立健全燃气应急储备制度，组织编制燃气应急保供预案，采取综合措施提高燃气应急保障能力。
并列三项任务
-/
def check_a9765f70e928_22 : Rule := ⟨"市、县（区）人民政府", "建立健全燃气应急储备制度", "组织编制燃气应急保供预案", ["采取综合措施提高燃气应急保障能力"]⟩
theorem rule_a9765f70e928_22 (x : Record) :
    review check_a9765f70e928_22 x = .missing ↔ gap check_a9765f70e928_22 x :=
  missing_iff check_a9765f70e928_22 x
example : tests check_a9765f70e928_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《庆阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
原文节选
第四十五条（节选）　燃气经营者应当制定本单位燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，并定期组织演练。
并列三项任务
-/
def check_a9765f70e928_45 : Rule := ⟨"燃气经营者", "制定本单位燃气安全事故应急预案", "配备应急人员和必要的应急装备、器材", ["并定期组织演练"]⟩
theorem rule_a9765f70e928_45 (x : Record) :
    review check_a9765f70e928_45 x = .missing ↔ gap check_a9765f70e928_45 x :=
  missing_iff check_a9765f70e928_45 x
example : tests check_a9765f70e928_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十三条（节选）　市、县（区）人民政府应当推进海绵城市建设，提高雨水资源化利用水平。
并列两项任务
-/
def check_56798317ad8d_23 : Rule := ⟨"市、县（区）人民政府", "推进海绵城市建设", "提高雨水资源化利用水平", []⟩
theorem rule_56798317ad8d_23 (x : Record) :
    review check_56798317ad8d_23 x = .missing ↔ gap check_56798317ad8d_23 x :=
  missing_iff check_56798317ad8d_23 x
example : tests check_56798317ad8d_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强对在董志塬特殊地形地貌、气候环境、生态特点、生产生活、人文历史发展中形成的独特文化成果、文化遗存、文化传统和自然遗产的保护传承弘扬，推动董志塬文化创造性转化和创新性发展。
并列两项任务
-/
def check_56798317ad8d_26 : Rule := ⟨"市、县（区）人民政府", "加强对在董志塬特殊地形地貌、气候环境、生态特点、生产生活、人文历史发展中形成的独特文化成果、文化遗存、文化传统和自然遗产的保护传承弘扬", "推动董志塬文化创造性转化和创新性发展", []⟩
theorem rule_56798317ad8d_26 (x : Record) :
    review check_56798317ad8d_26 x = .missing ↔ gap check_56798317ad8d_26 x :=
  missing_iff check_56798317ad8d_26 x
example : tests check_56798317ad8d_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第三十一条（节选）　市、县（区）人民政府应当加强董志塬区域内非物质文化遗产保护传承利用，推进香包绣制、剪纸、陇东民歌、陇剧、唢呐艺术、窑洞营造技艺等保护传承，促进传统音乐、体育、美术、舞蹈、戏剧、医药和民俗等融入现代生活。
并列三项任务
-/
def check_56798317ad8d_31 : Rule := ⟨"市、县（区）人民政府", "加强董志塬区域内非物质文化遗产保护传承利用", "推进香包绣制、剪纸、陇东民歌、陇剧、唢呐艺术、窑洞营造技艺等保护传承", ["促进传统音乐、体育、美术、舞蹈、戏剧、医药和民俗等融入现代生活"]⟩
theorem rule_56798317ad8d_31 (x : Record) :
    review check_56798317ad8d_31 x = .missing ↔ gap check_56798317ad8d_31 x :=
  missing_iff check_56798317ad8d_31 x
example : tests check_56798317ad8d_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第三十二条（节选）　市、县（区）人民政府应当加强董志塬文化数字化、旅游场景化建设，运用数字化采集、处理、存储等技术对董志塬文化进行保护，推动文化产品和服务的数字化体验。
并列三项任务
-/
def check_56798317ad8d_32 : Rule := ⟨"市、县（区）人民政府", "加强董志塬文化数字化、旅游场景化建设", "运用数字化采集、处理、存储等技术对董志塬文化进行保护", ["推动文化产品和服务的数字化体验"]⟩
theorem rule_56798317ad8d_32 (x : Record) :
    review check_56798317ad8d_32 x = .missing ↔ gap check_56798317ad8d_32 x :=
  missing_iff check_56798317ad8d_32 x
example : tests check_56798317ad8d_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《庆阳市董志塬保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838
原文节选
第三十四条（节选）　市、县（区）人民代表大会常务委员会与人民检察院应当建立董志塬保护人大代表建议与公益诉讼检察建议双向衔接转化机制，维护国家利益和社会公共利益。
并列两项任务
-/
def check_56798317ad8d_34 : Rule := ⟨"市、县（区）人民代表大会常务委员会与人民检察院", "建立董志塬保护人大代表建议与公益诉讼检察建议双向衔接转化机制", "维护国家利益和社会公共利益", []⟩
theorem rule_56798317ad8d_34 (x : Record) :
    review check_56798317ad8d_34 x = .missing ↔ gap check_56798317ad8d_34 x :=
  missing_iff check_56798317ad8d_34 x
example : tests check_56798317ad8d_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
