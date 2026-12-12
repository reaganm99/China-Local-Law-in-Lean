import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第三十二条（节选）　省、市（州）人民政府和有条件的县级人民政府专利管理部门应当建立健全专利信息公共服务体系，
建立与健全事项
-/
def check_51601a62dbff_32 : Rule := ⟨.both, "省、市（州）人民政府和有条件的县级人民政府专利管理部门", "专利信息公共服务体系"⟩
theorem rule_51601a62dbff_32 (e : Evidence) :
    review check_51601a62dbff_32 e = .missing ↔ gap check_51601a62dbff_32 e :=
  gap_iff check_51601a62dbff_32 e
example : tests check_51601a62dbff_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第三十九条（节选）　县级以上人民政府教育行政部门应当完善校长任职资格标准体系、选聘、考核、交流和持证上岗制度；
健全或完善事项
-/
def check_a3325c4dc336_39 : Rule := ⟨.improve, "县级以上人民政府教育行政部门", "校长任职资格标准体系、选聘、考核、交流和持证上岗制度"⟩
theorem rule_a3325c4dc336_39 (e : Evidence) :
    review check_a3325c4dc336_39 e = .missing ↔ gap check_a3325c4dc336_39 e :=
  gap_iff check_a3325c4dc336_39 e
example : tests check_a3325c4dc336_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第六十九条（节选）　乌江流域内未列入文物保护单位而具有人文历史价值的古城墙、古镇古村、传统民居、古道、古埠头、古墓葬、宗祠、摩崖石刻等物质文化遗产，乌江流域县级以上人民政府及其有关部门应当建立相关档案，
建立或设立事项
-/
def check_560d0390d2af_69 : Rule := ⟨.establish, "乌江流域内未列入文物保护单位而具有人文历史价值的古城墙、古镇古村、传统民居、古道、古埠头、古墓葬、宗祠、摩崖石刻等物质文化遗产，乌江流域县级以上人民政府及其有关部门", "相关档案"⟩
theorem rule_560d0390d2af_69 (e : Evidence) :
    review check_560d0390d2af_69 e = .missing ↔ gap check_560d0390d2af_69 e :=
  gap_iff check_560d0390d2af_69 e
example : tests check_560d0390d2af_69 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第五十八条（节选）　各级人民政府应当建立健全多渠道促进乡村居民增收机制，
建立与健全事项
-/
def check_3d4c7a530326_58 : Rule := ⟨.both, "各级人民政府", "多渠道促进乡村居民增收机制"⟩
theorem rule_3d4c7a530326_58 (e : Evidence) :
    review check_3d4c7a530326_58 e = .missing ↔ gap check_3d4c7a530326_58 e :=
  gap_iff check_3d4c7a530326_58 e
example : tests check_3d4c7a530326_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省人民代表大会代表议案和建议办理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b58e3d5b4a
原文节选
第四十条（节选）　有关机关和组织应当建立重点督办建议领办责任制，
建立或设立事项
-/
def check_50fde4d989b9_40 : Rule := ⟨.establish, "有关机关和组织", "重点督办建议领办责任制"⟩
theorem rule_50fde4d989b9_40 (e : Evidence) :
    review check_50fde4d989b9_40 e = .missing ↔ gap check_50fde4d989b9_40 e :=
  gap_iff check_50fde4d989b9_40 e
example : tests check_50fde4d989b9_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第三十七条（节选）　市场监管、税务等有关部门应当完善市场主体注销协同联办机制，
健全或完善事项
-/
def check_dfdc5c01499e_37 : Rule := ⟨.improve, "市场监管、税务等有关部门", "市场主体注销协同联办机制"⟩
theorem rule_dfdc5c01499e_37 (e : Evidence) :
    review check_dfdc5c01499e_37 e = .missing ↔ gap check_dfdc5c01499e_37 e :=
  gap_iff check_dfdc5c01499e_37 e
example : tests check_dfdc5c01499e_37 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十四条（节选）　利用优秀民族文化资源从事文化产业发展的，应当建立完善利益联结机制，
建立与健全事项
-/
def check_e4d9db9a20ae_44 : Rule := ⟨.both, "利用优秀民族文化资源从事文化产业发展的，", "利益联结机制"⟩
theorem rule_e4d9db9a20ae_44 (e : Evidence) :
    review check_e4d9db9a20ae_44 e = .missing ↔ gap check_e4d9db9a20ae_44 e :=
  gap_iff check_e4d9db9a20ae_44 e
example : tests check_e4d9db9a20ae_44 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第九条（节选）　行政学院（校）、公务员培训机构应当将民族理论、民族政策、民族法律法规、民族基本知识纳入公务员培训内容。
纳入或列入事项
-/
def check_35fdb7b54d77_9 : Rule := ⟨.includeIn "公务员培训内容", "行政学院（校）、公务员培训机构", "民族理论、民族政策、民族法律法规、民族基本知识"⟩
theorem rule_35fdb7b54d77_9 (e : Evidence) :
    review check_35fdb7b54d77_9 e = .missing ↔ gap check_35fdb7b54d77_9 e :=
  gap_iff check_35fdb7b54d77_9 e
example : tests check_35fdb7b54d77_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第二十五条（节选）　县级以上人民政府卫生行政部门应当建立保健用品生产者、销售者保健用品安全信用档案，
建立或设立事项
-/
def check_a61d605622df_25 : Rule := ⟨.establish, "县级以上人民政府卫生行政部门", "保健用品生产者、销售者保健用品安全信用档案"⟩
theorem rule_a61d605622df_25 (e : Evidence) :
    review check_a61d605622df_25 e = .missing ↔ gap check_a61d605622df_25 e :=
  gap_iff check_a61d605622df_25 e
example : tests check_a61d605622df_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第二十三条（节选）　信息化工程建设和运行维护过程中，建设单位应当建立规范的管理制度，
建立或设立事项
-/
def check_ad01ba2e01b0_23 : Rule := ⟨.establish, "信息化工程建设和运行维护过程中，建设单位", "规范的管理制度"⟩
theorem rule_ad01ba2e01b0_23 (e : Evidence) :
    review check_ad01ba2e01b0_23 e = .missing ↔ gap check_ad01ba2e01b0_23 e :=
  gap_iff check_ad01ba2e01b0_23 e
example : tests check_ad01ba2e01b0_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第二十八条（节选）　医疗、社保、民政、金融、电信、邮政、生活缴费等与老年人密切相关的服务事项，应当设立便民热线、老年人服务引导台、绿色通道等必要的线上线下便利化服务渠道，
建立或设立事项
-/
def check_452161a4cf5b_28 : Rule := ⟨.establish, "医疗、社保、民政、金融、电信、邮政、生活缴费等与老年人密切相关的服务事项，", "便民热线、老年人服务引导台、绿色通道等必要的线上线下便利化服务渠道"⟩
theorem rule_452161a4cf5b_28 (e : Evidence) :
    review check_452161a4cf5b_28 e = .missing ↔ gap check_452161a4cf5b_28 e :=
  gap_iff check_452161a4cf5b_28 e
example : tests check_452161a4cf5b_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第十八条（节选）　集体经济组织应当建立健全固定资产登记、保管、折旧制度；
建立与健全事项
-/
def check_32375b969118_18 : Rule := ⟨.both, "集体经济组织", "固定资产登记、保管、折旧制度"⟩
theorem rule_32375b969118_18 (e : Evidence) :
    review check_32375b969118_18 e = .missing ↔ gap check_32375b969118_18 e :=
  gap_iff check_32375b969118_18 e
example : tests check_32375b969118_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第三条（节选）　依法划定的国有林场应当设立管理机构。
建立或设立事项
-/
def check_d2f6205bd09d_3 : Rule := ⟨.establish, "依法划定的国有林场", "管理机构"⟩
theorem rule_d2f6205bd09d_3 (e : Evidence) :
    review check_d2f6205bd09d_3 e = .missing ↔ gap check_d2f6205bd09d_3 e :=
  gap_iff check_d2f6205bd09d_3 e
example : tests check_d2f6205bd09d_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118a275202
原文节选
第十六条（节选）　学校开展国防教育活动应当建立安全制度，
建立或设立事项
-/
def check_1cba9b5b6430_16 : Rule := ⟨.establish, "学校开展国防教育活动", "安全制度"⟩
theorem rule_1cba9b5b6430_16 (e : Evidence) :
    review check_1cba9b5b6430_16 e = .missing ↔ gap check_1cba9b5b6430_16 e :=
  gap_iff check_1cba9b5b6430_16 e
example : tests check_1cba9b5b6430_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四十四条（节选）　省人民政府应当制定配套措施，
制定文件
-/
def check_8fb18be3bb51_44 : Rule := ⟨.formulate, "省人民政府", "配套措施"⟩
theorem rule_8fb18be3bb51_44 (e : Evidence) :
    review check_8fb18be3bb51_44 e = .missing ↔ gap check_8fb18be3bb51_44 e :=
  gap_iff check_8fb18be3bb51_44 e
example : tests check_8fb18be3bb51_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第三十一条（节选）　古生物化石博物馆及其他古生物化石收藏单位，应当建立馆藏古生物化石档案及安全制度，
建立或设立事项
-/
def check_fcf593e694bf_31 : Rule := ⟨.establish, "古生物化石博物馆及其他古生物化石收藏单位，", "馆藏古生物化石档案及安全制度"⟩
theorem rule_fcf593e694bf_31 (e : Evidence) :
    review check_fcf593e694bf_31 e = .missing ↔ gap check_fcf593e694bf_31 e :=
  gap_iff check_fcf593e694bf_31 e
example : tests check_fcf593e694bf_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第二十二条（节选）　燃气经营者应当建立健全燃气用户档案，
建立与健全事项
-/
def check_fd9490a6d090_22 : Rule := ⟨.both, "燃气经营者", "燃气用户档案"⟩
theorem rule_fd9490a6d090_22 (e : Evidence) :
    review check_fd9490a6d090_22 e = .missing ↔ gap check_fd9490a6d090_22 e :=
  gap_iff check_fd9490a6d090_22 e
example : tests check_fd9490a6d090_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第三十五条（节选）　非居民用户应当建立健全安全管理制度，
建立与健全事项
-/
def check_fd9490a6d090_35 : Rule := ⟨.both, "非居民用户", "安全管理制度"⟩
theorem rule_fd9490a6d090_35 (e : Evidence) :
    review check_fd9490a6d090_35 e = .missing ↔ gap check_fd9490a6d090_35 e :=
  gap_iff check_fd9490a6d090_35 e
example : tests check_fd9490a6d090_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第三条（节选）　夜郎湖汇水面积所属的县级以上人民政府（以下简称县级以上人民政府）应当将水污染防治、环境保护和水资源开发利用工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_af61c35e1ea6_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "夜郎湖汇水面积所属的县级以上人民政府（以下简称县级以上人民政府）", "水污染防治、环境保护和水资源开发利用工作"⟩
theorem rule_af61c35e1ea6_3 (e : Evidence) :
    review check_af61c35e1ea6_3 e = .missing ↔ gap check_af61c35e1ea6_3 e :=
  gap_iff check_af61c35e1ea6_3 e
example : tests check_af61c35e1ea6_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八条（节选）　贫困乡镇应当建立扶贫开发工作机构，
建立或设立事项
-/
def check_fbfe4831ebdb_8 : Rule := ⟨.establish, "贫困乡镇", "扶贫开发工作机构"⟩
theorem rule_fbfe4831ebdb_8 (e : Evidence) :
    review check_fbfe4831ebdb_8 e = .missing ↔ gap check_fbfe4831ebdb_8 e :=
  gap_iff check_fbfe4831ebdb_8 e
example : tests check_fbfe4831ebdb_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四十四条（节选）　省人民政府生态环境主管部门应当建立统一的机动车排放管理信息化平台。
建立或设立事项
-/
def check_af8aece8f9ad_44 : Rule := ⟨.establish, "省人民政府生态环境主管部门", "统一的机动车排放管理信息化平台"⟩
theorem rule_af8aece8f9ad_44 (e : Evidence) :
    review check_af8aece8f9ad_44 e = .missing ↔ gap check_af8aece8f9ad_44 e :=
  gap_iff check_af8aece8f9ad_44 e
example : tests check_af8aece8f9ad_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第十九条（节选）　县级以上人民政府应当将公办幼儿园教师工资纳入财政保障范围，
纳入或列入事项
-/
def check_6a8eee119388_19 : Rule := ⟨.includeIn "财政保障范围", "县级以上人民政府", "公办幼儿园教师工资"⟩
theorem rule_6a8eee119388_19 (e : Evidence) :
    review check_6a8eee119388_19 e = .missing ↔ gap check_6a8eee119388_19 e :=
  gap_iff check_6a8eee119388_19 e
example : tests check_6a8eee119388_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第九条（节选）　技防系统的使用单位，应当制定技防设施的使用、维护和更新制度，
制定文件
-/
def check_5f40d56fd4fe_9 : Rule := ⟨.formulate, "技防系统的使用单位，", "技防设施的使用、维护和更新制度"⟩
theorem rule_5f40d56fd4fe_9 (e : Evidence) :
    review check_5f40d56fd4fe_9 e = .missing ↔ gap check_5f40d56fd4fe_9 e :=
  gap_iff check_5f40d56fd4fe_9 e
example : tests check_5f40d56fd4fe_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三十三条（节选）　生产经营单位举办大型群众性活动，应当制定安全保障方案和应急预案，
制定文件
-/
def check_440172a91365_33 : Rule := ⟨.formulate, "生产经营单位举办大型群众性活动，", "安全保障方案和应急预案"⟩
theorem rule_440172a91365_33 (e : Evidence) :
    review check_440172a91365_33 e = .missing ↔ gap check_440172a91365_33 e :=
  gap_iff check_440172a91365_33 e
example : tests check_440172a91365_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第二十五条（节选）　各级人民政府应当建立健全整治形式主义为基层减负长效机制，
建立与健全事项
-/
def check_39e9a4982da2_25 : Rule := ⟨.both, "各级人民政府", "整治形式主义为基层减负长效机制"⟩
theorem rule_39e9a4982da2_25 (e : Evidence) :
    review check_39e9a4982da2_25 e = .missing ↔ gap check_39e9a4982da2_25 e :=
  gap_iff check_39e9a4982da2_25 e
example : tests check_39e9a4982da2_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第二十八条（节选）　各级人民政府应当建立健全整治形式主义为基层减负长效机制，
建立与健全事项
-/
def check_9c33de8baf07_28 : Rule := ⟨.both, "各级人民政府", "整治形式主义为基层减负长效机制"⟩
theorem rule_9c33de8baf07_28 (e : Evidence) :
    review check_9c33de8baf07_28 e = .missing ↔ gap check_9c33de8baf07_28 e :=
  gap_iff check_9c33de8baf07_28 e
example : tests check_9c33de8baf07_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第十五条（节选）　在地下水超采地区，县级以上人民政府应当制定取水计划，
制定文件
-/
def check_76fa98a93921_15 : Rule := ⟨.formulate, "在地下水超采地区，县级以上人民政府", "取水计划"⟩
theorem rule_76fa98a93921_15 (e : Evidence) :
    review check_76fa98a93921_15 e = .missing ↔ gap check_76fa98a93921_15 e :=
  gap_iff check_76fa98a93921_15 e
example : tests check_76fa98a93921_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十条（节选）　县级以上总工会应当将工会参与劳动争议处理工作经费列入本级工会经费预算。
纳入或列入事项
-/
def check_43176c0f8570_30 : Rule := ⟨.includeIn "本级工会经费预算", "县级以上总工会", "工会参与劳动争议处理工作经费"⟩
theorem rule_43176c0f8570_30 (e : Evidence) :
    review check_43176c0f8570_30 e = .missing ↔ gap check_43176c0f8570_30 e :=
  gap_iff check_43176c0f8570_30 e
example : tests check_43176c0f8570_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第二十七条（节选）　社会保险、卫生、安全生产监督管理、住房和城乡建设、民政、工商行政管理、税务、人民银行等部门应当建立用人单位登记注册、纳税、征信等信息共享机制。
建立或设立事项
-/
def check_7494040a8b7c_27 : Rule := ⟨.establish, "社会保险、卫生、安全生产监督管理、住房和城乡建设、民政、工商行政管理、税务、人民银行等部门", "用人单位登记注册、纳税、征信等信息共享机制"⟩
theorem rule_7494040a8b7c_27 (e : Evidence) :
    review check_7494040a8b7c_27 e = .missing ↔ gap check_7494040a8b7c_27 e :=
  gap_iff check_7494040a8b7c_27 e
example : tests check_7494040a8b7c_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三十六条（节选）　住房城乡建设、勘察、设计、施工、监理及其他与建设工程质量和安全生产有关的单位，应当建立健全工程质量和安全生产责任制，
建立与健全事项
-/
def check_314e16b7b217_36 : Rule := ⟨.both, "住房城乡建设、勘察、设计、施工、监理及其他与建设工程质量和安全生产有关的单位，", "工程质量和安全生产责任制"⟩
theorem rule_314e16b7b217_36 (e : Evidence) :
    review check_314e16b7b217_36 e = .missing ↔ gap check_314e16b7b217_36 e :=
  gap_iff check_314e16b7b217_36 e
example : tests check_314e16b7b217_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第五十一条（节选）　各级政务服务中心应当建立政务服务好差评制度、第三方评估、明查暗访等多元化监督评价体系。
建立或设立事项
-/
def check_8c04426c8c57_51 : Rule := ⟨.establish, "各级政务服务中心", "政务服务好差评制度、第三方评估、明查暗访等多元化监督评价体系"⟩
theorem rule_8c04426c8c57_51 (e : Evidence) :
    review check_8c04426c8c57_51 e = .missing ↔ gap check_8c04426c8c57_51 e :=
  gap_iff check_8c04426c8c57_51 e
example : tests check_8c04426c8c57_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第三十一条（节选）　各级人民政府、有关行政部门、学校和其他教育机构应当建立优秀教师奖励制度。
建立或设立事项
-/
def check_94309a0da2f0_31 : Rule := ⟨.establish, "各级人民政府、有关行政部门、学校和其他教育机构", "优秀教师奖励制度"⟩
theorem rule_94309a0da2f0_31 (e : Evidence) :
    review check_94309a0da2f0_31 e = .missing ↔ gap check_94309a0da2f0_31 e :=
  gap_iff check_94309a0da2f0_31 e
example : tests check_94309a0da2f0_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十条（节选）　数据交易场所应当建立健全数据成本、价格、价值评估机制，
建立与健全事项
-/
def check_10153274ecca_10 : Rule := ⟨.both, "数据交易场所", "数据成本、价格、价值评估机制"⟩
theorem rule_10153274ecca_10 (e : Evidence) :
    review check_10153274ecca_10 e = .missing ↔ gap check_10153274ecca_10 e :=
  gap_iff check_10153274ecca_10 e
example : tests check_10153274ecca_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三十六条（节选）　数据交易场所应当建立健全信息化系统运行维护制度和应急处置预案。
建立与健全事项
-/
def check_10153274ecca_36 : Rule := ⟨.both, "数据交易场所", "信息化系统运行维护制度和应急处置预案"⟩
theorem rule_10153274ecca_36 (e : Evidence) :
    review check_10153274ecca_36 e = .missing ↔ gap check_10153274ecca_36 e :=
  gap_iff check_10153274ecca_36 e
example : tests check_10153274ecca_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十四条（节选）　各级人民政府及有关部门、医疗机构、金融机构、公共服务企业等，应当完善办事流程，
健全或完善事项
-/
def check_0b7bbd2bd614_44 : Rule := ⟨.improve, "各级人民政府及有关部门、医疗机构、金融机构、公共服务企业等，", "办事流程"⟩
theorem rule_0b7bbd2bd614_44 (e : Evidence) :
    review check_0b7bbd2bd614_44 e = .missing ↔ gap check_0b7bbd2bd614_44 e :=
  gap_iff check_0b7bbd2bd614_44 e
example : tests check_0b7bbd2bd614_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第四十五条（节选）　县级人民政府住房城乡建设、城市管理、生态环境、市场监管、公安、教育、交通运输、文化和旅游、广电等部门，应当建立完善日常检查制度，
建立与健全事项
-/
def check_0b7bbd2bd614_45 : Rule := ⟨.both, "县级人民政府住房城乡建设、城市管理、生态环境、市场监管、公安、教育、交通运输、文化和旅游、广电等部门，", "日常检查制度"⟩
theorem rule_0b7bbd2bd614_45 (e : Evidence) :
    review check_0b7bbd2bd614_45 e = .missing ↔ gap check_0b7bbd2bd614_45 e :=
  gap_iff check_0b7bbd2bd614_45 e
example : tests check_0b7bbd2bd614_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第十二条（节选）　旅游主管部门应当设立公益性线上旅游咨询服务平台，
建立或设立事项
-/
def check_c368abf7ef45_12 : Rule := ⟨.establish, "旅游主管部门", "公益性线上旅游咨询服务平台"⟩
theorem rule_c368abf7ef45_12 (e : Evidence) :
    review check_c368abf7ef45_12 e = .missing ↔ gap check_c368abf7ef45_12 e :=
  gap_iff check_c368abf7ef45_12 e
example : tests check_c368abf7ef45_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十九条（节选）　省人民政府和射电望远镜所在地州人民政府应当制定电磁波宁静区范围内参观考察、旅游、开展科普活动等相关管理规定，
制定文件
-/
def check_930d5c4b7697_19 : Rule := ⟨.formulate, "省人民政府和射电望远镜所在地州人民政府", "电磁波宁静区范围内参观考察、旅游、开展科普活动等相关管理规定"⟩
theorem rule_930d5c4b7697_19 (e : Evidence) :
    review check_930d5c4b7697_19 e = .missing ↔ gap check_930d5c4b7697_19 e :=
  gap_iff check_930d5c4b7697_19 e
example : tests check_930d5c4b7697_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第二十三条（节选）　学校、幼儿园应当建立安全管理制度，
建立或设立事项
-/
def check_89d8fa268aac_23 : Rule := ⟨.establish, "学校、幼儿园", "安全管理制度"⟩
theorem rule_89d8fa268aac_23 (e : Evidence) :
    review check_89d8fa268aac_23 e = .missing ↔ gap check_89d8fa268aac_23 e :=
  gap_iff check_89d8fa268aac_23 e
example : tests check_89d8fa268aac_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第二十四条（节选）　学校、幼儿园应当建立健全食品安全管理制度，
建立与健全事项
-/
def check_89d8fa268aac_24 : Rule := ⟨.both, "学校、幼儿园", "食品安全管理制度"⟩
theorem rule_89d8fa268aac_24 (e : Evidence) :
    review check_89d8fa268aac_24 e = .missing ↔ gap check_89d8fa268aac_24 e :=
  gap_iff check_89d8fa268aac_24 e
example : tests check_89d8fa268aac_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十一条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当建立司法联席会议制度，
建立或设立事项
-/
def check_89d8fa268aac_61 : Rule := ⟨.establish, "公安机关、人民检察院、人民法院和司法行政部门", "司法联席会议制度"⟩
theorem rule_89d8fa268aac_61 (e : Evidence) :
    review check_89d8fa268aac_61 e = .missing ↔ gap check_89d8fa268aac_61 e :=
  gap_iff check_89d8fa268aac_61 e
example : tests check_89d8fa268aac_61 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十三条（节选）　幼儿园、中小学、中等职业学校应当建立健全家庭教育工作制度，
建立与健全事项
-/
def check_fa3cc8e38677_23 : Rule := ⟨.both, "幼儿园、中小学、中等职业学校", "家庭教育工作制度"⟩
theorem rule_fa3cc8e38677_23 (e : Evidence) :
    review check_fa3cc8e38677_23 e = .missing ↔ gap check_fa3cc8e38677_23 e :=
  gap_iff check_fa3cc8e38677_23 e
example : tests check_fa3cc8e38677_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第二十五条（节选）　幼儿园、中小学、中等职业学校应当建立家长委员会，
建立或设立事项
-/
def check_fa3cc8e38677_25 : Rule := ⟨.establish, "幼儿园、中小学、中等职业学校", "家长委员会"⟩
theorem rule_fa3cc8e38677_25 (e : Evidence) :
    review check_fa3cc8e38677_25 e = .missing ↔ gap check_fa3cc8e38677_25 e :=
  gap_iff check_fa3cc8e38677_25 e
example : tests check_fa3cc8e38677_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第二十一条（节选）　档案馆以及机关、团体、企业事业单位和其他组织的档案机构应当建立科学的管理制度，
建立或设立事项
-/
def check_97a7792f7b11_21 : Rule := ⟨.establish, "档案馆以及机关、团体、企业事业单位和其他组织的档案机构", "科学的管理制度"⟩
theorem rule_97a7792f7b11_21 (e : Evidence) :
    review check_97a7792f7b11_21 e = .missing ↔ gap check_97a7792f7b11_21 e :=
  gap_iff check_97a7792f7b11_21 e
example : tests check_97a7792f7b11_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第十三条（节选）　县级以上人民政府应当将符合规定的残疾人医疗康复项目纳入城镇居民基本医疗保险、城镇职工基本医疗保险和新型农村合作医疗报销范围；
纳入或列入事项
-/
def check_0cb752a9e8f6_13 : Rule := ⟨.includeIn "城镇居民基本医疗保险、城镇职工基本医疗保险和新型农村合作医疗报销范围", "县级以上人民政府", "符合规定的残疾人医疗康复项目"⟩
theorem rule_0cb752a9e8f6_13 (e : Evidence) :
    review check_0cb752a9e8f6_13 e = .missing ↔ gap check_0cb752a9e8f6_13 e :=
  gap_iff check_0cb752a9e8f6_13 e
example : tests check_0cb752a9e8f6_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第十条（节选）　县级人民政府发展改革、民族事务主管部门应当编制民族乡保护和发展专项规划，
编制文件
-/
def check_ed8ac5f24ffd_10 : Rule := ⟨.compile, "县级人民政府发展改革、民族事务主管部门", "民族乡保护和发展专项规划"⟩
theorem rule_ed8ac5f24ffd_10 (e : Evidence) :
    review check_ed8ac5f24ffd_10 e = .missing ↔ gap check_ed8ac5f24ffd_10 e :=
  gap_iff check_ed8ac5f24ffd_10 e
example : tests check_ed8ac5f24ffd_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第三十四条（节选）　绿色建筑项目的设计单位在方案设计阶段应当编制绿色建筑设计专项方案，
编制文件
-/
def check_0149c14be79d_34 : Rule := ⟨.compile, "绿色建筑项目的设计单位在方案设计阶段", "绿色建筑设计专项方案"⟩
theorem rule_0149c14be79d_34 (e : Evidence) :
    review check_0149c14be79d_34 e = .missing ↔ gap check_0149c14be79d_34 e :=
  gap_iff check_0149c14be79d_34 e
example : tests check_0149c14be79d_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第三条（节选）　县级以上人民政府应当制定地方气象事业规划，
制定文件
-/
def check_f284913e1242_3 : Rule := ⟨.formulate, "县级以上人民政府", "地方气象事业规划"⟩
theorem rule_f284913e1242_3 (e : Evidence) :
    review check_f284913e1242_3 e = .missing ↔ gap check_f284913e1242_3 e :=
  gap_iff check_f284913e1242_3 e
example : tests check_f284913e1242_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第十七条（节选）　在山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_3fbbf88a4ed3_17 : Rule := ⟨.compile, "在山区、丘陵区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，生产建设单位", "水土保持方案"⟩
theorem rule_3fbbf88a4ed3_17 (e : Evidence) :
    review check_3fbbf88a4ed3_17 e = .missing ↔ gap check_3fbbf88a4ed3_17 e :=
  gap_iff check_3fbbf88a4ed3_17 e
example : tests check_3fbbf88a4ed3_17 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第四条（节选）　县级以上人民政府对本行政区域内的水环境质量负责，应当将水污染防治工作纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_065fd24002b8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府对本行政区域内的水环境质量负责，", "水污染防治工作"⟩
theorem rule_065fd24002b8_4 (e : Evidence) :
    review check_065fd24002b8_4 e = .missing ↔ gap check_065fd24002b8_4 e :=
  gap_iff check_065fd24002b8_4 e
example : tests check_065fd24002b8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第六十九条（节选）　县级以上人民政府及其有关部门和可能发生水污染事件的企业事业单位和其他生产经营者，应当制定水污染事件的应急预案，
制定文件
-/
def check_065fd24002b8_69 : Rule := ⟨.formulate, "县级以上人民政府及其有关部门和可能发生水污染事件的企业事业单位和其他生产经营者，", "水污染事件的应急预案"⟩
theorem rule_065fd24002b8_69 (e : Evidence) :
    review check_065fd24002b8_69 e = .missing ↔ gap check_065fd24002b8_69 e :=
  gap_iff check_065fd24002b8_69 e
example : tests check_065fd24002b8_69 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第十五条（节选）　县级以上人民政府自然资源主管部门应当制定应急测绘保障预案，
制定文件
-/
def check_67148e06e594_15 : Rule := ⟨.formulate, "县级以上人民政府自然资源主管部门", "应急测绘保障预案"⟩
theorem rule_67148e06e594_15 (e : Evidence) :
    review check_67148e06e594_15 e = .missing ↔ gap check_67148e06e594_15 e :=
  gap_iff check_67148e06e594_15 e
example : tests check_67148e06e594_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三十二条（节选）　施工单位应当制定消防安全制度，
制定文件
-/
def check_662daf1c56b6_32 : Rule := ⟨.formulate, "施工单位", "消防安全制度"⟩
theorem rule_662daf1c56b6_32 (e : Evidence) :
    review check_662daf1c56b6_32 e = .missing ↔ gap check_662daf1c56b6_32 e :=
  gap_iff check_662daf1c56b6_32 e
example : tests check_662daf1c56b6_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第二十四条（节选）　湿地保护范围内的建设项目，建设单位应当制定污染防治和生态保护方案，
制定文件
-/
def check_e9596a42e5c3_24 : Rule := ⟨.formulate, "湿地保护范围内的建设项目，建设单位", "污染防治和生态保护方案"⟩
theorem rule_e9596a42e5c3_24 (e : Evidence) :
    review check_e9596a42e5c3_24 e = .missing ↔ gap check_e9596a42e5c3_24 e :=
  gap_iff check_e9596a42e5c3_24 e
example : tests check_e9596a42e5c3_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第十条（节选）　省人民政府应当编制生态文明建设规划，
编制文件
-/
def check_7dcdcdea39ef_10 : Rule := ⟨.compile, "省人民政府", "生态文明建设规划"⟩
theorem rule_7dcdcdea39ef_10 (e : Evidence) :
    review check_7dcdcdea39ef_10 e = .missing ↔ gap check_7dcdcdea39ef_10 e :=
  gap_iff check_7dcdcdea39ef_10 e
example : tests check_7dcdcdea39ef_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第六十五条（节选）　县级以上人民政府生态文明建设有关部门应当建立生态文明建设信息档案，
建立或设立事项
-/
def check_7dcdcdea39ef_65 : Rule := ⟨.establish, "县级以上人民政府生态文明建设有关部门", "生态文明建设信息档案"⟩
theorem rule_7dcdcdea39ef_65 (e : Evidence) :
    review check_7dcdcdea39ef_65 e = .missing ↔ gap check_7dcdcdea39ef_65 e :=
  gap_iff check_7dcdcdea39ef_65 e
example : tests check_7dcdcdea39ef_65 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第十五条（节选）　生态环境主管部门和资质认定部门应当建立信息共享机制。
建立或设立事项
-/
def check_99ecb89ee271_15 : Rule := ⟨.establish, "生态环境主管部门和资质认定部门", "信息共享机制"⟩
theorem rule_99ecb89ee271_15 (e : Evidence) :
    review check_99ecb89ee271_15 e = .missing ↔ gap check_99ecb89ee271_15 e :=
  gap_iff check_99ecb89ee271_15 e
example : tests check_99ecb89ee271_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第六十条（节选）　县级以上人民政府应当建立生态环境保护有奖举报制度，
建立或设立事项
-/
def check_99ecb89ee271_60 : Rule := ⟨.establish, "县级以上人民政府", "生态环境保护有奖举报制度"⟩
theorem rule_99ecb89ee271_60 (e : Evidence) :
    review check_99ecb89ee271_60 e = .missing ↔ gap check_99ecb89ee271_60 e :=
  gap_iff check_99ecb89ee271_60 e
example : tests check_99ecb89ee271_60 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第二十三条（节选）　畜禽定点屠宰场（点）应当建立信息报送制度，
建立或设立事项
-/
def check_a05095de9da9_23 : Rule := ⟨.establish, "畜禽定点屠宰场（点）", "信息报送制度"⟩
theorem rule_a05095de9da9_23 (e : Evidence) :
    review check_a05095de9da9_23 e = .missing ↔ gap check_a05095de9da9_23 e :=
  gap_iff check_a05095de9da9_23 e
example : tests check_a05095de9da9_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第八条（节选）　市、州和县应当建立相应的工作机制。
建立或设立事项
-/
def check_5c30ecbae853_8 : Rule := ⟨.establish, "市、州和县", "相应的工作机制"⟩
theorem rule_5c30ecbae853_8 (e : Evidence) :
    review check_5c30ecbae853_8 e = .missing ↔ gap check_5c30ecbae853_8 e :=
  gap_iff check_5c30ecbae853_8 e
example : tests check_5c30ecbae853_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第十五条（节选）　人民法院应当建立健全诉讼与非诉讼相衔接的矛盾纠纷化解机制，
建立与健全事项
-/
def check_5c30ecbae853_15 : Rule := ⟨.both, "人民法院", "诉讼与非诉讼相衔接的矛盾纠纷化解机制"⟩
theorem rule_5c30ecbae853_15 (e : Evidence) :
    review check_5c30ecbae853_15 e = .missing ↔ gap check_5c30ecbae853_15 e :=
  gap_iff check_5c30ecbae853_15 e
example : tests check_5c30ecbae853_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第十九条（节选）　图书出版、发行单位应当将社会科学普及作品纳入出版、发行计划。
纳入或列入事项
-/
def check_fe6b11dfd193_19 : Rule := ⟨.includeIn "出版、发行计划", "图书出版、发行单位", "社会科学普及作品"⟩
theorem rule_fe6b11dfd193_19 (e : Evidence) :
    review check_fe6b11dfd193_19 e = .missing ↔ gap check_fe6b11dfd193_19 e :=
  gap_iff check_fe6b11dfd193_19 e
example : tests check_fe6b11dfd193_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第八条（节选）　教育行政部门、学校应当将禁毒知识纳入教育、教学内容，
纳入或列入事项
-/
def check_e776f1680922_8 : Rule := ⟨.includeIn "教育、教学内容", "教育行政部门、学校", "禁毒知识"⟩
theorem rule_e776f1680922_8 (e : Evidence) :
    review check_e776f1680922_8 e = .missing ↔ gap check_e776f1680922_8 e :=
  gap_iff check_e776f1680922_8 e
example : tests check_e776f1680922_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第二十条（节选）　有条件的应当建立科普组织，
建立或设立事项
-/
def check_6256590e2fc5_20 : Rule := ⟨.establish, "有条件的", "科普组织"⟩
theorem rule_6256590e2fc5_20 (e : Evidence) :
    review check_6256590e2fc5_20 e = .missing ↔ gap check_6256590e2fc5_20 e :=
  gap_iff check_6256590e2fc5_20 e
example : tests check_6256590e2fc5_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第二十七条（节选）　利用财政性资金设立的科学技术研究开发机构，应当建立健全科学技术资源开放共享机制，
建立与健全事项
-/
def check_48c96caf5639_27 : Rule := ⟨.both, "利用财政性资金设立的科学技术研究开发机构，", "科学技术资源开放共享机制"⟩
theorem rule_48c96caf5639_27 (e : Evidence) :
    review check_48c96caf5639_27 e = .missing ↔ gap check_48c96caf5639_27 e :=
  gap_iff check_48c96caf5639_27 e
example : tests check_48c96caf5639_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第四十六条（节选）　省人民政府卫生健康主管部门应当建立精神卫生信息管理平台，
建立或设立事项
-/
def check_5022c4c628c6_46 : Rule := ⟨.establish, "省人民政府卫生健康主管部门", "精神卫生信息管理平台"⟩
theorem rule_5022c4c628c6_46 (e : Evidence) :
    review check_5022c4c628c6_46 e = .missing ↔ gap check_5022c4c628c6_46 e :=
  gap_iff check_5022c4c628c6_46 e
example : tests check_5022c4c628c6_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce352d0e2d
原文节选
第十七条（节选）　红十字会应当建立经费收支、财务管理、社会福利事业财务活动及捐赠款物专项账目的审查监督制度，
建立或设立事项
-/
def check_3f23b75b7416_17 : Rule := ⟨.establish, "红十字会", "经费收支、财务管理、社会福利事业财务活动及捐赠款物专项账目的审查监督制度"⟩
theorem rule_3f23b75b7416_17 (e : Evidence) :
    review check_3f23b75b7416_17 e = .missing ↔ gap check_3f23b75b7416_17 e :=
  gap_iff check_3f23b75b7416_17 e
example : tests check_3f23b75b7416_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十三条（节选）　两湖流域的重点污染源单位，应当制定污染事故应急预案，
制定文件
-/
def check_cc8208665eda_23 : Rule := ⟨.formulate, "两湖流域的重点污染源单位，", "污染事故应急预案"⟩
theorem rule_cc8208665eda_23 (e : Evidence) :
    review check_cc8208665eda_23 e = .missing ↔ gap check_cc8208665eda_23 e :=
  gap_iff check_cc8208665eda_23 e
example : tests check_cc8208665eda_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省红枫湖百花湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae337935f0d
原文节选
第二十五条（节选）　两湖水资源环境保护范围内的地方各级人民政府，必须把两湖水资源环境保护纳入当地国民经济和社会发展规划。
纳入或列入事项
-/
def check_cc8208665eda_25 : Rule := ⟨.includeIn "当地国民经济和社会发展规划", "两湖水资源环境保护范围内的地方各级人民政府，", "两湖水资源环境保护"⟩
theorem rule_cc8208665eda_25 (e : Evidence) :
    review check_cc8208665eda_25 e = .missing ↔ gap check_cc8208665eda_25 e :=
  gap_iff check_cc8208665eda_25 e
example : tests check_cc8208665eda_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第三条（节选）　实施职业教育应当健全完善铸牢中华民族共同体意识教育制度机制，
健全或完善事项
-/
def check_9955a6bf07c3_3 : Rule := ⟨.improve, "实施职业教育", "完善铸牢中华民族共同体意识教育制度机制"⟩
theorem rule_9955a6bf07c3_3 (e : Evidence) :
    review check_9955a6bf07c3_3 e = .missing ↔ gap check_9955a6bf07c3_3 e :=
  gap_iff check_9955a6bf07c3_3 e
example : tests check_9955a6bf07c3_3 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efca5b93536de
原文节选
第二十六条（节选）　省人民政府教育行政部门、人力资源社会保障行政部门应当健全完善符合职业教育特点和发展要求的职业学校教师岗位设置和职务（职称）评聘制度。
健全或完善事项
-/
def check_9955a6bf07c3_26 : Rule := ⟨.improve, "省人民政府教育行政部门、人力资源社会保障行政部门", "完善符合职业教育特点和发展要求的职业学校教师岗位设置和职务（职称）评聘制度"⟩
theorem rule_9955a6bf07c3_26 (e : Evidence) :
    review check_9955a6bf07c3_26 e = .missing ↔ gap check_9955a6bf07c3_26 e :=
  gap_iff check_9955a6bf07c3_26 e
example : tests check_9955a6bf07c3_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第十九条（节选）　企业事业单位应当建立巡查自查制度，
建立或设立事项
-/
def check_46c6e8b741f1_19 : Rule := ⟨.establish, "企业事业单位", "巡查自查制度"⟩
theorem rule_46c6e8b741f1_19 (e : Evidence) :
    review check_46c6e8b741f1_19 e = .missing ↔ gap check_46c6e8b741f1_19 e :=
  gap_iff check_46c6e8b741f1_19 e
example : tests check_46c6e8b741f1_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第四十八条（节选）　用能单位应当建立节能奖励制度，
建立或设立事项
-/
def check_ff441e9bcb99_48 : Rule := ⟨.establish, "用能单位", "节能奖励制度"⟩
theorem rule_ff441e9bcb99_48 (e : Evidence) :
    review check_ff441e9bcb99_48 e = .missing ↔ gap check_ff441e9bcb99_48 e :=
  gap_iff check_ff441e9bcb99_48 e
example : tests check_ff441e9bcb99_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第五十七条（节选）　赤水河流域内未列入文物保护单位而具有人文历史价值的传统民居、古镇、古城墙、古道、古埠头、古墓葬、宗祠、摩崖石刻等物质文化遗产，赤水河流域县级以上人民政府及其有关部门应当建立相关档案，
建立或设立事项
-/
def check_346715be7abf_57 : Rule := ⟨.establish, "赤水河流域内未列入文物保护单位而具有人文历史价值的传统民居、古镇、古城墙、古道、古埠头、古墓葬、宗祠、摩崖石刻等物质文化遗产，赤水河流域县级以上人民政府及其有关部门", "相关档案"⟩
theorem rule_346715be7abf_57 (e : Evidence) :
    review check_346715be7abf_57 e = .missing ↔ gap check_346715be7abf_57 e :=
  gap_iff check_346715be7abf_57 e
example : tests check_346715be7abf_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第五十五条（节选）　公安机关交通管理部门应当建立警风警纪监督员制度，
建立或设立事项
-/
def check_38af5d638033_55 : Rule := ⟨.establish, "公安机关交通管理部门", "警风警纪监督员制度"⟩
theorem rule_38af5d638033_55 (e : Evidence) :
    review check_38af5d638033_55 e = .missing ↔ gap check_38af5d638033_55 e :=
  gap_iff check_38af5d638033_55 e
example : tests check_38af5d638033_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第十二条（节选）　地震重点监视防御区的县级以上人民政府，应当制定加强防震减灾工作的方案，
制定文件
-/
def check_b1002372d816_12 : Rule := ⟨.formulate, "地震重点监视防御区的县级以上人民政府，", "加强防震减灾工作的方案"⟩
theorem rule_b1002372d816_12 (e : Evidence) :
    review check_b1002372d816_12 e = .missing ↔ gap check_b1002372d816_12 e :=
  gap_iff check_b1002372d816_12 e
example : tests check_b1002372d816_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第十五条（节选）　县级以上人民政府应当将地震应急疏散通道和地震应急避难场所建设纳入城乡规划，
纳入或列入事项
-/
def check_b1002372d816_15 : Rule := ⟨.includeIn "城乡规划", "县级以上人民政府", "地震应急疏散通道和地震应急避难场所建设"⟩
theorem rule_b1002372d816_15 (e : Evidence) :
    review check_b1002372d816_15 e = .missing ↔ gap check_b1002372d816_15 e :=
  gap_iff check_b1002372d816_15 e
example : tests check_b1002372d816_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第十五条（节选）　县级以上人民政府教育行政部门应当将预防未成年人犯罪工作纳入中小学校外教育的整体规划，
纳入或列入事项
-/
def check_6cdc7d1cd61b_15 : Rule := ⟨.includeIn "中小学校外教育的整体规划", "县级以上人民政府教育行政部门", "预防未成年人犯罪工作"⟩
theorem rule_6cdc7d1cd61b_15 (e : Evidence) :
    review check_6cdc7d1cd61b_15 e = .missing ↔ gap check_6cdc7d1cd61b_15 e :=
  gap_iff check_6cdc7d1cd61b_15 e
example : tests check_6cdc7d1cd61b_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第二十六条（节选）　公安机关、人民检察院、人民法院、司法行政部门应当建立健全流动涉罪未成年人异地帮教救助协作机制，
建立与健全事项
-/
def check_6cdc7d1cd61b_26 : Rule := ⟨.both, "公安机关、人民检察院、人民法院、司法行政部门", "流动涉罪未成年人异地帮教救助协作机制"⟩
theorem rule_6cdc7d1cd61b_26 (e : Evidence) :
    review check_6cdc7d1cd61b_26 e = .missing ↔ gap check_6cdc7d1cd61b_26 e :=
  gap_iff check_6cdc7d1cd61b_26 e
example : tests check_6cdc7d1cd61b_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第二十四条（节选）　高速公路经营者在高速公路、高速公路用地范围内从事广告经营的，应当编制广告设置规划，
编制文件
-/
def check_286b61528f3a_24 : Rule := ⟨.compile, "高速公路经营者在高速公路、高速公路用地范围内从事广告经营的，", "广告设置规划"⟩
theorem rule_286b61528f3a_24 (e : Evidence) :
    review check_286b61528f3a_24 e = .missing ↔ gap check_286b61528f3a_24 e :=
  gap_iff check_286b61528f3a_24 e
example : tests check_286b61528f3a_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
