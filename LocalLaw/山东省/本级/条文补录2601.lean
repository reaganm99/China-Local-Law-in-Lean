import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十七条（节选）　违反本条例规定，用人单位或者代理专业技术人员人事档案的人才交流机构，不登记或者不如实登记专业技术人员参加继续教育基本情况的，由有关行政主管部门责令限期改正。
限期指令核对
-/
def check_b2caf5d37421_17 : Rule := ⟨"违反本条例规定，用人单位或者代理专业技术人员人事档案的人才交流机构，不登记或者不如实登记专业技术人员参加继续教育基本情况的", "有关行政主管部门", "", .deadline, "改正"⟩
theorem rule_b2caf5d37421_17 (e : Evidence) :
    review check_b2caf5d37421_17 e = .matched ↔ matched check_b2caf5d37421_17 e :=
  matched_iff check_b2caf5d37421_17 e
example : tests check_b2caf5d37421_17 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十八条（节选）　违反本条例规定，专业技术人员弄虚作假骗取继续教育证书登记的，由有关行政主管部门责令限期改正；
限期指令核对
-/
def check_b2caf5d37421_18 : Rule := ⟨"违反本条例规定，专业技术人员弄虚作假骗取继续教育证书登记的", "有关行政主管部门", "", .deadline, "改正"⟩
theorem rule_b2caf5d37421_18 (e : Evidence) :
    review check_b2caf5d37421_18 e = .matched ↔ matched check_b2caf5d37421_18 e :=
  matched_iff check_b2caf5d37421_18 e
example : tests check_b2caf5d37421_18 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十九条（节选）　违反本条例规定，继续教育施教机构在开展继续教育活动中，因管理不当不能保证培训质量的，由有关行政主管部门责令限期改正，
限期指令核对
-/
def check_b2caf5d37421_19 : Rule := ⟨"违反本条例规定，继续教育施教机构在开展继续教育活动中，因管理不当不能保证培训质量的", "有关行政主管部门", "", .deadline, "改正"⟩
theorem rule_b2caf5d37421_19 (e : Evidence) :
    review check_b2caf5d37421_19 e = .matched ↔ matched check_b2caf5d37421_19 e :=
  matched_iff check_b2caf5d37421_19 e
example : tests check_b2caf5d37421_19 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第四十五条（节选）　违反本条例规定，人力资源服务机构未在服务场所履行明示义务，未建立服务信息档案或者未履行记录义务，未按照规定报送年度报告的，由县级以上人民政府人力资源社会保障部门责令限期改正；
限期指令核对
-/
def check_f5bceec54f28_45 : Rule := ⟨"违反本条例规定，人力资源服务机构未在服务场所履行明示义务，未建立服务信息档案或者未履行记录义务，未按照规定报送年度报告的", "县级以上人民政府人力资源社会保障部门", "", .deadline, "改正"⟩
theorem rule_f5bceec54f28_45 (e : Evidence) :
    review check_f5bceec54f28_45 e = .matched ↔ matched check_f5bceec54f28_45 e :=
  matched_iff check_f5bceec54f28_45 e
example : tests check_f5bceec54f28_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第四十四条（节选）　违反本条例第三十八条规定的，由上级人民政府责令限期改正；
限期指令核对
-/
def check_3c17d88d1e05_44 : Rule := ⟨"违反本条例第三十八条规定的", "上级人民政府", "", .deadline, "改正"⟩
theorem rule_3c17d88d1e05_44 (e : Evidence) :
    review check_3c17d88d1e05_44 e = .matched ↔ matched check_3c17d88d1e05_44 e :=
  matched_iff check_3c17d88d1e05_44 e
example : tests check_3c17d88d1e05_44 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第四十三条（节选）　国家机关及其工作人员未依照本条例规定正确履行公共法律服务职责的，由有关机关责令改正，
责令事项核对
-/
def check_ff516fa19743_43 : Rule := ⟨"国家机关及其工作人员未依照本条例规定正确履行公共法律服务职责的", "有关机关", "", .unmarked, "改正"⟩
theorem rule_ff516fa19743_43 (e : Evidence) :
    review check_ff516fa19743_43 e = .matched ↔ matched check_ff516fa19743_43 e :=
  matched_iff check_ff516fa19743_43 e
example : tests check_ff516fa19743_43 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第五十五条（节选）　用人单位未经劳动者同意公开或者利用其个人信息的，由县级以上人民政府劳动行政部门责令改正；
责令事项核对
-/
def check_7912c8cb29ce_55 : Rule := ⟨"用人单位未经劳动者同意公开或者利用其个人信息的", "县级以上人民政府劳动行政部门", "", .unmarked, "改正"⟩
theorem rule_7912c8cb29ce_55 (e : Evidence) :
    review check_7912c8cb29ce_55 e = .matched ↔ matched check_7912c8cb29ce_55 e :=
  matched_iff check_7912c8cb29ce_55 e
example : tests check_7912c8cb29ce_55 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第五十六条（节选）　用人单位违反本条例规定不将生效后的劳动合同文本交付劳动者本人的，由县级以上人民政府劳动行政部门责令改正；
责令事项核对
-/
def check_7912c8cb29ce_56 : Rule := ⟨"用人单位违反本条例规定不将生效后的劳动合同文本交付劳动者本人的", "县级以上人民政府劳动行政部门", "", .unmarked, "改正"⟩
theorem rule_7912c8cb29ce_56 (e : Evidence) :
    review check_7912c8cb29ce_56 e = .matched ↔ matched check_7912c8cb29ce_56 e :=
  matched_iff check_7912c8cb29ce_56 e
example : tests check_7912c8cb29ce_56 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第四十五条（节选）　违反本条例规定，房地产开发企业提供虚假材料骗取商品房预售许可证明或者未取得商品房预售许可证明预售商品房的，由商品房销售管理部门责令停止违法行为，
责令事项核对
-/
def check_7ee3cbba4920_45 : Rule := ⟨"违反本条例规定，房地产开发企业提供虚假材料骗取商品房预售许可证明或者未取得商品房预售许可证明预售商品房的", "商品房销售管理部门", "", .unmarked, "停止违法行为"⟩
theorem rule_7ee3cbba4920_45 (e : Evidence) :
    review check_7ee3cbba4920_45 e = .matched ↔ matched check_7ee3cbba4920_45 e :=
  matched_iff check_7ee3cbba4920_45 e
example : tests check_7ee3cbba4920_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第五十二条（节选）　违反本办法规定，擅自减少基本农田保护面积或者擅自调整基本农田保护区范围的，由上一级人民政府责令限期改正；
限期指令核对
-/
def check_feb9c044a4c4_52 : Rule := ⟨"违反本办法规定，擅自减少基本农田保护面积或者擅自调整基本农田保护区范围的", "上一级人民政府", "", .deadline, "改正"⟩
theorem rule_feb9c044a4c4_52 (e : Evidence) :
    review check_feb9c044a4c4_52 e = .matched ↔ matched check_feb9c044a4c4_52 e :=
  matched_iff check_feb9c044a4c4_52 e
example : tests check_feb9c044a4c4_52 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第四十一条（节选）　违反本办法规定，阻挠新就业形态劳动者依法参加、组织工会，或者阻挠工会推动新就业形态劳动者建立基层工会的，由人力资源社会保障部门责令改正；
责令事项核对
-/
def check_b99f33e7e036_41 : Rule := ⟨"违反本办法规定，阻挠新就业形态劳动者依法参加、组织工会，或者阻挠工会推动新就业形态劳动者建立基层工会的", "人力资源社会保障部门", "", .unmarked, "改正"⟩
theorem rule_b99f33e7e036_41 (e : Evidence) :
    review check_b99f33e7e036_41 e = .matched ↔ matched check_b99f33e7e036_41 e :=
  matched_iff check_b99f33e7e036_41 e
example : tests check_b99f33e7e036_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六十四条（节选）　各级人民政府和有关部门未在年度预算中安排就业专项资金或者未建立公共就业服务体系的，由上级人民政府责令限期改正，
限期指令核对
-/
def check_b44000a27e24_64 : Rule := ⟨"各级人民政府和有关部门未在年度预算中安排就业专项资金或者未建立公共就业服务体系的", "上级人民政府", "", .deadline, "改正"⟩
theorem rule_b44000a27e24_64 (e : Evidence) :
    review check_b44000a27e24_64 e = .matched ↔ matched check_b44000a27e24_64 e :=
  matched_iff check_b44000a27e24_64 e
example : tests check_b44000a27e24_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第六十八条（节选）　违反本条例规定，企业未按照国家规定安排职工教育经费，或者挪用职工教育经费的，由人力资源社会保障部门责令限期改正，
限期指令核对
-/
def check_b44000a27e24_68 : Rule := ⟨"违反本条例规定，企业未按照国家规定安排职工教育经费，或者挪用职工教育经费的", "人力资源社会保障部门", "", .deadline, "改正"⟩
theorem rule_b44000a27e24_68 (e : Evidence) :
    review check_b44000a27e24_68 e = .matched ↔ matched check_b44000a27e24_68 e :=
  matched_iff check_b44000a27e24_68 e
example : tests check_b44000a27e24_68 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第四十九条（节选）　违反本条例规定，企业未对生产过程中产生的赤泥、尾矿、冶炼渣、煤矸石等工业废物进行综合利用的，由县级以上人民政府循环经济主管部门责令限期改正；
限期指令核对
-/
def check_9a5819594652_49 : Rule := ⟨"违反本条例规定，企业未对生产过程中产生的赤泥、尾矿、冶炼渣、煤矸石等工业废物进行综合利用的", "县级以上人民政府循环经济主管部门", "", .deadline, "改正"⟩
theorem rule_9a5819594652_49 (e : Evidence) :
    review check_9a5819594652_49 e = .matched ↔ matched check_9a5819594652_49 e :=
  matched_iff check_9a5819594652_49 e
example : tests check_9a5819594652_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第四十一条（节选）　违反本条例规定，志愿服务组织违背自然人的意愿将其注册为志愿者的，由县级以上人民政府民政部门责令限期改正，
限期指令核对
-/
def check_bc1e5508ad48_41 : Rule := ⟨"违反本条例规定，志愿服务组织违背自然人的意愿将其注册为志愿者的", "县级以上人民政府民政部门", "", .deadline, "改正"⟩
theorem rule_bc1e5508ad48_41 (e : Evidence) :
    review check_bc1e5508ad48_41 e = .matched ↔ matched check_bc1e5508ad48_41 e :=
  matched_iff check_bc1e5508ad48_41 e
example : tests check_bc1e5508ad48_41 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第六十四条（节选）　违反本条例，未经批准以省级旅游度假区称谓从事开发和经营活动的，由省人民政府旅游主管部门责令改正。
责令事项核对
-/
def check_09bd5585ebde_64 : Rule := ⟨"违反本条例，未经批准以省级旅游度假区称谓从事开发和经营活动的", "省人民政府旅游主管部门", "", .unmarked, "改正"⟩
theorem rule_09bd5585ebde_64 (e : Evidence) :
    review check_09bd5585ebde_64 e = .matched ↔ matched check_09bd5585ebde_64 e :=
  matched_iff check_09bd5585ebde_64 e
example : tests check_09bd5585ebde_64 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第三十二条（节选）　违反本条例规定，重点用车单位未按照规定建立机动车排气污染防治责任制度和环保达标保障体系的，由生态环境主管部门责令限期改正；
限期指令核对
-/
def check_8020718a9deb_32 : Rule := ⟨"违反本条例规定，重点用车单位未按照规定建立机动车排气污染防治责任制度和环保达标保障体系的", "生态环境主管部门", "", .deadline, "改正"⟩
theorem rule_8020718a9deb_32 (e : Evidence) :
    review check_8020718a9deb_32 e = .matched ↔ matched check_8020718a9deb_32 e :=
  matched_iff check_8020718a9deb_32 e
example : tests check_8020718a9deb_32 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第四十五条（节选）　违反本条例规定，从事地下挖掘或者采用定向钻、顶管等方式进行施工作业的单位未向管道保护主管部门查询作业区域管道数据资料，造成既有管道破坏的，由管道保护主管部门责令恢复原状；
责令事项核对
-/
def check_f8adb0b432aa_45 : Rule := ⟨"违反本条例规定，从事地下挖掘或者采用定向钻、顶管等方式进行施工作业的单位未向管道保护主管部门查询作业区域管道数据资料，造成既有管道破坏的", "管道保护主管部门", "", .unmarked, "恢复原状"⟩
theorem rule_f8adb0b432aa_45 (e : Evidence) :
    review check_f8adb0b432aa_45 e = .matched ↔ matched check_f8adb0b432aa_45 e :=
  matched_iff check_f8adb0b432aa_45 e
example : tests check_f8adb0b432aa_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第四十五条（节选）　违反本条例规定，伪造或者冒用节水产品认证标志的，由县级以上人民政府市场监督管理部门责令改正，
责令事项核对
-/
def check_227739402b9a_45 : Rule := ⟨"违反本条例规定，伪造或者冒用节水产品认证标志的", "县级以上人民政府市场监督管理部门", "", .unmarked, "改正"⟩
theorem rule_227739402b9a_45 (e : Evidence) :
    review check_227739402b9a_45 e = .matched ↔ matched check_227739402b9a_45 e :=
  matched_iff check_227739402b9a_45 e
example : tests check_227739402b9a_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第三十六条（节选）　县级以上人民政府未依照本条例规定公告行政执法主体，或者未落实行政执法责任制和行政执法评议考核制度的，由上级人民政府责令改正。
责令事项核对
-/
def check_127d0f78f220_36 : Rule := ⟨"县级以上人民政府未依照本条例规定公告行政执法主体，或者未落实行政执法责任制和行政执法评议考核制度的", "上级人民政府", "", .unmarked, "改正"⟩
theorem rule_127d0f78f220_36 (e : Evidence) :
    review check_127d0f78f220_36 e = .matched ↔ matched check_127d0f78f220_36 e :=
  matched_iff check_127d0f78f220_36 e
example : tests check_127d0f78f220_36 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第二十六条（节选）　违反本条例第十八条第一款、第二十条规定的，由省卫生行政部门责令限期改正。
限期指令核对
-/
def check_f5adfa62d31a_26 : Rule := ⟨"违反本条例第十八条第一款、第二十条规定的", "省卫生行政部门", "", .deadline, "改正"⟩
theorem rule_f5adfa62d31a_26 (e : Evidence) :
    review check_f5adfa62d31a_26 e = .matched ↔ matched check_f5adfa62d31a_26 e :=
  matched_iff check_f5adfa62d31a_26 e
example : tests check_f5adfa62d31a_26 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第二十九条（节选）　违反本条例第二十五条规定的，由县级以上卫生行政部门责令限期改正。
限期指令核对
-/
def check_f5adfa62d31a_29 : Rule := ⟨"违反本条例第二十五条规定的", "县级以上卫生行政部门", "", .deadline, "改正"⟩
theorem rule_f5adfa62d31a_29 (e : Evidence) :
    review check_f5adfa62d31a_29 e = .matched ↔ matched check_f5adfa62d31a_29 e :=
  matched_iff check_f5adfa62d31a_29 e
example : tests check_f5adfa62d31a_29 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第四十七条（节选）　集中交易市场开办者、柜台出租者、展销会举办者、景区经营者违反本条例第十四条规定的，由县（市、区）人民政府食品药品监督管理部门责令改正；
责令事项核对
-/
def check_9ca261700e48_47 : Rule := ⟨"集中交易市场开办者、柜台出租者、展销会举办者、景区经营者违反本条例第十四条规定的", "县（市、区）人民政府食品药品监督管理部门", "", .unmarked, "改正"⟩
theorem rule_9ca261700e48_47 (e : Evidence) :
    review check_9ca261700e48_47 e = .matched ↔ matched check_9ca261700e48_47 e :=
  matched_iff check_9ca261700e48_47 e
example : tests check_9ca261700e48_47 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第四十五条（节选）　高新区经评估不符合标准的，由有关行政主管部门责令限期整改；
限期指令核对
-/
def check_320154dd1bad_45 : Rule := ⟨"高新区经评估不符合标准的", "有关行政主管部门", "", .deadline, "整改"⟩
theorem rule_320154dd1bad_45 (e : Evidence) :
    review check_320154dd1bad_45 e = .matched ↔ matched check_320154dd1bad_45 e :=
  matched_iff check_320154dd1bad_45 e
example : tests check_320154dd1bad_45 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第四十六条（节选）　违反本条例，对高新区和高新技术企业进行违反国家和省规定的检查、评比、达标、收费等活动的，由主管机关责令限期改正，
限期指令核对
-/
def check_320154dd1bad_46 : Rule := ⟨"违反本条例，对高新区和高新技术企业进行违反国家和省规定的检查、评比、达标、收费等活动的", "主管机关", "", .deadline, "改正"⟩
theorem rule_320154dd1bad_46 (e : Evidence) :
    review check_320154dd1bad_46 e = .matched ↔ matched check_320154dd1bad_46 e :=
  matched_iff check_320154dd1bad_46 e
example : tests check_320154dd1bad_46 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
