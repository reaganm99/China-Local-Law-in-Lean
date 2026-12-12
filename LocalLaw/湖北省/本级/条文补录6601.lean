import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第二十六条（节选）　企业负担监督主管部门及有关部门不履行或者不正当履行企业负担监督职责的，由同级人民政府或者上一级主管机关给予通报批评，
机关承办候选逐项核对
-/
def check_26ab622a738a_26 : Rule :=
  ⟨"企业负担监督主管部门及有关部门不履行或者不正当履行企业负担监督职责的，", "同级人民政府", "上一级主管机关", "给予通报批评"⟩
theorem rule_26ab622a738a_26 (e : Evidence) :
    review check_26ab622a738a_26 e = .found ↔ (e check_26ab622a738a_26).applicable = .yes ∧
      (documented check_26ab622a738a_26 e check_26ab622a738a_26.first ∨ documented check_26ab622a738a_26 e check_26ab622a738a_26.second) :=
  found_iff check_26ab622a738a_26 e
example : tests check_26ab622a738a_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第五十四条（节选）　补选出缺代表，由县级人民代表大会常务委员会或者乡级人民代表大会主席团主持。
机关承办候选逐项核对
-/
def check_1baae04b3e56_54 : Rule :=
  ⟨"补选出缺代表，", "县级人民代表大会常务委员会", "乡级人民代表大会主席团", "主持"⟩
theorem rule_1baae04b3e56_54 (e : Evidence) :
    review check_1baae04b3e56_54 e = .found ↔ (e check_1baae04b3e56_54).applicable = .yes ∧
      (documented check_1baae04b3e56_54 e check_1baae04b3e56_54.first ∨ documented check_1baae04b3e56_54 e check_1baae04b3e56_54.second) :=
  found_iff check_1baae04b3e56_54 e
example : tests check_1baae04b3e56_54 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第四十七条（节选）　违反本办法第八条、第九条、第十条、第十一条、第十二条规定，由其所在单位或者村（居）民委员会予以劝诫、制止和教育。
机关承办候选逐项核对
-/
def check_e363feb4d1f9_47 : Rule :=
  ⟨"违反本办法第八条、第九条、第十条、第十一条、第十二条规定，", "其所在单位", "村（居）民委员会", "予以劝诫、制止和教育"⟩
theorem rule_e363feb4d1f9_47 (e : Evidence) :
    review check_e363feb4d1f9_47 e = .found ↔ (e check_e363feb4d1f9_47).applicable = .yes ∧
      (documented check_e363feb4d1f9_47 e check_e363feb4d1f9_47.first ∨ documented check_e363feb4d1f9_47 e check_e363feb4d1f9_47.second) :=
  found_iff check_e363feb4d1f9_47 e
example : tests check_e363feb4d1f9_47 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第六条（节选）　在保护、开发、利用、节约、管理水资源和防治水害等方面做出突出贡献的单位或者个人，由人民政府或者水行政等主管部门给予奖励。
机关承办候选逐项核对
-/
def check_516d8b90dda1_6 : Rule :=
  ⟨"在保护、开发、利用、节约、管理水资源和防治水害等方面做出突出贡献的单位或者个人，", "人民政府", "水行政等主管部门", "给予奖励"⟩
theorem rule_516d8b90dda1_6 (e : Evidence) :
    review check_516d8b90dda1_6 e = .found ↔ (e check_516d8b90dda1_6).applicable = .yes ∧
      (documented check_516d8b90dda1_6 e check_516d8b90dda1_6.first ∨ documented check_516d8b90dda1_6 e check_516d8b90dda1_6.second) :=
  found_iff check_516d8b90dda1_6 e
example : tests check_516d8b90dda1_6 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三十二条（节选）　违反本办法第十六条第一款规定，无烟草专卖零售许可证经营烟草制品零售业务的，由市场监督管理部门或者烟草专卖行政主管部门责令停止经营烟草制品零售业务，
机关承办候选逐项核对
-/
def check_2ebef7767791_32 : Rule :=
  ⟨"违反本办法第十六条第一款规定，无烟草专卖零售许可证经营烟草制品零售业务的，", "市场监督管理部门", "烟草专卖行政主管部门", "责令停止经营烟草制品零售业务"⟩
theorem rule_2ebef7767791_32 (e : Evidence) :
    review check_2ebef7767791_32 e = .found ↔ (e check_2ebef7767791_32).applicable = .yes ∧
      (documented check_2ebef7767791_32 e check_2ebef7767791_32.first ∨ documented check_2ebef7767791_32 e check_2ebef7767791_32.second) :=
  found_iff check_2ebef7767791_32 e
example : tests check_2ebef7767791_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖北省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb09471dc48c4
原文节选
第三十一条（节选）　野生动物行政主管部门的工作人员，玩忽职守，滥用职权，徇私舞弊的，由其所在单位或上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_5354f9d80627_31 : Rule :=
  ⟨"野生动物行政主管部门的工作人员，玩忽职守，滥用职权，徇私舞弊的，", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_5354f9d80627_31 (e : Evidence) :
    review check_5354f9d80627_31 e = .found ↔ (e check_5354f9d80627_31).applicable = .yes ∧
      (documented check_5354f9d80627_31 e check_5354f9d80627_31.first ∨ documented check_5354f9d80627_31 e check_5354f9d80627_31.second) :=
  found_iff check_5354f9d80627_31 e
example : tests check_5354f9d80627_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第二十六条（节选）　本省行政区域内重要自然和人文地理实体的位置、高程、深度、面积、长度等重要地理信息数据，应当经省测绘行政主管部门审核后，报省人民政府批准，由省人民政府或者省测绘行政主管部门发布。
机关承办候选逐项核对
-/
def check_ee0d4604dfa3_26 : Rule :=
  ⟨"本省行政区域内重要自然和人文地理实体的位置、高程、深度、面积、长度等重要地理信息数据，应当经省测绘行政主管部门审核后，报省人民政府批准，", "省人民政府", "省测绘行政主管部门", "发布"⟩
theorem rule_ee0d4604dfa3_26 (e : Evidence) :
    review check_ee0d4604dfa3_26 e = .found ↔ (e check_ee0d4604dfa3_26).applicable = .yes ∧
      (documented check_ee0d4604dfa3_26 e check_ee0d4604dfa3_26.first ∨ documented check_ee0d4604dfa3_26 e check_ee0d4604dfa3_26.second) :=
  found_iff check_ee0d4604dfa3_26 e
example : tests check_ee0d4604dfa3_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
