import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二十七条（节选）　开发区的企业、机构、个人违反本条例有关规定，应当给予行政处罚的，由管委会的有关行政管理职能机构或者工商行政等部门按照各自职责依法处罚。
机关承办候选逐项核对
-/
def check_aaf19dfc6b17_27 : Rule :=
  ⟨"开发区的企业、机构、个人违反本条例有关规定，应当给予行政处罚的，", "管委会的有关行政管理职能机构", "工商行政等部门", "按照各自职责依法处罚"⟩
theorem rule_aaf19dfc6b17_27 (e : Evidence) :
    review check_aaf19dfc6b17_27 e = .found ↔ (e check_aaf19dfc6b17_27).applicable = .yes ∧
      (documented check_aaf19dfc6b17_27 e check_aaf19dfc6b17_27.first ∨ documented check_aaf19dfc6b17_27 e check_aaf19dfc6b17_27.second) :=
  found_iff check_aaf19dfc6b17_27 e
example : tests check_aaf19dfc6b17_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第十七条（节选）　因行政区划调整、城乡建设、自然变化等原因，相关地名无存在必要的，由有命名权的人民政府或者相关主管部门予以销名并向社会公布。
机关承办候选逐项核对
-/
def check_f0863ea7d5ca_17 : Rule :=
  ⟨"因行政区划调整、城乡建设、自然变化等原因，相关地名无存在必要的，", "有命名权的人民政府", "相关主管部门", "予以销名并向社会公布"⟩
theorem rule_f0863ea7d5ca_17 (e : Evidence) :
    review check_f0863ea7d5ca_17 e = .found ↔ (e check_f0863ea7d5ca_17).applicable = .yes ∧
      (documented check_f0863ea7d5ca_17 e check_f0863ea7d5ca_17.first ∨ documented check_f0863ea7d5ca_17 e check_f0863ea7d5ca_17.second) :=
  found_iff check_f0863ea7d5ca_17 e
example : tests check_f0863ea7d5ca_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第四十条（节选）　违反本条例第十五条第一款、第三款，第十六条，第十七条第一款，第十九条第二款，第二十条第二款，第二十一条第一款，第二十二条，第二十三条第二款规定的，由环境保护行政主管部门或海洋行政主管部门依照《中华人民共和国海洋环境保护法》的有关规定予以处罚。
机关承办候选逐项核对
-/
def check_28c97f0a803d_40 : Rule :=
  ⟨"违反本条例第十五条第一款、第三款，第十六条，第十七条第一款，第十九条第二款，第二十条第二款，第二十一条第一款，第二十二条，第二十三条第二款规定的，", "环境保护行政主管部门", "海洋行政主管部门", "依照《中华人民共和国海洋环境保护法》的有关规定予以处罚"⟩
theorem rule_28c97f0a803d_40 (e : Evidence) :
    review check_28c97f0a803d_40 e = .found ↔ (e check_28c97f0a803d_40).applicable = .yes ∧
      (documented check_28c97f0a803d_40 e check_28c97f0a803d_40.first ∨ documented check_28c97f0a803d_40 e check_28c97f0a803d_40.second) :=
  found_iff check_28c97f0a803d_40 e
example : tests check_28c97f0a803d_40 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第二十一条（节选）　从事遗体捐献登记、接受工作的人员违反本条例规定的，由其所在单位或者上级主管部门给予批评教育；
机关承办候选逐项核对
-/
def check_9b3b24247644_21 : Rule :=
  ⟨"从事遗体捐献登记、接受工作的人员违反本条例规定的，", "其所在单位", "上级主管部门", "给予批评教育"⟩
theorem rule_9b3b24247644_21 (e : Evidence) :
    review check_9b3b24247644_21 e = .found ↔ (e check_9b3b24247644_21).applicable = .yes ∧
      (documented check_9b3b24247644_21 e check_9b3b24247644_21.first ∨ documented check_9b3b24247644_21 e check_9b3b24247644_21.second) :=
  found_iff check_9b3b24247644_21 e
example : tests check_9b3b24247644_21 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
