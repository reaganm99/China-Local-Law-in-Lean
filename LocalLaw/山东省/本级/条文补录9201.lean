import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第二条（节选）　本条例所称企业国有资产，是指国家对企业各种形式的出资所形成的权益。
术语与末尾属类同一对象核对
-/
def check_d4ffc7ba2a70_2 : Rule :=
  ⟨"企业国有资产", "国家对企业各种形式的出资所形成", "权益", none⟩
theorem rule_d4ffc7ba2a70_2 (e : Evidence) :
    positive (review check_d4ffc7ba2a70_2 e) ↔ confirmed check_d4ffc7ba2a70_2 e :=
  positive_iff check_d4ffc7ba2a70_2 e
example : tests check_d4ffc7ba2a70_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第三十条（节选）　体育经营活动，是指以利用国际体育组织认定和国家体育行政部门批准开展的体育运动项目为内容和手段进行经营的活动，包括体育竞赛、表演、健身娱乐、技术培训、科技咨询等活动。
释义及其明列示例核对
-/
def check_3c17d88d1e05_30 : Rule :=
  ⟨"体育经营活动", "以利用国际体育组织认定和国家体育行政部门批准开展的体育运动项目为内容和手段进行经营", "活动", some "体育竞赛、表演、健身娱乐、技术培训、科技咨询等活动"⟩
theorem rule_3c17d88d1e05_30 (e : Evidence) :
    positive (review check_3c17d88d1e05_30 e) ↔ confirmed check_3c17d88d1e05_30 e :=
  positive_iff check_3c17d88d1e05_30 e
example : tests check_3c17d88d1e05_30 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第四十六条（节选）　（二）公共法律服务平台，是指集中提供公共法律服务的主要载体，包括公共法律服务中心、工作站、工作室等实体平台和公共法律服务热线平台、公共法律服务网络平台。
释义及其明列示例核对
-/
def check_ff516fa19743_46 : Rule :=
  ⟨"公共法律服务平台", "集中提供公共法律服务", "主要载体", some "公共法律服务中心、工作站、工作室等实体平台和公共法律服务热线平台、公共法律服务网络平台"⟩
theorem rule_ff516fa19743_46 (e : Evidence) :
    positive (review check_ff516fa19743_46 e) ↔ confirmed check_ff516fa19743_46 e :=
  positive_iff check_ff516fa19743_46 e
example : tests check_ff516fa19743_46 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第七十四条（节选）　（二）养老机构，是指依法登记、备案的为老年人提供集中居住和照料服务的机构。
分项释义同一对象核对
-/
def check_04240c5e77a3_74 : Rule :=
  ⟨"养老机构", "依法登记、备案的为老年人提供集中居住和照料服务", "机构", none⟩
theorem rule_04240c5e77a3_74 (e : Evidence) :
    positive (review check_04240c5e77a3_74 e) ↔ confirmed check_04240c5e77a3_74 e :=
  positive_iff check_04240c5e77a3_74 e
example : tests check_04240c5e77a3_74 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第二条（节选）　本条例所称农业技术推广，是指把农业技术普及应用于生产实践中的一切活动。
术语与末尾属类同一对象核对
-/
def check_207bebde888f_2 : Rule :=
  ⟨"农业技术推广", "把农业技术普及应用于生产实践中", "一切活动", none⟩
theorem rule_207bebde888f_2 (e : Evidence) :
    positive (review check_207bebde888f_2 e) ↔ confirmed check_207bebde888f_2 e :=
  positive_iff check_207bebde888f_2 e
example : tests check_207bebde888f_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二条（节选）　本细则所称县乡两级人民代表大会是指不设区的市、市辖区、县、乡、民族乡、镇的人民代表大会。
术语与末尾属类同一对象核对
-/
def check_1e09e07284c3_2 : Rule :=
  ⟨"县乡两级人民代表大会", "不设区的市、市辖区、县、乡、民族乡、镇", "人民代表大会", none⟩
theorem rule_1e09e07284c3_2 (e : Evidence) :
    positive (review check_1e09e07284c3_2 e) ↔ confirmed check_1e09e07284c3_2 e :=
  positive_iff check_1e09e07284c3_2 e
example : tests check_1e09e07284c3_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第三条（节选）　本条例所称台湾同胞投资，是指台湾地区的企业、其他经济组织或者个人作为投资者在本省的投资。
术语与末尾属类同一对象核对
-/
def check_78a160f67446_3 : Rule :=
  ⟨"台湾同胞投资", "台湾地区的企业、其他经济组织或者个人作为投资者在本省", "投资", none⟩
theorem rule_78a160f67446_3 (e : Evidence) :
    positive (review check_78a160f67446_3 e) ↔ confirmed check_78a160f67446_3 e :=
  positive_iff check_78a160f67446_3 e
example : tests check_78a160f67446_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第五十条（节选）　（一）返本销售，是指房地产开发企业以定期向买受人返还购房款的方式销售商品房的行为；
分项释义同一对象核对
-/
def check_7ee3cbba4920_50 : Rule :=
  ⟨"返本销售", "房地产开发企业以定期向买受人返还购房款的方式销售商品房", "行为", none⟩
theorem rule_7ee3cbba4920_50 (e : Evidence) :
    positive (review check_7ee3cbba4920_50 e) ↔ confirmed check_7ee3cbba4920_50 e :=
  positive_iff check_7ee3cbba4920_50 e
example : tests check_7ee3cbba4920_50 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第七十七条（节选）　（一）公办幼儿园，是指国家机构、国有企业事业单位以及农村集体经济组织，利用财政性经费或者国有、集体资产举办的幼儿园。
分项释义同一对象核对
-/
def check_1aa457435d95_77 : Rule :=
  ⟨"公办幼儿园", "国家机构、国有企业事业单位以及农村集体经济组织，利用财政性经费或者国有、集体资产举办", "幼儿园", none⟩
theorem rule_1aa457435d95_77 (e : Evidence) :
    positive (review check_1aa457435d95_77 e) ↔ confirmed check_1aa457435d95_77 e :=
  positive_iff check_1aa457435d95_77 e
example : tests check_1aa457435d95_77 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第五十六条（节选）　（一）通航水域，是指本省沿海水域和海事管理机构根据航道等级和保障通航安全等要求划定、可供船舶航行的内河水域。
分项释义同一对象核对
-/
def check_be691cf34257_56 : Rule :=
  ⟨"通航水域", "本省沿海水域和海事管理机构根据航道等级和保障通航安全等要求划定、可供船舶航行", "内河水域", none⟩
theorem rule_be691cf34257_56 (e : Evidence) :
    positive (review check_be691cf34257_56 e) ↔ confirmed check_be691cf34257_56 e :=
  positive_iff check_be691cf34257_56 e
example : tests check_be691cf34257_56 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c499400571
原文节选
第三十二条（节选）　（一）船籍港，是指船舶办理所有权登记的港口。
分项释义同一对象核对
-/
def check_a3551adf0959_32 : Rule :=
  ⟨"船籍港", "船舶办理所有权登记", "港口", none⟩
theorem rule_a3551adf0959_32 (e : Evidence) :
    positive (review check_a3551adf0959_32 e) ↔ confirmed check_a3551adf0959_32 e :=
  positive_iff check_a3551adf0959_32 e
example : tests check_a3551adf0959_32 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3e94dc97b38
原文节选
第二十五条（节选）　（二）价格认定基准日，是指涉案财物的状况及其价格所对应的时间。
分项释义同一对象核对
-/
def check_34e1f9b0d3fe_25 : Rule :=
  ⟨"价格认定基准日", "涉案财物的状况及其价格所对应", "时间", none⟩
theorem rule_34e1f9b0d3fe_25 (e : Evidence) :
    positive (review check_34e1f9b0d3fe_25 e) ↔ confirmed check_34e1f9b0d3fe_25 e :=
  positive_iff check_34e1f9b0d3fe_25 e
example : tests check_34e1f9b0d3fe_25 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第八条（节选）　本条例所称公共信用信息，是指国家机关、法律法规授权的具有管理公共事务职能的组织以及人民团体等公共信用信息提供单位在依法履行公共管理职责、提供公共服务过程中产生或者获取的信用信息。
术语与末尾属类同一对象核对
-/
def check_f9a29fdd18d4_8 : Rule :=
  ⟨"公共信用信息", "国家机关、法律法规授权的具有管理公共事务职能的组织以及人民团体等公共信用信息提供单位在依法履行公共管理职责、提供公共服务过程中产生或者获取", "信用信息", none⟩
theorem rule_f9a29fdd18d4_8 (e : Evidence) :
    positive (review check_f9a29fdd18d4_8 e) ↔ confirmed check_f9a29fdd18d4_8 e :=
  positive_iff check_f9a29fdd18d4_8 e
example : tests check_f9a29fdd18d4_8 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第二条（节选）　本条例所称胶东调水，是指综合利用黄河水、长江水和其他水资源，通过胶东调水工程向青岛市、烟台市、潍坊市、威海市等受水地区以及沿线其他区域引水、蓄水、输水、配水的水资源配置体系。
术语与末尾属类同一对象核对
-/
def check_9575b7730ced_2 : Rule :=
  ⟨"胶东调水", "综合利用黄河水、长江水和其他水资源，通过胶东调水工程向青岛市、烟台市、潍坊市、威海市等受水地区以及沿线其他区域引水、蓄水、输水、配水", "水资源配置体系", none⟩
theorem rule_9575b7730ced_2 (e : Evidence) :
    positive (review check_9575b7730ced_2 e) ↔ confirmed check_9575b7730ced_2 e :=
  positive_iff check_9575b7730ced_2 e
example : tests check_9575b7730ced_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第七十二条（节选）　（二）入网食品经营者，是指通过第三方平台或者自建的网站进行交易的食品生产经营者。
分项释义同一对象核对
-/
def check_715ec9a2c2e1_72 : Rule :=
  ⟨"入网食品经营者", "通过第三方平台或者自建的网站进行交易", "食品生产经营者", none⟩
theorem rule_715ec9a2c2e1_72 (e : Evidence) :
    positive (review check_715ec9a2c2e1_72 e) ↔ confirmed check_715ec9a2c2e1_72 e :=
  positive_iff check_715ec9a2c2e1_72 e
example : tests check_715ec9a2c2e1_72 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第二条（节选）　本条例所称高速公路，是指经国家或者省政府交通主管部门验收认定，依照公路工程技术标准建设的专供汽车分向分车道高速行驶并全部控制出入的公路。
术语与末尾属类同一对象核对
-/
def check_f7c97ebb36e0_2 : Rule :=
  ⟨"高速公路", "经国家或者省政府交通主管部门验收认定，依照公路工程技术标准建设的专供汽车分向分车道高速行驶并全部控制出入", "公路", none⟩
theorem rule_f7c97ebb36e0_2 (e : Evidence) :
    positive (review check_f7c97ebb36e0_2 e) ↔ confirmed check_f7c97ebb36e0_2 e :=
  positive_iff check_f7c97ebb36e0_2 e
example : tests check_f7c97ebb36e0_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第五十四条（节选）　本条例所称高速公路附属道路，是指专用于连接高速公路与其他道路的公路。
术语与末尾属类同一对象核对
-/
def check_f7c97ebb36e0_54 : Rule :=
  ⟨"高速公路附属道路", "专用于连接高速公路与其他道路", "公路", none⟩
theorem rule_f7c97ebb36e0_54 (e : Evidence) :
    positive (review check_f7c97ebb36e0_54 e) ↔ confirmed check_f7c97ebb36e0_54 e :=
  positive_iff check_f7c97ebb36e0_54 e
example : tests check_f7c97ebb36e0_54 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
