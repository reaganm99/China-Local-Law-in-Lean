import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第五十一条（节选）　代表职务被罢免或者终止的，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_0e2a86c0d302_51 : Rule :=
  ⟨"代表职务被罢免或者终止的，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_0e2a86c0d302_51 (e : Evidence) :
    review check_0e2a86c0d302_51 e = .found ↔ (e check_0e2a86c0d302_51).applicable = .yes ∧
      (documented check_0e2a86c0d302_51 e check_0e2a86c0d302_51.first ∨ documented check_0e2a86c0d302_51 e check_0e2a86c0d302_51.second) :=
  found_iff check_0e2a86c0d302_51 e
example : tests check_0e2a86c0d302_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十九条（节选）　劳动行政部门或有关部门的工作人员在协调处理因签订集体合同发生争议或审核集体合同过程中，滥用职权、玩忽职守的，由劳动行政部门或有关部门给予其行政处分。
机关承办候选逐项核对
-/
def check_ba35a0ef2261_39 : Rule :=
  ⟨"劳动行政部门或有关部门的工作人员在协调处理因签订集体合同发生争议或审核集体合同过程中，滥用职权、玩忽职守的，", "劳动行政部门", "有关部门", "给予其行政处分"⟩
theorem rule_ba35a0ef2261_39 (e : Evidence) :
    review check_ba35a0ef2261_39 e = .found ↔ (e check_ba35a0ef2261_39).applicable = .yes ∧
      (documented check_ba35a0ef2261_39 e check_ba35a0ef2261_39.first ∨ documented check_ba35a0ef2261_39 e check_ba35a0ef2261_39.second) :=
  found_iff check_ba35a0ef2261_39 e
example : tests check_ba35a0ef2261_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第三十六条（节选）　对负有直接责任的主管人员和其他直接责任人员，由其所在单位或者上级机关给予行政处分。
机关承办候选逐项核对
-/
def check_30a492a1f802_36 : Rule :=
  ⟨"对负有直接责任的主管人员和其他直接责任人员，", "其所在单位", "上级机关", "给予行政处分"⟩
theorem rule_30a492a1f802_36 (e : Evidence) :
    review check_30a492a1f802_36 e = .found ↔ (e check_30a492a1f802_36).applicable = .yes ∧
      (documented check_30a492a1f802_36 e check_30a492a1f802_36.first ∨ documented check_30a492a1f802_36 e check_30a492a1f802_36.second) :=
  found_iff check_30a492a1f802_36 e
example : tests check_30a492a1f802_36 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第七条（节选）　在国家通用语言文字工作中做出显著成绩的组织和个人，由县级以上人民政府或者有关部门给予表彰、奖励。
机关承办候选逐项核对
-/
def check_9d43749ef6bb_7 : Rule :=
  ⟨"在国家通用语言文字工作中做出显著成绩的组织和个人，", "县级以上人民政府", "有关部门", "给予表彰、奖励"⟩
theorem rule_9d43749ef6bb_7 (e : Evidence) :
    review check_9d43749ef6bb_7 e = .found ↔ (e check_9d43749ef6bb_7).applicable = .yes ∧
      (documented check_9d43749ef6bb_7 e check_9d43749ef6bb_7.first ∨ documented check_9d43749ef6bb_7 e check_9d43749ef6bb_7.second) :=
  found_iff check_9d43749ef6bb_7 e
example : tests check_9d43749ef6bb_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第三十四条（节选）　民办学校违反本办法第二十五条规定，以向学生推销或者变相推销商品、服务等方式谋取利益的，由人民政府教育行政部门或者劳动和社会保障行政部门通报批评，
机关承办候选逐项核对
-/
def check_047247a013ef_34 : Rule :=
  ⟨"民办学校违反本办法第二十五条规定，以向学生推销或者变相推销商品、服务等方式谋取利益的，", "人民政府教育行政部门", "劳动和社会保障行政部门", "通报批评"⟩
theorem rule_047247a013ef_34 (e : Evidence) :
    review check_047247a013ef_34 e = .found ↔ (e check_047247a013ef_34).applicable = .yes ∧
      (documented check_047247a013ef_34 e check_047247a013ef_34.first ∨ documented check_047247a013ef_34 e check_047247a013ef_34.second) :=
  found_iff check_047247a013ef_34 e
example : tests check_047247a013ef_34 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第二十四条（节选）　在野生动物保护、资源调查、科学研究、宣传教育、执法及案件查处等方面作出突出贡献的组织和个人，由县级以上人民政府或者野生动物保护主管部门给予表彰、奖励。
机关承办候选逐项核对
-/
def check_d9f667b498b0_24 : Rule :=
  ⟨"在野生动物保护、资源调查、科学研究、宣传教育、执法及案件查处等方面作出突出贡献的组织和个人，", "县级以上人民政府", "野生动物保护主管部门", "给予表彰、奖励"⟩
theorem rule_d9f667b498b0_24 (e : Evidence) :
    review check_d9f667b498b0_24 e = .found ↔ (e check_d9f667b498b0_24).applicable = .yes ∧
      (documented check_d9f667b498b0_24 e check_d9f667b498b0_24.first ∨ documented check_d9f667b498b0_24 e check_d9f667b498b0_24.second) :=
  found_iff check_d9f667b498b0_24 e
example : tests check_d9f667b498b0_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第二十一条（节选）　村民委员会选举的具体方式，由村民会议或者村民代表会议决定。
会议承办候选逐项核对
-/
def check_f0dd1ae32a6b_21 : Rule :=
  ⟨"村民委员会选举的具体方式，", "村民会议", "村民代表会议", "决定"⟩
theorem rule_f0dd1ae32a6b_21 (e : Evidence) :
    review check_f0dd1ae32a6b_21 e = .found ↔ (e check_f0dd1ae32a6b_21).applicable = .yes ∧
      (documented check_f0dd1ae32a6b_21 e check_f0dd1ae32a6b_21.first ∨ documented check_f0dd1ae32a6b_21 e check_f0dd1ae32a6b_21.second) :=
  found_iff check_f0dd1ae32a6b_21 e
example : tests check_f0dd1ae32a6b_21 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第三十九条（节选）　主任暂缺的，应当补选，补选的时间由村民会议或者村民代表会议决定。
会议承办候选逐项核对
-/
def check_f0dd1ae32a6b_39 : Rule :=
  ⟨"主任暂缺的，应当补选，补选的时间", "村民会议", "村民代表会议", "决定"⟩
theorem rule_f0dd1ae32a6b_39 (e : Evidence) :
    review check_f0dd1ae32a6b_39 e = .found ↔ (e check_f0dd1ae32a6b_39).applicable = .yes ∧
      (documented check_f0dd1ae32a6b_39 e check_f0dd1ae32a6b_39.first ∨ documented check_f0dd1ae32a6b_39 e check_f0dd1ae32a6b_39.second) :=
  found_iff check_f0dd1ae32a6b_39 e
example : tests check_f0dd1ae32a6b_39 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784
原文节选
第十六条（节选）　在国有、集体林内采集林木种子的，由当地林业和草原主管部门或者省直国有林管理局统一组织。
机关承办候选逐项核对
-/
def check_a376b6d26471_16 : Rule :=
  ⟨"在国有、集体林内采集林木种子的，", "当地林业和草原主管部门", "省直国有林管理局", "统一组织"⟩
theorem rule_a376b6d26471_16 (e : Evidence) :
    review check_a376b6d26471_16 e = .found ↔ (e check_a376b6d26471_16).applicable = .yes ∧
      (documented check_a376b6d26471_16 e check_a376b6d26471_16.first ∨ documented check_a376b6d26471_16 e check_a376b6d26471_16.second) :=
  found_iff check_a376b6d26471_16 e
example : tests check_a376b6d26471_16 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十七条（节选）　对有关责任人员由其所在单位或者上级主管部门给予行政处分。
机关承办候选逐项核对
-/
def check_3de1d05ccfc0_27 : Rule :=
  ⟨"对有关责任人员", "其所在单位", "上级主管部门", "给予行政处分"⟩
theorem rule_3de1d05ccfc0_27 (e : Evidence) :
    review check_3de1d05ccfc0_27 e = .found ↔ (e check_3de1d05ccfc0_27).applicable = .yes ∧
      (documented check_3de1d05ccfc0_27 e check_3de1d05ccfc0_27.first ∨ documented check_3de1d05ccfc0_27 e check_3de1d05ccfc0_27.second) :=
  found_iff check_3de1d05ccfc0_27 e
example : tests check_3de1d05ccfc0_27 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第二十三条（节选）　职工食堂违反本规定造成明显餐饮浪费的，由县级以上机关事务管理部门或者有关主管部门按照管理权限责令限期改正；
机关承办候选逐项核对
-/
def check_d1ab33cc2c2b_23 : Rule :=
  ⟨"职工食堂违反本规定造成明显餐饮浪费的，", "县级以上机关事务管理部门", "有关主管部门", "按照管理权限责令限期改正"⟩
theorem rule_d1ab33cc2c2b_23 (e : Evidence) :
    review check_d1ab33cc2c2b_23 e = .found ↔ (e check_d1ab33cc2c2b_23).applicable = .yes ∧
      (documented check_d1ab33cc2c2b_23 e check_d1ab33cc2c2b_23.first ∨ documented check_d1ab33cc2c2b_23 e check_d1ab33cc2c2b_23.second) :=
  found_iff check_d1ab33cc2c2b_23 e
example : tests check_d1ab33cc2c2b_23 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《山西省预防和制止餐饮浪费规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1
原文节选
第二十四条（节选）　餐饮服务经营者违反本规定，未在醒目位置设置预防和制止餐饮浪费宣传标识的，由县级以上人民政府市场监督管理部门或者商务主管部门责令限期改正，
机关承办候选逐项核对
-/
def check_d1ab33cc2c2b_24 : Rule :=
  ⟨"餐饮服务经营者违反本规定，未在醒目位置设置预防和制止餐饮浪费宣传标识的，", "县级以上人民政府市场监督管理部门", "商务主管部门", "责令限期改正"⟩
theorem rule_d1ab33cc2c2b_24 (e : Evidence) :
    review check_d1ab33cc2c2b_24 e = .found ↔ (e check_d1ab33cc2c2b_24).applicable = .yes ∧
      (documented check_d1ab33cc2c2b_24 e check_d1ab33cc2c2b_24.first ∨ documented check_d1ab33cc2c2b_24 e check_d1ab33cc2c2b_24.second) :=
  found_iff check_d1ab33cc2c2b_24 e
example : tests check_d1ab33cc2c2b_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
