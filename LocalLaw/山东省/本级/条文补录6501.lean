import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第三十条（节选）　乡镇人民代表大会主席、副主席的乡镇人民代表大会代表职务被罢免的或代表资格终止的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_f76d631a3164_30 : Rule :=
  ⟨"乡镇人民代表大会主席、副主席的乡镇人民代表大会代表职务被罢免的或代表资格终止的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_f76d631a3164_30 (e : Evidence) :
    review check_f76d631a3164_30 e = .matched ↔ confirmed check_f76d631a3164_30 e :=
  matched_iff check_f76d631a3164_30 e
example : tests check_f76d631a3164_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六条（节选）　省人民代表大会会议由省人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_54d1c01650ec_6 : Rule :=
  ⟨"省人民代表大会会议", false, .standing, "省人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_54d1c01650ec_6 (e : Evidence) :
    review check_54d1c01650ec_6 e = .matched ↔ confirmed check_54d1c01650ec_6 e :=
  matched_iff check_54d1c01650ec_6 e
example : tests check_54d1c01650ec_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十一条（节选）　预备会议由省人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_54d1c01650ec_11 : Rule :=
  ⟨"预备会议", false, .standing, "省人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_54d1c01650ec_11 (e : Evidence) :
    review check_54d1c01650ec_11 e = .matched ↔ confirmed check_54d1c01650ec_11 e :=
  matched_iff check_54d1c01650ec_11 e
example : tests check_54d1c01650ec_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第十二条（节选）　在每届省人民代表大会第一次会议前，由上届省人民代表大会常务委员会提出该次代表大会会议的计划预算审查委员会和议案审查委员会组成人员名单草案，
明示承办与办理环节
-/
def check_54d1c01650ec_12 : Rule :=
  ⟨"在每届省人民代表大会第一次会议前，", false, .standing, "上届省人民代表大会常务委员会", .drafting, "提出该次代表大会会议的计划预算审查委员会和议案审查委员会组成人员名单草案"⟩
theorem rule_54d1c01650ec_12 (e : Evidence) :
    review check_54d1c01650ec_12 e = .matched ↔ confirmed check_54d1c01650ec_12 e :=
  matched_iff check_54d1c01650ec_12 e
example : tests check_54d1c01650ec_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第五十六条（节选）　宣誓方式由主席团决定。
明示承办与办理环节
-/
def check_54d1c01650ec_56 : Rule :=
  ⟨"宣誓方式", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_54d1c01650ec_56 (e : Evidence) :
    review check_54d1c01650ec_56 e = .matched ↔ confirmed check_54d1c01650ec_56 e :=
  matched_iff check_54d1c01650ec_56 e
example : tests check_54d1c01650ec_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第七十一条（节选）　会议表决议案采用投票方式、按表决器方式、举手方式或者其他方式，由主席团决定。
明示承办与办理环节
-/
def check_54d1c01650ec_71 : Rule :=
  ⟨"会议表决议案采用投票方式、按表决器方式、举手方式或者其他方式，", false, .presidium, "主席团", .decision, "决定"⟩
theorem rule_54d1c01650ec_71 (e : Evidence) :
    review check_54d1c01650ec_71 e = .matched ↔ confirmed check_54d1c01650ec_71 e :=
  matched_iff check_54d1c01650ec_71 e
example : tests check_54d1c01650ec_71 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第四十三条（节选）　违反本条例第三十六条第二款规定的，由当地人民政府责令其限期改正。
明示承办与办理环节
-/
def check_3c17d88d1e05_43 : Rule :=
  ⟨"违反本条例第三十六条第二款规定的，", false, .government, "当地人民政府", .order, "责令其限期改正"⟩
theorem rule_3c17d88d1e05_43 (e : Evidence) :
    review check_3c17d88d1e05_43 e = .matched ↔ confirmed check_3c17d88d1e05_43 e :=
  matched_iff check_3c17d88d1e05_43 e
example : tests check_3c17d88d1e05_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第七十一条（节选）　违反本条例规定，单位或者个人采用虚报、隐瞒、伪造等手段，骗取政府养老服务补助、补贴、奖励的，由县级以上人民政府民政部门责令退回，
明示承办与办理环节
-/
def check_04240c5e77a3_71 : Rule :=
  ⟨"违反本条例规定，单位或者个人采用虚报、隐瞒、伪造等手段，骗取政府养老服务补助、补贴、奖励的，", false, .department, "县级以上人民政府民政部门", .order, "责令退回"⟩
theorem rule_04240c5e77a3_71 (e : Evidence) :
    review check_04240c5e77a3_71 e = .matched ↔ confirmed check_04240c5e77a3_71 e :=
  matched_iff check_04240c5e77a3_71 e
example : tests check_04240c5e77a3_71 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二十二条（节选）　经审定通过的农业新技术，应当列入农业技术推广计划，由农业技术推广机构组织推广应用。
明示承办与办理环节
-/
def check_207bebde888f_22 : Rule :=
  ⟨"经审定通过的农业新技术，应当列入农业技术推广计划，", false, .agency, "农业技术推广机构", .operation, "组织推广应用"⟩
theorem rule_207bebde888f_22 (e : Evidence) :
    review check_207bebde888f_22 e = .matched ↔ confirmed check_207bebde888f_22 e :=
  matched_iff check_207bebde888f_22 e
example : tests check_207bebde888f_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第三十三条（节选）　本条例具体应用中的问题，由省农业行政主管部门负责解释。
明示承办与办理环节
-/
def check_207bebde888f_33 : Rule :=
  ⟨"本条例具体应用中的问题，", false, .department, "省农业行政主管部门", .response, "负责解释"⟩
theorem rule_207bebde888f_33 (e : Evidence) :
    review check_207bebde888f_33 e = .matched ↔ confirmed check_207bebde888f_33 e :=
  matched_iff check_207bebde888f_33 e
example : tests check_207bebde888f_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第九条（节选）　经批准的农村公路规划需要修改的，由原编制机关提出修改方案，
明示承办与办理环节
-/
def check_c8ff79c0c7bf_9 : Rule :=
  ⟨"经批准的农村公路规划需要修改的，", false, .body, "原编制机关", .drafting, "提出修改方案"⟩
theorem rule_c8ff79c0c7bf_9 (e : Evidence) :
    review check_c8ff79c0c7bf_9 e = .matched ↔ confirmed check_c8ff79c0c7bf_9 e :=
  matched_iff check_c8ff79c0c7bf_9 e
example : tests check_c8ff79c0c7bf_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第五十四条（节选）　不设区的市、市辖区、县的人民代表大会常务委员会组成人员或者人民代表大会专门委员会成员的代表职务被罢免的，其常务委员会组成人员或者专门委员会成员的职务相应撤销，由常务委员会予以公告。
明示承办与办理环节
-/
def check_1e09e07284c3_54 : Rule :=
  ⟨"不设区的市、市辖区、县的人民代表大会常务委员会组成人员或者人民代表大会专门委员会成员的代表职务被罢免的，其常务委员会组成人员或者专门委员会成员的职务相应撤销，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_1e09e07284c3_54 (e : Evidence) :
    review check_1e09e07284c3_54 e = .matched ↔ confirmed check_1e09e07284c3_54 e :=
  matched_iff check_1e09e07284c3_54 e
example : tests check_1e09e07284c3_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第五十六条（节选）　不设区的市、市辖区、县的人民代表大会常务委员会组成人员或者人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员或者专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_1e09e07284c3_56 : Rule :=
  ⟨"不设区的市、市辖区、县的人民代表大会常务委员会组成人员或者人民代表大会的专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员或者专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_1e09e07284c3_56 (e : Evidence) :
    review check_1e09e07284c3_56 e = .matched ↔ confirmed check_1e09e07284c3_56 e :=
  matched_iff check_1e09e07284c3_56 e
example : tests check_1e09e07284c3_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《山东省台儿庄古城保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f06604da
原文节选
第三十一条（节选）　违反本条例规定，擅自处置台儿庄古城国有资产的，由有关部门依法处理。
明示承办与办理环节
-/
def check_8da92f8a6530_31 : Rule :=
  ⟨"违反本条例规定，擅自处置台儿庄古城国有资产的，", false, .department, "有关部门", .response, "依法处理"⟩
theorem rule_8da92f8a6530_31 (e : Evidence) :
    review check_8da92f8a6530_31 e = .matched ↔ confirmed check_8da92f8a6530_31 e :=
  matched_iff check_8da92f8a6530_31 e
example : tests check_8da92f8a6530_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十三条（节选）　无法确定责任人或者无法退运的固体废物，由所在地县级以上人民政府负责组织处理。
明示承办与办理环节
-/
def check_0655d78b77ae_23 : Rule :=
  ⟨"无法确定责任人或者无法退运的固体废物，", false, .government, "所在地县级以上人民政府", .response, "负责组织处理"⟩
theorem rule_0655d78b77ae_23 (e : Evidence) :
    review check_0655d78b77ae_23 e = .matched ↔ confirmed check_0655d78b77ae_23 e :=
  matched_iff check_0655d78b77ae_23 e
example : tests check_0655d78b77ae_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163ecac47ca6da1
原文节选
第三条（节选）　跨市（地）、县（市、区）的国有林场，由与其有隶属关系的林业行政主管部门负责管理。
明示承办与办理环节
-/
def check_da28f18c756f_3 : Rule :=
  ⟨"跨市（地）、县（市、区）的国有林场，", false, .department, "与其有隶属关系的林业行政主管部门", .operation, "负责管理"⟩
theorem rule_da28f18c756f_3 (e : Evidence) :
    review check_da28f18c756f_3 e = .matched ↔ confirmed check_da28f18c756f_3 e :=
  matched_iff check_da28f18c756f_3 e
example : tests check_da28f18c756f_3 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十二条（节选）　必要时由共同的上一级人民政府组织协调。
明示承办与办理环节
-/
def check_7633544400d9_32 : Rule :=
  ⟨"必要时", false, .government, "共同的上一级人民政府", .operation, "组织协调"⟩
theorem rule_7633544400d9_32 (e : Evidence) :
    review check_7633544400d9_32 e = .matched ↔ confirmed check_7633544400d9_32 e :=
  matched_iff check_7633544400d9_32 e
example : tests check_7633544400d9_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第十二条（节选）　不注明、不提供产品采用的标准以及产品采用的标准、质量指标不合法或者不合理的，其质量判定依据由省质量技术监督部门确定。
明示承办与办理环节
-/
def check_cc2341f87d88_12 : Rule :=
  ⟨"不注明、不提供产品采用的标准以及产品采用的标准、质量指标不合法或者不合理的，其质量判定依据", false, .department, "省质量技术监督部门", .decision, "确定"⟩
theorem rule_cc2341f87d88_12 (e : Evidence) :
    review check_cc2341f87d88_12 e = .matched ↔ confirmed check_cc2341f87d88_12 e :=
  matched_iff check_cc2341f87d88_12 e
example : tests check_cc2341f87d88_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第四十四条（节选）　年度代表工作计划由主任会议通过，
明示承办与办理环节
-/
def check_23bea56af515_44 : Rule :=
  ⟨"年度代表工作计划", false, .meeting, "主任会议", .approval, "通过"⟩
theorem rule_23bea56af515_44 (e : Evidence) :
    review check_23bea56af515_44 e = .matched ↔ confirmed check_23bea56af515_44 e :=
  matched_iff check_23bea56af515_44 e
example : tests check_23bea56af515_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十三条（节选）　违反本办法规定，在土地利用总体规划确定的土地开垦区内，擅自开发未确定使用权的荒山、荒地、荒滩等从事种植业、林业、畜牧业、渔业生产的，由县级以上人民政府土地行政主管部门责令其限期办理批准手续；
明示承办与办理环节
-/
def check_feb9c044a4c4_53 : Rule :=
  ⟨"违反本办法规定，在土地利用总体规划确定的土地开垦区内，擅自开发未确定使用权的荒山、荒地、荒滩等从事种植业、林业、畜牧业、渔业生产的，", false, .department, "县级以上人民政府土地行政主管部门", .order, "责令其限期办理批准手续"⟩
theorem rule_feb9c044a4c4_53 (e : Evidence) :
    review check_feb9c044a4c4_53 e = .matched ↔ confirmed check_feb9c044a4c4_53 e :=
  matched_iff check_feb9c044a4c4_53 e
example : tests check_feb9c044a4c4_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十六条（节选）　逾期不支付土地补偿费、安置补助费以及地面附着物和青苗补偿费的，由上级人民政府责令其限期支付。
明示承办与办理环节
-/
def check_feb9c044a4c4_56 : Rule :=
  ⟨"逾期不支付土地补偿费、安置补助费以及地面附着物和青苗补偿费的，", false, .government, "上级人民政府", .order, "责令其限期支付"⟩
theorem rule_feb9c044a4c4_56 (e : Evidence) :
    review check_feb9c044a4c4_56 e = .matched ↔ confirmed check_feb9c044a4c4_56 e :=
  matched_iff check_feb9c044a4c4_56 e
example : tests check_feb9c044a4c4_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十七条（节选）　未按规定将有关批准文件备案的，由上级有关机关责令其限期改正；
明示承办与办理环节
-/
def check_feb9c044a4c4_57 : Rule :=
  ⟨"未按规定将有关批准文件备案的，", false, .body, "上级有关机关", .order, "责令其限期改正"⟩
theorem rule_feb9c044a4c4_57 (e : Evidence) :
    review check_feb9c044a4c4_57 e = .matched ↔ confirmed check_feb9c044a4c4_57 e :=
  matched_iff check_feb9c044a4c4_57 e
example : tests check_feb9c044a4c4_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第八条（节选）　教师受到开除公职处分的，由教师资格认定部门撤销其教师资格并收回其教师资格证书。
明示承办与办理环节
-/
def check_cf515eb8c550_8 : Rule :=
  ⟨"教师受到开除公职处分的，", false, .department, "教师资格认定部门", .response, "撤销其教师资格并收回其教师资格证书"⟩
theorem rule_cf515eb8c550_8 (e : Evidence) :
    review check_cf515eb8c550_8 e = .matched ↔ confirmed check_cf515eb8c550_8 e :=
  matched_iff check_cf515eb8c550_8 e
example : tests check_cf515eb8c550_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第三十一条（节选）　湖泊、水库应当保持鱼类生长需要的最低水位，最低水位线按管理权限由县级以上人民政府确定。
明示承办与办理环节
-/
def check_18009cbf8e22_31 : Rule :=
  ⟨"湖泊、水库应当保持鱼类生长需要的最低水位，最低水位线按管理权限", false, .government, "县级以上人民政府", .decision, "确定"⟩
theorem rule_18009cbf8e22_31 (e : Evidence) :
    review check_18009cbf8e22_31 e = .matched ↔ confirmed check_18009cbf8e22_31 e :=
  matched_iff check_18009cbf8e22_31 e
example : tests check_18009cbf8e22_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第三十七条（节选）　具体办法由省人民政府规定。
明示承办与办理环节
-/
def check_18009cbf8e22_37 : Rule :=
  ⟨"具体办法", false, .government, "省人民政府", .decision, "规定"⟩
theorem rule_18009cbf8e22_37 (e : Evidence) :
    review check_18009cbf8e22_37 e = .matched ↔ confirmed check_18009cbf8e22_37 e :=
  matched_iff check_18009cbf8e22_37 e
example : tests check_18009cbf8e22_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284aed4709c5
原文节选
第三十一条（节选）　不具备设计、施工资格而从事设计、施工的，由劳动行政主管部门责令停止设计或施工。
明示承办与办理环节
-/
def check_79f283f17670_31 : Rule :=
  ⟨"不具备设计、施工资格而从事设计、施工的，", false, .department, "劳动行政主管部门", .order, "责令停止设计或施工"⟩
theorem rule_79f283f17670_31 (e : Evidence) :
    review check_79f283f17670_31 e = .matched ↔ confirmed check_79f283f17670_31 e :=
  matched_iff check_79f283f17670_31 e
example : tests check_79f283f17670_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第二十八条（节选）　违反本条例规定，未取得技术经纪资格从事技术经纪活动的，由相关行业组织责令停止技术经纪活动。
明示承办与办理环节
-/
def check_65ecae6791f3_28 : Rule :=
  ⟨"违反本条例规定，未取得技术经纪资格从事技术经纪活动的，", false, .organization, "相关行业组织", .order, "责令停止技术经纪活动"⟩
theorem rule_65ecae6791f3_28 (e : Evidence) :
    review check_65ecae6791f3_28 e = .matched ↔ confirmed check_65ecae6791f3_28 e :=
  matched_iff check_65ecae6791f3_28 e
example : tests check_65ecae6791f3_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0420ecf74f0
原文节选
第八条（节选）　专职督学和兼职督学按照有关规定任免或者聘任，并由同级人民政府颁发督学证书。
明示承办与办理环节
-/
def check_f565d27448f3_8 : Rule :=
  ⟨"专职督学和兼职督学按照有关规定任免或者聘任，并", false, .government, "同级人民政府", .operation, "颁发督学证书"⟩
theorem rule_f565d27448f3_8 (e : Evidence) :
    review check_f565d27448f3_8 e = .matched ↔ confirmed check_f565d27448f3_8 e :=
  matched_iff check_f565d27448f3_8 e
example : tests check_f565d27448f3_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第十四条（节选）　全国重点文物保护单位和省级文物保护单位由省人民政府组织文物保护单位所在地人民政府建立记录档案，
明示承办与办理环节
-/
def check_bf4fbe9dcf81_14 : Rule :=
  ⟨"全国重点文物保护单位和省级文物保护单位", false, .government, "省人民政府", .operation, "组织文物保护单位所在地人民政府建立记录档案"⟩
theorem rule_bf4fbe9dcf81_14 (e : Evidence) :
    review check_bf4fbe9dcf81_14 e = .matched ↔ confirmed check_bf4fbe9dcf81_14 e :=
  matched_iff check_bf4fbe9dcf81_14 e
example : tests check_bf4fbe9dcf81_14 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第十八条（节选）　设立民族村应当经村民会议讨论通过，由所在地乡镇人民政府提出申请，
明示承办与办理环节
-/
def check_a9a5c0a9a0a5_18 : Rule :=
  ⟨"设立民族村应当经村民会议讨论通过，", false, .government, "所在地乡镇人民政府", .drafting, "提出申请"⟩
theorem rule_a9a5c0a9a0a5_18 (e : Evidence) :
    review check_a9a5c0a9a0a5_18 e = .matched ↔ confirmed check_a9a5c0a9a0a5_18 e :=
  matched_iff check_a9a5c0a9a0a5_18 e
example : tests check_a9a5c0a9a0a5_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第二十条（节选）　不可迁移的气象台站名录，由省气象主管机构组织专家论证并征求有关部门和设区的市人民政府意见后拟定和调整，
明示承办与办理环节
-/
def check_ccd185ade6df_20 : Rule :=
  ⟨"不可迁移的气象台站名录，", false, .agency, "省气象主管机构", .operation, "组织专家论证并征求有关部门和设区的市人民政府意见后拟定和调整"⟩
theorem rule_ccd185ade6df_20 (e : Evidence) :
    review check_ccd185ade6df_20 e = .matched ↔ confirmed check_ccd185ade6df_20 e :=
  matched_iff check_ccd185ade6df_20 e
example : tests check_ccd185ade6df_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848916e079e
原文节选
第四十条（节选）　违反本条例规定，海域使用权人不按期缴纳海域使用金的，由海洋行政主管部门责令限期缴纳；
明示承办与办理环节
-/
def check_26f07fd0c6c7_40 : Rule :=
  ⟨"违反本条例规定，海域使用权人不按期缴纳海域使用金的，", false, .department, "海洋行政主管部门", .order, "责令限期缴纳"⟩
theorem rule_26f07fd0c6c7_40 (e : Evidence) :
    review check_26f07fd0c6c7_40 e = .matched ↔ confirmed check_26f07fd0c6c7_40 e :=
  matched_iff check_26f07fd0c6c7_40 e
example : tests check_26f07fd0c6c7_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第二十七条（节选）　违反本条例第十八条规定的，由县级以上卫生行政部门责令其限期改正。
明示承办与办理环节
-/
def check_ed99be269c28_27 : Rule :=
  ⟨"违反本条例第十八条规定的，", false, .department, "县级以上卫生行政部门", .order, "责令其限期改正"⟩
theorem rule_ed99be269c28_27 (e : Evidence) :
    review check_ed99be269c28_27 e = .matched ↔ confirmed check_ed99be269c28_27 e :=
  matched_iff check_ed99be269c28_27 e
example : tests check_ed99be269c28_27 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第十五条（节选）　擅自改变科普场馆、设施用途的，由有关行政主管部门责令改正，
明示承办与办理环节
-/
def check_26cb8dfb4534_15 : Rule :=
  ⟨"擅自改变科普场馆、设施用途的，", false, .department, "有关行政主管部门", .order, "责令改正"⟩
theorem rule_26cb8dfb4534_15 (e : Evidence) :
    review check_26cb8dfb4534_15 e = .matched ↔ confirmed check_26cb8dfb4534_15 e :=
  matched_iff check_26cb8dfb4534_15 e
example : tests check_26cb8dfb4534_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第十八条（节选）　在科普活动中弄虚作假，骗取奖励和荣誉称号的，由授奖单位取消其奖励和荣誉称号，
明示承办与办理环节
-/
def check_26cb8dfb4534_18 : Rule :=
  ⟨"在科普活动中弄虚作假，骗取奖励和荣誉称号的，", false, .unit, "授奖单位", .response, "取消其奖励和荣誉称号"⟩
theorem rule_26cb8dfb4534_18 (e : Evidence) :
    review check_26cb8dfb4534_18 e = .matched ↔ confirmed check_26cb8dfb4534_18 e :=
  matched_iff check_26cb8dfb4534_18 e
example : tests check_26cb8dfb4534_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第四十条（节选）　本条例规定的行政处罚由县级以上卫生行政部门决定；
明示承办与办理环节
-/
def check_35c975c35eb8_40 : Rule :=
  ⟨"本条例规定的行政处罚", false, .department, "县级以上卫生行政部门", .decision, "决定"⟩
theorem rule_35c975c35eb8_40 (e : Evidence) :
    review check_35c975c35eb8_40 e = .matched ↔ confirmed check_35c975c35eb8_40 e :=
  matched_iff check_35c975c35eb8_40 e
example : tests check_35c975c35eb8_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《山东省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d0b40436e
原文节选
第十六条（节选）　跨县级行政区域的省级风景名胜区规划，由其共同的上级人民政府风景名胜区主管部门统一组织编制，
明示承办与办理环节
-/
def check_9e65b85b63f3_16 : Rule :=
  ⟨"跨县级行政区域的省级风景名胜区规划，", false, .department, "其共同的上级人民政府风景名胜区主管部门", .operation, "统一组织编制"⟩
theorem rule_9e65b85b63f3_16 (e : Evidence) :
    review check_9e65b85b63f3_16 e = .matched ↔ confirmed check_9e65b85b63f3_16 e :=
  matched_iff check_9e65b85b63f3_16 e
example : tests check_9e65b85b63f3_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十四条（节选）　护堤护坝林草由黄河河道主管机关统一组织营造和管理，
明示承办与办理环节
-/
def check_538932b88f87_24 : Rule :=
  ⟨"护堤护坝林草", false, .body, "黄河河道主管机关", .operation, "统一组织营造和管理"⟩
theorem rule_538932b88f87_24 (e : Evidence) :
    review check_538932b88f87_24 e = .matched ↔ confirmed check_538932b88f87_24 e :=
  matched_iff check_538932b88f87_24 e
example : tests check_538932b88f87_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第四十条（节选）　在清水沟流路西河口以下，有堤防工程控制的河段，自临河堤脚外划出二百米宽的区域作为黄河修堤取土和防洪保护用地，依法办理相关用地手续后，由黄河河道主管机关管理使用。
明示承办与办理环节
-/
def check_538932b88f87_40 : Rule :=
  ⟨"在清水沟流路西河口以下，有堤防工程控制的河段，自临河堤脚外划出二百米宽的区域作为黄河修堤取土和防洪保护用地，依法办理相关用地手续后，", false, .body, "黄河河道主管机关", .operation, "管理使用"⟩
theorem rule_538932b88f87_40 (e : Evidence) :
    review check_538932b88f87_40 e = .matched ↔ confirmed check_538932b88f87_40 e :=
  matched_iff check_538932b88f87_40 e
example : tests check_538932b88f87_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十一条（节选）　泰山风景名胜区建设项目的设计，必须由具备相应资质的设计单位承担。
明示承办与办理环节
-/
def check_d05e811d8f05_21 : Rule :=
  ⟨"泰山风景名胜区建设项目的设计，必须", false, .unit, "具备相应资质的设计单位", .operation, "承担"⟩
theorem rule_d05e811d8f05_21 (e : Evidence) :
    review check_d05e811d8f05_21 e = .matched ↔ confirmed check_d05e811d8f05_21 e :=
  matched_iff check_d05e811d8f05_21 e
example : tests check_d05e811d8f05_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
