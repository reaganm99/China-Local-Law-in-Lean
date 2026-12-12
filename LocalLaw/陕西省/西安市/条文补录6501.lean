import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第四十三条（节选）　违反本条例第三十六条规定，参展单位实施相关禁止行为的，由相关部门依法处理。
明示承办与办理环节
-/
def check_e3e6db7db8c6_43 : Rule :=
  ⟨"违反本条例第三十六条规定，参展单位实施相关禁止行为的，", false, .department, "相关部门", .response, "依法处理"⟩
theorem rule_e3e6db7db8c6_43 (e : Evidence) :
    review check_e3e6db7db8c6_43 e = .matched ↔ confirmed check_e3e6db7db8c6_43 e :=
  matched_iff check_e3e6db7db8c6_43 e
example : tests check_e3e6db7db8c6_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第五十二条（节选）　违反本条例第十七条规定，建设与公园功能无关的建（构）筑物和其他设施，由公园行政主管部门责令改正，
明示承办与办理环节
-/
def check_429505fb179b_52 : Rule :=
  ⟨"违反本条例第十七条规定，建设与公园功能无关的建（构）筑物和其他设施，", false, .department, "公园行政主管部门", .order, "责令改正"⟩
theorem rule_429505fb179b_52 (e : Evidence) :
    review check_429505fb179b_52 e = .matched ↔ confirmed check_429505fb179b_52 e :=
  matched_iff check_429505fb179b_52 e
example : tests check_429505fb179b_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第五十三条（节选）　地方性法规的规定需要进一步明确具体含义或者地方性法规制定后出现新的情况需要明确适用法规依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_3c64ec771c33_53 : Rule :=
  ⟨"地方性法规的规定需要进一步明确具体含义或者地方性法规制定后出现新的情况需要明确适用法规依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_3c64ec771c33_53 (e : Evidence) :
    review check_3c64ec771c33_53 e = .matched ↔ confirmed check_3c64ec771c33_53 e :=
  matched_iff check_3c64ec771c33_53 e
example : tests check_3c64ec771c33_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第四十四条（节选）　城市垃圾收集容器和消纳场、公共厕所、环境卫生工作用房、车辆清洁保养场及其他环境卫生设施的建设，由区县城市管理部门提出方案，
明示承办与办理环节
-/
def check_1ea097c8c981_44 : Rule :=
  ⟨"城市垃圾收集容器和消纳场、公共厕所、环境卫生工作用房、车辆清洁保养场及其他环境卫生设施的建设，", false, .department, "区县城市管理部门", .drafting, "提出方案"⟩
theorem rule_1ea097c8c981_44 (e : Evidence) :
    review check_1ea097c8c981_44 e = .matched ↔ confirmed check_1ea097c8c981_44 e :=
  matched_iff check_1ea097c8c981_44 e
example : tests check_1ea097c8c981_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第八条（节选）　经国务院或者省人民政府决定，新确定和调整的行政处罚职责，由市人民政府向社会公布。
明示承办与办理环节
-/
def check_48651fa8bb4e_8 : Rule :=
  ⟨"经国务院或者省人民政府决定，新确定和调整的行政处罚职责，", false, .government, "市人民政府", .publication, "向社会公布"⟩
theorem rule_48651fa8bb4e_8 (e : Evidence) :
    review check_48651fa8bb4e_8 e = .matched ↔ confirmed check_48651fa8bb4e_8 e :=
  matched_iff check_48651fa8bb4e_8 e
example : tests check_48651fa8bb4e_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第四十条（节选）　本条例规定的行政处罚，由住房建设行政主管部门执行。
明示承办与办理环节
-/
def check_09679902a487_40 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "住房建设行政主管部门", .operation, "执行"⟩
theorem rule_09679902a487_40 (e : Evidence) :
    review check_09679902a487_40 e = .matched ↔ confirmed check_09679902a487_40 e :=
  matched_iff check_09679902a487_40 e
example : tests check_09679902a487_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
原文节选
第六条（节选）　西安市荣誉市民证书和证章，由市人民政府统一制作。
明示承办与办理环节
-/
def check_890ec2f34624_6 : Rule :=
  ⟨"西安市荣誉市民证书和证章，", false, .government, "市人民政府", .drafting, "统一制作"⟩
theorem rule_890ec2f34624_6 (e : Evidence) :
    review check_890ec2f34624_6 e = .matched ↔ confirmed check_890ec2f34624_6 e :=
  matched_iff check_890ec2f34624_6 e
example : tests check_890ec2f34624_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第四十六条（节选）　违反本条例第三十三条第三款规定，超越批准的宅基地面积进行村民住宅建设的，由区县农业行政主管部门责令退还非法占用的土地，
明示承办与办理环节
-/
def check_d93acc19c5bc_46 : Rule :=
  ⟨"违反本条例第三十三条第三款规定，超越批准的宅基地面积进行村民住宅建设的，", false, .department, "区县农业行政主管部门", .order, "责令退还非法占用的土地"⟩
theorem rule_d93acc19c5bc_46 (e : Evidence) :
    review check_d93acc19c5bc_46 e = .matched ↔ confirmed check_d93acc19c5bc_46 e :=
  matched_iff check_d93acc19c5bc_46 e
example : tests check_d93acc19c5bc_46 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第六十四条（节选）　违反本条例第三十条第二款规定，建设不符合国家产业政策以及其他严重污染水环境的生产项目的，由所在地的区县人民政府责令关闭。
明示承办与办理环节
-/
def check_13c7196527c7_64 : Rule :=
  ⟨"违反本条例第三十条第二款规定，建设不符合国家产业政策以及其他严重污染水环境的生产项目的，", false, .government, "所在地的区县人民政府", .order, "责令关闭"⟩
theorem rule_13c7196527c7_64 (e : Evidence) :
    review check_13c7196527c7_64 e = .matched ↔ confirmed check_13c7196527c7_64 e :=
  matched_iff check_13c7196527c7_64 e
example : tests check_13c7196527c7_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第三十三条（节选）　违反本条例第二十三条规定的，由现居住地的县级卫生计生行政管理部门责令补签计划生育管理责任书，
明示承办与办理环节
-/
def check_4c967de3368c_33 : Rule :=
  ⟨"违反本条例第二十三条规定的，", false, .department, "现居住地的县级卫生计生行政管理部门", .order, "责令补签计划生育管理责任书"⟩
theorem rule_4c967de3368c_33 (e : Evidence) :
    review check_4c967de3368c_33 e = .matched ↔ confirmed check_4c967de3368c_33 e :=
  matched_iff check_4c967de3368c_33 e
example : tests check_4c967de3368c_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第五十六条（节选）　违反本条例第四十三条第三款规定，临时占用期限届满，占用人未按照湿地临时占用方案及时恢复的，由湿地保护行政主管部门责令限期恢复；
明示承办与办理环节
-/
def check_216763adea20_56 : Rule :=
  ⟨"违反本条例第四十三条第三款规定，临时占用期限届满，占用人未按照湿地临时占用方案及时恢复的，", false, .department, "湿地保护行政主管部门", .order, "责令限期恢复"⟩
theorem rule_216763adea20_56 (e : Evidence) :
    review check_216763adea20_56 e = .matched ↔ confirmed check_216763adea20_56 e :=
  matched_iff check_216763adea20_56 e
example : tests check_216763adea20_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百一十条（节选）　本条例规定的行政处罚，属于经国务院或者陕西省人民政府批准的城市管理相对集中行政处罚权范围的，由城市管理综合执法主管部门负责实施。
明示承办与办理环节
-/
def check_299bd6a0a564_110 : Rule :=
  ⟨"本条例规定的行政处罚，属于经国务院或者陕西省人民政府批准的城市管理相对集中行政处罚权范围的，", false, .department, "城市管理综合执法主管部门", .operation, "负责实施"⟩
theorem rule_299bd6a0a564_110 (e : Evidence) :
    review check_299bd6a0a564_110 e = .matched ↔ confirmed check_299bd6a0a564_110 e :=
  matched_iff check_299bd6a0a564_110 e
example : tests check_299bd6a0a564_110 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五十八条（节选）　本条例第五十七条第一款规定的人文资源，未核定为文物保护单位的，由相关区县人民政府制定保护措施，
明示承办与办理环节
-/
def check_d3c2dd0ec7f5_58 : Rule :=
  ⟨"本条例第五十七条第一款规定的人文资源，未核定为文物保护单位的，", false, .government, "相关区县人民政府", .drafting, "制定保护措施"⟩
theorem rule_d3c2dd0ec7f5_58 (e : Evidence) :
    review check_d3c2dd0ec7f5_58 e = .matched ↔ confirmed check_d3c2dd0ec7f5_58 e :=
  matched_iff check_d3c2dd0ec7f5_58 e
example : tests check_d3c2dd0ec7f5_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二十四条（节选）　侵占或者损坏蔬菜基地基础设施的，由县级以上蔬菜行政管理部门责令其限期修复或者赔偿，
明示承办与办理环节
-/
def check_3b62a3db8c7f_24 : Rule :=
  ⟨"侵占或者损坏蔬菜基地基础设施的，", false, .department, "县级以上蔬菜行政管理部门", .order, "责令其限期修复或者赔偿"⟩
theorem rule_3b62a3db8c7f_24 (e : Evidence) :
    review check_3b62a3db8c7f_24 e = .matched ↔ confirmed check_3b62a3db8c7f_24 e :=
  matched_iff check_3b62a3db8c7f_24 e
example : tests check_3b62a3db8c7f_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第五十五条（节选）　违反本条例第四十三条规定，未取得许可从事犬类经营活动的，由农业行政主管部门依法处理。
明示承办与办理环节
-/
def check_763c0c26e42b_55 : Rule :=
  ⟨"违反本条例第四十三条规定，未取得许可从事犬类经营活动的，", false, .department, "农业行政主管部门", .response, "依法处理"⟩
theorem rule_763c0c26e42b_55 (e : Evidence) :
    review check_763c0c26e42b_55 e = .matched ↔ confirmed check_763c0c26e42b_55 e :=
  matched_iff check_763c0c26e42b_55 e
example : tests check_763c0c26e42b_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
