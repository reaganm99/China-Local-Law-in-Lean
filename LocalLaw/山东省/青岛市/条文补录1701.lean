import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第九条（节选）　专利管理部门应当加强对专利中介服务机构的指导和监督。
加强工作
-/
def check_46af0c27b3cf_9 : Rule := ⟨"专利管理部门", .strengthen, "对专利中介服务机构的指导和监督"⟩
theorem rule_46af0c27b3cf_9 (e : Evidence) :
    review check_46af0c27b3cf_9 e = .missing ↔ gap check_46af0c27b3cf_9 e :=
  gap_iff check_46af0c27b3cf_9 e
example : tests check_46af0c27b3cf_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第三条（节选）　市、区（市）人民政府应当加强对中小学校规划建设和校舍场地管理工作的领导、组织和协调。
加强工作
-/
def check_ac34d7313b31_3 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对中小学校规划建设和校舍场地管理工作的领导、组织和协调"⟩
theorem rule_ac34d7313b31_3 (e : Evidence) :
    review check_ac34d7313b31_3 e = .missing ↔ gap check_ac34d7313b31_3 e :=
  gap_iff check_ac34d7313b31_3 e
example : tests check_ac34d7313b31_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第八条（节选）　市、区（市）人民政府和有关部门、群团组织应当加强产业工人队伍建设工作宣传，
加强工作
-/
def check_e801fdbc44eb_8 : Rule := ⟨"市、区（市）人民政府和有关部门、群团组织", .strengthen, "产业工人队伍建设工作宣传"⟩
theorem rule_e801fdbc44eb_8 (e : Evidence) :
    review check_e801fdbc44eb_8 e = .missing ↔ gap check_e801fdbc44eb_8 e :=
  gap_iff check_e801fdbc44eb_8 e
example : tests check_e801fdbc44eb_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第十三条（节选）　市、区（市）人民政府应当组织发展改革、教育、人力资源和社会保障等部门开展产教融合型企业建设培育，
组织活动
-/
def check_e801fdbc44eb_13 : Rule := ⟨"市、区（市）人民政府", .organize, "发展改革、教育、人力资源和社会保障等部门开展产教融合型企业建设培育"⟩
theorem rule_e801fdbc44eb_13 (e : Evidence) :
    review check_e801fdbc44eb_13 e = .missing ↔ gap check_e801fdbc44eb_13 e :=
  gap_iff check_e801fdbc44eb_13 e
example : tests check_e801fdbc44eb_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第二十九条（节选）　人力资源和社会保障部门、总工会等有关单位应当组织开展劳动和技能竞赛，
组织开展活动
-/
def check_e801fdbc44eb_29 : Rule := ⟨"人力资源和社会保障部门、总工会等有关单位", .organizeConduct, "劳动和技能竞赛"⟩
theorem rule_e801fdbc44eb_29 (e : Evidence) :
    review check_e801fdbc44eb_29 e = .missing ↔ gap check_e801fdbc44eb_29 e :=
  gap_iff check_e801fdbc44eb_29 e
example : tests check_e801fdbc44eb_29 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第四十六条（节选）　人民法院应当加强网上诉讼服务平台建设，
加强工作
-/
def check_b9ee649dd88f_46 : Rule := ⟨"人民法院", .strengthen, "网上诉讼服务平台建设"⟩
theorem rule_b9ee649dd88f_46 (e : Evidence) :
    review check_b9ee649dd88f_46 e = .missing ↔ gap check_b9ee649dd88f_46 e :=
  gap_iff check_b9ee649dd88f_46 e
example : tests check_b9ee649dd88f_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第七条（节选）　市、区（市）人民政府及其体育、教育、卫生健康等部门应当加强全民健身教育宣传，
加强工作
-/
def check_ee8c890a4a03_7 : Rule := ⟨"市、区（市）人民政府及其体育、教育、卫生健康等部门", .strengthen, "全民健身教育宣传"⟩
theorem rule_ee8c890a4a03_7 (e : Evidence) :
    review check_ee8c890a4a03_7 e = .missing ↔ gap check_ee8c890a4a03_7 e :=
  gap_iff check_ee8c890a4a03_7 e
example : tests check_ee8c890a4a03_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第十五条（节选）　区（市）人民政府应当组织为有需求的赡养人免费提供养老服务技能培训。
组织活动
-/
def check_ad080f2d3d6f_15 : Rule := ⟨"区（市）人民政府", .organize, "为有需求的赡养人免费提供养老服务技能培训"⟩
theorem rule_ad080f2d3d6f_15 (e : Evidence) :
    review check_ad080f2d3d6f_15 e = .missing ↔ gap check_ad080f2d3d6f_15 e :=
  gap_iff check_ad080f2d3d6f_15 e
example : tests check_ad080f2d3d6f_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第五条（节选）　市、区（市）人民政府应当加强劳动保障监察工作。
加强工作
-/
def check_fd76a97fb452_5 : Rule := ⟨"市、区（市）人民政府", .strengthen, "劳动保障监察工作"⟩
theorem rule_fd76a97fb452_5 (e : Evidence) :
    review check_fd76a97fb452_5 e = .missing ↔ gap check_fd76a97fb452_5 e :=
  gap_iff check_fd76a97fb452_5 e
example : tests check_fd76a97fb452_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十七条（节选）　市、区（市）人民政府及其市场监督管理部门应当加强计量、标准、认证认可、检验检测等质量基础设施建设，
加强工作
-/
def check_c76aa3e69189_27 : Rule := ⟨"市、区（市）人民政府及其市场监督管理部门", .strengthen, "计量、标准、认证认可、检验检测等质量基础设施建设"⟩
theorem rule_c76aa3e69189_27 (e : Evidence) :
    review check_c76aa3e69189_27 e = .missing ↔ gap check_c76aa3e69189_27 e :=
  gap_iff check_c76aa3e69189_27 e
example : tests check_c76aa3e69189_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第三条（节选）　市、区（市）人民政府应当加强对商品流通市场建设与管理工作的组织、领导、协调。
加强工作
-/
def check_6334d38d8d0a_3 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对商品流通市场建设与管理工作的组织、领导、协调"⟩
theorem rule_6334d38d8d0a_3 (e : Evidence) :
    review check_6334d38d8d0a_3 e = .missing ↔ gap check_6334d38d8d0a_3 e :=
  gap_iff check_6334d38d8d0a_3 e
example : tests check_6334d38d8d0a_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第七条（节选）　市、区（市）人民政府应当组织相关部门开展地下空间普查，
组织活动
-/
def check_6ec6308781b3_7 : Rule := ⟨"市、区（市）人民政府", .organize, "相关部门开展地下空间普查"⟩
theorem rule_6ec6308781b3_7 (e : Evidence) :
    review check_6ec6308781b3_7 e = .missing ↔ gap check_6ec6308781b3_7 e :=
  gap_iff check_6ec6308781b3_7 e
example : tests check_6ec6308781b3_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第十八条（节选）　城乡规划、测绘主管部门应当加强城乡地理空间数据库的建设，
加强工作
-/
def check_01de1bcc0d36_18 : Rule := ⟨"城乡规划、测绘主管部门", .strengthen, "城乡地理空间数据库的建设"⟩
theorem rule_01de1bcc0d36_18 (e : Evidence) :
    review check_01de1bcc0d36_18 e = .missing ↔ gap check_01de1bcc0d36_18 e :=
  gap_iff check_01de1bcc0d36_18 e
example : tests check_01de1bcc0d36_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第七条（节选）　综合行政执法部门、有关行政管理部门应当组织开展城市管理领域法律、法规、规章的普法宣传教育，
组织开展活动
-/
def check_606dcbaa7d03_7 : Rule := ⟨"综合行政执法部门、有关行政管理部门", .organizeConduct, "城市管理领域法律、法规、规章的普法宣传教育"⟩
theorem rule_606dcbaa7d03_7 (e : Evidence) :
    review check_606dcbaa7d03_7 e = .missing ↔ gap check_606dcbaa7d03_7 e :=
  gap_iff check_606dcbaa7d03_7 e
example : tests check_606dcbaa7d03_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第二十四条（节选）　综合行政执法部门应当加强对协管人员的日常管理、业务培训和监督考核。
加强工作
-/
def check_606dcbaa7d03_24 : Rule := ⟨"综合行政执法部门", .strengthen, "对协管人员的日常管理、业务培训和监督考核"⟩
theorem rule_606dcbaa7d03_24 (e : Evidence) :
    review check_606dcbaa7d03_24 e = .missing ↔ gap check_606dcbaa7d03_24 e :=
  gap_iff check_606dcbaa7d03_24 e
example : tests check_606dcbaa7d03_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第四条（节选）　市、区（市）人民政府应当加强城市风貌保护工作，
加强工作
-/
def check_f8e0212388ad_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "城市风貌保护工作"⟩
theorem rule_f8e0212388ad_4 (e : Evidence) :
    review check_f8e0212388ad_4 e = .missing ↔ gap check_f8e0212388ad_4 e :=
  gap_iff check_f8e0212388ad_4 e
example : tests check_f8e0212388ad_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第十一条（节选）　市、区（市）人民政府应当组织建立城市风貌保护管理信息系统，
组织活动
-/
def check_f8e0212388ad_11 : Rule := ⟨"市、区（市）人民政府", .organize, "建立城市风貌保护管理信息系统"⟩
theorem rule_f8e0212388ad_11 (e : Evidence) :
    review check_f8e0212388ad_11 e = .missing ↔ gap check_f8e0212388ad_11 e :=
  gap_iff check_f8e0212388ad_11 e
example : tests check_f8e0212388ad_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第三条（节选）　市、区（市）人民政府应当加强对排水工作的领导，
加强工作
-/
def check_4b3429cc2146_3 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对排水工作的领导"⟩
theorem rule_4b3429cc2146_3 (e : Evidence) :
    review check_4b3429cc2146_3 e = .missing ↔ gap check_4b3429cc2146_3 e :=
  gap_iff check_4b3429cc2146_3 e
example : tests check_4b3429cc2146_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第四条（节选）　市、区（市）人民政府应当加强对烟草专卖管理工作的领导,组织协调有关部门查处非法生产、经营烟草专卖品活动。
加强工作
-/
def check_0c68bfe09d54_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对烟草专卖管理工作的领导,组织协调有关部门查处非法生产、经营烟草专卖品活动"⟩
theorem rule_0c68bfe09d54_4 (e : Evidence) :
    review check_0c68bfe09d54_4 e = .missing ↔ gap check_0c68bfe09d54_4 e :=
  gap_iff check_0c68bfe09d54_4 e
example : tests check_0c68bfe09d54_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第八条（节选）　崂山风景名胜区管理委员会应当组织风景区管理机构、有关部门和相关区人民政府，
组织活动
-/
def check_2825c2053589_8 : Rule := ⟨"崂山风景名胜区管理委员会", .organize, "风景区管理机构、有关部门和相关区人民政府"⟩
theorem rule_2825c2053589_8 (e : Evidence) :
    review check_2825c2053589_8 e = .missing ↔ gap check_2825c2053589_8 e :=
  gap_iff check_2825c2053589_8 e
example : tests check_2825c2053589_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第三条（节选）　市、区（市）人民政府应当加强对市容和环境卫生工作的领导，
加强工作
-/
def check_eabe4aa2086b_3 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对市容和环境卫生工作的领导"⟩
theorem rule_eabe4aa2086b_3 (e : Evidence) :
    review check_eabe4aa2086b_3 e = .missing ↔ gap check_eabe4aa2086b_3 e :=
  gap_iff check_eabe4aa2086b_3 e
example : tests check_eabe4aa2086b_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第四条（节选）　市、区（市）人民政府应当加强对教育督导工作的领导，
加强工作
-/
def check_b1ab4f580d0f_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对教育督导工作的领导"⟩
theorem rule_b1ab4f580d0f_4 (e : Evidence) :
    review check_b1ab4f580d0f_4 e = .missing ↔ gap check_b1ab4f580d0f_4 e :=
  gap_iff check_b1ab4f580d0f_4 e
example : tests check_b1ab4f580d0f_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三十条（节选）　卫生计生部门、医疗卫生机构应当加强医护人员职业道德建设，
加强工作
-/
def check_4d9f38e8a458_30 : Rule := ⟨"卫生计生部门、医疗卫生机构", .strengthen, "医护人员职业道德建设"⟩
theorem rule_4d9f38e8a458_30 (e : Evidence) :
    review check_4d9f38e8a458_30 e = .missing ↔ gap check_4d9f38e8a458_30 e :=
  gap_iff check_4d9f38e8a458_30 e
example : tests check_4d9f38e8a458_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第四条（节选）　市、区（市）人民政府应当加强对旅游工作的组织和领导，
加强工作
-/
def check_bf7935d78eee_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对旅游工作的组织和领导"⟩
theorem rule_bf7935d78eee_4 (e : Evidence) :
    review check_bf7935d78eee_4 e = .missing ↔ gap check_bf7935d78eee_4 e :=
  gap_iff check_bf7935d78eee_4 e
example : tests check_bf7935d78eee_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十条（节选）　市、区（市）人民政府应当加强国际友好城市和国际友好合作关系城市网络建设，
加强工作
-/
def check_bf7935d78eee_30 : Rule := ⟨"市、区（市）人民政府", .strengthen, "国际友好城市和国际友好合作关系城市网络建设"⟩
theorem rule_bf7935d78eee_30 (e : Evidence) :
    review check_bf7935d78eee_30 e = .missing ↔ gap check_bf7935d78eee_30 e :=
  gap_iff check_bf7935d78eee_30 e
example : tests check_bf7935d78eee_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十六条（节选）　景区经营者、景区管理机构应当加强对景区内商品销售、餐饮、住宿和演艺等经营活动的管理，
加强工作
-/
def check_bf7935d78eee_36 : Rule := ⟨"景区经营者、景区管理机构", .strengthen, "对景区内商品销售、餐饮、住宿和演艺等经营活动的管理"⟩
theorem rule_bf7935d78eee_36 (e : Evidence) :
    review check_bf7935d78eee_36 e = .missing ↔ gap check_bf7935d78eee_36 e :=
  gap_iff check_bf7935d78eee_36 e
example : tests check_bf7935d78eee_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第十二条（节选）　国家机关、企业事业单位、社会组织以及其他单位应当加强气象安全保障，
加强工作
-/
def check_b8060134f688_12 : Rule := ⟨"国家机关、企业事业单位、社会组织以及其他单位", .strengthen, "气象安全保障"⟩
theorem rule_b8060134f688_12 (e : Evidence) :
    review check_b8060134f688_12 e = .missing ↔ gap check_b8060134f688_12 e :=
  gap_iff check_b8060134f688_12 e
example : tests check_b8060134f688_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第三十二条（节选）　市园林和林业主管部门、浮山和太平山公园管理机构应当加强浮山和太平山公园的信息化、智能化建设，
加强工作
-/
def check_a10912f5ae98_32 : Rule := ⟨"市园林和林业主管部门、浮山和太平山公园管理机构", .strengthen, "浮山和太平山公园的信息化、智能化建设"⟩
theorem rule_a10912f5ae98_32 (e : Evidence) :
    review check_a10912f5ae98_32 e = .missing ↔ gap check_a10912f5ae98_32 e :=
  gap_iff check_a10912f5ae98_32 e
example : tests check_a10912f5ae98_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十七条（节选）　市、沿海区（市）人民政府、经济功能区管理机构应当组织对海岸带规划实施情况、资源环境保护状况等进行监督检查，
组织活动
-/
def check_c4af96de9cfd_47 : Rule := ⟨"市、沿海区（市）人民政府、经济功能区管理机构", .organize, "对海岸带规划实施情况、资源环境保护状况等进行监督检查"⟩
theorem rule_c4af96de9cfd_47 (e : Evidence) :
    review check_c4af96de9cfd_47 e = .missing ↔ gap check_c4af96de9cfd_47 e :=
  gap_iff check_c4af96de9cfd_47 e
example : tests check_c4af96de9cfd_47 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第四条（节选）　市、相关区（市）人民政府应当加强对海洋牧场发展的组织领导，
加强工作
-/
def check_639bd327ba7c_4 : Rule := ⟨"市、相关区（市）人民政府", .strengthen, "对海洋牧场发展的组织领导"⟩
theorem rule_639bd327ba7c_4 (e : Evidence) :
    review check_639bd327ba7c_4 e = .missing ↔ gap check_639bd327ba7c_4 e :=
  gap_iff check_639bd327ba7c_4 e
example : tests check_639bd327ba7c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十九条（节选）　市、区（市）人民政府及其有关部门应当加强海洋技术市场培育和发展，
加强工作
-/
def check_911482436ee2_29 : Rule := ⟨"市、区（市）人民政府及其有关部门", .strengthen, "海洋技术市场培育和发展"⟩
theorem rule_911482436ee2_29 (e : Evidence) :
    review check_911482436ee2_29 e = .missing ↔ gap check_911482436ee2_29 e :=
  gap_iff check_911482436ee2_29 e
example : tests check_911482436ee2_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第四条（节选）　市、区（市）人民政府应当加强对种业发展工作的领导，
加强工作
-/
def check_1136f1144e33_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对种业发展工作的领导"⟩
theorem rule_1136f1144e33_4 (e : Evidence) :
    review check_1136f1144e33_4 e = .missing ↔ gap check_1136f1144e33_4 e :=
  gap_iff check_1136f1144e33_4 e
example : tests check_1136f1144e33_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四条（节选）　市、区（市）人民政府应当加强对科技创新工作的组织和管理，
加强工作
-/
def check_ab0717cf7995_4 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对科技创新工作的组织和管理"⟩
theorem rule_ab0717cf7995_4 (e : Evidence) :
    review check_ab0717cf7995_4 e = .missing ↔ gap check_ab0717cf7995_4 e :=
  gap_iff check_ab0717cf7995_4 e
example : tests check_ab0717cf7995_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十条（节选）　市、区（市）人民政府及其有关部门应当加强技术市场培育和发展，
加强工作
-/
def check_ab0717cf7995_20 : Rule := ⟨"市、区（市）人民政府及其有关部门", .strengthen, "技术市场培育和发展"⟩
theorem rule_ab0717cf7995_20 (e : Evidence) :
    review check_ab0717cf7995_20 e = .missing ↔ gap check_ab0717cf7995_20 e :=
  gap_iff check_ab0717cf7995_20 e
example : tests check_ab0717cf7995_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第六十八条（节选）　科学技术行政部门应当加强对利用财政性资金设立的科技计划实施情况的监督。
加强工作
-/
def check_ab0717cf7995_68 : Rule := ⟨"科学技术行政部门", .strengthen, "对利用财政性资金设立的科技计划实施情况的监督"⟩
theorem rule_ab0717cf7995_68 (e : Evidence) :
    review check_ab0717cf7995_68 e = .missing ↔ gap check_ab0717cf7995_68 e :=
  gap_iff check_ab0717cf7995_68 e
example : tests check_ab0717cf7995_68 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第四条（节选）　市、区（市）人民政府应当组织建设涉税信息电子网络系统，
组织活动
-/
def check_d320533aa587_4 : Rule := ⟨"市、区（市）人民政府", .organize, "建设涉税信息电子网络系统"⟩
theorem rule_d320533aa587_4 (e : Evidence) :
    review check_d320533aa587_4 e = .missing ↔ gap check_d320533aa587_4 e :=
  gap_iff check_d320533aa587_4 e
example : tests check_d320533aa587_4 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十三条（节选）　职业学校、接收实习学生的企业事业单位及其他组织应当组织对实习实训学生进行安全培训。
组织活动
-/
def check_7b4a8b7eb0a5_33 : Rule := ⟨"职业学校、接收实习学生的企业事业单位及其他组织", .organize, "对实习实训学生进行安全培训"⟩
theorem rule_7b4a8b7eb0a5_33 (e : Evidence) :
    review check_7b4a8b7eb0a5_33 e = .missing ↔ gap check_7b4a8b7eb0a5_33 e :=
  gap_iff check_7b4a8b7eb0a5_33 e
example : tests check_7b4a8b7eb0a5_33 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第七条（节选）　市和区（市）人民政府、经济功能区管理机构应当加强胶州湾保护的宣传、教育，
加强工作
-/
def check_d42550b1628a_7 : Rule := ⟨"市和区（市）人民政府、经济功能区管理机构", .strengthen, "胶州湾保护的宣传、教育"⟩
theorem rule_d42550b1628a_7 (e : Evidence) :
    review check_d42550b1628a_7 e = .missing ↔ gap check_d42550b1628a_7 e :=
  gap_iff check_d42550b1628a_7 e
example : tests check_d42550b1628a_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第十四条（节选）　市人民政府应当组织设置胶州湾保护控制线标志。
组织活动
-/
def check_d42550b1628a_14 : Rule := ⟨"市人民政府", .organize, "设置胶州湾保护控制线标志"⟩
theorem rule_d42550b1628a_14 (e : Evidence) :
    review check_d42550b1628a_14 e = .missing ↔ gap check_d42550b1628a_14 e :=
  gap_iff check_d42550b1628a_14 e
example : tests check_d42550b1628a_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第四十七条（节选）　市和环胶州湾各区（市）人民政府、经济功能区管理机构应当组织开展胶州湾退化湿地恢复工作，
组织开展活动
-/
def check_d42550b1628a_47 : Rule := ⟨"市和环胶州湾各区（市）人民政府、经济功能区管理机构", .organizeConduct, "胶州湾退化湿地恢复工作"⟩
theorem rule_d42550b1628a_47 (e : Evidence) :
    review check_d42550b1628a_47 e = .missing ↔ gap check_d42550b1628a_47 e :=
  gap_iff check_d42550b1628a_47 e
example : tests check_d42550b1628a_47 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第三十九条（节选）　市、区（市）人民政府应当加强对轨道交通安全工作的领导，
加强工作
-/
def check_b80a31a8a63a_39 : Rule := ⟨"市、区（市）人民政府", .strengthen, "对轨道交通安全工作的领导"⟩
theorem rule_b80a31a8a63a_39 (e : Evidence) :
    review check_b80a31a8a63a_39 e = .missing ↔ gap check_b80a31a8a63a_39 e :=
  gap_iff check_b80a31a8a63a_39 e
example : tests check_b80a31a8a63a_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十六条（节选）　市、区（市）人民政府应当组织编制饮用水水源突发环境事件应急预案，
组织活动
-/
def check_018cd44129b4_36 : Rule := ⟨"市、区（市）人民政府", .organize, "编制饮用水水源突发环境事件应急预案"⟩
theorem rule_018cd44129b4_36 (e : Evidence) :
    review check_018cd44129b4_36 e = .missing ↔ gap check_018cd44129b4_36 e :=
  gap_iff check_018cd44129b4_36 e
example : tests check_018cd44129b4_36 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
