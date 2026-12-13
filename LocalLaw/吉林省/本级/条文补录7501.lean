import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第五条（节选）　省人民政府住房城乡建设主管部门会同文物主管部门负责全省历史文化名城、名镇、名村保护利用工作的指导、监督和管理，
会同机构与办理环节
-/
def check_cb72b751a051_5 : Rule :=
  ⟨"省人民政府住房城乡建设主管部门", "文物主管部门", "负责全省历史文化名城、名镇、名村保护利用工作的指导、监督和管理", false⟩
theorem rule_cb72b751a051_5 (e : Evidence) :
    review check_cb72b751a051_5 e = .matched ↔ confirmed check_cb72b751a051_5 e :=
  matched_iff check_cb72b751a051_5 e
example : tests check_cb72b751a051_5 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第十五条（节选）　申报省历史文化名城的，由所在地城市、县人民政府提出申请，经省人民政府住房城乡建设主管部门会同文物主管部门组织有关部门、专家进行论证，
会同机构与办理环节
-/
def check_cb72b751a051_15 : Rule :=
  ⟨"申报省历史文化名城的，由所在地城市、县人民政府提出申请，经省人民政府住房城乡建设主管部门", "文物主管部门", "组织有关部门、专家进行论证", false⟩
theorem rule_cb72b751a051_15 (e : Evidence) :
    review check_cb72b751a051_15 e = .matched ↔ confirmed check_cb72b751a051_15 e :=
  matched_iff check_cb72b751a051_15 e
example : tests check_cb72b751a051_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848210e0733
原文节选
第二十六条（节选）　地方铁路客、货运价率和运输杂费的收费项目和收费标准，由省人民政府物价行政主管部门会同地方铁路管理部门制定。
会同机构与办理环节
-/
def check_3e23d8a78fae_26 : Rule :=
  ⟨"地方铁路客、货运价率和运输杂费的收费项目和收费标准，由省人民政府物价行政主管部门", "地方铁路管理部门", "制定", false⟩
theorem rule_3e23d8a78fae_26 (e : Evidence) :
    review check_3e23d8a78fae_26 e = .matched ↔ confirmed check_3e23d8a78fae_26 e :=
  matched_iff check_3e23d8a78fae_26 e
example : tests check_3e23d8a78fae_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第五条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_bef7a32f49c4_5 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_bef7a32f49c4_5 (e : Evidence) :
    review check_bef7a32f49c4_5 e = .matched ↔ confirmed check_bef7a32f49c4_5 e :=
  matched_iff check_bef7a32f49c4_5 e
example : tests check_bef7a32f49c4_5 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第十九条（节选）　省地方金融部门应当会同中央金融管理部门分支机构督促引导地方金融组织和金融机构在授信、信贷管理、风控管理、服务收费等方面平等对待民营经济组织，
会同机构与办理环节
-/
def check_18a634f3a76b_19 : Rule :=
  ⟨"省地方金融部门应当", "中央金融管理部门分支机构", "督促引导地方金融组织和金融机构在授信、信贷管理、风控管理、服务收费等方面平等对待民营经济组织", false⟩
theorem rule_18a634f3a76b_19 (e : Evidence) :
    review check_18a634f3a76b_19 e = .matched ↔ confirmed check_18a634f3a76b_19 e :=
  matched_iff check_18a634f3a76b_19 e
example : tests check_18a634f3a76b_19 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第二十一条（节选）　在通航水域内从事挖取沙石泥土、开采砂金、堆放材料等作业，由河道管理部门会同交通运输主管部门等有关部门批准。
会同机构与办理环节
-/
def check_b768892dad70_21 : Rule :=
  ⟨"在通航水域内从事挖取沙石泥土、开采砂金、堆放材料等作业，由河道管理部门", "交通运输主管部门等有关部门", "批准", false⟩
theorem rule_b768892dad70_21 (e : Evidence) :
    review check_b768892dad70_21 e = .matched ↔ confirmed check_b768892dad70_21 e :=
  matched_iff check_b768892dad70_21 e
example : tests check_b768892dad70_21 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第十一条（节选）　红色资源认定办法和评估标准，由联席会议办事机构会同专家委员会及有关部门拟定，
会同机构与办理环节
-/
def check_72d025b3457e_11 : Rule :=
  ⟨"红色资源认定办法和评估标准，由联席会议办事机构", "专家委员会及有关部门", "拟定", false⟩
theorem rule_72d025b3457e_11 (e : Evidence) :
    review check_72d025b3457e_11 e = .matched ↔ confirmed check_72d025b3457e_11 e :=
  matched_iff check_72d025b3457e_11 e
example : tests check_72d025b3457e_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第四十条（节选）　县级以上人民政府管理机关事务的机构会同同级有关部门制定和组织实施本级公共机构节能规划，
会同机构与办理环节
-/
def check_208942c30fe6_40 : Rule :=
  ⟨"县级以上人民政府管理机关事务的机构", "同级有关部门", "制定和组织实施本级公共机构节能规划", false⟩
theorem rule_208942c30fe6_40 (e : Evidence) :
    review check_208942c30fe6_40 e = .matched ↔ confirmed check_208942c30fe6_40 e :=
  matched_iff check_208942c30fe6_40 e
example : tests check_208942c30fe6_40 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第十二条（节选）　县级以上人民政府自然资源主管部门会同草原等有关部门定期开展草原资源调查，
会同机构与办理环节
-/
def check_85509be71e2d_12 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "草原等有关部门", "定期开展草原资源调查", false⟩
theorem rule_85509be71e2d_12 (e : Evidence) :
    review check_85509be71e2d_12 e = .matched ↔ confirmed check_85509be71e2d_12 e :=
  matched_iff check_85509be71e2d_12 e
example : tests check_85509be71e2d_12 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第十八条（节选）　具体办法由省人民政府财政部门会同畜牧业管理部门、草原主管部门制定。
会同机构与办理环节
-/
def check_85509be71e2d_18 : Rule :=
  ⟨"具体办法由省人民政府财政部门", "畜牧业管理部门、草原主管部门", "制定", false⟩
theorem rule_85509be71e2d_18 (e : Evidence) :
    review check_85509be71e2d_18 e = .matched ↔ confirmed check_85509be71e2d_18 e :=
  matched_iff check_85509be71e2d_18 e
example : tests check_85509be71e2d_18 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十六条（节选）　省环境保护行政主管部门会同其他有关部门组织建立全省辐射环境监测网络，
会同机构与办理环节
-/
def check_480a04fad682_26 : Rule :=
  ⟨"省环境保护行政主管部门", "其他有关部门", "组织建立全省辐射环境监测网络", false⟩
theorem rule_480a04fad682_26 (e : Evidence) :
    review check_480a04fad682_26 e = .matched ↔ confirmed check_480a04fad682_26 e :=
  matched_iff check_480a04fad682_26 e
example : tests check_480a04fad682_26 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第四十三条（节选）　县级以上人民代表大会财政经济委员会、常务委员会有关工作机构会同本级人民政府财政部门、审计部门提出重点审查监督的部门预算范围，
会同机构与办理环节
-/
def check_18f635aab24a_43 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会、常务委员会有关工作机构", "本级人民政府财政部门、审计部门", "提出重点审查监督的部门预算范围", false⟩
theorem rule_18f635aab24a_43 (e : Evidence) :
    review check_18f635aab24a_43 e = .matched ↔ confirmed check_18f635aab24a_43 e :=
  matched_iff check_18f635aab24a_43 e
example : tests check_18f635aab24a_43 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第八条（节选）　省人民政府地质矿产行政主管部门会同有关部门编制全省矿泉水资源勘查开发保护规划，
会同机构与办理环节
-/
def check_c29aecaf7aab_8 : Rule :=
  ⟨"省人民政府地质矿产行政主管部门", "有关部门", "编制全省矿泉水资源勘查开发保护规划", false⟩
theorem rule_c29aecaf7aab_8 (e : Evidence) :
    review check_c29aecaf7aab_8 e = .matched ↔ confirmed check_c29aecaf7aab_8 e :=
  matched_iff check_c29aecaf7aab_8 e
example : tests check_c29aecaf7aab_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第十四条（节选）　省人民政府标准化主管部门会同农业农村、自然资源、水行政、生态环境等部门加强黑土地保护利用地方标准建设，
会同机构与办理环节
-/
def check_39b7b0810824_14 : Rule :=
  ⟨"省人民政府标准化主管部门", "农业农村、自然资源、水行政、生态环境等部门", "加强黑土地保护利用地方标准建设", false⟩
theorem rule_39b7b0810824_14 (e : Evidence) :
    review check_39b7b0810824_14 e = .matched ↔ confirmed check_39b7b0810824_14 e :=
  matched_iff check_39b7b0810824_14 e
example : tests check_39b7b0810824_14 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
