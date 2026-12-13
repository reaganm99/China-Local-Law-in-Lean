import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第二十六条（节选）　出租汽车承包合同、服务合同的示范文本，由省交通运输行政主管部门会同省工商行政管理部门制定。
会同机构与办理环节
-/
def check_10a1aa0ae19d_26 : Rule :=
  ⟨"出租汽车承包合同、服务合同的示范文本，由省交通运输行政主管部门", "省工商行政管理部门", "制定", false⟩
theorem rule_10a1aa0ae19d_26 (e : Evidence) :
    review check_10a1aa0ae19d_26 e = .matched ↔ confirmed check_10a1aa0ae19d_26 e :=
  matched_iff check_10a1aa0ae19d_26 e
example : tests check_10a1aa0ae19d_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第十六条（节选）　申报省级传统村落，由所在地县（市、区）住房城乡建设主管部门会同有关部门提出申请，
会同机构与办理环节
-/
def check_d3e0ed22b841_16 : Rule :=
  ⟨"申报省级传统村落，由所在地县（市、区）住房城乡建设主管部门", "有关部门", "提出申请", false⟩
theorem rule_d3e0ed22b841_16 (e : Evidence) :
    review check_d3e0ed22b841_16 e = .matched ↔ confirmed check_d3e0ed22b841_16 e :=
  matched_iff check_d3e0ed22b841_16 e
example : tests check_d3e0ed22b841_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十四条（节选）　大气污染物排放总量控制计划由县级以上生态环境主管部门会同有关主管部门起草，
会同机构与办理环节
-/
def check_580eaeaf8397_24 : Rule :=
  ⟨"大气污染物排放总量控制计划由县级以上生态环境主管部门", "有关主管部门", "起草", false⟩
theorem rule_580eaeaf8397_24 (e : Evidence) :
    review check_580eaeaf8397_24 e = .matched ↔ confirmed check_580eaeaf8397_24 e :=
  matched_iff check_580eaeaf8397_24 e
example : tests check_580eaeaf8397_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十五条（节选）　省生态环境主管部门会同有关部门对环境污染问题突出、防治工作不力、群众反映强烈的地区，
会同机构与办理环节
-/
def check_580eaeaf8397_25 : Rule :=
  ⟨"省生态环境主管部门", "有关部门", "对环境污染问题突出、防治工作不力、群众反映强烈的地区", false⟩
theorem rule_580eaeaf8397_25 (e : Evidence) :
    review check_580eaeaf8397_25 e = .matched ↔ confirmed check_580eaeaf8397_25 e :=
  matched_iff check_580eaeaf8397_25 e
example : tests check_580eaeaf8397_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第十五条（节选）　招标项目的规模标准因国家和本省经济建设情况发生变化需要做出调整的，由省发展改革行政部门会同有关行政监督部门拟订方案，
会同机构与办理环节
-/
def check_cea0dbc5abea_15 : Rule :=
  ⟨"招标项目的规模标准因国家和本省经济建设情况发生变化需要做出调整的，由省发展改革行政部门", "有关行政监督部门", "拟订方案", false⟩
theorem rule_cea0dbc5abea_15 (e : Evidence) :
    review check_cea0dbc5abea_15 e = .matched ↔ confirmed check_cea0dbc5abea_15 e :=
  matched_iff check_cea0dbc5abea_15 e
example : tests check_cea0dbc5abea_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第十条（节选）　设区的市行政区域内跨县（市、区）江河的流域综合规划和区域综合规划，由设区的市水行政主管部门会同同级有关部门和江河所在地的县（市、区）人民政府编制，
会同机构与办理环节
-/
def check_c8ac1cd755d4_10 : Rule :=
  ⟨"设区的市行政区域内跨县（市、区）江河的流域综合规划和区域综合规划，由设区的市水行政主管部门", "同级有关部门和江河所在地的县（市、区）人民政府", "编制", false⟩
theorem rule_c8ac1cd755d4_10 (e : Evidence) :
    review check_c8ac1cd755d4_10 e = .matched ↔ confirmed check_c8ac1cd755d4_10 e :=
  matched_iff check_c8ac1cd755d4_10 e
example : tests check_c8ac1cd755d4_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第二十三条（节选）　发展和改革行政主管部门会同统计部门建立循环经济管理信息系统，
会同机构与办理环节
-/
def check_3d8e0b707c23_23 : Rule :=
  ⟨"发展和改革行政主管部门", "统计部门", "建立循环经济管理信息系统", false⟩
theorem rule_3d8e0b707c23_23 (e : Evidence) :
    review check_3d8e0b707c23_23 e = .matched ↔ confirmed check_3d8e0b707c23_23 e :=
  matched_iff check_3d8e0b707c23_23 e
example : tests check_3d8e0b707c23_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《陕西省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fee656f350f36
原文节选
第十四条（节选）　根据本条例第十二条、第十三条规定确定的饮用水水源，由省水行政主管部门会同有关部门制定饮用水水源地名录并向社会公布。
会同机构与办理环节
-/
def check_0d6822fc71dd_14 : Rule :=
  ⟨"根据本条例第十二条、第十三条规定确定的饮用水水源，由省水行政主管部门", "有关部门", "制定饮用水水源地名录并向社会公布", false⟩
theorem rule_0d6822fc71dd_14 (e : Evidence) :
    review check_0d6822fc71dd_14 e = .matched ↔ confirmed check_0d6822fc71dd_14 e :=
  matched_iff check_0d6822fc71dd_14 e
example : tests check_0d6822fc71dd_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
