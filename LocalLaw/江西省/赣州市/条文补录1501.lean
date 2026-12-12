import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第二十七条（节选）　鼓励村（居）民委员会成员参与赣南客家围屋的业余巡查工作。
鼓励事项
-/
def check_c6344acd3aa4_27 : Rule := ⟨.encourage, "", none, "村（居）民委员会成员参与赣南客家围屋的业余巡查工作"⟩
theorem rule_c6344acd3aa4_27 (e : Evidence) (c : Claim) :
    review check_c6344acd3aa4_27 e c = .matchesText ↔ applies check_c6344acd3aa4_27 e c :=
  matches_iff check_c6344acd3aa4_27 e c
example : tests check_c6344acd3aa4_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第三十七条（节选）　鼓励依法设立赣南客家围屋保护社会基金。
鼓励事项
-/
def check_c6344acd3aa4_37 : Rule := ⟨.encourage, "", none, "依法设立赣南客家围屋保护社会基金"⟩
theorem rule_c6344acd3aa4_37 (e : Evidence) (c : Claim) :
    review check_c6344acd3aa4_37 e c = .matchesText ↔ applies check_c6344acd3aa4_37 e c :=
  matches_iff check_c6344acd3aa4_37 e c
example : tests check_c6344acd3aa4_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第十条（节选）　鼓励按照生态建园技术规程开发脐橙果园。
鼓励事项
-/
def check_b5b0f644db03_10 : Rule := ⟨.encourage, "", none, "按照生态建园技术规程开发脐橙果园"⟩
theorem rule_b5b0f644db03_10 (e : Evidence) (c : Claim) :
    review check_b5b0f644db03_10 e c = .matchesText ↔ applies check_b5b0f644db03_10 e c :=
  matches_iff check_b5b0f644db03_10 e c
example : tests check_b5b0f644db03_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣南脐橙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13c573ad0bfb
原文节选
第三十四条（节选）　鼓励商业保险机构开发赣南脐橙产业发展的保险产品和服务。
鼓励事项
-/
def check_b5b0f644db03_34 : Rule := ⟨.encourage, "", none, "商业保险机构开发赣南脐橙产业发展的保险产品和服务"⟩
theorem rule_b5b0f644db03_34 (e : Evidence) (c : Claim) :
    review check_b5b0f644db03_34 e c = .matchesText ↔ applies check_b5b0f644db03_34 e c :=
  matches_iff check_b5b0f644db03_34 e c
example : tests check_b5b0f644db03_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第六条（节选）　鼓励农村村民理事会对农村住房建设进行自治管理。
鼓励事项
-/
def check_714b3f54f059_6 : Rule := ⟨.encourage, "", none, "农村村民理事会对农村住房建设进行自治管理"⟩
theorem rule_714b3f54f059_6 (e : Evidence) (c : Claim) :
    review check_714b3f54f059_6 e c = .matchesText ↔ applies check_714b3f54f059_6 e c :=
  matches_iff check_714b3f54f059_6 e c
example : tests check_714b3f54f059_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第十七条（节选）　鼓励电动自行车、残疾人机动轮椅车、不符合国家标准的电动自行车所有人投保第三者责任险、人身意外伤害险和财产损失险。
鼓励事项
-/
def check_ea365291c51e_17 : Rule := ⟨.encourage, "", none, "电动自行车、残疾人机动轮椅车、不符合国家标准的电动自行车所有人投保第三者责任险、人身意外伤害险和财产损失险"⟩
theorem rule_ea365291c51e_17 (e : Evidence) (c : Claim) :
    review check_ea365291c51e_17 e c = .matchesText ↔ applies check_ea365291c51e_17 e c :=
  matches_iff check_ea365291c51e_17 e c
example : tests check_ea365291c51e_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b29a737f0d
原文节选
第三十三条（节选）　鼓励机关、企业事业单位、社会团体和其他组织对其模范遵守文明行为规范的工作人员或者会员进行表彰。
鼓励事项
-/
def check_f0eecf66679a_33 : Rule := ⟨.encourage, "", none, "机关、企业事业单位、社会团体和其他组织对其模范遵守文明行为规范的工作人员或者会员进行表彰"⟩
theorem rule_f0eecf66679a_33 (e : Evidence) (c : Claim) :
    review check_f0eecf66679a_33 e c = .matchesText ↔ applies check_f0eecf66679a_33 e c :=
  matches_iff check_f0eecf66679a_33 e c
example : tests check_f0eecf66679a_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a38315d914e2f
原文节选
第十一条（节选）　鼓励行业协会、商会、志愿者协会等社会组织选择具有行业特色、纪念意义的时间集中开展献血活动。
鼓励事项
-/
def check_393ad164f86e_11 : Rule := ⟨.encourage, "", none, "行业协会、商会、志愿者协会等社会组织选择具有行业特色、纪念意义的时间集中开展献血活动"⟩
theorem rule_393ad164f86e_11 (e : Evidence) (c : Claim) :
    review check_393ad164f86e_11 e c = .matchesText ↔ applies check_393ad164f86e_11 e c :=
  matches_iff check_393ad164f86e_11 e c
example : tests check_393ad164f86e_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第四条（节选）　鼓励企业和社会资本加大科技创新投入。
鼓励事项
-/
def check_ebc53005dcdc_4 : Rule := ⟨.encourage, "", none, "企业和社会资本加大科技创新投入"⟩
theorem rule_ebc53005dcdc_4 (e : Evidence) (c : Claim) :
    review check_ebc53005dcdc_4 e c = .matchesText ↔ applies check_ebc53005dcdc_4 e c :=
  matches_iff check_ebc53005dcdc_4 e c
example : tests check_ebc53005dcdc_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第八条（节选）　鼓励重大科技创新平台建立首席科学家制度。
鼓励事项
-/
def check_ebc53005dcdc_8 : Rule := ⟨.encourage, "", none, "重大科技创新平台建立首席科学家制度"⟩
theorem rule_ebc53005dcdc_8 (e : Evidence) (c : Claim) :
    review check_ebc53005dcdc_8 e c = .matchesText ↔ applies check_ebc53005dcdc_8 e c :=
  matches_iff check_ebc53005dcdc_8 e c
example : tests check_ebc53005dcdc_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第九条（节选）　支持企业、科研机构、高等学校等设立投资主体多元化、运行市场化、管理现代化的新型研发机构。
支持事项
-/
def check_ebc53005dcdc_9 : Rule := ⟨.support, "", none, "企业、科研机构、高等学校等设立投资主体多元化、运行市场化、管理现代化的新型研发机构"⟩
theorem rule_ebc53005dcdc_9 (e : Evidence) (c : Claim) :
    review check_ebc53005dcdc_9 e c = .matchesText ↔ applies check_ebc53005dcdc_9 e c :=
  matches_iff check_ebc53005dcdc_9 e c
example : tests check_ebc53005dcdc_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第十四条（节选）　支持线上+线下赣州科技成果转化中心建设。
支持事项
-/
def check_ebc53005dcdc_14 : Rule := ⟨.support, "", none, "线上+线下赣州科技成果转化中心建设"⟩
theorem rule_ebc53005dcdc_14 (e : Evidence) (c : Claim) :
    review check_ebc53005dcdc_14 e c = .matchesText ↔ applies check_ebc53005dcdc_14 e c :=
  matches_iff check_ebc53005dcdc_14 e c
example : tests check_ebc53005dcdc_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十条（节选）　支持市外知名企业、科研机构、高等学校、医疗卫生机构等在本市建立科创飞地；
支持事项
-/
def check_ebc53005dcdc_20 : Rule := ⟨.support, "", none, "市外知名企业、科研机构、高等学校、医疗卫生机构等在本市建立科创飞地"⟩
theorem rule_ebc53005dcdc_20 (e : Evidence) (c : Claim) :
    review check_ebc53005dcdc_20 e c = .matchesText ↔ applies check_ebc53005dcdc_20 e c :=
  matches_iff check_ebc53005dcdc_20 e c
example : tests check_ebc53005dcdc_20 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《赣州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2e3e016e3b20
原文节选
第二十四条（节选）　支持开展学术交流、创新合作、产业论坛等科技交流活动。
支持事项
-/
def check_ebc53005dcdc_24 : Rule := ⟨.support, "", none, "开展学术交流、创新合作、产业论坛等科技交流活动"⟩
theorem rule_ebc53005dcdc_24 (e : Evidence) (c : Claim) :
    review check_ebc53005dcdc_24 e c = .matchesText ↔ applies check_ebc53005dcdc_24 e c :=
  matches_iff check_ebc53005dcdc_24 e c
example : tests check_ebc53005dcdc_24 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
