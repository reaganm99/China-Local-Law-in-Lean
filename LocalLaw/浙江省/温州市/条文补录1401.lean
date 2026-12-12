import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第十一条（节选）　编制养老服务设施布局专项规划，应当遵循国土空间总体规划，
规划方案核对
-/
def check_bbae76bc49ab_11 : Rule := ⟨.planning, "编制养老服务设施布局专项规划，", "遵循", "国土空间总体规划", []⟩
theorem rule_bbae76bc49ab_11 (e : Evidence) :
    review check_bbae76bc49ab_11 e = .unmet ↔ gap check_bbae76bc49ab_11 e :=
  gap_iff check_bbae76bc49ab_11 e
example : tests check_bbae76bc49ab_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第十三条（节选）　居家养老服务用房应当符合消防安全要求，
规定要求核对
-/
def check_bbae76bc49ab_13 : Rule := ⟨.provisions, "居家养老服务用房", "符合", "消防安全要求", []⟩
theorem rule_bbae76bc49ab_13 (e : Evidence) :
    review check_bbae76bc49ab_13 e = .unmet ↔ gap check_bbae76bc49ab_13 e :=
  gap_iff check_bbae76bc49ab_13 e
example : tests check_bbae76bc49ab_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第十六条（节选）　建筑物临街外墙安装空调外机应当符合安全要求和城市容貌标准，
标准规范核对
-/
def check_82ed56df4de1_16 : Rule := ⟨.technical, "建筑物临街外墙安装空调外机", "符合", "安全要求和城市容貌标准", []⟩
theorem rule_82ed56df4de1_16 (e : Evidence) :
    review check_82ed56df4de1_16 e = .unmet ↔ gap check_82ed56df4de1_16 e :=
  gap_iff check_82ed56df4de1_16 e
example : tests check_82ed56df4de1_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f3213b821307
原文节选
第三十三条（节选）　设置城镇景观照明设施应当符合相关规划要求和设置规范，
规定要求核对
-/
def check_dc034aa30139_33 : Rule := ⟨.provisions, "设置城镇景观照明设施", "符合", "相关规划要求和设置规范", []⟩
theorem rule_dc034aa30139_33 (e : Evidence) :
    review check_dc034aa30139_33 e = .unmet ↔ gap check_dc034aa30139_33 e :=
  gap_iff check_dc034aa30139_33 e
example : tests check_dc034aa30139_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第十条（节选）　保护、开发、利用楠溪江生态环境资源，应当符合国土空间规划、楠溪江风景名胜区规划和有关法律、法规要求，
规定要求核对
-/
def check_081b90d7483a_10 : Rule := ⟨.provisions, "保护、开发、利用楠溪江生态环境资源，", "符合", "国土空间规划、楠溪江风景名胜区规划和有关法律、法规要求", []⟩
theorem rule_081b90d7483a_10 (e : Evidence) :
    review check_081b90d7483a_10 e = .unmet ↔ gap check_081b90d7483a_10 e :=
  gap_iff check_081b90d7483a_10 e
example : tests check_081b90d7483a_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第二十条（节选）　楠溪江保护范围内建设项目应当符合规划要求。
规划方案核对
-/
def check_081b90d7483a_20 : Rule := ⟨.planning, "楠溪江保护范围内建设项目", "符合", "规划要求", []⟩
theorem rule_081b90d7483a_20 (e : Evidence) :
    review check_081b90d7483a_20 e = .unmet ↔ gap check_081b90d7483a_20 e :=
  gap_iff check_081b90d7483a_20 e
example : tests check_081b90d7483a_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市泰顺廊桥保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f7a622b94331
原文节选
第十四条（节选）　泰顺廊桥的保养、修缮、迁移和重建应当符合国家、省的有关规定；
规定要求核对
-/
def check_b8aa228f2dde_14 : Rule := ⟨.provisions, "泰顺廊桥的保养、修缮、迁移和重建", "符合", "国家、省的有关规定", []⟩
theorem rule_b8aa228f2dde_14 (e : Evidence) :
    review check_b8aa228f2dde_14 e = .unmet ↔ gap check_b8aa228f2dde_14 e :=
  gap_iff check_b8aa228f2dde_14 e
example : tests check_b8aa228f2dde_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcde6768f3a0f
原文节选
第五十条（节选）　相关改造应当符合法律、法规规定和技术规范要求。
规定要求核对
-/
def check_a02c5e47175c_50 : Rule := ⟨.provisions, "相关改造", "符合", "法律、法规规定和技术规范要求", []⟩
theorem rule_a02c5e47175c_50 (e : Evidence) :
    review check_a02c5e47175c_50 e = .unmet ↔ gap check_a02c5e47175c_50 e :=
  gap_iff check_a02c5e47175c_50 e
example : tests check_a02c5e47175c_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第三条（节选）　瓯柑保护发展应当遵循政府引导、绿色发展、品牌引领、分级保护、行业自律的原则，
并列原则核对
-/
def check_0c1985eb45d7_3 : Rule := ⟨.principles, "瓯柑保护发展", "遵循", "政府引导", ["绿色发展", "品牌引领", "分级保护", "行业自律"]⟩
theorem rule_0c1985eb45d7_3 (e : Evidence) :
    review check_0c1985eb45d7_3 e = .unmet ↔ gap check_0c1985eb45d7_3 e :=
  gap_iff check_0c1985eb45d7_3 e
example : tests check_0c1985eb45d7_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第六条（节选）　生态环境服务机构及其从业人员提供生态环境服务，应当遵循独立、客观、公正、诚信的原则，
并列原则核对
-/
def check_ab14418ded0d_6 : Rule := ⟨.principles, "生态环境服务机构及其从业人员提供生态环境服务，", "遵循", "独立", ["客观", "公正", "诚信"]⟩
theorem rule_ab14418ded0d_6 (e : Evidence) :
    review check_ab14418ded0d_6 e = .unmet ↔ gap check_ab14418ded0d_6 e :=
  gap_iff check_ab14418ded0d_6 e
example : tests check_ab14418ded0d_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第十七条（节选）　专家应当遵守相关法律、法规、标准和技术规范等规定，
规定要求核对
-/
def check_ab14418ded0d_17 : Rule := ⟨.provisions, "专家", "遵守", "相关法律、法规、标准和技术规范等规定", []⟩
theorem rule_ab14418ded0d_17 (e : Evidence) :
    review check_ab14418ded0d_17 e = .unmet ↔ gap check_ab14418ded0d_17 e :=
  gap_iff check_ab14418ded0d_17 e
example : tests check_ab14418ded0d_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第三条（节选）　轨道交通应当遵循科学规划、持续发展、安全有序、规范服务、区域协同的原则。
并列原则核对
-/
def check_c206b574bfef_3 : Rule := ⟨.principles, "轨道交通", "遵循", "科学规划", ["持续发展", "安全有序", "规范服务", "区域协同"]⟩
theorem rule_c206b574bfef_3 (e : Evidence) :
    review check_c206b574bfef_3 e = .unmet ↔ gap check_c206b574bfef_3 e :=
  gap_iff check_c206b574bfef_3 e
example : tests check_c206b574bfef_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《温州市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f36a9bb212ce7
原文节选
第十七条（节选）　综合开发应当符合国家、省市的有关规定，
规定要求核对
-/
def check_c206b574bfef_17 : Rule := ⟨.provisions, "综合开发", "符合", "国家、省市的有关规定", []⟩
theorem rule_c206b574bfef_17 (e : Evidence) :
    review check_c206b574bfef_17 e = .unmet ↔ gap check_c206b574bfef_17 e :=
  gap_iff check_c206b574bfef_17 e
example : tests check_c206b574bfef_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
