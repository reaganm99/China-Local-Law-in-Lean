import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第四十四条（节选）　整改期限届满后，由省城乡建设主管部门会同省文物主管部门组织专家进行审核。
会同机构与办理环节
-/
def check_40b7dda35bc5_44 : Rule :=
  ⟨"整改期限届满后，由省城乡建设主管部门", "省文物主管部门", "组织专家进行审核", false⟩
theorem rule_40b7dda35bc5_44 (e : Evidence) :
    review check_40b7dda35bc5_44 e = .matched ↔ confirmed check_40b7dda35bc5_44 e :=
  matched_iff check_40b7dda35bc5_44 e
example : tests check_40b7dda35bc5_44 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第二十三条（节选）　省人力资源和社会保障部门会同省司法行政部门开展司法鉴定专业技术资格评价工作。
会同机构与办理环节
-/
def check_e4ea9ff0f7c0_23 : Rule :=
  ⟨"省人力资源和社会保障部门", "省司法行政部门", "开展司法鉴定专业技术资格评价工作", false⟩
theorem rule_e4ea9ff0f7c0_23 (e : Evidence) :
    review check_e4ea9ff0f7c0_23 e = .matched ↔ confirmed check_e4ea9ff0f7c0_23 e :=
  matched_iff check_e4ea9ff0f7c0_23 e
example : tests check_e4ea9ff0f7c0_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《浙江省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb26e16e7ab6
原文节选
第七条（节选）　土地整治规划由县级以上人民政府国土资源主管部门会同同级有关部门编制，
会同机构与办理环节
-/
def check_0c33a0f57465_7 : Rule :=
  ⟨"土地整治规划由县级以上人民政府国土资源主管部门", "同级有关部门", "编制", false⟩
theorem rule_0c33a0f57465_7 (e : Evidence) :
    review check_0c33a0f57465_7 e = .matched ↔ confirmed check_0c33a0f57465_7 e :=
  matched_iff check_0c33a0f57465_7 e
example : tests check_0c33a0f57465_7 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《浙江省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768464414a040e
原文节选
第二十四条（节选）　具体办法由省卫生健康主管部门会同省财政部门制定。
会同机构与办理环节
-/
def check_652dc64df345_24 : Rule :=
  ⟨"具体办法由省卫生健康主管部门", "省财政部门", "制定", false⟩
theorem rule_652dc64df345_24 (e : Evidence) :
    review check_652dc64df345_24 e = .matched ↔ confirmed check_652dc64df345_24 e :=
  matched_iff check_652dc64df345_24 e
example : tests check_652dc64df345_24 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第五十五条（节选）　监护能力评估的具体办法由省民政部门会同省人民检察院、省人民法院制定。
会同机构与办理环节
-/
def check_ccccba7c81f0_55 : Rule :=
  ⟨"监护能力评估的具体办法由省民政部门", "省人民检察院、省人民法院", "制定", false⟩
theorem rule_ccccba7c81f0_55 (e : Evidence) :
    review check_ccccba7c81f0_55 e = .matched ↔ confirmed check_ccccba7c81f0_55 e :=
  matched_iff check_ccccba7c81f0_55 e
example : tests check_ccccba7c81f0_55 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第六条（节选）　省气象主管机构会同省市场监督管理部门建立健全气象灾害防御技术标准体系，
会同机构与办理环节
-/
def check_97c2d006f5e4_6 : Rule :=
  ⟨"省气象主管机构", "省市场监督管理部门", "建立健全气象灾害防御技术标准体系", false⟩
theorem rule_97c2d006f5e4_6 (e : Evidence) :
    review check_97c2d006f5e4_6 e = .matched ↔ confirmed check_97c2d006f5e4_6 e :=
  matched_iff check_97c2d006f5e4_6 e
example : tests check_97c2d006f5e4_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第十一条（节选）　省住房城乡建设主管部门会同省农业农村等部门建立城乡生活垃圾管理信息系统。
会同机构与办理环节
-/
def check_8356279fe0f8_11 : Rule :=
  ⟨"省住房城乡建设主管部门", "省农业农村等部门", "建立城乡生活垃圾管理信息系统", false⟩
theorem rule_8356279fe0f8_11 (e : Evidence) :
    review check_8356279fe0f8_11 e = .matched ↔ confirmed check_8356279fe0f8_11 e :=
  matched_iff check_8356279fe0f8_11 e
example : tests check_8356279fe0f8_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第十五条（节选）　设区的市、县（市、区）饮用水水源地和备用饮用水水源地名录由省水行政主管部门会同生态环境主管部门公布。
会同机构与办理环节
-/
def check_438db5583ffe_15 : Rule :=
  ⟨"设区的市、县（市、区）饮用水水源地和备用饮用水水源地名录由省水行政主管部门", "生态环境主管部门", "公布", false⟩
theorem rule_438db5583ffe_15 (e : Evidence) :
    review check_438db5583ffe_15 e = .matched ↔ confirmed check_438db5583ffe_15 e :=
  matched_iff check_438db5583ffe_15 e
example : tests check_438db5583ffe_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
