import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《南昌市低碳发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452bd8863109a
原文节选
第五十一条（节选）　温室气体重点排放单位应当履行温室气体排放控制责任，在排放配额内进行排放，每年向市生态环境主管部门提交年度温室气体排放报告，并由市生态环境主管部门向社会公布。
明示承办与办理环节
-/
def check_ee196aaff2f9_51 : Rule :=
  ⟨"温室气体重点排放单位应当履行温室气体排放控制责任，在排放配额内进行排放，每年向市生态环境主管部门提交年度温室气体排放报告，并", false, .department, "市生态环境主管部门", .publication, "向社会公布"⟩
theorem rule_ee196aaff2f9_51 (e : Evidence) :
    review check_ee196aaff2f9_51 e = .matched ↔ confirmed check_ee196aaff2f9_51 e :=
  matched_iff check_ee196aaff2f9_51 e
example : tests check_ee196aaff2f9_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第三十三条（节选）　违反本条例规定，在军山湖保护范围内新建工业项目的，由进贤县人民政府责令关闭。
明示承办与办理环节
-/
def check_ec0337586ab5_33 : Rule :=
  ⟨"违反本条例规定，在军山湖保护范围内新建工业项目的，", false, .government, "进贤县人民政府", .order, "责令关闭"⟩
theorem rule_ec0337586ab5_33 (e : Evidence) :
    review check_ec0337586ab5_33 e = .matched ↔ confirmed check_ec0337586ab5_33 e :=
  matched_iff check_ec0337586ab5_33 e
example : tests check_ec0337586ab5_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南昌市军山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874bd9932a7
原文节选
第三十六条（节选）　违反本条例规定，保护区内已建成的餐饮业项目未达到排放标准的，由进贤县人民政府责令限期治理；
明示承办与办理环节
-/
def check_ec0337586ab5_36 : Rule :=
  ⟨"违反本条例规定，保护区内已建成的餐饮业项目未达到排放标准的，", false, .government, "进贤县人民政府", .order, "责令限期治理"⟩
theorem rule_ec0337586ab5_36 (e : Evidence) :
    review check_ec0337586ab5_36 e = .matched ↔ confirmed check_ec0337586ab5_36 e :=
  matched_iff check_ec0337586ab5_36 e
example : tests check_ec0337586ab5_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南昌市城市中小学校用地保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df6dce50d5c
原文节选
第十六条（节选）　本规定实施前已经设置的，由市人民政府组织逐步搬迁。
明示承办与办理环节
-/
def check_df496f307854_16 : Rule :=
  ⟨"本规定实施前已经设置的，", false, .government, "市人民政府", .operation, "组织逐步搬迁"⟩
theorem rule_df496f307854_16 (e : Evidence) :
    review check_df496f307854_16 e = .matched ↔ confirmed check_df496f307854_16 e :=
  matched_iff check_df496f307854_16 e
example : tests check_df496f307854_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第二十三条（节选）　主、次干道两侧建筑物、构筑物应当保持外立面整洁完好，出现污损、色彩剥蚀等影响城市容貌的，由所在区人民政府组织相关业主单位清洗、维修。
明示承办与办理环节
-/
def check_9618c25b6bd6_23 : Rule :=
  ⟨"主、次干道两侧建筑物、构筑物应当保持外立面整洁完好，出现污损、色彩剥蚀等影响城市容貌的，", false, .government, "所在区人民政府", .operation, "组织相关业主单位清洗、维修"⟩
theorem rule_9618c25b6bd6_23 (e : Evidence) :
    review check_9618c25b6bd6_23 e = .matched ↔ confirmed check_9618c25b6bd6_23 e :=
  matched_iff check_9618c25b6bd6_23 e
example : tests check_9618c25b6bd6_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第六十四条（节选）　违反本条例规定，擅自利用楼道、阳台、屋顶等搭建建筑物、构筑物或者其他设施的，由城市管理行政执法部门责令停止建设或者限期拆除、恢复原状；
明示承办与办理环节
-/
def check_9618c25b6bd6_64 : Rule :=
  ⟨"违反本条例规定，擅自利用楼道、阳台、屋顶等搭建建筑物、构筑物或者其他设施的，", false, .department, "城市管理行政执法部门", .order, "责令停止建设或者限期拆除、恢复原状"⟩
theorem rule_9618c25b6bd6_64 (e : Evidence) :
    review check_9618c25b6bd6_64 e = .matched ↔ confirmed check_9618c25b6bd6_64 e :=
  matched_iff check_9618c25b6bd6_64 e
example : tests check_9618c25b6bd6_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第四条（节选）　根据本条例设立工会劳动法律监督委员会的，由工会劳动法律监督委员会具体实施工会劳动法律监督工作。
明示承办与办理环节
-/
def check_e02a24ca1f51_4 : Rule :=
  ⟨"根据本条例设立工会劳动法律监督委员会的，", false, .committee, "工会劳动法律监督委员会", .operation, "具体实施工会劳动法律监督工作"⟩
theorem rule_e02a24ca1f51_4 (e : Evidence) :
    review check_e02a24ca1f51_4 e = .matched ↔ confirmed check_e02a24ca1f51_4 e :=
  matched_iff check_e02a24ca1f51_4 e
example : tests check_e02a24ca1f51_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南昌市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452fb47350e44
原文节选
第三十七条（节选）　违反本规定，施工单位施工员、质量员、安全员不在施工现场履行岗位职责的，由建设主管部门责令施工单位限期改正，
明示承办与办理环节
-/
def check_dd59a274bea0_37 : Rule :=
  ⟨"违反本规定，施工单位施工员、质量员、安全员不在施工现场履行岗位职责的，", false, .department, "建设主管部门", .order, "责令施工单位限期改正"⟩
theorem rule_dd59a274bea0_37 (e : Evidence) :
    review check_dd59a274bea0_37 e = .matched ↔ confirmed check_dd59a274bea0_37 e :=
  matched_iff check_dd59a274bea0_37 e
example : tests check_dd59a274bea0_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第十一条（节选）　累积记分管理办法由市人民政府生态环境主管部门制定。
明示承办与办理环节
-/
def check_f786fecdf63c_11 : Rule :=
  ⟨"累积记分管理办法", false, .department, "市人民政府生态环境主管部门", .drafting, "制定"⟩
theorem rule_f786fecdf63c_11 (e : Evidence) :
    review check_f786fecdf63c_11 e = .matched ↔ confirmed check_f786fecdf63c_11 e :=
  matched_iff check_f786fecdf63c_11 e
example : tests check_f786fecdf63c_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《南昌市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
原文节选
第三十七条（节选）　本条例规定的行政处罚，依法实行综合行政执法的，由综合行政执法部门依法实施。
明示承办与办理环节
-/
def check_467c592e8ec3_37 : Rule :=
  ⟨"本条例规定的行政处罚，依法实行综合行政执法的，", false, .department, "综合行政执法部门", .operation, "依法实施"⟩
theorem rule_467c592e8ec3_37 (e : Evidence) :
    review check_467c592e8ec3_37 e = .matched ↔ confirmed check_467c592e8ec3_37 e :=
  matched_iff check_467c592e8ec3_37 e
example : tests check_467c592e8ec3_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第九条（节选）　荣誉市民证书由市人民政府统一制作，
明示承办与办理环节
-/
def check_84a2604601ac_9 : Rule :=
  ⟨"荣誉市民证书", false, .government, "市人民政府", .drafting, "统一制作"⟩
theorem rule_84a2604601ac_9 (e : Evidence) :
    review check_84a2604601ac_9 e = .matched ↔ confirmed check_84a2604601ac_9 e :=
  matched_iff check_84a2604601ac_9 e
example : tests check_84a2604601ac_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
