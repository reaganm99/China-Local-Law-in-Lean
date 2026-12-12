import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第六条（节选）　体育设施规划和建设，应当坚持统筹安排、合理布局、功能完善、类型多样的原则，
并列原则核对
-/
def check_b331c9de7f92_6 : Rule := ⟨.principles, "体育设施规划和建设，", "坚持", "统筹安排", ["合理布局", "功能完善", "类型多样"]⟩
theorem rule_b331c9de7f92_6 (e : Evidence) :
    review check_b331c9de7f92_6 e = .unmet ↔ gap check_b331c9de7f92_6 e :=
  gap_iff check_b331c9de7f92_6 e
example : tests check_b331c9de7f92_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第八条（节选）　公共体育设施的设计、施工、安装以及相关器材，应当符合国家有关标准。
标准规范核对
-/
def check_b331c9de7f92_8 : Rule := ⟨.technical, "公共体育设施的设计、施工、安装以及相关器材，", "符合", "国家有关标准", []⟩
theorem rule_b331c9de7f92_8 (e : Evidence) :
    review check_b331c9de7f92_8 e = .unmet ↔ gap check_b331c9de7f92_8 e :=
  gap_iff check_b331c9de7f92_8 e
example : tests check_b331c9de7f92_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第十一条（节选）　农村卫生厕所、垃圾和污水处理等农村环境卫生基础设施应当符合国家和省的强制性技术规范和标准。
标准规范核对
-/
def check_d2161f2e7789_11 : Rule := ⟨.technical, "农村卫生厕所、垃圾和污水处理等农村环境卫生基础设施", "符合", "国家和省的强制性技术规范和标准", []⟩
theorem rule_d2161f2e7789_11 (e : Evidence) :
    review check_d2161f2e7789_11 e = .unmet ↔ gap check_d2161f2e7789_11 e :=
  gap_iff check_d2161f2e7789_11 e
example : tests check_d2161f2e7789_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第十六条（节选）　农村生活垃圾治理应当坚持减量化、资源化、无害化的原则。
并列原则核对
-/
def check_d2161f2e7789_16 : Rule := ⟨.principles, "农村生活垃圾治理", "坚持", "减量化", ["资源化", "无害化"]⟩
theorem rule_d2161f2e7789_16 (e : Evidence) :
    review check_d2161f2e7789_16 e = .unmet ↔ gap check_d2161f2e7789_16 e :=
  gap_iff check_d2161f2e7789_16 e
example : tests check_d2161f2e7789_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第十二条（节选）　农村自建房屋宅基地的申请审批应当符合国家、省制定的农村宅基地审批管理规定。
规定要求核对
-/
def check_78ea5423b7fe_12 : Rule := ⟨.provisions, "农村自建房屋宅基地的申请审批", "符合", "国家、省制定的农村宅基地审批管理规定", []⟩
theorem rule_78ea5423b7fe_12 (e : Evidence) :
    review check_78ea5423b7fe_12 e = .unmet ↔ gap check_78ea5423b7fe_12 e :=
  gap_iff check_78ea5423b7fe_12 e
example : tests check_78ea5423b7fe_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第十四条（节选）　农村自建房屋的建筑位置、面积、层数、层高等应当符合规划要求。
规划方案核对
-/
def check_78ea5423b7fe_14 : Rule := ⟨.planning, "农村自建房屋的建筑位置、面积、层数、层高等", "符合", "规划要求", []⟩
theorem rule_78ea5423b7fe_14 (e : Evidence) :
    review check_78ea5423b7fe_14 e = .unmet ↔ gap check_78ea5423b7fe_14 e :=
  gap_iff check_78ea5423b7fe_14 e
example : tests check_78ea5423b7fe_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第十一条（节选）　国家湿地公园内的建设项目，应当遵守国家湿地公园规划要求，
规划方案核对
-/
def check_0cf21354c052_11 : Rule := ⟨.planning, "国家湿地公园内的建设项目，", "遵守", "国家湿地公园规划要求", []⟩
theorem rule_0cf21354c052_11 (e : Evidence) :
    review check_0cf21354c052_11 e = .unmet ↔ gap check_0cf21354c052_11 e :=
  gap_iff check_0cf21354c052_11 e
example : tests check_0cf21354c052_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第二十三条（节选）　工业炉窑应当符合国家、省、市规定的排放标准要求，
规定要求核对
-/
def check_d442be7e0010_23 : Rule := ⟨.provisions, "工业炉窑", "符合", "国家、省、市规定的排放标准要求", []⟩
theorem rule_d442be7e0010_23 (e : Evidence) :
    review check_d442be7e0010_23 e = .unmet ↔ gap check_d442be7e0010_23 e :=
  gap_iff check_d442be7e0010_23 e
example : tests check_d442be7e0010_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市建筑工程施工扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932
原文节选
第八条（节选）　建筑工程施工扬尘污染防治，应当符合《防治城市扬尘污染技术规范》《建设工程施工现场环境与卫生标准》等国家、行业和地方标准。
标准规范核对
-/
def check_d3f127b8f70e_8 : Rule := ⟨.technical, "建筑工程施工扬尘污染防治，", "符合", "《防治城市扬尘污染技术规范》《建设工程施工现场环境与卫生标准》等国家、行业和地方标准", []⟩
theorem rule_d3f127b8f70e_8 (e : Evidence) :
    review check_d3f127b8f70e_8 e = .unmet ↔ gap check_d3f127b8f70e_8 e :=
  gap_iff check_d3f127b8f70e_8 e
example : tests check_d3f127b8f70e_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十条（节选）　县（市、区）的旅游资源保护和开发专项规划，应当符合市旅游发展规划以及旅游资源保护和开发专项规划。
规划方案核对
-/
def check_02a3183be6c9_10 : Rule := ⟨.planning, "县（市、区）的旅游资源保护和开发专项规划，", "符合", "市旅游发展规划以及旅游资源保护和开发专项规划", []⟩
theorem rule_02a3183be6c9_10 (e : Evidence) :
    review check_02a3183be6c9_10 e = .unmet ↔ gap check_02a3183be6c9_10 e :=
  gap_iff check_02a3183be6c9_10 e
example : tests check_02a3183be6c9_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十七条（节选）　开发利用旅游资源应当符合旅游发展规划、旅游资源保护和开发专项规划，
规划方案核对
-/
def check_02a3183be6c9_17 : Rule := ⟨.planning, "开发利用旅游资源", "符合", "旅游发展规划、旅游资源保护和开发专项规划", []⟩
theorem rule_02a3183be6c9_17 (e : Evidence) :
    review check_02a3183be6c9_17 e = .unmet ↔ gap check_02a3183be6c9_17 e :=
  gap_iff check_02a3183be6c9_17 e
example : tests check_02a3183be6c9_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十一条（节选）　出让旅游资源经营权，应当遵循公开、公平、公正的原则，
并列原则核对
-/
def check_02a3183be6c9_21 : Rule := ⟨.principles, "出让旅游资源经营权，", "遵循", "公开", ["公平", "公正"]⟩
theorem rule_02a3183be6c9_21 (e : Evidence) :
    review check_02a3183be6c9_21 e = .unmet ↔ gap check_02a3183be6c9_21 e :=
  gap_iff check_02a3183be6c9_21 e
example : tests check_02a3183be6c9_21 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第二十四条（节选）　旅游景区（点）的开放，应当符合法律法规的规定和相关标准，
标准规范核对
-/
def check_02a3183be6c9_24 : Rule := ⟨.technical, "旅游景区（点）的开放，", "符合", "法律法规的规定和相关标准", []⟩
theorem rule_02a3183be6c9_24 (e : Evidence) :
    review check_02a3183be6c9_24 e = .unmet ↔ gap check_02a3183be6c9_24 e :=
  gap_iff check_02a3183be6c9_24 e
example : tests check_02a3183be6c9_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第十六条（节选）　红色文化资源的修缮，应当遵循不改变遗址原状、最小干预的原则，
并列原则核对
-/
def check_91d93685b12e_16 : Rule := ⟨.principles, "红色文化资源的修缮，", "遵循", "不改变遗址原状", ["最小干预"]⟩
theorem rule_91d93685b12e_16 (e : Evidence) :
    review check_91d93685b12e_16 e = .unmet ↔ gap check_91d93685b12e_16 e :=
  gap_iff check_91d93685b12e_16 e
example : tests check_91d93685b12e_16 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第三条（节选）　饮用水水源保护应当坚持科学规划、保护优先、防治结合、确保安全的原则。
并列原则核对
-/
def check_95c4083e6d74_3 : Rule := ⟨.principles, "饮用水水源保护", "坚持", "科学规划", ["保护优先", "防治结合", "确保安全"]⟩
theorem rule_95c4083e6d74_3 (e : Evidence) :
    review check_95c4083e6d74_3 e = .unmet ↔ gap check_95c4083e6d74_3 e :=
  gap_iff check_95c4083e6d74_3 e
example : tests check_95c4083e6d74_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
