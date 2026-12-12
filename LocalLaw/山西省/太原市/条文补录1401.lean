import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第三条（节选）　中小学校、幼儿园规划建设，应当坚持政府主导、合理规划、统筹建设、依法管理的原则。
并列原则核对
-/
def check_664e89766914_3 : Rule := ⟨.principles, "中小学校、幼儿园规划建设，", "坚持", "政府主导", ["合理规划", "统筹建设", "依法管理"]⟩
theorem rule_664e89766914_3 (e : Evidence) :
    review check_664e89766914_3 e = .unmet ↔ gap check_664e89766914_3 e :=
  gap_iff check_664e89766914_3 e
example : tests check_664e89766914_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第十九条（节选）　中小学校、幼儿园建筑设计应当符合国家规定的设计、建设标准和规范，
规定要求核对
-/
def check_664e89766914_19 : Rule := ⟨.provisions, "中小学校、幼儿园建筑设计", "符合", "国家规定的设计、建设标准和规范", []⟩
theorem rule_664e89766914_19 (e : Evidence) :
    review check_664e89766914_19 e = .unmet ↔ gap check_664e89766914_19 e :=
  gap_iff check_664e89766914_19 e
example : tests check_664e89766914_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第四条（节选）　体育设施的建设和管理，应当坚持统筹规划、因地制宜、合理布局、规范实用、方便群众和提高使用效率的原则，
并列原则核对
-/
def check_4d6bf2d4a39f_4 : Rule := ⟨.principles, "体育设施的建设和管理，", "坚持", "统筹规划", ["因地制宜", "合理布局", "规范实用", "方便群众和提高使用效率"]⟩
theorem rule_4d6bf2d4a39f_4 (e : Evidence) :
    review check_4d6bf2d4a39f_4 e = .unmet ↔ gap check_4d6bf2d4a39f_4 e :=
  gap_iff check_4d6bf2d4a39f_4 e
example : tests check_4d6bf2d4a39f_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十三条（节选）　公园建设项目设计方案应当符合公园发展和建设计划、公园修建性详细规划，
规划方案核对
-/
def check_22daefde6d10_13 : Rule := ⟨.planning, "公园建设项目设计方案", "符合", "公园发展和建设计划、公园修建性详细规划", []⟩
theorem rule_22daefde6d10_13 (e : Evidence) :
    review check_22daefde6d10_13 e = .unmet ↔ gap check_22daefde6d10_13 e :=
  gap_iff check_22daefde6d10_13 e
example : tests check_22daefde6d10_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第二十三条（节选）　公园内设置游乐设施，应当符合公园规划和国家有关标准和规范。
规定要求核对
-/
def check_22daefde6d10_23 : Rule := ⟨.provisions, "公园内设置游乐设施，", "符合", "公园规划和国家有关标准和规范", []⟩
theorem rule_22daefde6d10_23 (e : Evidence) :
    review check_22daefde6d10_23 e = .unmet ↔ gap check_22daefde6d10_23 e :=
  gap_iff check_22daefde6d10_23 e
example : tests check_22daefde6d10_23 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第三十四条（节选）　在公园内开展健身娱乐活动，必须遵守公园管理机构的规定。
规定要求核对
-/
def check_22daefde6d10_34 : Rule := ⟨.provisions, "在公园内开展健身娱乐活动，", "遵守", "公园管理机构的规定", []⟩
theorem rule_22daefde6d10_34 (e : Evidence) :
    review check_22daefde6d10_34 e = .unmet ↔ gap check_22daefde6d10_34 e :=
  gap_iff check_22daefde6d10_34 e
example : tests check_22daefde6d10_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十三条（节选）　养老机构设施建设应当符合国家、省、市有关养老机构的建设标准、规范和要求。
规定要求核对
-/
def check_b05487710c02_13 : Rule := ⟨.provisions, "养老机构设施建设", "符合", "国家、省、市有关养老机构的建设标准、规范和要求", []⟩
theorem rule_b05487710c02_13 (e : Evidence) :
    review check_b05487710c02_13 e = .unmet ↔ gap check_b05487710c02_13 e :=
  gap_iff check_b05487710c02_13 e
example : tests check_b05487710c02_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第五十条（节选）　入住老年人应当遵守法律、法规以及养老机构管理制度。
规定要求核对
-/
def check_b05487710c02_50 : Rule := ⟨.provisions, "入住老年人", "遵守", "法律、法规以及养老机构管理制度", []⟩
theorem rule_b05487710c02_50 (e : Evidence) :
    review check_b05487710c02_50 e = .unmet ↔ gap check_b05487710c02_50 e :=
  gap_iff check_b05487710c02_50 e
example : tests check_b05487710c02_50 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十条（节选）　区域规划、专业规划均应当符合综合规划。
规划方案核对
-/
def check_6b77e4da44fc_10 : Rule := ⟨.planning, "区域规划、专业规划均", "符合", "综合规划", []⟩
theorem rule_6b77e4da44fc_10 (e : Evidence) :
    review check_6b77e4da44fc_10 e = .unmet ↔ gap check_6b77e4da44fc_10 e :=
  gap_iff check_6b77e4da44fc_10 e
example : tests check_6b77e4da44fc_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第三条（节选）　农村自建房活动应当遵循规划先行、绿色环保、一户一宅、安全适用、便民利民的原则，
并列原则核对
-/
def check_76cfd516c917_3 : Rule := ⟨.principles, "农村自建房活动", "遵循", "规划先行", ["绿色环保", "一户一宅", "安全适用", "便民利民"]⟩
theorem rule_76cfd516c917_3 (e : Evidence) :
    review check_76cfd516c917_3 e = .unmet ↔ gap check_76cfd516c917_3 e :=
  gap_iff check_76cfd516c917_3 e
example : tests check_76cfd516c917_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第十二条（节选）　急救中心（站）应当符合医疗机构基本标准，
标准规范核对
-/
def check_02613bc8e383_12 : Rule := ⟨.technical, "急救中心（站）", "符合", "医疗机构基本标准", []⟩
theorem rule_02613bc8e383_12 (e : Evidence) :
    review check_02613bc8e383_12 e = .unmet ↔ gap check_02613bc8e383_12 e :=
  gap_iff check_02613bc8e383_12 e
example : tests check_02613bc8e383_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第二十八条（节选）　救护车应当符合国家标准，
标准规范核对
-/
def check_02613bc8e383_28 : Rule := ⟨.technical, "救护车", "符合", "国家标准", []⟩
theorem rule_02613bc8e383_28 (e : Evidence) :
    review check_02613bc8e383_28 e = .unmet ↔ gap check_02613bc8e383_28 e :=
  gap_iff check_02613bc8e383_28 e
example : tests check_02613bc8e383_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第四条（节选）　在本市城市规划区域内生产、使用新型墙体材料，应当执行国家和省、市有关节约能源、保护环境的规定和标准。
标准规范核对
-/
def check_fa05841297a5_4 : Rule := ⟨.technical, "在本市城市规划区域内生产、使用新型墙体材料，", "执行", "国家和省、市有关节约能源、保护环境的规定和标准", []⟩
theorem rule_fa05841297a5_4 (e : Evidence) :
    review check_fa05841297a5_4 e = .unmet ↔ gap check_fa05841297a5_4 e :=
  gap_iff check_fa05841297a5_4 e
example : tests check_fa05841297a5_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第五条（节选）　发展新型墙体材料应当遵循资源综合利用、节能环保、因地制宜、安全适用和技术创新的原则，
并列原则核对
-/
def check_fa05841297a5_5 : Rule := ⟨.principles, "发展新型墙体材料", "遵循", "资源综合利用", ["节能环保", "因地制宜", "安全适用和技术创新"]⟩
theorem rule_fa05841297a5_5 (e : Evidence) :
    review check_fa05841297a5_5 e = .unmet ↔ gap check_fa05841297a5_5 e :=
  gap_iff check_fa05841297a5_5 e
example : tests check_fa05841297a5_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第四条（节选）　商业网点的规划和建设，应当遵循统一规划，
规划方案核对
-/
def check_8a78364c442b_4 : Rule := ⟨.planning, "商业网点的规划和建设，", "遵循", "统一规划", []⟩
theorem rule_8a78364c442b_4 (e : Evidence) :
    review check_8a78364c442b_4 e = .unmet ↔ gap check_8a78364c442b_4 e :=
  gap_iff check_8a78364c442b_4 e
example : tests check_8a78364c442b_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第九条（节选）　档案的归档整理应当符合国家相关规范和标准。
标准规范核对
-/
def check_3241ce50f9c9_9 : Rule := ⟨.technical, "档案的归档整理", "符合", "国家相关规范和标准", []⟩
theorem rule_3241ce50f9c9_9 (e : Evidence) :
    review check_3241ce50f9c9_9 e = .unmet ↔ gap check_3241ce50f9c9_9 e :=
  gap_iff check_3241ce50f9c9_9 e
example : tests check_3241ce50f9c9_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第九条（节选）　新建建筑的供热系统应当符合国家建筑节能标准，
标准规范核对
-/
def check_0d7fe684ef23_9 : Rule := ⟨.technical, "新建建筑的供热系统", "符合", "国家建筑节能标准", []⟩
theorem rule_0d7fe684ef23_9 (e : Evidence) :
    review check_0d7fe684ef23_9 e = .unmet ↔ gap check_0d7fe684ef23_9 e :=
  gap_iff check_0d7fe684ef23_9 e
example : tests check_0d7fe684ef23_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第四条（节选）　地下管网的规划、建设、维护和管理，应当遵循规划引领、统筹建设、综合管理、信息共享、保障安全的原则。
并列原则核对
-/
def check_95e8e9156565_4 : Rule := ⟨.principles, "地下管网的规划、建设、维护和管理，", "遵循", "规划引领", ["统筹建设", "综合管理", "信息共享", "保障安全"]⟩
theorem rule_95e8e9156565_4 (e : Evidence) :
    review check_95e8e9156565_4 e = .unmet ↔ gap check_95e8e9156565_4 e :=
  gap_iff check_95e8e9156565_4 e
example : tests check_95e8e9156565_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第三条（节选）　房地产交易应当遵循合法、自愿、公平和诚实信用的原则。
并列原则核对
-/
def check_e25811167d23_3 : Rule := ⟨.principles, "房地产交易", "遵循", "合法", ["自愿", "公平和诚实信用"]⟩
theorem rule_e25811167d23_3 (e : Evidence) :
    review check_e25811167d23_3 e = .unmet ↔ gap check_e25811167d23_3 e :=
  gap_iff check_e25811167d23_3 e
example : tests check_e25811167d23_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四条（节选）　城市规划区内的土地利用和各项建设，应当符合城市规划，
规划方案核对
-/
def check_177735afc76c_4 : Rule := ⟨.planning, "城市规划区内的土地利用和各项建设，", "符合", "城市规划", []⟩
theorem rule_177735afc76c_4 (e : Evidence) :
    review check_177735afc76c_4 e = .unmet ↔ gap check_177735afc76c_4 e :=
  gap_iff check_177735afc76c_4 e
example : tests check_177735afc76c_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十三条（节选）　城市新区开发和旧区改建应当坚持统一规划、合理布局、因地制宜、综合开发、配套建设和基础设施先行的原则。
并列原则核对
-/
def check_177735afc76c_13 : Rule := ⟨.principles, "城市新区开发和旧区改建", "坚持", "统一规划", ["合理布局", "因地制宜", "综合开发", "配套建设和基础设施先行"]⟩
theorem rule_177735afc76c_13 (e : Evidence) :
    review check_177735afc76c_13 e = .unmet ↔ gap check_177735afc76c_13 e :=
  gap_iff check_177735afc76c_13 e
example : tests check_177735afc76c_13 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十六条（节选）　旧区改建工程应当符合城市规划管理技术规范。
标准规范核对
-/
def check_177735afc76c_16 : Rule := ⟨.technical, "旧区改建工程", "符合", "城市规划管理技术规范", []⟩
theorem rule_177735afc76c_16 (e : Evidence) :
    review check_177735afc76c_16 e = .unmet ↔ gap check_177735afc76c_16 e :=
  gap_iff check_177735afc76c_16 e
example : tests check_177735afc76c_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十九条（节选）　城市规划区内的各项建设用地、土地利用应当符合城市规划和土地利用总体规划。
规划方案核对
-/
def check_177735afc76c_19 : Rule := ⟨.planning, "城市规划区内的各项建设用地、土地利用", "符合", "城市规划和土地利用总体规划", []⟩
theorem rule_177735afc76c_19 (e : Evidence) :
    review check_177735afc76c_19 e = .unmet ↔ gap check_177735afc76c_19 e :=
  gap_iff check_177735afc76c_19 e
example : tests check_177735afc76c_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四十一条（节选）　设置户外广告设施应当符合城市规划要求，
规划方案核对
-/
def check_177735afc76c_41 : Rule := ⟨.planning, "设置户外广告设施", "符合", "城市规划要求", []⟩
theorem rule_177735afc76c_41 (e : Evidence) :
    review check_177735afc76c_41 e = .unmet ↔ gap check_177735afc76c_41 e :=
  gap_iff check_177735afc76c_41 e
example : tests check_177735afc76c_41 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第八条（节选）　城市道路勘察、设计、施工、监理及质量监测应当符合国家和本省（市）制定的技术规范，
标准规范核对
-/
def check_4875b17260ec_8 : Rule := ⟨.technical, "城市道路勘察、设计、施工、监理及质量监测", "符合", "国家和本省（市）制定的技术规范", []⟩
theorem rule_4875b17260ec_8 (e : Evidence) :
    review check_4875b17260ec_8 e = .unmet ↔ gap check_4875b17260ec_8 e :=
  gap_iff check_4875b17260ec_8 e
example : tests check_4875b17260ec_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二十五条（节选）　凡在城市道路上设置的供水、供电、供气、通讯、排水等各类检查井井具应当符合相关产品标准和交通荷载标准。
标准规范核对
-/
def check_4875b17260ec_25 : Rule := ⟨.technical, "凡在城市道路上设置的供水、供电、供气、通讯、排水等各类检查井井具", "符合", "相关产品标准和交通荷载标准", []⟩
theorem rule_4875b17260ec_25 (e : Evidence) :
    review check_4875b17260ec_25 e = .unmet ↔ gap check_4875b17260ec_25 e :=
  gap_iff check_4875b17260ec_25 e
example : tests check_4875b17260ec_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第二十六条（节选）　在城市道路范围内的井具安装工程的设计和施工，应当符合城市道路技术规范，
标准规范核对
-/
def check_4875b17260ec_26 : Rule := ⟨.technical, "在城市道路范围内的井具安装工程的设计和施工，", "符合", "城市道路技术规范", []⟩
theorem rule_4875b17260ec_26 (e : Evidence) :
    review check_4875b17260ec_26 e = .unmet ↔ gap check_4875b17260ec_26 e :=
  gap_iff check_4875b17260ec_26 e
example : tests check_4875b17260ec_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第十八条（节选）　在天然林保护范围内的单位、居民和经批准进入的人员，必须遵守天然林保护的各项管理制度，
规定要求核对
-/
def check_66330a78c297_18 : Rule := ⟨.provisions, "在天然林保护范围内的单位、居民和经批准进入的人员，", "遵守", "天然林保护的各项管理制度", []⟩
theorem rule_66330a78c297_18 (e : Evidence) :
    review check_66330a78c297_18 e = .unmet ↔ gap check_66330a78c297_18 e :=
  gap_iff check_66330a78c297_18 e
example : tests check_66330a78c297_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第十六条（节选）　学前教育机构的招生与班额设置，应当符合国家有关规定。
规定要求核对
-/
def check_b700a3725558_16 : Rule := ⟨.provisions, "学前教育机构的招生与班额设置，", "符合", "国家有关规定", []⟩
theorem rule_b700a3725558_16 (e : Evidence) :
    review check_b700a3725558_16 e = .unmet ↔ gap check_b700a3725558_16 e :=
  gap_iff check_b700a3725558_16 e
example : tests check_b700a3725558_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第二十四条（节选）　学校的公共场所、建筑物、构筑物以及设施设备、教学用品等应当符合安全和环保标准。
标准规范核对
-/
def check_be0e44880a10_24 : Rule := ⟨.technical, "学校的公共场所、建筑物、构筑物以及设施设备、教学用品等", "符合", "安全和环保标准", []⟩
theorem rule_be0e44880a10_24 (e : Evidence) :
    review check_be0e44880a10_24 e = .unmet ↔ gap check_be0e44880a10_24 e :=
  gap_iff check_be0e44880a10_24 e
example : tests check_be0e44880a10_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第四条（节选）　客运出租汽车管理应当遵循统一规划、公平竞争、安全运营、规范服务、方便乘客的原则。
并列原则核对
-/
def check_3d90e3285a65_4 : Rule := ⟨.principles, "客运出租汽车管理", "遵循", "统一规划", ["公平竞争", "安全运营", "规范服务", "方便乘客"]⟩
theorem rule_3d90e3285a65_4 (e : Evidence) :
    review check_3d90e3285a65_4 e = .unmet ↔ gap check_3d90e3285a65_4 e :=
  gap_iff check_3d90e3285a65_4 e
example : tests check_3d90e3285a65_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第四条（节选）　景区的建设和管理应当遵循科学规划、统一领导、严格保护、永续利用的原则。
并列原则核对
-/
def check_bf479d4cf2c6_4 : Rule := ⟨.principles, "景区的建设和管理", "遵循", "科学规划", ["统一领导", "严格保护", "永续利用"]⟩
theorem rule_bf479d4cf2c6_4 (e : Evidence) :
    review check_bf479d4cf2c6_4 e = .unmet ↔ gap check_bf479d4cf2c6_4 e :=
  gap_iff check_bf479d4cf2c6_4 e
example : tests check_bf479d4cf2c6_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第九条（节选）　从事市容和环境卫生作业的人员，应当遵守职业道德和操作规范，
标准规范核对
-/
def check_978e1ca95937_9 : Rule := ⟨.technical, "从事市容和环境卫生作业的人员，", "遵守", "职业道德和操作规范", []⟩
theorem rule_978e1ca95937_9 (e : Evidence) :
    review check_978e1ca95937_9 e = .unmet ↔ gap check_978e1ca95937_9 e :=
  gap_iff check_978e1ca95937_9 e
example : tests check_978e1ca95937_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十五条（节选）　城市中的建筑物、构筑物和设施应当符合国家规定的城市容貌标准。
标准规范核对
-/
def check_978e1ca95937_15 : Rule := ⟨.technical, "城市中的建筑物、构筑物和设施", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_978e1ca95937_15 (e : Evidence) :
    review check_978e1ca95937_15 e = .unmet ↔ gap check_978e1ca95937_15 e :=
  gap_iff check_978e1ca95937_15 e
example : tests check_978e1ca95937_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第七条（节选）　户外广告设施阵地应当符合安全、节能、环保的要求。
规定要求核对
-/
def check_ade98f2ce3fb_7 : Rule := ⟨.provisions, "户外广告设施阵地", "符合", "安全、节能、环保的要求", []⟩
theorem rule_ade98f2ce3fb_7 (e : Evidence) :
    review check_ade98f2ce3fb_7 e = .unmet ↔ gap check_ade98f2ce3fb_7 e :=
  gap_iff check_ade98f2ce3fb_7 e
example : tests check_ade98f2ce3fb_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四十六条（节选）　新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，应当符合无障碍设施工程建设标准。
标准规范核对
-/
def check_5adcd3d18e69_46 : Rule := ⟨.technical, "新建、改建、扩建的居住建筑、居住区、公共建筑、公共场所、交通运输设施、城乡道路等，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_5adcd3d18e69_46 (e : Evidence) :
    review check_5adcd3d18e69_46 e = .unmet ↔ gap check_5adcd3d18e69_46 e :=
  gap_iff check_5adcd3d18e69_46 e
example : tests check_5adcd3d18e69_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第四条（节选）　流动人口服务管理应当遵循依法管理、公平对待、便捷服务、合理引导的原则。
并列原则核对
-/
def check_66864027d765_4 : Rule := ⟨.principles, "流动人口服务管理", "遵循", "依法管理", ["公平对待", "便捷服务", "合理引导"]⟩
theorem rule_66864027d765_4 (e : Evidence) :
    review check_66864027d765_4 e = .unmet ↔ gap check_66864027d765_4 e :=
  gap_iff check_66864027d765_4 e
example : tests check_66864027d765_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第二十九条（节选）　用人单位应当遵守劳动法律法规，
规定要求核对
-/
def check_66864027d765_29 : Rule := ⟨.provisions, "用人单位", "遵守", "劳动法律法规", []⟩
theorem rule_66864027d765_29 (e : Evidence) :
    review check_66864027d765_29 e = .unmet ↔ gap check_66864027d765_29 e :=
  gap_iff check_66864027d765_29 e
example : tests check_66864027d765_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第七条（节选）　海绵城市规划、设计、建设应当符合国家、省、市相关技术标准要求。
规定要求核对
-/
def check_1364724a2e98_7 : Rule := ⟨.provisions, "海绵城市规划、设计、建设", "符合", "国家、省、市相关技术标准要求", []⟩
theorem rule_1364724a2e98_7 (e : Evidence) :
    review check_1364724a2e98_7 e = .unmet ↔ gap check_1364724a2e98_7 e :=
  gap_iff check_1364724a2e98_7 e
example : tests check_1364724a2e98_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171296fd2583b6b
原文节选
第十五条（节选）　海绵城市建设项目实施过程中，建设、勘察、设计、施工、监理单位应当执行海绵城市建设各项技术标准，
标准规范核对
-/
def check_1364724a2e98_15 : Rule := ⟨.technical, "海绵城市建设项目实施过程中，建设、勘察、设计、施工、监理单位", "执行", "海绵城市建设各项技术标准", []⟩
theorem rule_1364724a2e98_15 (e : Evidence) :
    review check_1364724a2e98_15 e = .unmet ↔ gap check_1364724a2e98_15 e :=
  gap_iff check_1364724a2e98_15 e
example : tests check_1364724a2e98_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三条（节选）　物业管理应当坚持政府监管、专业服务、业主自治的原则。
并列原则核对
-/
def check_a9475638fdb3_3 : Rule := ⟨.principles, "物业管理", "坚持", "政府监管", ["专业服务", "业主自治"]⟩
theorem rule_a9475638fdb3_3 (e : Evidence) :
    review check_a9475638fdb3_3 e = .unmet ↔ gap check_a9475638fdb3_3 e :=
  gap_iff check_a9475638fdb3_3 e
example : tests check_a9475638fdb3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第三十九条（节选）　业主、物业使用人和物业服务企业，使用物业应当遵守有关法律、法规、规章、临时管理规约和管理规约的规定。
规定要求核对
-/
def check_a9475638fdb3_39 : Rule := ⟨.provisions, "业主、物业使用人和物业服务企业，使用物业", "遵守", "有关法律、法规、规章、临时管理规约和管理规约的规定", []⟩
theorem rule_a9475638fdb3_39 (e : Evidence) :
    review check_a9475638fdb3_39 e = .unmet ↔ gap check_a9475638fdb3_39 e :=
  gap_iff check_a9475638fdb3_39 e
example : tests check_a9475638fdb3_39 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第二十六条（节选）　医疗机构的储血设施、储血环境应当符合国家有关卫生标准和要求，
规定要求核对
-/
def check_0d1e46b165a9_26 : Rule := ⟨.provisions, "医疗机构的储血设施、储血环境", "符合", "国家有关卫生标准和要求", []⟩
theorem rule_0d1e46b165a9_26 (e : Evidence) :
    review check_0d1e46b165a9_26 e = .unmet ↔ gap check_0d1e46b165a9_26 e :=
  gap_iff check_0d1e46b165a9_26 e
example : tests check_0d1e46b165a9_26 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第二十九条（节选）　医疗机构因应急用血，需要临时采集血液的，应当遵守《医疗机构临床用血管理办法》的规定。
规定要求核对
-/
def check_0d1e46b165a9_29 : Rule := ⟨.provisions, "医疗机构因应急用血，需要临时采集血液的，", "遵守", "《医疗机构临床用血管理办法》的规定", []⟩
theorem rule_0d1e46b165a9_29 (e : Evidence) :
    review check_0d1e46b165a9_29 e = .unmet ↔ gap check_0d1e46b165a9_29 e :=
  gap_iff check_0d1e46b165a9_29 e
example : tests check_0d1e46b165a9_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第四条（节选）　生活垃圾分类管理应当遵循减量化、资源化、无害化的原则，
并列原则核对
-/
def check_785c70d9d9af_4 : Rule := ⟨.principles, "生活垃圾分类管理", "遵循", "减量化", ["资源化", "无害化"]⟩
theorem rule_785c70d9d9af_4 (e : Evidence) :
    review check_785c70d9d9af_4 e = .unmet ↔ gap check_785c70d9d9af_4 e :=
  gap_iff check_785c70d9d9af_4 e
example : tests check_785c70d9d9af_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第九条（节选）　在本市生产和销售的电动自行车应当符合国家安全技术标准。
标准规范核对
-/
def check_034014c7c57e_9 : Rule := ⟨.technical, "在本市生产和销售的电动自行车", "符合", "国家安全技术标准", []⟩
theorem rule_034014c7c57e_9 (e : Evidence) :
    review check_034014c7c57e_9 e = .unmet ↔ gap check_034014c7c57e_9 e :=
  gap_iff check_034014c7c57e_9 e
example : tests check_034014c7c57e_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第十条（节选）　电梯机房、井道、底坑等土建工程的设计、施工应当符合法律、法规以及安全技术规范和相关标准。
标准规范核对
-/
def check_efcbc5125ba5_10 : Rule := ⟨.technical, "电梯机房、井道、底坑等土建工程的设计、施工", "符合", "法律、法规以及安全技术规范和相关标准", []⟩
theorem rule_efcbc5125ba5_10 (e : Evidence) :
    review check_efcbc5125ba5_10 e = .unmet ↔ gap check_efcbc5125ba5_10 e :=
  gap_iff check_efcbc5125ba5_10 e
example : tests check_efcbc5125ba5_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当遵循业主自愿、政府引导、规范实施、保障安全的原则，
并列原则核对
-/
def check_efcbc5125ba5_17 : Rule := ⟨.principles, "市、县（市、区）人民政府及其有关部门", "遵循", "业主自愿", ["政府引导", "规范实施", "保障安全"]⟩
theorem rule_efcbc5125ba5_17 (e : Evidence) :
    review check_efcbc5125ba5_17 e = .unmet ↔ gap check_efcbc5125ba5_17 e :=
  gap_iff check_efcbc5125ba5_17 e
example : tests check_efcbc5125ba5_17 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第二十条（节选）　专项资金的使用应当遵循市场运作、有偿使用、控制风险、专家评估和滚动发展的原则。
并列原则核对
-/
def check_4bca7d91571b_20 : Rule := ⟨.principles, "专项资金的使用", "遵循", "市场运作", ["有偿使用", "控制风险", "专家评估和滚动发展"]⟩
theorem rule_4bca7d91571b_20 (e : Evidence) :
    review check_4bca7d91571b_20 e = .unmet ↔ gap check_4bca7d91571b_20 e :=
  gap_iff check_4bca7d91571b_20 e
example : tests check_4bca7d91571b_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市财政投资评审管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281712cf57ab
原文节选
第六条（节选）　财政投资评审应当遵循客观、公正、规范、高效的原则。
并列原则核对
-/
def check_e3a1147da111_6 : Rule := ⟨.principles, "财政投资评审", "遵循", "客观", ["公正", "规范", "高效"]⟩
theorem rule_e3a1147da111_6 (e : Evidence) :
    review check_e3a1147da111_6 e = .unmet ↔ gap check_e3a1147da111_6 e :=
  gap_iff check_e3a1147da111_6 e
example : tests check_e3a1147da111_6 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第八条（节选）　编制道路交通总体规划、道路交通专项规划、公共交通专项规划、道路交通安全管理规划应当遵循道路交通安全、有序、畅通的原则，
并列原则核对
-/
def check_58a46af76686_8 : Rule := ⟨.principles, "编制道路交通总体规划、道路交通专项规划、公共交通专项规划、道路交通安全管理规划", "遵循", "道路交通安全", ["有序", "畅通"]⟩
theorem rule_58a46af76686_8 (e : Evidence) :
    review check_58a46af76686_8 e = .unmet ↔ gap check_58a46af76686_8 e :=
  gap_iff check_58a46af76686_8 e
example : tests check_58a46af76686_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
