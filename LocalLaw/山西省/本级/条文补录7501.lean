import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
原文节选
第十九条（节选）　驻村专家由省人民政府住房和城乡建设、文化和旅游、文物等主管部门会同县（市、区）人民政府确定。
会同机构与办理环节
-/
def check_21c924dc56f4_19 : Rule :=
  ⟨"驻村专家由省人民政府住房和城乡建设、文化和旅游、文物等主管部门", "县（市、区）人民政府", "确定", false⟩
theorem rule_21c924dc56f4_19 (e : Evidence) :
    review check_21c924dc56f4_19 e = .matched ↔ confirmed check_21c924dc56f4_19 e :=
  matched_iff check_21c924dc56f4_19 e
example : tests check_21c924dc56f4_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
原文节选
第四十一条（节选）　省人民政府体育行政部门会同民政部门完善体育组织的相关标准、运行规范，
会同机构与办理环节
-/
def check_87760d182a8a_41 : Rule :=
  ⟨"省人民政府体育行政部门", "民政部门", "完善体育组织的相关标准、运行规范", false⟩
theorem rule_87760d182a8a_41 (e : Evidence) :
    review check_87760d182a8a_41 e = .matched ↔ confirmed check_87760d182a8a_41 e :=
  matched_iff check_87760d182a8a_41 e
example : tests check_87760d182a8a_41 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第十五条（节选）　信息化主管部门会同有关部门对信息化工程进行绩效评价，
会同机构与办理环节
-/
def check_5116096802ad_15 : Rule :=
  ⟨"信息化主管部门", "有关部门", "对信息化工程进行绩效评价", false⟩
theorem rule_5116096802ad_15 (e : Evidence) :
    review check_5116096802ad_15 e = .matched ↔ confirmed check_5116096802ad_15 e :=
  matched_iff check_5116096802ad_15 e
example : tests check_5116096802ad_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第十七条（节选）　省信息化主管部门会同有关部门制定统一规范的政务信息资源的相关标准、共享目录，
会同机构与办理环节
-/
def check_5116096802ad_17 : Rule :=
  ⟨"省信息化主管部门", "有关部门", "制定统一规范的政务信息资源的相关标准、共享目录", false⟩
theorem rule_5116096802ad_17 (e : Evidence) :
    review check_5116096802ad_17 e = .matched ↔ confirmed check_5116096802ad_17 e :=
  matched_iff check_5116096802ad_17 e
example : tests check_5116096802ad_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第二十八条（节选）　省信息化主管部门会同有关部门编制本地区信息技术推广应用指南，
会同机构与办理环节
-/
def check_5116096802ad_28 : Rule :=
  ⟨"省信息化主管部门", "有关部门", "编制本地区信息技术推广应用指南", false⟩
theorem rule_5116096802ad_28 (e : Evidence) :
    review check_5116096802ad_28 e = .matched ↔ confirmed check_5116096802ad_28 e :=
  matched_iff check_5116096802ad_28 e
example : tests check_5116096802ad_28 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第二十六条（节选）　施工图设计文件审查收费标准由省价格行政主管部门会同省建设行政主管部门制定。
会同机构与办理环节
-/
def check_b38087747f40_26 : Rule :=
  ⟨"施工图设计文件审查收费标准由省价格行政主管部门", "省建设行政主管部门", "制定", false⟩
theorem rule_b38087747f40_26 (e : Evidence) :
    review check_b38087747f40_26 e = .matched ↔ confirmed check_b38087747f40_26 e :=
  matched_iff check_b38087747f40_26 e
example : tests check_b38087747f40_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40
原文节选
第十八条（节选）　开发区统计报表制度由省人民政府开发区主管部门会同统计部门制定。
会同机构与办理环节
-/
def check_ce976d69f611_18 : Rule :=
  ⟨"开发区统计报表制度由省人民政府开发区主管部门", "统计部门", "制定", false⟩
theorem rule_ce976d69f611_18 (e : Evidence) :
    review check_ce976d69f611_18 e = .matched ↔ confirmed check_ce976d69f611_18 e :=
  matched_iff check_ce976d69f611_18 e
example : tests check_ce976d69f611_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第十八条（节选）　县级以上人民政府征兵办公室会同本级卫生健康行政部门指定符合标准条件和管理要求的医院或者体检机构设立征兵体检站。
会同机构与办理环节
-/
def check_a825328a09d5_18 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "本级卫生健康行政部门", "指定符合标准条件和管理要求的医院或者体检机构设立征兵体检站", false⟩
theorem rule_a825328a09d5_18 (e : Evidence) :
    review check_a825328a09d5_18 e = .matched ↔ confirmed check_a825328a09d5_18 e :=
  matched_iff check_a825328a09d5_18 e
example : tests check_a825328a09d5_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第十七条（节选）　全国重点文物保护单位的建设控制地带，由省人民政府文物行政部门会同本级人民政府自然资源主管部门划定。
会同机构与办理环节
-/
def check_b8ccdbd0218a_17 : Rule :=
  ⟨"全国重点文物保护单位的建设控制地带，由省人民政府文物行政部门", "本级人民政府自然资源主管部门", "划定", false⟩
theorem rule_b8ccdbd0218a_17 (e : Evidence) :
    review check_b8ccdbd0218a_17 e = .matched ↔ confirmed check_b8ccdbd0218a_17 e :=
  matched_iff check_b8ccdbd0218a_17 e
example : tests check_b8ccdbd0218a_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省汾河中上游流域水资源管理和水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e
原文节选
第六条（节选）　县级以上人民政府水行政主管部门会同同级有关部门和有关地方人民政府编制流域水资源综合规划、流域内的区域水资源综合规划。
会同机构与办理环节
-/
def check_e47aae4d68ce_6 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "同级有关部门和有关地方人民政府", "编制流域水资源综合规划、流域内的区域水资源综合规划", false⟩
theorem rule_e47aae4d68ce_6 (e : Evidence) :
    review check_e47aae4d68ce_6 e = .matched ↔ confirmed check_e47aae4d68ce_6 e :=
  matched_iff check_e47aae4d68ce_6 e
example : tests check_e47aae4d68ce_6 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f
原文节选
第九条（节选）　泉域保护规划和保护方案由泉域所在地的设区的市人民政府水行政主管部门会同有关部门编制，
会同机构与办理环节
-/
def check_24e5e4512db4_9 : Rule :=
  ⟨"泉域保护规划和保护方案由泉域所在地的设区的市人民政府水行政主管部门", "有关部门", "编制", false⟩
theorem rule_24e5e4512db4_9 (e : Evidence) :
    review check_24e5e4512db4_9 e = .matched ↔ confirmed check_24e5e4512db4_9 e :=
  matched_iff check_24e5e4512db4_9 e
example : tests check_24e5e4512db4_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《山西省社区居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1
原文节选
第二十二条（节选）　省人民政府市场监督管理部门会同民政等部门制定本省社区居家养老服务标准，
会同机构与办理环节
-/
def check_c63211af4537_22 : Rule :=
  ⟨"省人民政府市场监督管理部门", "民政等部门", "制定本省社区居家养老服务标准", false⟩
theorem rule_c63211af4537_22 (e : Evidence) :
    review check_c63211af4537_22 e = .matched ↔ confirmed check_c63211af4537_22 e :=
  matched_iff check_c63211af4537_22 e
example : tests check_c63211af4537_22 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
