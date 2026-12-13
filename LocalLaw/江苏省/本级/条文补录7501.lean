import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第二十条（节选）　其使用管理办法由省财政部门会同省人力资源社会保障部门制定。
会同机构与办理环节
-/
def check_f57fb986f099_20 : Rule :=
  ⟨"其使用管理办法由省财政部门", "省人力资源社会保障部门", "制定", false⟩
theorem rule_f57fb986f099_20 (e : Evidence) :
    review check_f57fb986f099_20 e = .matched ↔ confirmed check_f57fb986f099_20 e :=
  matched_iff check_f57fb986f099_20 e
example : tests check_f57fb986f099_20 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第三十四条（节选）　司法行政部门会同有关部门和单位编制涉及公共法律服务的税费等优惠政策办事指南，
会同机构与办理环节
-/
def check_0c30386814eb_34 : Rule :=
  ⟨"司法行政部门", "有关部门和单位", "编制涉及公共法律服务的税费等优惠政策办事指南", false⟩
theorem rule_0c30386814eb_34 (e : Evidence) :
    review check_0c30386814eb_34 e = .matched ↔ confirmed check_0c30386814eb_34 e :=
  matched_iff check_0c30386814eb_34 e
example : tests check_0c30386814eb_34 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第三十七条（节选）　城乡规划主管部门应当会同同级文物行政主管部门定期对历史文化名城、名镇和历史文化保护区的保护工作进行检查，
会同机构与办理环节
-/
def check_2890a8c09f0c_37 : Rule :=
  ⟨"城乡规划主管部门应当", "同级文物行政主管部门", "定期对历史文化名城、名镇和历史文化保护区的保护工作进行检查", false⟩
theorem rule_2890a8c09f0c_37 (e : Evidence) :
    review check_2890a8c09f0c_37 e = .matched ↔ confirmed check_2890a8c09f0c_37 e :=
  matched_iff check_2890a8c09f0c_37 e
example : tests check_2890a8c09f0c_37 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第五十四条（节选）　体育、艺术类学校招生和普通学校招收体育、艺术等专长学生的具体办法，由省教育行政部门会同有关部门另行规定。
会同机构与办理环节
-/
def check_d8eb20f487d2_54 : Rule :=
  ⟨"体育、艺术类学校招生和普通学校招收体育、艺术等专长学生的具体办法，由省教育行政部门", "有关部门", "另行规定", false⟩
theorem rule_d8eb20f487d2_54 (e : Evidence) :
    review check_d8eb20f487d2_54 e = .matched ↔ confirmed check_d8eb20f487d2_54 e :=
  matched_iff check_d8eb20f487d2_54 e
example : tests check_d8eb20f487d2_54 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第十四条（节选）　具体办法由省教育行政部门会同省人力资源社会保障部门制定。
会同机构与办理环节
-/
def check_762e8b9b192b_14 : Rule :=
  ⟨"具体办法由省教育行政部门", "省人力资源社会保障部门", "制定", false⟩
theorem rule_762e8b9b192b_14 (e : Evidence) :
    review check_762e8b9b192b_14 e = .matched ↔ confirmed check_762e8b9b192b_14 e :=
  matched_iff check_762e8b9b192b_14 e
example : tests check_762e8b9b192b_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第九条（节选）　全国重点文物保护单位、省级文物保护单位的保护范围由设区的市、县级文物行政部门会同自然资源部门提出初步意见，
会同机构与办理环节
-/
def check_42e7901bd425_9 : Rule :=
  ⟨"全国重点文物保护单位、省级文物保护单位的保护范围由设区的市、县级文物行政部门", "自然资源部门", "提出初步意见", false⟩
theorem rule_42e7901bd425_9 (e : Evidence) :
    review check_42e7901bd425_9 e = .matched ↔ confirmed check_42e7901bd425_9 e :=
  matched_iff check_42e7901bd425_9 e
example : tests check_42e7901bd425_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7
原文节选
第四十条（节选）　监测网络成员单位违反本条例第二十条第一款规定，不向气象信息共享平台提供与气象有关的大气、水文、海洋、环境、生态等数据信息的，由气象主管机构会同其主管部门责令改正。
会同机构与办理环节
-/
def check_4eaed6f18972_40 : Rule :=
  ⟨"监测网络成员单位违反本条例第二十条第一款规定，不向气象信息共享平台提供与气象有关的大气、水文、海洋、环境、生态等数据信息的，由气象主管机构", "其主管部门", "责令改正", false⟩
theorem rule_4eaed6f18972_40 (e : Evidence) :
    review check_4eaed6f18972_40 e = .matched ↔ confirmed check_4eaed6f18972_40 e :=
  matched_iff check_4eaed6f18972_40 e
example : tests check_4eaed6f18972_40 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第八条（节选）　全省水资源综合规划、本省境内长江、淮河、太湖流域和沂沭泗、秦淮河、里下河地区等跨市的流域和区域的水资源综合规划由省水行政主管部门、发展改革主管部门会同同级有关部门和有关市人民政府编制，
会同机构与办理环节
-/
def check_2ec49ccdef84_8 : Rule :=
  ⟨"全省水资源综合规划、本省境内长江、淮河、太湖流域和沂沭泗、秦淮河、里下河地区等跨市的流域和区域的水资源综合规划由省水行政主管部门、发展改革主管部门", "同级有关部门和有关市人民政府", "编制", false⟩
theorem rule_2ec49ccdef84_8 (e : Evidence) :
    review check_2ec49ccdef84_8 e = .matched ↔ confirmed check_2ec49ccdef84_8 e :=
  matched_iff check_2ec49ccdef84_8 e
example : tests check_2ec49ccdef84_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第三十三条（节选）　测绘地理信息主管部门会同有关部门制定地理信息产业发展政策，
会同机构与办理环节
-/
def check_c6c452e0011e_33 : Rule :=
  ⟨"测绘地理信息主管部门", "有关部门", "制定地理信息产业发展政策", false⟩
theorem rule_c6c452e0011e_33 (e : Evidence) :
    review check_c6c452e0011e_33 e = .matched ↔ confirmed check_c6c452e0011e_33 e :=
  matched_iff check_c6c452e0011e_33 e
example : tests check_c6c452e0011e_33 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第四十三条（节选）　省自然资源部门、金融管理部门会同有关部门建立海洋产业投融资服务平台，
会同机构与办理环节
-/
def check_0a7fe08d0cdf_43 : Rule :=
  ⟨"省自然资源部门、金融管理部门", "有关部门", "建立海洋产业投融资服务平台", false⟩
theorem rule_0a7fe08d0cdf_43 (e : Evidence) :
    review check_0a7fe08d0cdf_43 e = .matched ↔ confirmed check_0a7fe08d0cdf_43 e :=
  matched_iff check_0a7fe08d0cdf_43 e
example : tests check_0a7fe08d0cdf_43 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第二十九条（节选）　森林生态效益补偿标准由地方人民政府财政部门会同林业行政主管部门制定，
会同机构与办理环节
-/
def check_d0f5e6a79d4f_29 : Rule :=
  ⟨"森林生态效益补偿标准由地方人民政府财政部门", "林业行政主管部门", "制定", false⟩
theorem rule_d0f5e6a79d4f_29 (e : Evidence) :
    review check_d0f5e6a79d4f_29 e = .matched ↔ confirmed check_d0f5e6a79d4f_29 e :=
  matched_iff check_d0f5e6a79d4f_29 e
example : tests check_d0f5e6a79d4f_29 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第十八条（节选）　省生态环境主管部门会同省水行政、住房城乡建设主管部门负责组织沿线地区统筹建立水质、水量和取水口水质监测预警系统，
会同机构与办理环节
-/
def check_0da37261e464_18 : Rule :=
  ⟨"省生态环境主管部门", "省水行政、住房城乡建设主管部门", "负责组织沿线地区统筹建立水质、水量和取水口水质监测预警系统", false⟩
theorem rule_0da37261e464_18 (e : Evidence) :
    review check_0da37261e464_18 e = .matched ↔ confirmed check_0da37261e464_18 e :=
  matched_iff check_0da37261e464_18 e
example : tests check_0da37261e464_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
