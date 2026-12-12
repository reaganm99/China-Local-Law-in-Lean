import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第十四条（节选）　综合性强、涉及面广、办理难度大或者问题反映比较集中的代表建议、批评和意见，需要市人民政府或者市人民政府多个部门办理的，由市人民政府或者市人民政府办公厅组织协调办理。
机关承办候选逐项核对
-/
def check_a35e949f4005_14 : Rule :=
  ⟨"综合性强、涉及面广、办理难度大或者问题反映比较集中的代表建议、批评和意见，需要市人民政府或者市人民政府多个部门办理的，", "市人民政府", "市人民政府办公厅", "组织协调办理"⟩
theorem rule_a35e949f4005_14 (e : Evidence) :
    review check_a35e949f4005_14 e = .found ↔ (e check_a35e949f4005_14).applicable = .yes ∧
      (documented check_a35e949f4005_14 e check_a35e949f4005_14.first ∨ documented check_a35e949f4005_14 e check_a35e949f4005_14.second) :=
  found_iff check_a35e949f4005_14 e
example : tests check_a35e949f4005_14 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第五十一条（节选）　常务委员会组成人员、专门委员会成员的代表职务被罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_89354d4785b3_51 : Rule :=
  ⟨"常务委员会组成人员、专门委员会成员的代表职务被罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_89354d4785b3_51 (e : Evidence) :
    review check_89354d4785b3_51 e = .found ↔ (e check_89354d4785b3_51).applicable = .yes ∧
      (documented check_89354d4785b3_51 e check_89354d4785b3_51.first ∨ documented check_89354d4785b3_51 e check_89354d4785b3_51.second) :=
  found_iff check_89354d4785b3_51 e
example : tests check_89354d4785b3_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第十七条（节选）　城市、镇规划区内公共建筑集中的广场、风景名胜区、历史文化名镇、名村、历史文化街区和火车站、机场等重要交通枢纽、城镇主要出入口、公共活动中心及其他重要地块需要编制修建性详细规划的，由城乡规划主管部门或者镇人民政府组织编制，
机关承办候选逐项核对
-/
def check_563a7d952d40_17 : Rule :=
  ⟨"城市、镇规划区内公共建筑集中的广场、风景名胜区、历史文化名镇、名村、历史文化街区和火车站、机场等重要交通枢纽、城镇主要出入口、公共活动中心及其他重要地块需要编制修建性详细规划的，", "城乡规划主管部门", "镇人民政府", "组织编制"⟩
theorem rule_563a7d952d40_17 (e : Evidence) :
    review check_563a7d952d40_17 e = .found ↔ (e check_563a7d952d40_17).applicable = .yes ∧
      (documented check_563a7d952d40_17 e check_563a7d952d40_17.first ∨ documented check_563a7d952d40_17 e check_563a7d952d40_17.second) :=
  found_iff check_563a7d952d40_17 e
example : tests check_563a7d952d40_17 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第十二条（节选）　违反第六条规定，擅自占用社会事业设施现有用地或者预留用地的，由城市规划主管部门或者土地管理部门依法处罚。
机关承办候选逐项核对
-/
def check_e974e3eb899a_12 : Rule :=
  ⟨"违反第六条规定，擅自占用社会事业设施现有用地或者预留用地的，", "城市规划主管部门", "土地管理部门", "依法处罚"⟩
theorem rule_e974e3eb899a_12 (e : Evidence) :
    review check_e974e3eb899a_12 e = .found ↔ (e check_e974e3eb899a_12).applicable = .yes ∧
      (documented check_e974e3eb899a_12 e check_e974e3eb899a_12.first ∨ documented check_e974e3eb899a_12 e check_e974e3eb899a_12.second) :=
  found_iff check_e974e3eb899a_12 e
example : tests check_e974e3eb899a_12 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第二十一条（节选）　必须实行火葬而擅自土葬或送寺庙焚化的，死者家属属于干部、职工的，由所在单位或主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_76ae26ece708_21 : Rule :=
  ⟨"必须实行火葬而擅自土葬或送寺庙焚化的，死者家属属于干部、职工的，", "所在单位", "主管部门", "给予行政处分"⟩
theorem rule_76ae26ece708_21 (e : Evidence) :
    review check_76ae26ece708_21 e = .found ↔ (e check_76ae26ece708_21).applicable = .yes ∧
      (documented check_76ae26ece708_21 e check_76ae26ece708_21.first ∨ documented check_76ae26ece708_21 e check_76ae26ece708_21.second) :=
  found_iff check_76ae26ece708_21 e
example : tests check_76ae26ece708_21 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
