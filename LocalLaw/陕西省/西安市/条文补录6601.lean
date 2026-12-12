import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十九条（节选）　一般不可移动文物由区县文物行政部门或者开发区管理委员会予以登记并公布。
机关承办候选逐项核对
-/
def check_01dfc3440344_19 : Rule :=
  ⟨"一般不可移动文物", "区县文物行政部门", "开发区管理委员会", "予以登记并公布"⟩
theorem rule_01dfc3440344_19 (e : Evidence) :
    review check_01dfc3440344_19 e = .found ↔ (e check_01dfc3440344_19).applicable = .yes ∧
      (documented check_01dfc3440344_19 e check_01dfc3440344_19.first ∨ documented check_01dfc3440344_19 e check_01dfc3440344_19.second) :=
  found_iff check_01dfc3440344_19 e
example : tests check_01dfc3440344_19 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第二十五条（节选）　无法确定保护管理责任人的，由区县文物行政部门或者开发区管理委员会负责管理。
机关承办候选逐项核对
-/
def check_01dfc3440344_25 : Rule :=
  ⟨"无法确定保护管理责任人的，", "区县文物行政部门", "开发区管理委员会", "负责管理"⟩
theorem rule_01dfc3440344_25 (e : Evidence) :
    review check_01dfc3440344_25 e = .found ↔ (e check_01dfc3440344_25).applicable = .yes ∧
      (documented check_01dfc3440344_25 e check_01dfc3440344_25.first ∨ documented check_01dfc3440344_25 e check_01dfc3440344_25.second) :=
  found_iff check_01dfc3440344_25 e
example : tests check_01dfc3440344_25 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第六十九条（节选）　擅自改变公共养老服务设施用途的，由上级主管部门或者所在地人民政府责令改正；
机关承办候选逐项核对
-/
def check_9d9c457ca49c_69 : Rule :=
  ⟨"擅自改变公共养老服务设施用途的，", "上级主管部门", "所在地人民政府", "责令改正"⟩
theorem rule_9d9c457ca49c_69 (e : Evidence) :
    review check_9d9c457ca49c_69 e = .found ↔ (e check_9d9c457ca49c_69).applicable = .yes ∧
      (documented check_9d9c457ca49c_69 e check_9d9c457ca49c_69.first ∨ documented check_9d9c457ca49c_69 e check_9d9c457ca49c_69.second) :=
  found_iff check_9d9c457ca49c_69 e
example : tests check_9d9c457ca49c_69 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第七十二条（节选）　在乡村规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由镇人民政府或街道办事处责令停止建设、限期改正；
机关承办候选逐项核对
-/
def check_c9ea1e6622f2_72 : Rule :=
  ⟨"在乡村规划区内未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，", "镇人民政府", "街道办事处", "责令停止建设、限期改正"⟩
theorem rule_c9ea1e6622f2_72 (e : Evidence) :
    review check_c9ea1e6622f2_72 e = .found ↔ (e check_c9ea1e6622f2_72).applicable = .yes ∧
      (documented check_c9ea1e6622f2_72 e check_c9ea1e6622f2_72.first ∨ documented check_c9ea1e6622f2_72 e check_c9ea1e6622f2_72.second) :=
  found_iff check_c9ea1e6622f2_72 e
example : tests check_c9ea1e6622f2_72 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第一百零五条（节选）　违反本条例第四十九条第一款，第五十条第二款，第五十二条第一款，第五十六条第一款、第三款，第六十四条第一款，第七十一条第一款，第七十九条第三项，第八十三条规定，由区县物业管理行政主管部门或者开发区管理委员会依照《陕西省物业服务管理条例》的规定处罚。
机关承办候选逐项核对
-/
def check_299bd6a0a564_105 : Rule :=
  ⟨"违反本条例第四十九条第一款，第五十条第二款，第五十二条第一款，第五十六条第一款、第三款，第六十四条第一款，第七十一条第一款，第七十九条第三项，第八十三条规定，", "区县物业管理行政主管部门", "开发区管理委员会", "依照《陕西省物业服务管理条例》的规定处罚"⟩
theorem rule_299bd6a0a564_105 (e : Evidence) :
    review check_299bd6a0a564_105 e = .found ↔ (e check_299bd6a0a564_105).applicable = .yes ∧
      (documented check_299bd6a0a564_105 e check_299bd6a0a564_105.first ∨ documented check_299bd6a0a564_105 e check_299bd6a0a564_105.second) :=
  found_iff check_299bd6a0a564_105 e
example : tests check_299bd6a0a564_105 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
