import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第三十五条（节选）　省政务服务管理部门会同有关部门开展全省政务服务效能监督和考核评价，
会同机构与办理环节
-/
def check_dbcf27b4b922_35 : Rule :=
  ⟨"省政务服务管理部门", "有关部门", "开展全省政务服务效能监督和考核评价", false⟩
theorem rule_dbcf27b4b922_35 (e : Evidence) :
    review check_dbcf27b4b922_35 e = .matched ↔ confirmed check_dbcf27b4b922_35 e :=
  matched_iff check_dbcf27b4b922_35 e
example : tests check_dbcf27b4b922_35 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第六十条（节选）　县级以上人民政府自然资源主管部门会同农业农村、生态环境、林草、税务等有关部门建立土地执法部门协同、区域协作机制，
会同机构与办理环节
-/
def check_05f6355fd45e_60 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "农业农村、生态环境、林草、税务等有关部门", "建立土地执法部门协同、区域协作机制", false⟩
theorem rule_05f6355fd45e_60 (e : Evidence) :
    review check_05f6355fd45e_60 e = .matched ↔ confirmed check_05f6355fd45e_60 e :=
  matched_iff check_05f6355fd45e_60 e
example : tests check_05f6355fd45e_60 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十二条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_422f3b11db0d_22 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_422f3b11db0d_22 (e : Evidence) :
    review check_422f3b11db0d_22 e = .matched ↔ confirmed check_422f3b11db0d_22 e :=
  matched_iff check_422f3b11db0d_22 e
example : tests check_422f3b11db0d_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十三条（节选）　水土流失防治费及水土保持设施补偿费的收费标准和管理使用办法由省人民政府财政、物价主管部门会同水行政主管部门另行规定。
会同机构与办理环节
-/
def check_0ce113956418_23 : Rule :=
  ⟨"水土流失防治费及水土保持设施补偿费的收费标准和管理使用办法由省人民政府财政、物价主管部门", "水行政主管部门", "另行规定", false⟩
theorem rule_0ce113956418_23 (e : Evidence) :
    review check_0ce113956418_23 e = .matched ↔ confirmed check_0ce113956418_23 e :=
  matched_iff check_0ce113956418_23 e
example : tests check_0ce113956418_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十九条（节选）　林地补偿费、林木补偿费和安置补助费标准，由省人民政府林业主管部门会同价格、财政主管部门拟定，
会同机构与办理环节
-/
def check_728fa0ad8392_39 : Rule :=
  ⟨"林地补偿费、林木补偿费和安置补助费标准，由省人民政府林业主管部门", "价格、财政主管部门", "拟定", false⟩
theorem rule_728fa0ad8392_39 (e : Evidence) :
    review check_728fa0ad8392_39 e = .matched ↔ confirmed check_728fa0ad8392_39 e :=
  matched_iff check_728fa0ad8392_39 e
example : tests check_728fa0ad8392_39 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第七条（节选）　省工业经济行政主管部门会同环境保护等有关行政主管部门编制地方清洁生产指南和技术指标体系，
会同机构与办理环节
-/
def check_a63e96a1814e_7 : Rule :=
  ⟨"省工业经济行政主管部门", "环境保护等有关行政主管部门", "编制地方清洁生产指南和技术指标体系", false⟩
theorem rule_a63e96a1814e_7 (e : Evidence) :
    review check_a63e96a1814e_7 e = .matched ↔ confirmed check_a63e96a1814e_7 e :=
  matched_iff check_a63e96a1814e_7 e
example : tests check_a63e96a1814e_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十七条（节选）　强制性清洁生产审核，由县级以上环境保护行政主管部门会同同级工业经济行政主管部门及相关部门监督实施。
会同机构与办理环节
-/
def check_a63e96a1814e_17 : Rule :=
  ⟨"强制性清洁生产审核，由县级以上环境保护行政主管部门", "同级工业经济行政主管部门及相关部门", "监督实施", false⟩
theorem rule_a63e96a1814e_17 (e : Evidence) :
    review check_a63e96a1814e_17 e = .matched ↔ confirmed check_a63e96a1814e_17 e :=
  matched_iff check_a63e96a1814e_17 e
example : tests check_a63e96a1814e_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
