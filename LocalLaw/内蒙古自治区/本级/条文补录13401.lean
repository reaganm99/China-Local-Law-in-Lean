import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a18538f72f6e
原文节选
第二十二条（节选）　供销合作社理事会负责管理本级社有资产，依法对社有企业行使资产收益、参与重大决策和选择管理者等出资人权利，对所属企业事业单位资产进行管理监督。
机构身份与职责记录
-/
def check_a4a016223cd9_22 : Rule :=
  ⟨"供销合作社理事会", "管理本级社有资产，依法对社有企业行使资产收益、参与重大决策和选择管理者等出资人权利，对所属企业事业单位资产进行管理监督", .responsible⟩
theorem rule_a4a016223cd9_22 (e : Evidence) :
    review check_a4a016223cd9_22 e = finding check_a4a016223cd9_22.role true ↔ e.sameCase = true ∧
    e.identity check_a4a016223cd9_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4a016223cd9_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4a016223cd9_22.office check_a4a016223cd9_22.remit = .yes :=
  seen_iff check_a4a016223cd9_22 e
example : tests check_a4a016223cd9_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad894f881cb5
原文节选
第九条（节选）　旗县级以上人民政府应当围绕品种培优、品质提升、品牌打造和标准化生产，开展粮油等主要作物大面积单产提升行动和肉牛肉羊增量提质行动，推动农畜产品加工流通提质升级，开展农畜产品品牌培育行动，扩大“蒙”字标认证，增加地理标志农畜产品有效供给，打造绿色有机农畜产品输出地。
机构身份与应办事项记录
-/
def check_fdeaff023468_9 : Rule :=
  ⟨"旗县级以上人民政府", "围绕品种培优、品质提升、品牌打造和标准化生产，开展粮油等主要作物大面积单产提升行动和肉牛肉羊增量提质行动，推动农畜产品加工流通提质升级，开展农畜产品品牌培育行动，扩大“蒙”字标认证，增加地理标志农畜产品有效供给，打造绿色有机农畜产品输出地", .duty⟩
theorem rule_fdeaff023468_9 (e : Evidence) :
    review check_fdeaff023468_9 e = finding check_fdeaff023468_9.role true ↔ e.sameCase = true ∧
    e.identity check_fdeaff023468_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fdeaff023468_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fdeaff023468_9.office check_fdeaff023468_9.remit = .yes :=
  seen_iff check_fdeaff023468_9 e
example : tests check_fdeaff023468_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a1c50ef73254
原文节选
第七条（节选）　各级人民政府和其他国家机关应当保护和支持归国华侨联合会和归侨、侨眷依法成立的其他社会团体及其所进行的合法活动，保护其合法权益不受侵犯，其依法拥有的财产不受任何组织和个人的侵占和损害。
机构身份与应办事项记录
-/
def check_a6b2de6fe3bb_7 : Rule :=
  ⟨"各级人民政府和其他国家机关", "保护和支持归国华侨联合会和归侨、侨眷依法成立的其他社会团体及其所进行的合法活动，保护其合法权益不受侵犯，其依法拥有的财产不受任何组织和个人的侵占和损害", .duty⟩
theorem rule_a6b2de6fe3bb_7 (e : Evidence) :
    review check_a6b2de6fe3bb_7 e = finding check_a6b2de6fe3bb_7.role true ↔ e.sameCase = true ∧
    e.identity check_a6b2de6fe3bb_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a6b2de6fe3bb_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a6b2de6fe3bb_7.office check_a6b2de6fe3bb_7.remit = .yes :=
  seen_iff check_a6b2de6fe3bb_7 e
example : tests check_a6b2de6fe3bb_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第五条（节选）　其他有关部门应当履行在道路交通安全工作中的职责和义务。
机构身份与应办事项记录
-/
def check_01492ff1935c_5 : Rule :=
  ⟨"其他有关部门", "履行在道路交通安全工作中的职责和义务", .duty⟩
theorem rule_01492ff1935c_5 (e : Evidence) :
    review check_01492ff1935c_5 e = finding check_01492ff1935c_5.role true ↔ e.sameCase = true ∧
    e.identity check_01492ff1935c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01492ff1935c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01492ff1935c_5.office check_01492ff1935c_5.remit = .yes :=
  seen_iff check_01492ff1935c_5 e
example : tests check_01492ff1935c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cae5211ef1e86
原文节选
第四条（节选）　人民代表大会应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，坚持和发展全过程人民民主，实行民主集中制原则，充分发扬民主，集体行使职权。
机构身份与应办事项记录
-/
def check_b0bcb7d13d80_4 : Rule :=
  ⟨"人民代表大会", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识为主线，坚持和发展全过程人民民主，实行民主集中制原则，充分发扬民主，集体行使职权", .duty⟩
theorem rule_b0bcb7d13d80_4 (e : Evidence) :
    review check_b0bcb7d13d80_4 e = finding check_b0bcb7d13d80_4.role true ↔ e.sameCase = true ∧
    e.identity check_b0bcb7d13d80_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b0bcb7d13d80_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b0bcb7d13d80_4.office check_b0bcb7d13d80_4.remit = .yes :=
  seen_iff check_b0bcb7d13d80_4 e
example : tests check_b0bcb7d13d80_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第三十一条（节选）　盟行政公署、设区的市以上人民政府标准化行政主管部门负责本级专业标准化技术委员会的组建、换届、调整、撤销等事项，并征求同级有关行政主管部门意见。
机构身份与职责记录
-/
def check_b8d13eb8ca14_31 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府标准化行政主管部门", "本级专业标准化技术委员会的组建、换届、调整、撤销等事项，并征求同级有关行政主管部门意见", .responsible⟩
theorem rule_b8d13eb8ca14_31 (e : Evidence) :
    review check_b8d13eb8ca14_31 e = finding check_b8d13eb8ca14_31.role true ↔ e.sameCase = true ∧
    e.identity check_b8d13eb8ca14_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b8d13eb8ca14_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b8d13eb8ca14_31.office check_b8d13eb8ca14_31.remit = .yes :=
  seen_iff check_b8d13eb8ca14_31 e
example : tests check_b8d13eb8ca14_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
