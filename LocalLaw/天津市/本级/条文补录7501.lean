import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十七条（节选）　市人力资源和社会保障部门应当会同知识产权部门健全完善知识产权职称评价制度，
会同机构与办理环节
-/
def check_2e1a026705c4_27 : Rule :=
  ⟨"市人力资源和社会保障部门应当", "知识产权部门", "健全完善知识产权职称评价制度", false⟩
theorem rule_2e1a026705c4_27 (e : Evidence) :
    review check_2e1a026705c4_27 e = .matched ↔ confirmed check_2e1a026705c4_27 e :=
  matched_iff check_2e1a026705c4_27 e
example : tests check_2e1a026705c4_27 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十九条（节选）　室内温度测量办法由市供热行政主管部门会同有关部门制定并公布。
会同机构与办理环节
-/
def check_0ce0f903c0b2_19 : Rule :=
  ⟨"室内温度测量办法由市供热行政主管部门", "有关部门", "制定并公布", false⟩
theorem rule_0ce0f903c0b2_19 (e : Evidence) :
    review check_0ce0f903c0b2_19 e = .matched ↔ confirmed check_0ce0f903c0b2_19 e :=
  matched_iff check_0ce0f903c0b2_19 e
example : tests check_0ce0f903c0b2_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第九条（节选）　本市省道规划由市交通运输主管部门会同同级相关部门并商省道沿线区人民政府共同编制，
会同机构与办理环节
-/
def check_14204e7dde11_9 : Rule :=
  ⟨"本市省道规划由市交通运输主管部门", "同级相关部门并商省道沿线区人民政府", "共同编制", false⟩
theorem rule_14204e7dde11_9 (e : Evidence) :
    review check_14204e7dde11_9 e = .matched ↔ confirmed check_14204e7dde11_9 e :=
  matched_iff check_14204e7dde11_9 e
example : tests check_14204e7dde11_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十八条（节选）　市农业行政管理部门会同相关部门制定市级农民专业合作社示范社标准，
会同机构与办理环节
-/
def check_d0155772349b_18 : Rule :=
  ⟨"市农业行政管理部门", "相关部门", "制定市级农民专业合作社示范社标准", false⟩
theorem rule_d0155772349b_18 (e : Evidence) :
    review check_d0155772349b_18 e = .matched ↔ confirmed check_d0155772349b_18 e :=
  matched_iff check_d0155772349b_18 e
example : tests check_d0155772349b_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十五条（节选）　历史风貌建筑区的建议名单，由市房地产行政管理部门会同市规划行政管理部门提出，
会同机构与办理环节
-/
def check_69180cb24895_15 : Rule :=
  ⟨"历史风貌建筑区的建议名单，由市房地产行政管理部门", "市规划行政管理部门", "提出", false⟩
theorem rule_69180cb24895_15 (e : Evidence) :
    review check_69180cb24895_15 e = .matched ↔ confirmed check_69180cb24895_15 e :=
  matched_iff check_69180cb24895_15 e
example : tests check_69180cb24895_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三十七条（节选）　市级政府投资项目具备项目验收条件的，市发展改革部门会同市住房城乡建设、财政部门及有关行业主管部门组织对市级政府投资项目可行性研究报告、初步设计、概算执行、竣工验收和整改、工程结算以及项目试运营等进行全面检查验收。
会同机构与办理环节
-/
def check_b1a2fea0e82d_37 : Rule :=
  ⟨"市级政府投资项目具备项目验收条件的，市发展改革部门", "市住房城乡建设、财政部门及有关行业主管部门", "组织对市级政府投资项目可行性研究报告、初步设计、概算执行、竣工验收和整改、工程结算以及项目试运营等进行全面检查验收", false⟩
theorem rule_b1a2fea0e82d_37 (e : Evidence) :
    review check_b1a2fea0e82d_37 e = .matched ↔ confirmed check_b1a2fea0e82d_37 e :=
  matched_iff check_b1a2fea0e82d_37 e
example : tests check_b1a2fea0e82d_37 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第十五条（节选）　市生态环境主管部门会同有关部门组织建设和完善本市生态环境监测网络，
会同机构与办理环节
-/
def check_bff3b40f8659_15 : Rule :=
  ⟨"市生态环境主管部门", "有关部门", "组织建设和完善本市生态环境监测网络", false⟩
theorem rule_bff3b40f8659_15 (e : Evidence) :
    review check_bff3b40f8659_15 e = .matched ↔ confirmed check_bff3b40f8659_15 e :=
  matched_iff check_bff3b40f8659_15 e
example : tests check_bff3b40f8659_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第二十条（节选）　具体办法由市商务部门会同市农业农村部门制定。
会同机构与办理环节
-/
def check_97e8557f0368_20 : Rule :=
  ⟨"具体办法由市商务部门", "市农业农村部门", "制定", false⟩
theorem rule_97e8557f0368_20 (e : Evidence) :
    review check_97e8557f0368_20 e = .matched ↔ confirmed check_97e8557f0368_20 e :=
  matched_iff check_97e8557f0368_20 e
example : tests check_97e8557f0368_20 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第六十四条（节选）　市发展改革部门会同有关部门发布绿色技术推广目录，
会同机构与办理环节
-/
def check_c4127df071bb_64 : Rule :=
  ⟨"市发展改革部门", "有关部门", "发布绿色技术推广目录", false⟩
theorem rule_c4127df071bb_64 (e : Evidence) :
    review check_c4127df071bb_64 e = .matched ↔ confirmed check_c4127df071bb_64 e :=
  matched_iff check_c4127df071bb_64 e
example : tests check_c4127df071bb_64 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
