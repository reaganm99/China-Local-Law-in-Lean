import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第十二条（节选）　市、县人民政府自然资源主管部门应当根据幼儿园布局专项规划对幼儿园建设用地实行储备管理；
层级履行核对
-/
def check_aa29410bbfca_12 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "自然资源主管部门"), false, .duty, "根据幼儿园布局专项规划对幼儿园建设用地实行储备管理"⟩
theorem rule_aa29410bbfca_12 (e : Evidence) :
    review check_aa29410bbfca_12 e = .differentLevel ↔
    (e check_aa29410bbfca_12).area = .yes ∧ ∃ k, (e check_aa29410bbfca_12).category = some k ∧
      k ∉ check_aa29410bbfca_12.named := other_level_iff check_aa29410bbfca_12 e
example : tests check_aa29410bbfca_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第十三条（节选）　市、县人民政府教育主管部门应当会同发展和改革、财政、自然资源、住房和城乡建设等主管部门，每三年对幼儿园布局专项规划实施情况进行评估。
层级履行核对
-/
def check_aa29410bbfca_13 : Rule :=
  ⟨"市、县人民政府", [.city, .county], (some "教育主管部门"), false, .duty, "会同发展和改革、财政、自然资源、住房和城乡建设等主管部门，每三年对幼儿园布局专项规划实施情况进行评估"⟩
theorem rule_aa29410bbfca_13 (e : Evidence) :
    review check_aa29410bbfca_13 e = .differentLevel ↔
    (e check_aa29410bbfca_13).area = .yes ∧ ∃ k, (e check_aa29410bbfca_13).category = some k ∧
      k ∉ check_aa29410bbfca_13.named := other_level_iff check_aa29410bbfca_13 e
example : tests check_aa29410bbfca_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《宁德市木拱廊桥保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67e536546b84
原文节选
第十四条（节选）　县（市、区）人民政府应当自保护名录公布之日起三个月内，对纳入保护名录的木拱廊桥及其附属物设置保护标志、界桩界标。
层级履行核对
-/
def check_1f7454a102f4_14 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "自保护名录公布之日起三个月内，对纳入保护名录的木拱廊桥及其附属物设置保护标志、界桩界标"⟩
theorem rule_1f7454a102f4_14 (e : Evidence) :
    review check_1f7454a102f4_14 e = .differentLevel ↔
    (e check_1f7454a102f4_14).area = .yes ∧ ∃ k, (e check_1f7454a102f4_14).category = some k ∧
      k ∉ check_1f7454a102f4_14.named := other_level_iff check_1f7454a102f4_14 e
example : tests check_1f7454a102f4_14 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第十六条（节选）　市、县（市、区）人民政府文化行政主管部门应当每两年对同级人民政府批准公布的畲族非物质文化遗产代表性项目的保护情况进行考核评估。
层级履行核对
-/
def check_d8a11a7b0d59_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "文化行政主管部门"), false, .duty, "每两年对同级人民政府批准公布的畲族非物质文化遗产代表性项目的保护情况进行考核评估"⟩
theorem rule_d8a11a7b0d59_16 (e : Evidence) :
    review check_d8a11a7b0d59_16 e = .differentLevel ↔
    (e check_d8a11a7b0d59_16).area = .yes ∧ ∃ k, (e check_d8a11a7b0d59_16).category = some k ∧
      k ∉ check_d8a11a7b0d59_16.named := other_level_iff check_d8a11a7b0d59_16 e
example : tests check_d8a11a7b0d59_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第二十四条（节选）　市、县（市、区）人民政府及相关部门应当做好畲族历史文化名村、传统村落等项目的申报工作，挖掘、利用畲族文化资源和民族地域自然资源，加快发展畲族文化产业。
层级履行核对
-/
def check_d8a11a7b0d59_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "相关部门"), true, .duty, "做好畲族历史文化名村、传统村落等项目的申报工作，挖掘、利用畲族文化资源和民族地域自然资源，加快发展畲族文化产业"⟩
theorem rule_d8a11a7b0d59_24 (e : Evidence) :
    review check_d8a11a7b0d59_24 e = .differentLevel ↔
    (e check_d8a11a7b0d59_24).area = .yes ∧ ∃ k, (e check_d8a11a7b0d59_24).category = some k ∧
      k ∉ check_d8a11a7b0d59_24.named := other_level_iff check_d8a11a7b0d59_24 e
example : tests check_d8a11a7b0d59_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当立足红色文化遗存资源，打造红色文化品牌，开展对外交流与合作，推动红色文化的保护、传承和弘扬。
层级履行核对
-/
def check_1ba834c66766_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "立足红色文化遗存资源，打造红色文化品牌，开展对外交流与合作，推动红色文化的保护、传承和弘扬"⟩
theorem rule_1ba834c66766_25 (e : Evidence) :
    review check_1ba834c66766_25 e = .differentLevel ↔
    (e check_1ba834c66766_25).area = .yes ∧ ∃ k, (e check_1ba834c66766_25).category = some k ∧
      k ∉ check_1ba834c66766_25.named := other_level_iff check_1ba834c66766_25 e
example : tests check_1ba834c66766_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当在跨越饮用水水源保护区或者与水体并行的道路、桥梁设立明显的警示标志、视频监控，并设置防撞护栏、桥面径流收集管网和应急池等设施，防止道路交通活动对饮用水水体的污染。
层级履行核对
-/
def check_d7fa16089cf9_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在跨越饮用水水源保护区或者与水体并行的道路、桥梁设立明显的警示标志、视频监控，并设置防撞护栏、桥面径流收集管网和应急池等设施，防止道路交通活动对饮用水水体的污染"⟩
theorem rule_d7fa16089cf9_21 (e : Evidence) :
    review check_d7fa16089cf9_21 e = .differentLevel ↔
    (e check_d7fa16089cf9_21).area = .yes ∧ ∃ k, (e check_d7fa16089cf9_21).category = some k ∧
      k ∉ check_d7fa16089cf9_21.named := other_level_iff check_d7fa16089cf9_21 e
example : tests check_d7fa16089cf9_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
