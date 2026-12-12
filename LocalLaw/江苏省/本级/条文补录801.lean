import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二十二条（节选）　承办单位、有关机关负责及时提供并更新涉及本行业、本领域的政策文件、政策解读以及民生热点信息等热线政务信息内容。
直接负责事项
-/
def check_aa13687ab1fb_22 : Rule := ⟨.direct, "承办单位、有关机关", "及时提供并更新涉及本行业、本领域的政策文件、政策解读以及民生热点信息等热线政务信息内容"⟩
theorem rule_aa13687ab1fb_22 (x : Record) :
    assess check_aa13687ab1fb_22 x = .missing ↔
      x.inScope check_aa13687ab1fb_22.office check_aa13687ab1fb_22.matter = .yes ∧
      allocation check_aa13687ab1fb_22 x = .yes ∧ x.performed check_aa13687ab1fb_22.office check_aa13687ab1fb_22.matter = .no :=
  missing_iff _ _
example : tests check_aa13687ab1fb_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd
原文节选
第六条（节选）　县级以上地方人民政府负责专利工作的部门（以下简称专利行政管理部门）是本行政区域内专利工作的主管部门。
直接负责事项
-/
def check_7a93a91a588b_6 : Rule := ⟨.direct, "县级以上地方人民政府", "专利工作的部门（以下简称专利行政管理部门）是本行政区域内专利工作的主管部门"⟩
theorem rule_7a93a91a588b_6 (x : Record) :
    assess check_7a93a91a588b_6 x = .missing ↔
      x.inScope check_7a93a91a588b_6.office check_7a93a91a588b_6.matter = .yes ∧
      allocation check_7a93a91a588b_6 x = .yes ∧ x.performed check_7a93a91a588b_6.office check_7a93a91a588b_6.matter = .no :=
  missing_iff _ _
example : tests check_7a93a91a588b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第五条（节选）　县级以上地方人民政府中医药主管部门负责本行政区域的中医药管理工作。
直接负责事项
-/
def check_ce5961234a58_5 : Rule := ⟨.direct, "县级以上地方人民政府中医药主管部门", "本行政区域的中医药管理工作"⟩
theorem rule_ce5961234a58_5 (x : Record) :
    assess check_ce5961234a58_5 x = .missing ↔
      x.inScope check_ce5961234a58_5.office check_ce5961234a58_5.matter = .yes ∧
      allocation check_ce5961234a58_5 x = .yes ∧ x.performed check_ce5961234a58_5.office check_ce5961234a58_5.matter = .no :=
  missing_iff _ _
example : tests check_ce5961234a58_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第五条（节选）　发展改革、科技、司法行政、财政、人力资源社会保障、生态环境、商务、政务服务管理、市场监管、地方金融监管等部门应当按照各自职责，做好中小企业促进工作。
职责分工事项
-/
def check_9d2013bf8d66_5 : Rule := ⟨.allocated, "发展改革、科技、司法行政、财政、人力资源社会保障、生态环境、商务、政务服务管理、市场监管、地方金融监管等部门", "做好中小企业促进工作"⟩
theorem rule_9d2013bf8d66_5 (x : Record) :
    assess check_9d2013bf8d66_5 x = .missing ↔
      x.inScope check_9d2013bf8d66_5.office check_9d2013bf8d66_5.matter = .yes ∧
      allocation check_9d2013bf8d66_5 x = .yes ∧ x.performed check_9d2013bf8d66_5.office check_9d2013bf8d66_5.matter = .no :=
  missing_iff _ _
example : tests check_9d2013bf8d66_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9
原文节选
第三十五条（节选）　代表资格审查委员会负责对补选的本届乡镇人民代表大会代表和当选的下届乡镇人民代表大会代表的代表资格进行审查。
直接负责事项
-/
def check_b2708d2804de_35 : Rule := ⟨.direct, "代表资格审查委员会", "对补选的本届乡镇人民代表大会代表和当选的下届乡镇人民代表大会代表的代表资格进行审查"⟩
theorem rule_b2708d2804de_35 (x : Record) :
    assess check_b2708d2804de_35 x = .missing ↔
      x.inScope check_b2708d2804de_35.office check_b2708d2804de_35.matter = .yes ∧
      allocation check_b2708d2804de_35 x = .yes ∧ x.performed check_b2708d2804de_35.office check_b2708d2804de_35.matter = .no :=
  missing_iff _ _
example : tests check_b2708d2804de_35 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省交通建设工程质量和安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门在各自职责范围内，做好交通建设工程质量和安全生产监督管理的相关工作。
职责分工事项
-/
def check_9b3bd28c1598_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "做好交通建设工程质量和安全生产监督管理的相关工作"⟩
theorem rule_9b3bd28c1598_5 (x : Record) :
    assess check_9b3bd28c1598_5 x = .missing ↔
      x.inScope check_9b3bd28c1598_5.office check_9b3bd28c1598_5.matter = .yes ∧
      allocation check_9b3bd28c1598_5 x = .yes ∧ x.performed check_9b3bd28c1598_5.office check_9b3bd28c1598_5.matter = .no :=
  missing_iff _ _
example : tests check_9b3bd28c1598_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第六条（节选）　人力资源社会保障部门负责本行政区域人力资源市场的综合管理、服务保障、监督检查等工作。
直接负责事项
-/
def check_4ca68e2d3199_6 : Rule := ⟨.direct, "人力资源社会保障部门", "本行政区域人力资源市场的综合管理、服务保障、监督检查等工作"⟩
theorem rule_4ca68e2d3199_6 (x : Record) :
    assess check_4ca68e2d3199_6 x = .missing ↔
      x.inScope check_4ca68e2d3199_6.office check_4ca68e2d3199_6.matter = .yes ∧
      allocation check_4ca68e2d3199_6 x = .yes ∧ x.performed check_4ca68e2d3199_6.office check_4ca68e2d3199_6.matter = .no :=
  missing_iff _ _
example : tests check_4ca68e2d3199_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第十条（节选）　县级以上地方人民政府卫生健康主管部门负责实施本行政区域内人口与计划生育实施方案的日常工作。
直接负责事项
-/
def check_eb2e8e50a99c_10 : Rule := ⟨.direct, "县级以上地方人民政府卫生健康主管部门", "实施本行政区域内人口与计划生育实施方案的日常工作"⟩
theorem rule_eb2e8e50a99c_10 (x : Record) :
    assess check_eb2e8e50a99c_10 x = .missing ↔
      x.inScope check_eb2e8e50a99c_10.office check_eb2e8e50a99c_10.matter = .yes ∧
      allocation check_eb2e8e50a99c_10 x = .yes ∧ x.performed check_eb2e8e50a99c_10.office check_eb2e8e50a99c_10.matter = .no :=
  missing_iff _ _
example : tests check_eb2e8e50a99c_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第三条（节选）　省人大常委会人事代表联络委员会负责省人大常委会联系省人大代表的日常服务工作。
直接负责事项
-/
def check_9923312a773f_3 : Rule := ⟨.direct, "省人大常委会人事代表联络委员会", "省人大常委会联系省人大代表的日常服务工作"⟩
theorem rule_9923312a773f_3 (x : Record) :
    assess check_9923312a773f_3 x = .missing ↔
      x.inScope check_9923312a773f_3.office check_9923312a773f_3.matter = .yes ∧
      allocation check_9923312a773f_3 x = .yes ∧ x.performed check_9923312a773f_3.office check_9923312a773f_3.matter = .no :=
  missing_iff _ _
example : tests check_9923312a773f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7
原文节选
第十五条（节选）　省人大常委会有关工作机构负责处理和接待省人大代表的来信来访。
直接负责事项
-/
def check_9923312a773f_15 : Rule := ⟨.direct, "省人大常委会有关工作机构", "处理和接待省人大代表的来信来访"⟩
theorem rule_9923312a773f_15 (x : Record) :
    assess check_9923312a773f_15 x = .missing ↔
      x.inScope check_9923312a773f_15.office check_9923312a773f_15.matter = .yes ∧
      allocation check_9923312a773f_15 x = .yes ∧ x.performed check_9923312a773f_15.office check_9923312a773f_15.matter = .no :=
  missing_iff _ _
example : tests check_9923312a773f_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第五条（节选）　县级以上地方人民政府主管企业技术进步的经济综合管理部门负责本行政区域内企业技术进步的指导、协调、服务和监督管理工作。
直接负责事项
-/
def check_7dea78ae7455_5 : Rule := ⟨.direct, "县级以上地方人民政府主管企业技术进步的经济综合管理部门", "本行政区域内企业技术进步的指导、协调、服务和监督管理工作"⟩
theorem rule_7dea78ae7455_5 (x : Record) :
    assess check_7dea78ae7455_5 x = .missing ↔
      x.inScope check_7dea78ae7455_5.office check_7dea78ae7455_5.matter = .yes ∧
      allocation check_7dea78ae7455_5 x = .yes ∧ x.performed check_7dea78ae7455_5.office check_7dea78ae7455_5.matter = .no :=
  missing_iff _ _
example : tests check_7dea78ae7455_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第六条（节选）　省工业和信息化部门负责认定并发布江苏省传统工艺美术品种和技艺目录；
直接负责事项
-/
def check_3a6dba065945_6 : Rule := ⟨.direct, "省工业和信息化部门", "认定并发布江苏省传统工艺美术品种和技艺目录"⟩
theorem rule_3a6dba065945_6 (x : Record) :
    assess check_3a6dba065945_6 x = .missing ↔
      x.inScope check_3a6dba065945_6.office check_3a6dba065945_6.matter = .yes ∧
      allocation check_3a6dba065945_6 x = .yes ∧ x.performed check_3a6dba065945_6.office check_3a6dba065945_6.matter = .no :=
  missing_iff _ _
example : tests check_3a6dba065945_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第六条（节选）　其他有关部门在各自职责范围内，开展外商投资相关工作。
职责分工事项
-/
def check_1c670f310d5c_6 : Rule := ⟨.allocated, "其他有关部门", "开展外商投资相关工作"⟩
theorem rule_1c670f310d5c_6 (x : Record) :
    assess check_1c670f310d5c_6 x = .missing ↔
      x.inScope check_1c670f310d5c_6.office check_1c670f310d5c_6.matter = .yes ∧
      allocation check_1c670f310d5c_6 x = .yes ∧ x.performed check_1c670f310d5c_6.office check_1c670f310d5c_6.matter = .no :=
  missing_iff _ _
example : tests check_1c670f310d5c_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文节选
第五条（节选）　绿化委员会办公室负责日常工作。
直接负责事项
-/
def check_b451e5b27fff_5 : Rule := ⟨.direct, "绿化委员会办公室", "日常工作"⟩
theorem rule_b451e5b27fff_5 (x : Record) :
    assess check_b451e5b27fff_5 x = .missing ↔
      x.inScope check_b451e5b27fff_5.office check_b451e5b27fff_5.matter = .yes ∧
      allocation check_b451e5b27fff_5 x = .yes ∧ x.performed check_b451e5b27fff_5.office check_b451e5b27fff_5.matter = .no :=
  missing_iff _ _
example : tests check_b451e5b27fff_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e
原文节选
第五条（节选）　县级以上地方人民政府发展改革、财政、自然资源、住房城乡建设、交通运输、应急管理等部门和消防救援机构按照各自职责，共同做好公共交通治安管理工作。
职责分工事项
-/
def check_fc8eb89f6135_5 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、财政、自然资源、住房城乡建设、交通运输、应急管理等部门和消防救援机构", "共同做好公共交通治安管理工作"⟩
theorem rule_fc8eb89f6135_5 (x : Record) :
    assess check_fc8eb89f6135_5 x = .missing ↔
      x.inScope check_fc8eb89f6135_5.office check_fc8eb89f6135_5.matter = .yes ∧
      allocation check_fc8eb89f6135_5 x = .yes ∧ x.performed check_fc8eb89f6135_5.office check_fc8eb89f6135_5.matter = .no :=
  missing_iff _ _
example : tests check_fc8eb89f6135_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5
原文节选
第五条（节选）　文化和旅游主管部门负责本行政区域内公共图书馆的监督管理工作。
直接负责事项
-/
def check_4e288de2f90d_5 : Rule := ⟨.direct, "文化和旅游主管部门", "本行政区域内公共图书馆的监督管理工作"⟩
theorem rule_4e288de2f90d_5 (x : Record) :
    assess check_4e288de2f90d_5 x = .missing ↔
      x.inScope check_4e288de2f90d_5.office check_4e288de2f90d_5.matter = .yes ∧
      allocation check_4e288de2f90d_5 x = .yes ∧ x.performed check_4e288de2f90d_5.office check_4e288de2f90d_5.matter = .no :=
  missing_iff _ _
example : tests check_4e288de2f90d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第七条（节选）　县级以上地方人民政府文化行政主管部门负责本行政区域内的公共文化服务工作。
直接负责事项
-/
def check_17f09cc88a5e_7 : Rule := ⟨.direct, "县级以上地方人民政府文化行政主管部门", "本行政区域内的公共文化服务工作"⟩
theorem rule_17f09cc88a5e_7 (x : Record) :
    assess check_17f09cc88a5e_7 x = .missing ↔
      x.inScope check_17f09cc88a5e_7.office check_17f09cc88a5e_7.matter = .yes ∧
      allocation check_17f09cc88a5e_7 x = .yes ∧ x.performed check_17f09cc88a5e_7.office check_17f09cc88a5e_7.matter = .no :=
  missing_iff _ _
example : tests check_17f09cc88a5e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第四十四条（节选）　设区的市、县（市、区）、乡镇人民政府负责本辖区内基本公共文化服务保障标准的实施。
直接负责事项
-/
def check_17f09cc88a5e_44 : Rule := ⟨.direct, "设区的市、县（市、区）、乡镇人民政府", "本辖区内基本公共文化服务保障标准的实施"⟩
theorem rule_17f09cc88a5e_44 (x : Record) :
    assess check_17f09cc88a5e_44 x = .missing ↔
      x.inScope check_17f09cc88a5e_44.office check_17f09cc88a5e_44.matter = .yes ∧
      allocation check_17f09cc88a5e_44 x = .yes ∧ x.performed check_17f09cc88a5e_44.office check_17f09cc88a5e_44.matter = .no :=
  missing_iff _ _
example : tests check_17f09cc88a5e_44 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门在各自职责范围内做好公共法律服务及相关工作。
职责分工事项
-/
def check_0c30386814eb_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "做好公共法律服务及相关工作"⟩
theorem rule_0c30386814eb_5 (x : Record) :
    assess check_0c30386814eb_5 x = .missing ↔
      x.inScope check_0c30386814eb_5.office check_0c30386814eb_5.matter = .yes ∧
      allocation check_0c30386814eb_5 x = .yes ∧ x.performed check_0c30386814eb_5.office check_0c30386814eb_5.matter = .no :=
  missing_iff _ _
example : tests check_0c30386814eb_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第六条（节选）　县级以上地方人民政府发展改革、经济和信息化、教育、公安、民政、财政、人力资源社会保障、住房城乡建设、税务、工商、物价等有关部门按照各自职责对公证机构行使公证职能依法予以监督、支持和协助。
职责分工事项
-/
def check_0b7b3c3720a4_6 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、经济和信息化、教育、公安、民政、财政、人力资源社会保障、住房城乡建设、税务、工商、物价等有关部门", "对公证机构行使公证职能依法予以监督、支持和协助"⟩
theorem rule_0b7b3c3720a4_6 (x : Record) :
    assess check_0b7b3c3720a4_6 x = .missing ↔
      x.inScope check_0b7b3c3720a4_6.office check_0b7b3c3720a4_6.matter = .yes ∧
      allocation check_0b7b3c3720a4_6 x = .yes ∧ x.performed check_0b7b3c3720a4_6.office check_0b7b3c3720a4_6.matter = .no :=
  missing_iff _ _
example : tests check_0b7b3c3720a4_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第四条（节选）　县级以上地方人民政府其他有关部门按照各自职责，做好公路相关工作。
职责分工事项
-/
def check_e1ae4f51926f_4 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "做好公路相关工作"⟩
theorem rule_e1ae4f51926f_4 (x : Record) :
    assess check_e1ae4f51926f_4 x = .missing ↔
      x.inScope check_e1ae4f51926f_4.office check_e1ae4f51926f_4.matter = .yes ∧
      allocation check_e1ae4f51926f_4 x = .yes ∧ x.performed check_e1ae4f51926f_4.office check_e1ae4f51926f_4.matter = .no :=
  missing_iff _ _
example : tests check_e1ae4f51926f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第六条（节选）　县级以上地方人民政府卫生健康部门负责统筹推进医养康养结合和老年人健康服务工作。
直接负责事项
-/
def check_56e31841522b_6 : Rule := ⟨.direct, "县级以上地方人民政府卫生健康部门", "统筹推进医养康养结合和老年人健康服务工作"⟩
theorem rule_56e31841522b_6 (x : Record) :
    assess check_56e31841522b_6 x = .missing ↔
      x.inScope check_56e31841522b_6.office check_56e31841522b_6.matter = .yes ∧
      allocation check_56e31841522b_6 x = .yes ∧ x.performed check_56e31841522b_6.office check_56e31841522b_6.matter = .no :=
  missing_iff _ _
example : tests check_56e31841522b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门按照各自职责，共同做好农业机械安全监督管理的相关工作。
职责分工事项
-/
def check_911b9463b56c_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "共同做好农业机械安全监督管理的相关工作"⟩
theorem rule_911b9463b56c_5 (x : Record) :
    assess check_911b9463b56c_5 x = .missing ↔
      x.inScope check_911b9463b56c_5.office check_911b9463b56c_5.matter = .yes ∧
      allocation check_911b9463b56c_5 x = .yes ∧ x.performed check_911b9463b56c_5.office check_911b9463b56c_5.matter = .no :=
  missing_iff _ _
example : tests check_911b9463b56c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第二十一条（节选）　农业机械管理部门负责农业机械的登记、安全检查和技术检验、报废回收及其驾驶、操作人的考试等管理工作。
直接负责事项
-/
def check_6b293e4f4efd_21 : Rule := ⟨.direct, "农业机械管理部门", "农业机械的登记、安全检查和技术检验、报废回收及其驾驶、操作人的考试等管理工作"⟩
theorem rule_6b293e4f4efd_21 (x : Record) :
    assess check_6b293e4f4efd_21 x = .missing ↔
      x.inScope check_6b293e4f4efd_21.office check_6b293e4f4efd_21.matter = .yes ∧
      allocation check_6b293e4f4efd_21 x = .yes ∧ x.performed check_6b293e4f4efd_21.office check_6b293e4f4efd_21.matter = .no :=
  missing_iff _ _
example : tests check_6b293e4f4efd_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第六条（节选）　发展和改革、农业、海洋渔业、林业、水利、国土等部门按照各自职责做好农业综合开发相关工作。
职责分工事项
-/
def check_10687ce7411d_6 : Rule := ⟨.allocated, "发展和改革、农业、海洋渔业、林业、水利、国土等部门", "做好农业综合开发相关工作"⟩
theorem rule_10687ce7411d_6 (x : Record) :
    assess check_10687ce7411d_6 x = .missing ↔
      x.inScope check_10687ce7411d_6.office check_10687ce7411d_6.matter = .yes ∧
      allocation check_10687ce7411d_6 x = .yes ∧ x.performed check_10687ce7411d_6.office check_10687ce7411d_6.matter = .no :=
  missing_iff _ _
example : tests check_10687ce7411d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第五条（节选）　卫生健康部门负责组织开展与食用农产品相关的食品安全事故卫生处理和流行病学调查工作。
直接负责事项
-/
def check_712c51b3bf79_5 : Rule := ⟨.direct, "卫生健康部门", "组织开展与食用农产品相关的食品安全事故卫生处理和流行病学调查工作"⟩
theorem rule_712c51b3bf79_5 (x : Record) :
    assess check_712c51b3bf79_5 x = .missing ↔
      x.inScope check_712c51b3bf79_5.office check_712c51b3bf79_5.matter = .yes ∧
      allocation check_712c51b3bf79_5 x = .yes ∧ x.performed check_712c51b3bf79_5.office check_712c51b3bf79_5.matter = .no :=
  missing_iff _ _
example : tests check_712c51b3bf79_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第五条（节选）　县级以上地方人民政府有关部门按照各自职责做好农村公路相关工作。
职责分工事项
-/
def check_d1053381eeca_5 : Rule := ⟨.allocated, "县级以上地方人民政府有关部门", "做好农村公路相关工作"⟩
theorem rule_d1053381eeca_5 (x : Record) :
    assess check_d1053381eeca_5 x = .missing ↔
      x.inScope check_d1053381eeca_5.office check_d1053381eeca_5.matter = .yes ∧
      allocation check_d1053381eeca_5 x = .yes ∧ x.performed check_d1053381eeca_5.office check_d1053381eeca_5.matter = .no :=
  missing_iff _ _
example : tests check_d1053381eeca_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第七条（节选）　县级以上地方人民政府农村土地承包主管部门（以下简称农村土地承包主管部门）和乡（镇）人民政府负责本行政区域内农村土地承包经营权的保护工作。
直接负责事项
-/
def check_39d80c234802_7 : Rule := ⟨.direct, "县级以上地方人民政府农村土地承包主管部门（以下简称农村土地承包主管部门）和乡（镇）人民政府", "本行政区域内农村土地承包经营权的保护工作"⟩
theorem rule_39d80c234802_7 (x : Record) :
    assess check_39d80c234802_7 x = .missing ↔
      x.inScope check_39d80c234802_7.office check_39d80c234802_7.matter = .yes ∧
      allocation check_39d80c234802_7 x = .yes ∧ x.performed check_39d80c234802_7.office check_39d80c234802_7.matter = .no :=
  missing_iff _ _
example : tests check_39d80c234802_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第五条（节选）　县级以上地方人民政府发展改革、自然资源、生态环境、住房城乡建设等有关部门根据各自职责，做好农村水利的相关工作。
职责分工事项
-/
def check_f9e081984c0b_5 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、自然资源、生态环境、住房城乡建设等有关部门", "做好农村水利的相关工作"⟩
theorem rule_f9e081984c0b_5 (x : Record) :
    assess check_f9e081984c0b_5 x = .missing ↔
      x.inScope check_f9e081984c0b_5.office check_f9e081984c0b_5.matter = .yes ∧
      allocation check_f9e081984c0b_5 x = .yes ∧ x.performed check_f9e081984c0b_5.office check_f9e081984c0b_5.matter = .no :=
  missing_iff _ _
example : tests check_f9e081984c0b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第十九条（节选）　县（市、区）人民政府财政、生态环境、自然资源、交通运输、住房城乡建设、农业农村等有关部门根据各自职责做好农村河道管理和水生态保护的相关工作。
职责分工事项
-/
def check_f9e081984c0b_19 : Rule := ⟨.allocated, "县（市、区）人民政府财政、生态环境、自然资源、交通运输、住房城乡建设、农业农村等有关部门", "做好农村河道管理和水生态保护的相关工作"⟩
theorem rule_f9e081984c0b_19 (x : Record) :
    assess check_f9e081984c0b_19 x = .missing ↔
      x.inScope check_f9e081984c0b_19.office check_f9e081984c0b_19.matter = .yes ∧
      allocation check_f9e081984c0b_19 x = .yes ∧ x.performed check_f9e081984c0b_19.office check_f9e081984c0b_19.matter = .no :=
  missing_iff _ _
example : tests check_f9e081984c0b_19 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第五十条（节选）　县级农村集体资产主管部门、乡镇人民政府负责组织审计人员或者委托有资质的第三方审计机构对辖区内的农村集体经济组织进行审计。
直接负责事项
-/
def check_59d375b99fa9_50 : Rule := ⟨.direct, "县级农村集体资产主管部门、乡镇人民政府", "组织审计人员或者委托有资质的第三方审计机构对辖区内的农村集体经济组织进行审计"⟩
theorem rule_59d375b99fa9_50 (x : Record) :
    assess check_59d375b99fa9_50 x = .missing ↔
      x.inScope check_59d375b99fa9_50.office check_59d375b99fa9_50.matter = .yes ∧
      allocation check_59d375b99fa9_50 x = .yes ∧ x.performed check_59d375b99fa9_50.office check_59d375b99fa9_50.matter = .no :=
  missing_iff _ _
example : tests check_59d375b99fa9_50 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第四十九条（节选）　县级以上地方人民政府经济和信息化、教育、公安、住房城乡建设、卫生、工商行政管理、安全生产监督管理等有关部门在各自职责范围内，对用人单位执行劳动合同制度的情况进行监督管理。
职责分工事项
-/
def check_8878110c6bcf_49 : Rule := ⟨.allocated, "县级以上地方人民政府经济和信息化、教育、公安、住房城乡建设、卫生、工商行政管理、安全生产监督管理等有关部门", "对用人单位执行劳动合同制度的情况进行监督管理"⟩
theorem rule_8878110c6bcf_49 (x : Record) :
    assess check_8878110c6bcf_49 x = .missing ↔
      x.inScope check_8878110c6bcf_49.office check_8878110c6bcf_49.matter = .yes ∧
      allocation check_8878110c6bcf_49 x = .yes ∧ x.performed check_8878110c6bcf_49.office check_8878110c6bcf_49.matter = .no :=
  missing_iff _ _
example : tests check_8878110c6bcf_49 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第七条（节选）　其他有关部门按照各自职责，共同做好华侨捐赠工作。
职责分工事项
-/
def check_920ea95cbe14_7 : Rule := ⟨.allocated, "其他有关部门", "共同做好华侨捐赠工作"⟩
theorem rule_920ea95cbe14_7 (x : Record) :
    assess check_920ea95cbe14_7 x = .missing ↔
      x.inScope check_920ea95cbe14_7.office check_920ea95cbe14_7.matter = .yes ∧
      allocation check_920ea95cbe14_7 x = .yes ∧ x.performed check_920ea95cbe14_7.office check_920ea95cbe14_7.matter = .no :=
  missing_iff _ _
example : tests check_920ea95cbe14_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第四条（节选）　各级发展改革、工业和信息化部门及其他有关部门按照各自的职责范围，负责相应的高新技术工作。
职责分工事项
-/
def check_84326c0042c0_4 : Rule := ⟨.allocated, "各级发展改革、工业和信息化部门及其他有关部门", "负责相应的高新技术工作"⟩
theorem rule_84326c0042c0_4 (x : Record) :
    assess check_84326c0042c0_4 x = .missing ↔
      x.inScope check_84326c0042c0_4.office check_84326c0042c0_4.matter = .yes ∧
      allocation check_84326c0042c0_4 x = .yes ∧ x.performed check_84326c0042c0_4.office check_84326c0042c0_4.matter = .no :=
  missing_iff _ _
example : tests check_84326c0042c0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第三十九条（节选）　公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水利等部门和海事管理机构在各自职责范围内做好建筑垃圾管理相关工作。
职责分工事项
-/
def check_b3896a6eb331_39 : Rule := ⟨.allocated, "公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水利等部门和海事管理机构", "做好建筑垃圾管理相关工作"⟩
theorem rule_b3896a6eb331_39 (x : Record) :
    assess check_b3896a6eb331_39 x = .missing ↔
      x.inScope check_b3896a6eb331_39.office check_b3896a6eb331_39.matter = .yes ∧
      allocation check_b3896a6eb331_39 x = .yes ∧ x.performed check_b3896a6eb331_39.office check_b3896a6eb331_39.matter = .no :=
  missing_iff _ _
example : tests check_b3896a6eb331_39 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第五条（节选）　县级以上地方人民政府农业农村主管部门负责本行政区域内农村宅基地改革和管理有关工作。
直接负责事项
-/
def check_9ab3ca9b6267_5 : Rule := ⟨.direct, "县级以上地方人民政府农业农村主管部门", "本行政区域内农村宅基地改革和管理有关工作"⟩
theorem rule_9ab3ca9b6267_5 (x : Record) :
    assess check_9ab3ca9b6267_5 x = .missing ↔
      x.inScope check_9ab3ca9b6267_5.office check_9ab3ca9b6267_5.matter = .yes ∧
      allocation check_9ab3ca9b6267_5 x = .yes ∧ x.performed check_9ab3ca9b6267_5.office check_9ab3ca9b6267_5.matter = .no :=
  missing_iff _ _
example : tests check_9ab3ca9b6267_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第六条（节选）　农业农村、林业主管部门按照各自职责对耕地、林地等土壤污染防治实施监督管理。
职责分工事项
-/
def check_0a2b1f5bf235_6 : Rule := ⟨.allocated, "农业农村、林业主管部门", "对耕地、林地等土壤污染防治实施监督管理"⟩
theorem rule_0a2b1f5bf235_6 (x : Record) :
    assess check_0a2b1f5bf235_6 x = .missing ↔
      x.inScope check_0a2b1f5bf235_6.office check_0a2b1f5bf235_6.matter = .yes ∧
      allocation check_0a2b1f5bf235_6 x = .yes ∧ x.performed check_0a2b1f5bf235_6.office check_0a2b1f5bf235_6.matter = .no :=
  missing_iff _ _
example : tests check_0a2b1f5bf235_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第五条（节选）　生态环境主管部门负责本行政区域内地下水污染防治监督管理工作。
直接负责事项
-/
def check_3aa230e66e8c_5 : Rule := ⟨.direct, "生态环境主管部门", "本行政区域内地下水污染防治监督管理工作"⟩
theorem rule_3aa230e66e8c_5 (x : Record) :
    assess check_3aa230e66e8c_5 x = .missing ↔
      x.inScope check_3aa230e66e8c_5.office check_3aa230e66e8c_5.matter = .yes ∧
      allocation check_3aa230e66e8c_5 x = .yes ∧ x.performed check_3aa230e66e8c_5.office check_3aa230e66e8c_5.matter = .no :=
  missing_iff _ _
example : tests check_3aa230e66e8c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第五条（节选）　县级以上地方人民政府有关部门按照各自职责做好地方金融相关工作。
职责分工事项
-/
def check_76758f2bcbd7_5 : Rule := ⟨.allocated, "县级以上地方人民政府有关部门", "做好地方金融相关工作"⟩
theorem rule_76758f2bcbd7_5 (x : Record) :
    assess check_76758f2bcbd7_5 x = .missing ↔
      x.inScope check_76758f2bcbd7_5.office check_76758f2bcbd7_5.matter = .yes ∧
      allocation check_76758f2bcbd7_5 x = .yes ∧ x.performed check_76758f2bcbd7_5.office check_76758f2bcbd7_5.matter = .no :=
  missing_iff _ _
example : tests check_76758f2bcbd7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第六条（节选）　县级以上地方人民政府自然资源主管部门负责本行政区域内地质环境保护的监督管理工作。
直接负责事项
-/
def check_e47db444bd04_6 : Rule := ⟨.direct, "县级以上地方人民政府自然资源主管部门", "本行政区域内地质环境保护的监督管理工作"⟩
theorem rule_e47db444bd04_6 (x : Record) :
    assess check_e47db444bd04_6 x = .missing ↔
      x.inScope check_e47db444bd04_6.office check_e47db444bd04_6.matter = .yes ∧
      allocation check_e47db444bd04_6 x = .yes ∧ x.performed check_e47db444bd04_6.office check_e47db444bd04_6.matter = .no :=
  missing_iff _ _
example : tests check_e47db444bd04_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第十三条（节选）　县级以上地方人民政府自然资源主管部门负责本行政区域地质环境监测资料的保存和分析评价。
直接负责事项
-/
def check_e47db444bd04_13 : Rule := ⟨.direct, "县级以上地方人民政府自然资源主管部门", "本行政区域地质环境监测资料的保存和分析评价"⟩
theorem rule_e47db444bd04_13 (x : Record) :
    assess check_e47db444bd04_13 x = .missing ↔
      x.inScope check_e47db444bd04_13.office check_e47db444bd04_13.matter = .yes ∧
      allocation check_e47db444bd04_13 x = .yes ∧ x.performed check_e47db444bd04_13.office check_e47db444bd04_13.matter = .no :=
  missing_iff _ _
example : tests check_e47db444bd04_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门按照各自职责，共同做好城乡供水的相关工作。
职责分工事项
-/
def check_447d787a3cf1_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "共同做好城乡供水的相关工作"⟩
theorem rule_447d787a3cf1_5 (x : Record) :
    assess check_447d787a3cf1_5 x = .missing ↔
      x.inScope check_447d787a3cf1_5.office check_447d787a3cf1_5.matter = .yes ∧
      allocation check_447d787a3cf1_5 x = .yes ∧ x.performed check_447d787a3cf1_5.office check_447d787a3cf1_5.matter = .no :=
  missing_iff _ _
example : tests check_447d787a3cf1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第四条（节选）　其他有关部门按照各自职责，共同做好城乡规划的相关工作。
职责分工事项
-/
def check_29cc7912d1b1_4 : Rule := ⟨.allocated, "其他有关部门", "共同做好城乡规划的相关工作"⟩
theorem rule_29cc7912d1b1_4 (x : Record) :
    assess check_29cc7912d1b1_4 x = .missing ↔
      x.inScope check_29cc7912d1b1_4.office check_29cc7912d1b1_4.matter = .yes ∧
      allocation check_29cc7912d1b1_4 x = .yes ∧ x.performed check_29cc7912d1b1_4.office check_29cc7912d1b1_4.matter = .no :=
  missing_iff _ _
example : tests check_29cc7912d1b1_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门按照各自职责，做好市容环卫管理相关工作。
职责分工事项
-/
def check_1761c1f1f33c_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "做好市容环卫管理相关工作"⟩
theorem rule_1761c1f1f33c_5 (x : Record) :
    assess check_1761c1f1f33c_5 x = .missing ↔
      x.inScope check_1761c1f1f33c_5.office check_1761c1f1f33c_5.matter = .yes ∧
      allocation check_1761c1f1f33c_5 x = .yes ∧ x.performed check_1761c1f1f33c_5.office check_1761c1f1f33c_5.matter = .no :=
  missing_iff _ _
example : tests check_1761c1f1f33c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0
原文节选
第五条（节选）　市、县（市）人民政府房产管理部门、自然资源部门按照各自职责，负责本行政区域内房地产交易活动和不动产登记的监督管理工作。
职责分工事项
-/
def check_6f9de4c4238f_5 : Rule := ⟨.allocated, "市、县（市）人民政府房产管理部门、自然资源部门", "负责本行政区域内房地产交易活动和不动产登记的监督管理工作"⟩
theorem rule_6f9de4c4238f_5 (x : Record) :
    assess check_6f9de4c4238f_5 x = .missing ↔
      x.inScope check_6f9de4c4238f_5.office check_6f9de4c4238f_5.matter = .yes ∧
      allocation check_6f9de4c4238f_5 x = .yes ∧ x.performed check_6f9de4c4238f_5.office check_6f9de4c4238f_5.matter = .no :=
  missing_iff _ _
example : tests check_6f9de4c4238f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第三条（节选）　建制镇人民政府负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_bb839f39828d_3 : Rule := ⟨.direct, "建制镇人民政府", "本行政区域内的城市绿化工作"⟩
theorem rule_bb839f39828d_3 (x : Record) :
    assess check_bb839f39828d_3 x = .missing ↔
      x.inScope check_bb839f39828d_3.office check_bb839f39828d_3.matter = .yes ∧
      allocation check_bb839f39828d_3 x = .yes ∧ x.performed check_bb839f39828d_3.office check_bb839f39828d_3.matter = .no :=
  missing_iff _ _
example : tests check_bb839f39828d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第六条（节选）　乡（镇）人民政府负责本行政区域内基本农田的保护、建设、管理工作。
直接负责事项
-/
def check_34af40edb745_6 : Rule := ⟨.direct, "乡（镇）人民政府", "本行政区域内基本农田的保护、建设、管理工作"⟩
theorem rule_34af40edb745_6 (x : Record) :
    assess check_34af40edb745_6 x = .missing ↔
      x.inScope check_34af40edb745_6.office check_34af40edb745_6.matter = .yes ∧
      allocation check_34af40edb745_6 x = .yes ∧ x.performed check_34af40edb745_6.office check_34af40edb745_6.matter = .no :=
  missing_iff _ _
example : tests check_34af40edb745_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五条（节选）　发展改革、工业和信息化、市场监督管理部门根据各自职责，对能源消耗大气污染防治实施监督管理。
职责分工事项
-/
def check_30fd59594ff7_5 : Rule := ⟨.allocated, "发展改革、工业和信息化、市场监督管理部门", "对能源消耗大气污染防治实施监督管理"⟩
theorem rule_30fd59594ff7_5 (x : Record) :
    assess check_30fd59594ff7_5 x = .missing ↔
      x.inScope check_30fd59594ff7_5.office check_30fd59594ff7_5.matter = .yes ∧
      allocation check_30fd59594ff7_5 x = .yes ∧ x.performed check_30fd59594ff7_5.office check_30fd59594ff7_5.matter = .no :=
  missing_iff _ _
example : tests check_30fd59594ff7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第四十六条（节选）　交通运输主管部门负责推进船舶油气动力改造工作。
直接负责事项
-/
def check_30fd59594ff7_46 : Rule := ⟨.direct, "交通运输主管部门", "推进船舶油气动力改造工作"⟩
theorem rule_30fd59594ff7_46 (x : Record) :
    assess check_30fd59594ff7_46 x = .missing ↔
      x.inScope check_30fd59594ff7_46.office check_30fd59594ff7_46.matter = .yes ∧
      allocation check_30fd59594ff7_46 x = .yes ∧ x.performed check_30fd59594ff7_46.office check_30fd59594ff7_46.matter = .no :=
  missing_iff _ _
example : tests check_30fd59594ff7_46 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省太湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6
原文节选
第五条（节选）　省人民政府建设主管部门负责太湖风景名胜区的监督管理工作。
直接负责事项
-/
def check_7cb34833cf75_5 : Rule := ⟨.direct, "省人民政府建设主管部门", "太湖风景名胜区的监督管理工作"⟩
theorem rule_7cb34833cf75_5 (x : Record) :
    assess check_7cb34833cf75_5 x = .missing ↔
      x.inScope check_7cb34833cf75_5.office check_7cb34833cf75_5.matter = .yes ∧
      allocation check_7cb34833cf75_5 x = .yes ∧ x.performed check_7cb34833cf75_5.office check_7cb34833cf75_5.matter = .no :=
  missing_iff _ _
example : tests check_7cb34833cf75_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第四条（节选）　编制、公安、财政、人力资源社会保障、文化和旅游、卫生健康、疾病预防控制、市场监督管理、体育等部门按照各自职责，共同做好学生体质健康促进工作。
职责分工事项
-/
def check_13606added3b_4 : Rule := ⟨.allocated, "编制、公安、财政、人力资源社会保障、文化和旅游、卫生健康、疾病预防控制、市场监督管理、体育等部门", "共同做好学生体质健康促进工作"⟩
theorem rule_13606added3b_4 (x : Record) :
    assess check_13606added3b_4 x = .missing ↔
      x.inScope check_13606added3b_4.office check_13606added3b_4.matter = .yes ∧
      allocation check_13606added3b_4 x = .yes ∧ x.performed check_13606added3b_4.office check_13606added3b_4.matter = .no :=
  missing_iff _ _
example : tests check_13606added3b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第四条（节选）　县级以上地方各级人民政府工商行政管理部门负责对不正当竞争行为进行监督检查；
直接负责事项
-/
def check_25d9b6c42f86_4 : Rule := ⟨.direct, "县级以上地方各级人民政府工商行政管理部门", "对不正当竞争行为进行监督检查"⟩
theorem rule_25d9b6c42f86_4 (x : Record) :
    assess check_25d9b6c42f86_4 x = .missing ↔
      x.inScope check_25d9b6c42f86_4.office check_25d9b6c42f86_4.matter = .yes ∧
      allocation check_25d9b6c42f86_4 x = .yes ∧ x.performed check_25d9b6c42f86_4.office check_25d9b6c42f86_4.matter = .no :=
  missing_iff _ _
example : tests check_25d9b6c42f86_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第五条（节选）　县级以上地方人民政府发展改革、财政、民政、人力资源社会保障、公安、教育、科技、市场监管、医疗保障等部门在各自职责范围内，做好母婴保健的相关工作。
职责分工事项
-/
def check_74545fd0383b_5 : Rule := ⟨.allocated, "县级以上地方人民政府发展改革、财政、民政、人力资源社会保障、公安、教育、科技、市场监管、医疗保障等部门", "做好母婴保健的相关工作"⟩
theorem rule_74545fd0383b_5 (x : Record) :
    assess check_74545fd0383b_5 x = .missing ↔
      x.inScope check_74545fd0383b_5.office check_74545fd0383b_5.matter = .yes ∧
      allocation check_74545fd0383b_5 x = .yes ∧ x.performed check_74545fd0383b_5.office check_74545fd0383b_5.matter = .no :=
  missing_iff _ _
example : tests check_74545fd0383b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第六条（节选）　县级以上地方人民政府负责妇女儿童工作的机构组织、协调、指导、督促有关部门和单位做好家庭教育工作。
直接负责事项
-/
def check_fe8beeab724c_6 : Rule := ⟨.direct, "县级以上地方人民政府", "妇女儿童工作的机构组织、协调、指导、督促有关部门和单位做好家庭教育工作"⟩
theorem rule_fe8beeab724c_6 (x : Record) :
    assess check_fe8beeab724c_6 x = .missing ↔
      x.inScope check_fe8beeab724c_6.office check_fe8beeab724c_6.matter = .yes ∧
      allocation check_fe8beeab724c_6 x = .yes ∧ x.performed check_fe8beeab724c_6.office check_fe8beeab724c_6.matter = .no :=
  missing_iff _ _
example : tests check_fe8beeab724c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第四条（节选）　县级以上地方人民政府有关部门依照各自职责，负责广告审查和管理工作。
职责分工事项
-/
def check_48cf6f57df5d_4 : Rule := ⟨.allocated, "县级以上地方人民政府有关部门", "负责广告审查和管理工作"⟩
theorem rule_48cf6f57df5d_4 (x : Record) :
    assess check_48cf6f57df5d_4 x = .missing ↔
      x.inScope check_48cf6f57df5d_4.office check_48cf6f57df5d_4.matter = .yes ∧
      allocation check_48cf6f57df5d_4 x = .yes ∧ x.performed check_48cf6f57df5d_4.office check_48cf6f57df5d_4.matter = .no :=
  missing_iff _ _
example : tests check_48cf6f57df5d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第四条（节选）　县级以上地方人民政府广播电视行政部门负责本行政区域内广播电视管理工作。
直接负责事项
-/
def check_5d84512d94fc_4 : Rule := ⟨.direct, "县级以上地方人民政府广播电视行政部门", "本行政区域内广播电视管理工作"⟩
theorem rule_5d84512d94fc_4 (x : Record) :
    assess check_5d84512d94fc_4 x = .missing ↔
      x.inScope check_5d84512d94fc_4.office check_5d84512d94fc_4.matter = .yes ∧
      allocation check_5d84512d94fc_4 x = .yes ∧ x.performed check_5d84512d94fc_4.office check_5d84512d94fc_4.matter = .no :=
  missing_iff _ _
example : tests check_5d84512d94fc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十七条（节选）　设区的市、县（市、区）广播电视行政部门负责本辖区内广播电视基本公共服务目录的实施。
直接负责事项
-/
def check_5d84512d94fc_37 : Rule := ⟨.direct, "设区的市、县（市、区）广播电视行政部门", "本辖区内广播电视基本公共服务目录的实施"⟩
theorem rule_5d84512d94fc_37 (x : Record) :
    assess check_5d84512d94fc_37 x = .missing ↔
      x.inScope check_5d84512d94fc_37.office check_5d84512d94fc_37.matter = .yes ∧
      allocation check_5d84512d94fc_37 x = .yes ∧ x.performed check_5d84512d94fc_37.office check_5d84512d94fc_37.matter = .no :=
  missing_iff _ _
example : tests check_5d84512d94fc_37 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第五条（节选）　县级以上水利、交通、电力、邮政、电信等部门按照各自的职责，负责有关专业建设工程项目的监督管理工作。
职责分工事项
-/
def check_1c8035c2d78a_5 : Rule := ⟨.allocated, "县级以上水利、交通、电力、邮政、电信等部门", "负责有关专业建设工程项目的监督管理工作"⟩
theorem rule_1c8035c2d78a_5 (x : Record) :
    assess check_1c8035c2d78a_5 x = .missing ↔
      x.inScope check_1c8035c2d78a_5.office check_1c8035c2d78a_5.matter = .yes ∧
      allocation check_1c8035c2d78a_5 x = .yes ∧ x.performed check_1c8035c2d78a_5.office check_1c8035c2d78a_5.matter = .no :=
  missing_iff _ _
example : tests check_1c8035c2d78a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e
原文节选
第四条（节选）　县级以上地方人民政府其他有关部门按照各自职责，做好开发区的相关工作。
职责分工事项
-/
def check_4b9c0512a750_4 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "做好开发区的相关工作"⟩
theorem rule_4b9c0512a750_4 (x : Record) :
    assess check_4b9c0512a750_4 x = .missing ↔
      x.inScope check_4b9c0512a750_4.office check_4b9c0512a750_4.matter = .yes ∧
      allocation check_4b9c0512a750_4 x = .yes ∧ x.performed check_4b9c0512a750_4.office check_4b9c0512a750_4.matter = .no :=
  missing_iff _ _
example : tests check_4b9c0512a750_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第四十一条（节选）　公安、交通运输等部门应当根据各自职责，做好收费公路重大自然灾害和重特大交通事故等突发事件的应急处置。
职责分工事项
-/
def check_1fe930c4113d_41 : Rule := ⟨.allocated, "公安、交通运输等部门", "做好收费公路重大自然灾害和重特大交通事故等突发事件的应急处置"⟩
theorem rule_1fe930c4113d_41 (x : Record) :
    assess check_1fe930c4113d_41 x = .missing ↔
      x.inScope check_1fe930c4113d_41.office check_1fe930c4113d_41.matter = .yes ∧
      allocation check_1fe930c4113d_41 x = .yes ∧ x.performed check_1fe930c4113d_41.office check_1fe930c4113d_41.matter = .no :=
  missing_iff _ _
example : tests check_1fe930c4113d_41 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第五条（节选）　省网信部门负责统筹协调网络安全、网络数据安全、个人信息保护和相关监督管理工作。
直接负责事项
-/
def check_fbaa91550a49_5 : Rule := ⟨.direct, "省网信部门", "统筹协调网络安全、网络数据安全、个人信息保护和相关监督管理工作"⟩
theorem rule_fbaa91550a49_5 (x : Record) :
    assess check_fbaa91550a49_5 x = .missing ↔
      x.inScope check_fbaa91550a49_5.office check_fbaa91550a49_5.matter = .yes ∧
      allocation check_fbaa91550a49_5 x = .yes ∧ x.performed check_fbaa91550a49_5.office check_fbaa91550a49_5.matter = .no :=
  missing_iff _ _
example : tests check_fbaa91550a49_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六条（节选）　设区的市、县（市、区）数据主管部门负责统筹推进本行政区域内数据工作。
直接负责事项
-/
def check_6b8312be9606_6 : Rule := ⟨.direct, "设区的市、县（市、区）数据主管部门", "统筹推进本行政区域内数据工作"⟩
theorem rule_6b8312be9606_6 (x : Record) :
    assess check_6b8312be9606_6 x = .missing ↔
      x.inScope check_6b8312be9606_6.office check_6b8312be9606_6.matter = .yes ∧
      allocation check_6b8312be9606_6 x = .yes ∧ x.performed check_6b8312be9606_6.office check_6b8312be9606_6.matter = .no :=
  missing_iff _ _
example : tests check_6b8312be9606_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三十一条（节选）　发展改革、数据、市场监管等部门按照各自职责，对数据交易价格行为实施管理和监督。
职责分工事项
-/
def check_6b8312be9606_31 : Rule := ⟨.allocated, "发展改革、数据、市场监管等部门", "对数据交易价格行为实施管理和监督"⟩
theorem rule_6b8312be9606_31 (x : Record) :
    assess check_6b8312be9606_31 x = .missing ↔
      x.inScope check_6b8312be9606_31.office check_6b8312be9606_31.matter = .yes ∧
      allocation check_6b8312be9606_31 x = .yes ∧ x.performed check_6b8312be9606_31.office check_6b8312be9606_31.matter = .no :=
  missing_iff _ _
example : tests check_6b8312be9606_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第三条（节选）　其他有关部门在各自的职责范围内，共同做好文物保护的有关工作。
职责分工事项
-/
def check_42e7901bd425_3 : Rule := ⟨.allocated, "其他有关部门", "共同做好文物保护的有关工作"⟩
theorem rule_42e7901bd425_3 (x : Record) :
    assess check_42e7901bd425_3 x = .missing ↔
      x.inScope check_42e7901bd425_3.office check_42e7901bd425_3.matter = .yes ∧
      allocation check_42e7901bd425_3 x = .yes ∧ x.performed check_42e7901bd425_3.office check_42e7901bd425_3.matter = .no :=
  missing_iff _ _
example : tests check_42e7901bd425_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第三条（节选）　县级以上地方人民政府交通运输主管部门负责本行政区域内的机动车维修管理工作。
直接负责事项
-/
def check_dfc0bd9a91ff_3 : Rule := ⟨.direct, "县级以上地方人民政府交通运输主管部门", "本行政区域内的机动车维修管理工作"⟩
theorem rule_dfc0bd9a91ff_3 (x : Record) :
    assess check_dfc0bd9a91ff_3 x = .missing ↔
      x.inScope check_dfc0bd9a91ff_3.office check_dfc0bd9a91ff_3.matter = .yes ∧
      allocation check_dfc0bd9a91ff_3 x = .yes ∧ x.performed check_dfc0bd9a91ff_3.office check_dfc0bd9a91ff_3.matter = .no :=
  missing_iff _ _
example : tests check_dfc0bd9a91ff_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第六条（节选）　民政、公安、司法行政、财政、农业农村等部门在各自职责范围内做好村民委员会选举保障工作。
职责分工事项
-/
def check_64d5cea611c1_6 : Rule := ⟨.allocated, "民政、公安、司法行政、财政、农业农村等部门", "做好村民委员会选举保障工作"⟩
theorem rule_64d5cea611c1_6 (x : Record) :
    assess check_64d5cea611c1_6 x = .missing ↔
      x.inScope check_64d5cea611c1_6.office check_64d5cea611c1_6.matter = .yes ∧
      allocation check_64d5cea611c1_6 x = .yes ∧ x.performed check_64d5cea611c1_6.office check_64d5cea611c1_6.matter = .no :=
  missing_iff _ _
example : tests check_64d5cea611c1_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第五条（节选）　县级以上地方人民政府民政部门负责本行政区域内殡葬管理工作。
直接负责事项
-/
def check_13b1277af2ef_5 : Rule := ⟨.direct, "县级以上地方人民政府民政部门", "本行政区域内殡葬管理工作"⟩
theorem rule_13b1277af2ef_5 (x : Record) :
    assess check_13b1277af2ef_5 x = .missing ↔
      x.inScope check_13b1277af2ef_5.office check_13b1277af2ef_5.matter = .yes ∧
      allocation check_13b1277af2ef_5 x = .yes ∧ x.performed check_13b1277af2ef_5.office check_13b1277af2ef_5.matter = .no :=
  missing_iff _ _
example : tests check_13b1277af2ef_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五条（节选）　发展改革、经济和信息化、公安、财政、国土资源、环境保护、住房城乡建设、规划、商务、税务、工商、安全生产监督、口岸等行政管理部门应当按照各自职责，做好民用航空的相关管理与服务工作。
职责分工事项
-/
def check_7995fee0d640_5 : Rule := ⟨.allocated, "发展改革、经济和信息化、公安、财政、国土资源、环境保护、住房城乡建设、规划、商务、税务、工商、安全生产监督、口岸等行政管理部门", "做好民用航空的相关管理与服务工作"⟩
theorem rule_7995fee0d640_5 (x : Record) :
    assess check_7995fee0d640_5 x = .missing ↔
      x.inScope check_7995fee0d640_5.office check_7995fee0d640_5.matter = .yes ∧
      allocation check_7995fee0d640_5 x = .yes ∧ x.performed check_7995fee0d640_5.office check_7995fee0d640_5.matter = .no :=
  missing_iff _ _
example : tests check_7995fee0d640_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第五条（节选）　发展改革部门负责统筹协调本行政区域内促进民营经济发展工作。
直接负责事项
-/
def check_4db926376db4_5 : Rule := ⟨.direct, "发展改革部门", "统筹协调本行政区域内促进民营经济发展工作"⟩
theorem rule_4db926376db4_5 (x : Record) :
    assess check_4db926376db4_5 x = .missing ↔
      x.inScope check_4db926376db4_5.office check_4db926376db4_5.matter = .yes ∧
      allocation check_4db926376db4_5 x = .yes ∧ x.performed check_4db926376db4_5.office check_4db926376db4_5.matter = .no :=
  missing_iff _ _
example : tests check_4db926376db4_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第五条（节选）　交通运输、水利、渔业、农业、环境保护、国土资源、安全生产监督、质量技术监督等部门按照各自职责，协助做好水域治安管理工作。
职责分工事项
-/
def check_0ff3dfd51d73_5 : Rule := ⟨.allocated, "交通运输、水利、渔业、农业、环境保护、国土资源、安全生产监督、质量技术监督等部门", "协助做好水域治安管理工作"⟩
theorem rule_0ff3dfd51d73_5 (x : Record) :
    assess check_0ff3dfd51d73_5 x = .missing ↔
      x.inScope check_0ff3dfd51d73_5.office check_0ff3dfd51d73_5.matter = .yes ∧
      allocation check_0ff3dfd51d73_5 x = .yes ∧ x.performed check_0ff3dfd51d73_5.office check_0ff3dfd51d73_5.matter = .no :=
  missing_iff _ _
example : tests check_0ff3dfd51d73_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第十五条（节选）　省水行政主管部门负责全省水库注册登记的统一管理工作。
直接负责事项
-/
def check_d62f180aa3a4_15 : Rule := ⟨.direct, "省水行政主管部门", "全省水库注册登记的统一管理工作"⟩
theorem rule_d62f180aa3a4_15 (x : Record) :
    assess check_d62f180aa3a4_15 x = .missing ↔
      x.inScope check_d62f180aa3a4_15.office check_d62f180aa3a4_15.matter = .yes ∧
      allocation check_d62f180aa3a4_15 x = .yes ∧ x.performed check_d62f180aa3a4_15.office check_d62f180aa3a4_15.matter = .no :=
  missing_iff _ _
example : tests check_d62f180aa3a4_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第五条（节选）　自然资源、住房城乡建设、交通运输、水行政、农业农村、卫生健康、林业等主管部门和海事管理机构按照各自职责，做好水污染防治相关工作。
职责分工事项
-/
def check_68c7c935e7ba_5 : Rule := ⟨.allocated, "自然资源、住房城乡建设、交通运输、水行政、农业农村、卫生健康、林业等主管部门和海事管理机构", "做好水污染防治相关工作"⟩
theorem rule_68c7c935e7ba_5 (x : Record) :
    assess check_68c7c935e7ba_5 x = .missing ↔
      x.inScope check_68c7c935e7ba_5.office check_68c7c935e7ba_5.matter = .yes ∧
      allocation check_68c7c935e7ba_5 x = .yes ∧ x.performed check_68c7c935e7ba_5.office check_68c7c935e7ba_5.matter = .no :=
  missing_iff _ _
example : tests check_68c7c935e7ba_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
原文节选
第五条（节选）　省人民政府水行政主管部门负责全省水资源的统一管理和监督工作。
直接负责事项
-/
def check_2ec49ccdef84_5 : Rule := ⟨.direct, "省人民政府水行政主管部门", "全省水资源的统一管理和监督工作"⟩
theorem rule_2ec49ccdef84_5 (x : Record) :
    assess check_2ec49ccdef84_5 x = .missing ↔
      x.inScope check_2ec49ccdef84_5.office check_2ec49ccdef84_5.matter = .yes ∧
      allocation check_2ec49ccdef84_5 x = .yes ∧ x.performed check_2ec49ccdef84_5.office check_2ec49ccdef84_5.matter = .no :=
  missing_iff _ _
example : tests check_2ec49ccdef84_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第五条（节选）　县级以上地方人民政府其他有关部门根据各自职责做好河道管理的有关工作。
职责分工事项
-/
def check_8acff79b0580_5 : Rule := ⟨.allocated, "县级以上地方人民政府其他有关部门", "做好河道管理的有关工作"⟩
theorem rule_8acff79b0580_5 (x : Record) :
    assess check_8acff79b0580_5 x = .missing ↔
      x.inScope check_8acff79b0580_5.office check_8acff79b0580_5.matter = .yes ∧
      allocation check_8acff79b0580_5 x = .yes ∧ x.performed check_8acff79b0580_5.office check_8acff79b0580_5.matter = .no :=
  missing_iff _ _
example : tests check_8acff79b0580_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第三十九条（节选）　公安机关负责依法查处河道采砂活动中的违法行为。
直接负责事项
-/
def check_8acff79b0580_39 : Rule := ⟨.direct, "公安机关", "依法查处河道采砂活动中的违法行为"⟩
theorem rule_8acff79b0580_39 (x : Record) :
    assess check_8acff79b0580_39 x = .missing ↔
      x.inScope check_8acff79b0580_39.office check_8acff79b0580_39.matter = .yes ∧
      allocation check_8acff79b0580_39 x = .yes ∧ x.performed check_8acff79b0580_39.office check_8acff79b0580_39.matter = .no :=
  missing_iff _ _
example : tests check_8acff79b0580_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省洪泽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a
原文节选
第十九条（节选）　省洪泽湖水利工程管理机构负责网格化管理机制运行的具体协调、指导和考核。
直接负责事项
-/
def check_5e510dac9013_19 : Rule := ⟨.direct, "省洪泽湖水利工程管理机构", "网格化管理机制运行的具体协调、指导和考核"⟩
theorem rule_5e510dac9013_19 (x : Record) :
    assess check_5e510dac9013_19 x = .missing ↔
      x.inScope check_5e510dac9013_19.office check_5e510dac9013_19.matter = .yes ∧
      allocation check_5e510dac9013_19 x = .yes ∧ x.performed check_5e510dac9013_19.office check_5e510dac9013_19.matter = .no :=
  missing_iff _ _
example : tests check_5e510dac9013_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594
原文节选
第六条（节选）　省测绘地理信息主管部门负责管理省级基础测绘。
直接负责事项
-/
def check_c6c452e0011e_6 : Rule := ⟨.direct, "省测绘地理信息主管部门", "管理省级基础测绘"⟩
theorem rule_c6c452e0011e_6 (x : Record) :
    assess check_c6c452e0011e_6 x = .missing ↔
      x.inScope check_c6c452e0011e_6.office check_c6c452e0011e_6.matter = .yes ∧
      allocation check_c6c452e0011e_6 x = .yes ∧ x.performed check_c6c452e0011e_6.office check_c6c452e0011e_6.matter = .no :=
  missing_iff _ _
example : tests check_c6c452e0011e_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第四条（节选）　地方各级人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_01a9c73ee46d_4 : Rule := ⟨.direct, "地方各级人民政府", "本行政区域内的消防工作"⟩
theorem rule_01a9c73ee46d_4 (x : Record) :
    assess check_01a9c73ee46d_4 x = .missing ↔
      x.inScope check_01a9c73ee46d_4.office check_01a9c73ee46d_4.matter = .yes ∧
      allocation check_01a9c73ee46d_4 x = .yes ∧ x.performed check_01a9c73ee46d_4.office check_01a9c73ee46d_4.matter = .no :=
  missing_iff _ _
example : tests check_01a9c73ee46d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第四条（节选）　公安、市场监管、水利、交通运输、生态环境、自然资源、应急管理、海事、海警等有关部门、机构按照各自职责，协同渔业渔政主管部门做好渔业监督管理工作。
职责分工事项
-/
def check_9467bd115ba2_4 : Rule := ⟨.allocated, "公安、市场监管、水利、交通运输、生态环境、自然资源、应急管理、海事、海警等有关部门、机构", "协同渔业渔政主管部门做好渔业监督管理工作"⟩
theorem rule_9467bd115ba2_4 (x : Record) :
    assess check_9467bd115ba2_4 x = .missing ↔
      x.inScope check_9467bd115ba2_4.office check_9467bd115ba2_4.matter = .yes ∧
      allocation check_9467bd115ba2_4 x = .yes ∧ x.performed check_9467bd115ba2_4.office check_9467bd115ba2_4.matter = .no :=
  missing_iff _ _
example : tests check_9467bd115ba2_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第三十一条（节选）　承担机场、铁路执法工作的机构按照各自职责负责对有关公共交通工具及其相关公共场所控制吸烟工作的监督管理。
职责分工事项
-/
def check_2229c3ad0e74_31 : Rule := ⟨.allocated, "承担机场、铁路执法工作的机构", "负责对有关公共交通工具及其相关公共场所控制吸烟工作的监督管理"⟩
theorem rule_2229c3ad0e74_31 (x : Record) :
    assess check_2229c3ad0e74_31 x = .missing ↔
      x.inScope check_2229c3ad0e74_31.office check_2229c3ad0e74_31.matter = .yes ∧
      allocation check_2229c3ad0e74_31 x = .yes ∧ x.performed check_2229c3ad0e74_31.office check_2229c3ad0e74_31.matter = .no :=
  missing_iff _ _
example : tests check_2229c3ad0e74_31 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348
原文节选
第五条（节选）　县级以上地方人民政府特种设备安全监督管理部门负责本行政区域内特种设备的安全监督管理工作。
直接负责事项
-/
def check_0f7841316b79_5 : Rule := ⟨.direct, "县级以上地方人民政府特种设备安全监督管理部门", "本行政区域内特种设备的安全监督管理工作"⟩
theorem rule_0f7841316b79_5 (x : Record) :
    assess check_0f7841316b79_5 x = .missing ↔
      x.inScope check_0f7841316b79_5.office check_0f7841316b79_5.matter = .yes ∧
      allocation check_0f7841316b79_5 x = .yes ∧ x.performed check_0f7841316b79_5.office check_0f7841316b79_5.matter = .no :=
  missing_iff _ _
example : tests check_0f7841316b79_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第五条（节选）　各级财政、医疗保障、教育、公安、市场监督管理、人力资源社会保障、广播电视、文化和旅游等部门应当按照各自的职责，协同做好献血工作。
职责分工事项
-/
def check_1d40a7474914_5 : Rule := ⟨.allocated, "各级财政、医疗保障、教育、公安、市场监督管理、人力资源社会保障、广播电视、文化和旅游等部门", "协同做好献血工作"⟩
theorem rule_1d40a7474914_5 (x : Record) :
    assess check_1d40a7474914_5 x = .missing ↔
      x.inScope check_1d40a7474914_5.office check_1d40a7474914_5.matter = .yes ∧
      allocation check_1d40a7474914_5 x = .yes ∧ x.performed check_1d40a7474914_5.office check_1d40a7474914_5.matter = .no :=
  missing_iff _ _
example : tests check_1d40a7474914_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省生产经营单位安全风险管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc
原文节选
第五条（节选）　其他有关行业领域的主管部门在各自职责范围内，对本行业领域生产经营单位安全风险管理工作实施管理。
职责分工事项
-/
def check_b926d136596c_5 : Rule := ⟨.allocated, "其他有关行业领域的主管部门", "对本行业领域生产经营单位安全风险管理工作实施管理"⟩
theorem rule_b926d136596c_5 (x : Record) :
    assess check_b926d136596c_5 x = .missing ↔
      x.inScope check_b926d136596c_5.office check_b926d136596c_5.matter = .yes ∧
      allocation check_b926d136596c_5 x = .yes ∧ x.performed check_b926d136596c_5.office check_b926d136596c_5.matter = .no :=
  missing_iff _ _
example : tests check_b926d136596c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第五条（节选）　县级以上地方人民政府林业行政主管部门负责本行政区域内的生态公益林工作。
直接负责事项
-/
def check_d0f5e6a79d4f_5 : Rule := ⟨.direct, "县级以上地方人民政府林业行政主管部门", "本行政区域内的生态公益林工作"⟩
theorem rule_d0f5e6a79d4f_5 (x : Record) :
    assess check_d0f5e6a79d4f_5 x = .missing ↔
      x.inScope check_d0f5e6a79d4f_5.office check_d0f5e6a79d4f_5.matter = .yes ∧
      allocation check_d0f5e6a79d4f_5 x = .yes ∧ x.performed check_d0f5e6a79d4f_5.office check_d0f5e6a79d4f_5.matter = .no :=
  missing_iff _ _
example : tests check_d0f5e6a79d4f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第六条（节选）　卫生健康（疾病预防控制）部门负责本行政区域内生活饮用水的卫生监督管理工作。
直接负责事项
-/
def check_9ee561c83228_6 : Rule := ⟨.direct, "卫生健康（疾病预防控制）部门", "本行政区域内生活饮用水的卫生监督管理工作"⟩
theorem rule_9ee561c83228_6 (x : Record) :
    assess check_9ee561c83228_6 x = .missing ↔
      x.inScope check_9ee561c83228_6.office check_9ee561c83228_6.matter = .yes ∧
      allocation check_9ee561c83228_6 x = .yes ∧ x.performed check_9ee561c83228_6.office check_9ee561c83228_6.matter = .no :=
  missing_iff _ _
example : tests check_9ee561c83228_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第五条（节选）　农业农村、林业主管部门在各自职责范围内对野生动植物保护、生物遗传资源保护、外来入侵物种防控等生物多样性保护实施监督管理。
职责分工事项
-/
def check_022ee3b00685_5 : Rule := ⟨.allocated, "农业农村、林业主管部门", "对野生动植物保护、生物遗传资源保护、外来入侵物种防控等生物多样性保护实施监督管理"⟩
theorem rule_022ee3b00685_5 (x : Record) :
    assess check_022ee3b00685_5 x = .missing ↔
      x.inScope check_022ee3b00685_5.office check_022ee3b00685_5.matter = .yes ∧
      allocation check_022ee3b00685_5 x = .yes ∧ x.performed check_022ee3b00685_5.office check_022ee3b00685_5.matter = .no :=
  missing_iff _ _
example : tests check_022ee3b00685_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第五条（节选）　市场监督管理、知识产权、农业农村、文化和旅游、林业等部门按照各自职责，依法查处专利、商标、地理标志、商业秘密、著作权、植物新品种等领域的知识产权违法行为。
职责分工事项
-/
def check_62f02681b3e1_5 : Rule := ⟨.allocated, "市场监督管理、知识产权、农业农村、文化和旅游、林业等部门", "依法查处专利、商标、地理标志、商业秘密、著作权、植物新品种等领域的知识产权违法行为"⟩
theorem rule_62f02681b3e1_5 (x : Record) :
    assess check_62f02681b3e1_5 x = .missing ↔
      x.inScope check_62f02681b3e1_5.office check_62f02681b3e1_5.matter = .yes ∧
      allocation check_62f02681b3e1_5 x = .yes ∧ x.performed check_62f02681b3e1_5.office check_62f02681b3e1_5.matter = .no :=
  missing_iff _ _
example : tests check_62f02681b3e1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第五十三条（节选）　知识产权部门负责指导、协调知识产权评议工作。
直接负责事项
-/
def check_62f02681b3e1_53 : Rule := ⟨.direct, "知识产权部门", "指导、协调知识产权评议工作"⟩
theorem rule_62f02681b3e1_53 (x : Record) :
    assess check_62f02681b3e1_53 x = .missing ↔
      x.inScope check_62f02681b3e1_53.office check_62f02681b3e1_53.matter = .yes ∧
      allocation check_62f02681b3e1_53 x = .yes ∧ x.performed check_62f02681b3e1_53.office check_62f02681b3e1_53.matter = .no :=
  missing_iff _ _
example : tests check_62f02681b3e1_53 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第八条（节选）　社会保险费征收机构、社会保险经办机构、社会保险基金财政专户管理机构按照各自职责，对社会保险基金的征缴、支付和管理情况进行稽核检查。
职责分工事项
-/
def check_c4ffbea6240c_8 : Rule := ⟨.allocated, "社会保险费征收机构、社会保险经办机构、社会保险基金财政专户管理机构", "对社会保险基金的征缴、支付和管理情况进行稽核检查"⟩
theorem rule_c4ffbea6240c_8 (x : Record) :
    assess check_c4ffbea6240c_8 x = .missing ↔
      x.inScope check_c4ffbea6240c_8.office check_c4ffbea6240c_8.matter = .yes ∧
      allocation check_c4ffbea6240c_8 x = .yes ∧ x.performed check_c4ffbea6240c_8.office check_c4ffbea6240c_8.matter = .no :=
  missing_iff _ _
example : tests check_c4ffbea6240c_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第二十七条（节选）　财政部门、社会保险行政部门、中国人民银行分支机构应当按照各自职责，对社会保险基金银行账户的开立、使用情况进行监督检查。
职责分工事项
-/
def check_c4ffbea6240c_27 : Rule := ⟨.allocated, "财政部门、社会保险行政部门、中国人民银行分支机构", "对社会保险基金银行账户的开立、使用情况进行监督检查"⟩
theorem rule_c4ffbea6240c_27 (x : Record) :
    assess check_c4ffbea6240c_27 x = .missing ↔
      x.inScope check_c4ffbea6240c_27.office check_c4ffbea6240c_27.matter = .yes ∧
      allocation check_c4ffbea6240c_27 x = .yes ∧ x.performed check_c4ffbea6240c_27.office check_c4ffbea6240c_27.matter = .no :=
  missing_iff _ _
example : tests check_c4ffbea6240c_27 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第六条（节选）　县级以上地方人民政府社会保险行政部门负责本行政区域内社会保险费征缴管理和监督检查工作。
直接负责事项
-/
def check_5503d16dbad6_6 : Rule := ⟨.direct, "县级以上地方人民政府社会保险行政部门", "本行政区域内社会保险费征缴管理和监督检查工作"⟩
theorem rule_5503d16dbad6_6 (x : Record) :
    assess check_5503d16dbad6_6 x = .missing ↔
      x.inScope check_5503d16dbad6_6.office check_5503d16dbad6_6.matter = .yes ∧
      allocation check_5503d16dbad6_6 x = .yes ∧ x.performed check_5503d16dbad6_6.office check_5503d16dbad6_6.matter = .no :=
  missing_iff _ _
example : tests check_5503d16dbad6_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第六条（节选）　人民法院、人民检察院、公安机关和其他有关部门依照各自职责，依法做好社区矫正工作。
职责分工事项
-/
def check_a6691669b07e_6 : Rule := ⟨.allocated, "人民法院、人民检察院、公安机关和其他有关部门", "依法做好社区矫正工作"⟩
theorem rule_a6691669b07e_6 (x : Record) :
    assess check_a6691669b07e_6 x = .missing ↔
      x.inScope check_a6691669b07e_6.office check_a6691669b07e_6.matter = .yes ∧
      allocation check_a6691669b07e_6 x = .yes ∧ x.performed check_a6691669b07e_6.office check_a6691669b07e_6.matter = .no :=
  missing_iff _ _
example : tests check_a6691669b07e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第五条（节选）　县级以上地方人民政府相关部门在各自职责范围内负责粮食流通及其安全保障和监督管理相关工作。
职责分工事项
-/
def check_41ab8e815aa6_5 : Rule := ⟨.allocated, "县级以上地方人民政府相关部门", "负责粮食流通及其安全保障和监督管理相关工作"⟩
theorem rule_41ab8e815aa6_5 (x : Record) :
    assess check_41ab8e815aa6_5 x = .missing ↔
      x.inScope check_41ab8e815aa6_5.office check_41ab8e815aa6_5.matter = .yes ∧
      allocation check_41ab8e815aa6_5 x = .yes ∧ x.performed check_41ab8e815aa6_5.office check_41ab8e815aa6_5.matter = .no :=
  missing_iff _ _
example : tests check_41ab8e815aa6_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第六条（节选）　教育部门负责建立学历教育、继续教育相结合的精神卫生人才培养制度；
直接负责事项
-/
def check_ac36e71ba5c1_6 : Rule := ⟨.direct, "教育部门", "建立学历教育、继续教育相结合的精神卫生人才培养制度"⟩
theorem rule_ac36e71ba5c1_6 (x : Record) :
    assess check_ac36e71ba5c1_6 x = .missing ↔
      x.inScope check_ac36e71ba5c1_6.office check_ac36e71ba5c1_6.matter = .yes ∧
      allocation check_ac36e71ba5c1_6 x = .yes ∧ x.performed check_ac36e71ba5c1_6.office check_ac36e71ba5c1_6.matter = .no :=
  missing_iff _ _
example : tests check_ac36e71ba5c1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第六条（节选）　设区的市、县（市、区）宣传部门负责红色资源保护利用的协调指导、督促检查等工作。
直接负责事项
-/
def check_0b778cd6cc46_6 : Rule := ⟨.direct, "设区的市、县（市、区）宣传部门", "红色资源保护利用的协调指导、督促检查等工作"⟩
theorem rule_0b778cd6cc46_6 (x : Record) :
    assess check_0b778cd6cc46_6 x = .missing ↔
      x.inScope check_0b778cd6cc46_6.office check_0b778cd6cc46_6.matter = .yes ∧
      allocation check_0b778cd6cc46_6 x = .yes ∧ x.performed check_0b778cd6cc46_6.office check_0b778cd6cc46_6.matter = .no :=
  missing_iff _ _
example : tests check_0b778cd6cc46_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第七条（节选）　退役军人部门负责与英雄烈士相关的红色资源保护利用工作。
直接负责事项
-/
def check_0b778cd6cc46_7 : Rule := ⟨.direct, "退役军人部门", "与英雄烈士相关的红色资源保护利用工作"⟩
theorem rule_0b778cd6cc46_7 (x : Record) :
    assess check_0b778cd6cc46_7 x = .missing ↔
      x.inScope check_0b778cd6cc46_7.office check_0b778cd6cc46_7.matter = .yes ∧
      allocation check_0b778cd6cc46_7 x = .yes ∧ x.performed check_0b778cd6cc46_7.office check_0b778cd6cc46_7.matter = .no :=
  missing_iff _ _
example : tests check_0b778cd6cc46_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第五条（节选）　政府统计机构负责本行政区域内统计工作的组织实施、管理协调和监督检查。
直接负责事项
-/
def check_b2af5621c42d_5 : Rule := ⟨.direct, "政府统计机构", "本行政区域内统计工作的组织实施、管理协调和监督检查"⟩
theorem rule_b2af5621c42d_5 (x : Record) :
    assess check_b2af5621c42d_5 x = .missing ↔
      x.inScope check_b2af5621c42d_5.office check_b2af5621c42d_5.matter = .yes ∧
      allocation check_b2af5621c42d_5 x = .yes ∧ x.performed check_b2af5621c42d_5.office check_b2af5621c42d_5.matter = .no :=
  missing_iff _ _
example : tests check_b2af5621c42d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第五条（节选）　县级以上地方人民政府建设主管部门负责本行政区域内绿色建筑活动的指导和监督管理工作。
直接负责事项
-/
def check_8714c60de370_5 : Rule := ⟨.direct, "县级以上地方人民政府建设主管部门", "本行政区域内绿色建筑活动的指导和监督管理工作"⟩
theorem rule_8714c60de370_5 (x : Record) :
    assess check_8714c60de370_5 x = .missing ↔
      x.inScope check_8714c60de370_5.office check_8714c60de370_5.matter = .yes ∧
      allocation check_8714c60de370_5 x = .yes ∧ x.performed check_8714c60de370_5.office check_8714c60de370_5.matter = .no :=
  missing_iff _ _
example : tests check_8714c60de370_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第七条（节选）　科技部门负责与职业病防治工作有关的新技术、新工艺、新设备、新材料的科研立项和成果推广。
直接负责事项
-/
def check_c8722aaca1a0_7 : Rule := ⟨.direct, "科技部门", "与职业病防治工作有关的新技术、新工艺、新设备、新材料的科研立项和成果推广"⟩
theorem rule_c8722aaca1a0_7 (x : Record) :
    assess check_c8722aaca1a0_7 x = .missing ↔
      x.inScope check_c8722aaca1a0_7.office check_c8722aaca1a0_7.matter = .yes ∧
      allocation check_c8722aaca1a0_7 x = .yes ∧ x.performed check_c8722aaca1a0_7.office check_c8722aaca1a0_7.matter = .no :=
  missing_iff _ _
example : tests check_c8722aaca1a0_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第二十五条（节选）　民政部门负责做好艾滋病防治工作中的社会捐赠和救助工作。
直接负责事项
-/
def check_bad29c58b597_25 : Rule := ⟨.direct, "民政部门", "做好艾滋病防治工作中的社会捐赠和救助工作"⟩
theorem rule_bad29c58b597_25 (x : Record) :
    assess check_bad29c58b597_25 x = .missing ↔
      x.inScope check_bad29c58b597_25.office check_bad29c58b597_25.matter = .yes ∧
      allocation check_bad29c58b597_25 x = .yes ∧ x.performed check_bad29c58b597_25.office check_bad29c58b597_25.matter = .no :=
  missing_iff _ _
example : tests check_bad29c58b597_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第七条（节选）　省、设区的市、县（市、区）社会工作部门负责协调推动行业协会深化改革与转型发展。
直接负责事项
-/
def check_13a0435d95ff_7 : Rule := ⟨.direct, "省、设区的市、县（市、区）社会工作部门", "协调推动行业协会深化改革与转型发展"⟩
theorem rule_13a0435d95ff_7 (x : Record) :
    assess check_13a0435d95ff_7 x = .missing ↔
      x.inScope check_13a0435d95ff_7.office check_13a0435d95ff_7.matter = .yes ∧
      allocation check_13a0435d95ff_7 x = .yes ∧ x.performed check_13a0435d95ff_7.office check_13a0435d95ff_7.matter = .no :=
  missing_iff _ _
example : tests check_13a0435d95ff_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第五条（节选）　省教育、财政、人力资源社会保障、自然资源、商务、文化和旅游、数据、市场监管、知识产权、版权、税务等部门按照各自职责分工，做好促进软件产业发展相关工作。
职责分工事项
-/
def check_07f71b14e6f5_5 : Rule := ⟨.allocated, "省教育、财政、人力资源社会保障、自然资源、商务、文化和旅游、数据、市场监管、知识产权、版权、税务等部门", "做好促进软件产业发展相关工作"⟩
theorem rule_07f71b14e6f5_5 (x : Record) :
    assess check_07f71b14e6f5_5 x = .missing ↔
      x.inScope check_07f71b14e6f5_5.office check_07f71b14e6f5_5.matter = .yes ∧
      allocation check_07f71b14e6f5_5 x = .yes ∧ x.performed check_07f71b14e6f5_5.office check_07f71b14e6f5_5.matter = .no :=
  missing_iff _ _
example : tests check_07f71b14e6f5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文节选
第四条（节选）　工业和信息化、公安、交通运输、卫生健康、广播电视、气象、能源等有关部门按照各自职责，对有关的辐射污染防治工作依法实施监督管理。
职责分工事项
-/
def check_b2882868ba6d_4 : Rule := ⟨.allocated, "工业和信息化、公安、交通运输、卫生健康、广播电视、气象、能源等有关部门", "对有关的辐射污染防治工作依法实施监督管理"⟩
theorem rule_b2882868ba6d_4 (x : Record) :
    assess check_b2882868ba6d_4 x = .missing ↔
      x.inScope check_b2882868ba6d_4.office check_b2882868ba6d_4.matter = .yes ∧
      allocation check_b2882868ba6d_4 x = .yes ∧ x.performed check_b2882868ba6d_4.office check_b2882868ba6d_4.matter = .no :=
  missing_iff _ _
example : tests check_b2882868ba6d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第六条（节选）　交通运输主管部门负责本行政区域道路运输管理工作。
直接负责事项
-/
def check_11c787d5efb1_6 : Rule := ⟨.direct, "交通运输主管部门", "本行政区域道路运输管理工作"⟩
theorem rule_11c787d5efb1_6 (x : Record) :
    assess check_11c787d5efb1_6 x = .missing ↔
      x.inScope check_11c787d5efb1_6.office check_11c787d5efb1_6.matter = .yes ∧
      allocation check_11c787d5efb1_6 x = .yes ∧ x.performed check_11c787d5efb1_6.office check_11c787d5efb1_6.matter = .no :=
  missing_iff _ _
example : tests check_11c787d5efb1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第五十条（节选）　公安机关交通管理部门负责道路交通安全管理工作。
直接负责事项
-/
def check_11c787d5efb1_50 : Rule := ⟨.direct, "公安机关交通管理部门", "道路交通安全管理工作"⟩
theorem rule_11c787d5efb1_50 (x : Record) :
    assess check_11c787d5efb1_50 x = .missing ↔
      x.inScope check_11c787d5efb1_50.office check_11c787d5efb1_50.matter = .yes ∧
      allocation check_11c787d5efb1_50 x = .yes ∧ x.performed check_11c787d5efb1_50.office check_11c787d5efb1_50.matter = .no :=
  missing_iff _ _
example : tests check_11c787d5efb1_50 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第五条（节选）　县级以上地方人民政府有关部门依照各自职责做好邮政普遍服务和邮政市场的相关监督管理工作。
职责分工事项
-/
def check_9bfbcb0f3f29_5 : Rule := ⟨.allocated, "县级以上地方人民政府有关部门", "做好邮政普遍服务和邮政市场的相关监督管理工作"⟩
theorem rule_9bfbcb0f3f29_5 (x : Record) :
    assess check_9bfbcb0f3f29_5 x = .missing ↔
      x.inScope check_9bfbcb0f3f29_5.office check_9bfbcb0f3f29_5.matter = .yes ∧
      allocation check_9bfbcb0f3f29_5 x = .yes ∧ x.performed check_9bfbcb0f3f29_5.office check_9bfbcb0f3f29_5.matter = .no :=
  missing_iff _ _
example : tests check_9bfbcb0f3f29_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第四条（节选）　铁路沿线地方各级人民政府和有关部门按照各自职责，依法做好保障铁路安全的相关工作。
职责分工事项
-/
def check_3dd2126df802_4 : Rule := ⟨.allocated, "铁路沿线地方各级人民政府和有关部门", "依法做好保障铁路安全的相关工作"⟩
theorem rule_3dd2126df802_4 (x : Record) :
    assess check_3dd2126df802_4 x = .missing ↔
      x.inScope check_3dd2126df802_4.office check_3dd2126df802_4.matter = .yes ∧
      allocation check_3dd2126df802_4 x = .yes ∧ x.performed check_3dd2126df802_4.office check_3dd2126df802_4.matter = .no :=
  missing_iff _ _
example : tests check_3dd2126df802_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第六条（节选）　县级以上地方人民政府公安、自然资源、水利、应急管理、城市管理、住房城乡建设等有关部门按照各自职责，做好本行政区域内铁路安全监督管理的有关工作。
职责分工事项
-/
def check_3dd2126df802_6 : Rule := ⟨.allocated, "县级以上地方人民政府公安、自然资源、水利、应急管理、城市管理、住房城乡建设等有关部门", "做好本行政区域内铁路安全监督管理的有关工作"⟩
theorem rule_3dd2126df802_6 (x : Record) :
    assess check_3dd2126df802_6 x = .missing ↔
      x.inScope check_3dd2126df802_6.office check_3dd2126df802_6.matter = .yes ∧
      allocation check_3dd2126df802_6 x = .yes ∧ x.performed check_3dd2126df802_6.office check_3dd2126df802_6.matter = .no :=
  missing_iff _ _
example : tests check_3dd2126df802_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第九条（节选）　接到报告的铁路运输企业、接到举报的部门应当根据各自职责及时处理。
职责分工事项
-/
def check_3dd2126df802_9 : Rule := ⟨.allocated, "接到报告的铁路运输企业、接到举报的部门", "及时处理"⟩
theorem rule_3dd2126df802_9 (x : Record) :
    assess check_3dd2126df802_9 x = .missing ↔
      x.inScope check_3dd2126df802_9.office check_3dd2126df802_9.matter = .yes ∧
      allocation check_3dd2126df802_9 x = .yes ∧ x.performed check_3dd2126df802_9.office check_3dd2126df802_9.matter = .no :=
  missing_iff _ _
example : tests check_3dd2126df802_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第四条（节选）　发展改革、工业和信息化、水利、自然资源、卫生健康、住房城乡建设、交通运输、农业农村、林业、公安、海事等部门和机构依照各自职责，做好有关水污染防治的监督和管理工作。
职责分工事项
-/
def check_d9f6219c5c9a_4 : Rule := ⟨.allocated, "发展改革、工业和信息化、水利、自然资源、卫生健康、住房城乡建设、交通运输、农业农村、林业、公安、海事等部门和机构", "做好有关水污染防治的监督和管理工作"⟩
theorem rule_d9f6219c5c9a_4 (x : Record) :
    assess check_d9f6219c5c9a_4 x = .missing ↔
      x.inScope check_d9f6219c5c9a_4.office check_d9f6219c5c9a_4.matter = .yes ∧
      allocation check_d9f6219c5c9a_4 x = .yes ∧ x.performed check_d9f6219c5c9a_4.office check_d9f6219c5c9a_4.matter = .no :=
  missing_iff _ _
example : tests check_d9f6219c5c9a_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第四十条（节选）　生态环境主管部门负责定期向社会公布饮用水水源保护区水质状况。
直接负责事项
-/
def check_d9f6219c5c9a_40 : Rule := ⟨.direct, "生态环境主管部门", "定期向社会公布饮用水水源保护区水质状况"⟩
theorem rule_d9f6219c5c9a_40 (x : Record) :
    assess check_d9f6219c5c9a_40 x = .missing ↔
      x.inScope check_d9f6219c5c9a_40.office check_d9f6219c5c9a_40.matter = .yes ∧
      allocation check_d9f6219c5c9a_40 x = .yes ∧ x.performed check_d9f6219c5c9a_40.office check_d9f6219c5c9a_40.matter = .no :=
  missing_iff _ _
example : tests check_d9f6219c5c9a_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第五条（节选）　沿江县级以上地方人民政府交通运输、生态环境、住房城乡建设（城镇排水、城市管理）、发展改革等部门按照各自职责，做好长江船舶污染防治相关工作。
职责分工事项
-/
def check_f7c43b52ef60_5 : Rule := ⟨.allocated, "沿江县级以上地方人民政府交通运输、生态环境、住房城乡建设（城镇排水、城市管理）、发展改革等部门", "做好长江船舶污染防治相关工作"⟩
theorem rule_f7c43b52ef60_5 (x : Record) :
    assess check_f7c43b52ef60_5 x = .missing ↔
      x.inScope check_f7c43b52ef60_5.office check_f7c43b52ef60_5.matter = .yes ∧
      allocation check_f7c43b52ef60_5 x = .yes ∧ x.performed check_f7c43b52ef60_5.office check_f7c43b52ef60_5.matter = .no :=
  missing_iff _ _
example : tests check_f7c43b52ef60_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第三十九条（节选）　建设部门负责组织、协调地震应急避难场所建设工作。
直接负责事项
-/
def check_63d1cbdae674_39 : Rule := ⟨.direct, "建设部门", "组织、协调地震应急避难场所建设工作"⟩
theorem rule_63d1cbdae674_39 (x : Record) :
    assess check_63d1cbdae674_39 x = .missing ↔
      x.inScope check_63d1cbdae674_39.office check_63d1cbdae674_39.matter = .yes ∧
      allocation check_63d1cbdae674_39 x = .yes ∧ x.performed check_63d1cbdae674_39.office check_63d1cbdae674_39.matter = .no :=
  missing_iff _ _
example : tests check_63d1cbdae674_39 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第六条（节选）　县级以上地方人民政府文化主管部门负责本行政区域内的非物质文化遗产保护的组织、协调、监督和管理工作。
直接负责事项
-/
def check_3790a84de09f_6 : Rule := ⟨.direct, "县级以上地方人民政府文化主管部门", "本行政区域内的非物质文化遗产保护的组织、协调、监督和管理工作"⟩
theorem rule_3790a84de09f_6 (x : Record) :
    assess check_3790a84de09f_6 x = .missing ↔
      x.inScope check_3790a84de09f_6.office check_3790a84de09f_6.matter = .yes ∧
      allocation check_3790a84de09f_6 x = .yes ∧ x.performed check_3790a84de09f_6.office check_3790a84de09f_6.matter = .no :=
  missing_iff _ _
example : tests check_3790a84de09f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第七条（节选）　教育、民政、人力资源社会保障、自然资源、住房城乡建设、农业农村、卫生健康、退役军人事务、市场监管、医疗保障等部门应当按照各自职责，做好本系统、本行业矛盾纠纷风险隐患排查预警和预防化解工作。
职责分工事项
-/
def check_bfddedf5b047_7 : Rule := ⟨.allocated, "教育、民政、人力资源社会保障、自然资源、住房城乡建设、农业农村、卫生健康、退役军人事务、市场监管、医疗保障等部门", "做好本系统、本行业矛盾纠纷风险隐患排查预警和预防化解工作"⟩
theorem rule_bfddedf5b047_7 (x : Record) :
    assess check_bfddedf5b047_7 x = .missing ↔
      x.inScope check_bfddedf5b047_7.office check_bfddedf5b047_7.matter = .yes ∧
      allocation check_bfddedf5b047_7 x = .yes ∧ x.performed check_bfddedf5b047_7.office check_bfddedf5b047_7.matter = .no :=
  missing_iff _ _
example : tests check_bfddedf5b047_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第七条（节选）　农业农村部门负责食用农产品从种植养殖环节到进入批发、零售市场或者生产加工企业前的质量安全监督管理。
直接负责事项
-/
def check_62d68ff1a1b0_7 : Rule := ⟨.direct, "农业农村部门", "食用农产品从种植养殖环节到进入批发、零售市场或者生产加工企业前的质量安全监督管理"⟩
theorem rule_62d68ff1a1b0_7 (x : Record) :
    assess check_62d68ff1a1b0_7 x = .missing ↔
      x.inScope check_62d68ff1a1b0_7.office check_62d68ff1a1b0_7.matter = .yes ∧
      allocation check_62d68ff1a1b0_7 x = .yes ∧ x.performed check_62d68ff1a1b0_7.office check_62d68ff1a1b0_7.matter = .no :=
  missing_iff _ _
example : tests check_62d68ff1a1b0_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第五条（节选）　卫生健康、城市管理行政执法、农业农村、生态环境、公安等部门在各自职责范围内，承担与食品小作坊和食品摊贩有关的监督管理工作。
职责分工事项
-/
def check_2a254412145f_5 : Rule := ⟨.allocated, "卫生健康、城市管理行政执法、农业农村、生态环境、公安等部门", "承担与食品小作坊和食品摊贩有关的监督管理工作"⟩
theorem rule_2a254412145f_5 (x : Record) :
    assess check_2a254412145f_5 x = .missing ↔
      x.inScope check_2a254412145f_5.office check_2a254412145f_5.matter = .yes ∧
      allocation check_2a254412145f_5 x = .yes ∧ x.performed check_2a254412145f_5.office check_2a254412145f_5.matter = .no :=
  missing_iff _ _
example : tests check_2a254412145f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四条（节选）　省人民政府其他有关部门和高速公路沿线地方人民政府应当按照各自的职责做好高速公路相关工作。
职责分工事项
-/
def check_c88e4faede7c_4 : Rule := ⟨.allocated, "省人民政府其他有关部门和高速公路沿线地方人民政府", "做好高速公路相关工作"⟩
theorem rule_c88e4faede7c_4 (x : Record) :
    assess check_c88e4faede7c_4 x = .missing ↔
      x.inScope check_c88e4faede7c_4.office check_c88e4faede7c_4.matter = .yes ∧
      allocation check_c88e4faede7c_4 x = .yes ∧ x.performed check_c88e4faede7c_4.office check_c88e4faede7c_4.matter = .no :=
  missing_iff _ _
example : tests check_c88e4faede7c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第四十一条（节选）　高速交警机构负责现场指挥疏导车辆、应急分流管控。
直接负责事项
-/
def check_c88e4faede7c_41 : Rule := ⟨.direct, "高速交警机构", "现场指挥疏导车辆、应急分流管控"⟩
theorem rule_c88e4faede7c_41 (x : Record) :
    assess check_c88e4faede7c_41 x = .missing ↔
      x.inScope check_c88e4faede7c_41.office check_c88e4faede7c_41.matter = .yes ∧
      allocation check_c88e4faede7c_41 x = .yes ∧ x.performed check_c88e4faede7c_41.office check_c88e4faede7c_41.matter = .no :=
  missing_iff _ _
example : tests check_c88e4faede7c_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文节选
第十三条（节选）　省消防救援机构负责高速公路消防救援队的日常管理、执勤训练、指挥调度等工作。
直接负责事项
-/
def check_aef4f1b806b2_13 : Rule := ⟨.direct, "省消防救援机构", "高速公路消防救援队的日常管理、执勤训练、指挥调度等工作"⟩
theorem rule_aef4f1b806b2_13 (x : Record) :
    assess check_aef4f1b806b2_13 x = .missing ↔
      x.inScope check_aef4f1b806b2_13.office check_aef4f1b806b2_13.matter = .yes ∧
      allocation check_aef4f1b806b2_13 x = .yes ∧ x.performed check_aef4f1b806b2_13.office check_aef4f1b806b2_13.matter = .no :=
  missing_iff _ _
example : tests check_aef4f1b806b2_13 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
