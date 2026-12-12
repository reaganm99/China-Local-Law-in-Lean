import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《吕梁市乡村绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f7b573c0f73eb
原文节选
第十四条（节选）　县（市、区）人民政府应当按照乡村绿化专项规划，结合小流域综合治理、坡耕地综合整治等水土保持重点工程，加快宜林宜草裸露山体绿化，制定工作方案，落实资金投入，持续改善生态环境质量。
层级履行核对
-/
def check_9fe9c63433b4_14 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "按照乡村绿化专项规划，结合小流域综合治理、坡耕地综合整治等水土保持重点工程，加快宜林宜草裸露山体绿化，制定工作方案，落实资金投入，持续改善生态环境质量"⟩
theorem rule_9fe9c63433b4_14 (e : Evidence) :
    review check_9fe9c63433b4_14 e = .differentLevel ↔
    (e check_9fe9c63433b4_14).area = .yes ∧ ∃ k, (e check_9fe9c63433b4_14).category = some k ∧
      k ∉ check_9fe9c63433b4_14.named := other_level_iff check_9fe9c63433b4_14 e
example : tests check_9fe9c63433b4_14 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第十八条（节选）　市、县（市、区）人民政府古树名木主管部门应当向养护责任人提供养护知识培训和技术指导。
层级履行核对
-/
def check_b1187f136563_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "古树名木主管部门"), false, .duty, "向养护责任人提供养护知识培训和技术指导"⟩
theorem rule_b1187f136563_18 (e : Evidence) :
    review check_b1187f136563_18 e = .differentLevel ↔
    (e check_b1187f136563_18).area = .yes ∧ ∃ k, (e check_b1187f136563_18).category = some k ∧
      k ∉ check_b1187f136563_18.named := other_level_iff check_b1187f136563_18 e
example : tests check_b1187f136563_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《吕梁市工业固体废物利用条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
原文节选
第十条（节选）　市、县（市、区）人民政府行政审批部门应当对工业固体废物综合利用重大建设项目用地开通绿色审批通道，对生产综合利用类建材产品和应用综合利用类建材的房屋、市政设施及道路工程项目，在规划许可、环境影响评价、项目施工等方面予以支持。
层级履行核对
-/
def check_f4bb120028fc_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "行政审批部门"), false, .duty, "对工业固体废物综合利用重大建设项目用地开通绿色审批通道，对生产综合利用类建材产品和应用综合利用类建材的房屋、市政设施及道路工程项目，在规划许可、环境影响评价、项目施工等方面予以支持"⟩
theorem rule_f4bb120028fc_10 (e : Evidence) :
    review check_f4bb120028fc_10 e = .differentLevel ↔
    (e check_f4bb120028fc_10).area = .yes ∧ ∃ k, (e check_f4bb120028fc_10).category = some k ∧
      k ∉ check_f4bb120028fc_10.named := other_level_iff check_f4bb120028fc_10 e
example : tests check_f4bb120028fc_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第十三条（节选）　市、县（市、区）人民政府应当依据重污染天气的预警等级，划定机动车限行区域和限行时段；
层级履行核对
-/
def check_5b4100ec8d2b_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依据重污染天气的预警等级，划定机动车限行区域和限行时段"⟩
theorem rule_5b4100ec8d2b_13 (e : Evidence) :
    review check_5b4100ec8d2b_13 e = .differentLevel ↔
    (e check_5b4100ec8d2b_13).area = .yes ∧ ∃ k, (e check_5b4100ec8d2b_13).category = some k ∧
      k ∉ check_5b4100ec8d2b_13.named := other_level_iff check_5b4100ec8d2b_13 e
example : tests check_5b4100ec8d2b_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第三十五条（节选）　市、县（市、区）人民政府水行政主管部门应当依法对生产建设项目水土保持方案实施情况跟踪检查，并向被检查单位或者个人反馈监督检查情况。
层级履行核对
-/
def check_c433522ff25f_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "依法对生产建设项目水土保持方案实施情况跟踪检查，并向被检查单位或者个人反馈监督检查情况"⟩
theorem rule_c433522ff25f_35 (e : Evidence) :
    review check_c433522ff25f_35 e = .differentLevel ↔
    (e check_c433522ff25f_35).area = .yes ∧ ∃ k, (e check_c433522ff25f_35).category = some k ∧
      k ∉ check_c433522ff25f_35.named := other_level_iff check_c433522ff25f_35 e
example : tests check_c433522ff25f_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十六条（节选）　市、县（市、区）人民政府应当对在禁牧、休牧区域实施舍饲圈养的养殖户给予资金和技术等方面的补助和扶持。
层级履行核对
-/
def check_8d38ffc76a67_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在禁牧、休牧区域实施舍饲圈养的养殖户给予资金和技术等方面的补助和扶持"⟩
theorem rule_8d38ffc76a67_16 (e : Evidence) :
    review check_8d38ffc76a67_16 e = .differentLevel ↔
    (e check_8d38ffc76a67_16).area = .yes ∧ ∃ k, (e check_8d38ffc76a67_16).category = some k ∧
      k ∉ check_8d38ffc76a67_16.named := other_level_iff check_8d38ffc76a67_16 e
example : tests check_8d38ffc76a67_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十七条（节选）　市、县（市、区）人民政府应当通过招标、竞争性谈判等竞争方式选择特许经营者，并与其签订供热特许经营协议，授予其在一定范围和期限内的供热特许经营权。
层级履行核对
-/
def check_a3c4bd92e616_17 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过招标、竞争性谈判等竞争方式选择特许经营者，并与其签订供热特许经营协议，授予其在一定范围和期限内的供热特许经营权"⟩
theorem rule_a3c4bd92e616_17 (e : Evidence) :
    review check_a3c4bd92e616_17 e = .differentLevel ↔
    (e check_a3c4bd92e616_17).area = .yes ∧ ∃ k, (e check_a3c4bd92e616_17).category = some k ∧
      k ∉ check_a3c4bd92e616_17.named := other_level_iff check_a3c4bd92e616_17 e
example : tests check_a3c4bd92e616_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当设立可行性缺口补助资金，专项用于补贴供热单位运营成本高于热费价格、提前或延长供热期限、供热系统节能和环保改造等，保障供热正常稳定运行。
层级履行核对
-/
def check_a3c4bd92e616_26 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立可行性缺口补助资金，专项用于补贴供热单位运营成本高于热费价格、提前或延长供热期限、供热系统节能和环保改造等，保障供热正常稳定运行"⟩
theorem rule_a3c4bd92e616_26 (e : Evidence) :
    review check_a3c4bd92e616_26 e = .differentLevel ↔
    (e check_a3c4bd92e616_26).area = .yes ∧ ∃ k, (e check_a3c4bd92e616_26).category = some k ∧
      k ∉ check_a3c4bd92e616_26.named := other_level_iff check_a3c4bd92e616_26 e
example : tests check_a3c4bd92e616_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第九条（节选）　市、县（市、区）人民政府应当设立非物质文化遗产保护专项资金，主要用于规划编制、调查研究、档案和数据库建设、濒危项目抢救、人才培养、作品征集、传承活动、宣传展示、对外交流以及非物质文化遗产代表性项目、代表性传承人的资助或者补助等事项。
层级履行核对
-/
def check_ee9e0fdf7f8b_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立非物质文化遗产保护专项资金，主要用于规划编制、调查研究、档案和数据库建设、濒危项目抢救、人才培养、作品征集、传承活动、宣传展示、对外交流以及非物质文化遗产代表性项目、代表性传承人的资助或者补助等事项"⟩
theorem rule_ee9e0fdf7f8b_9 (e : Evidence) :
    review check_ee9e0fdf7f8b_9 e = .differentLevel ↔
    (e check_ee9e0fdf7f8b_9).area = .yes ∧ ∃ k, (e check_ee9e0fdf7f8b_9).category = some k ∧
      k ∉ check_ee9e0fdf7f8b_9.named := other_level_iff check_ee9e0fdf7f8b_9 e
example : tests check_ee9e0fdf7f8b_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
