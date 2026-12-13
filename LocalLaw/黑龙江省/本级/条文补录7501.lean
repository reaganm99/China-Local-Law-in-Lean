import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第二十三条（节选）　农村集体经济组织管理人员薪酬管理办法，由省农业农村行政主管部门会同有关部门制定。
会同机构与办理环节
-/
def check_dfdb2f762c2a_23 : Rule :=
  ⟨"农村集体经济组织管理人员薪酬管理办法，由省农业农村行政主管部门", "有关部门", "制定", false⟩
theorem rule_dfdb2f762c2a_23 (e : Evidence) :
    review check_dfdb2f762c2a_23 e = .matched ↔ confirmed check_dfdb2f762c2a_23 e :=
  matched_iff check_dfdb2f762c2a_23 e
example : tests check_dfdb2f762c2a_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第八条（节选）　省人民政府农业农村主管部门会同本级人民政府卫生健康等有关部门开展全省动物疫病风险评估，
会同机构与办理环节
-/
def check_d327951cded6_8 : Rule :=
  ⟨"省人民政府农业农村主管部门", "本级人民政府卫生健康等有关部门", "开展全省动物疫病风险评估", false⟩
theorem rule_d327951cded6_8 (e : Evidence) :
    review check_d327951cded6_8 e = .matched ↔ confirmed check_d327951cded6_8 e :=
  matched_iff check_d327951cded6_8 e
example : tests check_d327951cded6_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第十一条（节选）　跨市(地、县)区域性城镇体系规划，由共同的上一级城乡规划主管部门会同有关部门组织编制，
会同机构与办理环节
-/
def check_2f5df1a2147b_11 : Rule :=
  ⟨"跨市(地、县)区域性城镇体系规划，由共同的上一级城乡规划主管部门", "有关部门", "组织编制", false⟩
theorem rule_2f5df1a2147b_11 (e : Evidence) :
    review check_2f5df1a2147b_11 e = .matched ↔ confirmed check_2f5df1a2147b_11 e :=
  matched_iff check_2f5df1a2147b_11 e
example : tests check_2f5df1a2147b_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
原文节选
第二十三条（节选）　具体办法由省人民政府住房和城乡建设主管部门会同有关部门另行制定。
会同机构与办理环节
-/
def check_cd1a5c8936f2_23 : Rule :=
  ⟨"具体办法由省人民政府住房和城乡建设主管部门", "有关部门", "另行制定", false⟩
theorem rule_cd1a5c8936f2_23 (e : Evidence) :
    review check_cd1a5c8936f2_23 e = .matched ↔ confirmed check_cd1a5c8936f2_23 e :=
  matched_iff check_cd1a5c8936f2_23 e
example : tests check_cd1a5c8936f2_23 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第十二条（节选）　省人民政府生态环境主管部门会同水行政等有关部门建立水生态环境质量监测网络，
会同机构与办理环节
-/
def check_2c25f6946a96_12 : Rule :=
  ⟨"省人民政府生态环境主管部门", "水行政等有关部门", "建立水生态环境质量监测网络", false⟩
theorem rule_2c25f6946a96_12 (e : Evidence) :
    review check_2c25f6946a96_12 e = .matched ↔ confirmed check_2c25f6946a96_12 e :=
  matched_iff check_2c25f6946a96_12 e
example : tests check_2c25f6946a96_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第十七条（节选）　省统计部门会同省人民政府管理节能工作的部门，
会同机构与办理环节
-/
def check_bfb2189f743e_17 : Rule :=
  ⟨"省统计部门", "省人民政府", "管理节能工作的部门", false⟩
theorem rule_bfb2189f743e_17 (e : Evidence) :
    review check_bfb2189f743e_17 e = .matched ↔ confirmed check_bfb2189f743e_17 e :=
  matched_iff check_bfb2189f743e_17 e
example : tests check_bfb2189f743e_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第十七条（节选）　具体办法由省交通运输行政主管部门会同省财政、价格主管部门制定。
会同机构与办理环节
-/
def check_41a05fc83c29_17 : Rule :=
  ⟨"具体办法由省交通运输行政主管部门", "省财政、价格主管部门", "制定", false⟩
theorem rule_41a05fc83c29_17 (e : Evidence) :
    review check_41a05fc83c29_17 e = .matched ↔ confirmed check_41a05fc83c29_17 e :=
  matched_iff check_41a05fc83c29_17 e
example : tests check_41a05fc83c29_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
