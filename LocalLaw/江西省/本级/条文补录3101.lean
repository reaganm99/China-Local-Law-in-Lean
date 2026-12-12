import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《江西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc123f493418
原文节选
第四十二条（节选）　对不适宜专利保护的工艺、方法等，可以采取技术秘密的方式实施保护。
可选办理方式
-/
def check_6d8b49744c72_42 : Rule := ⟨"对不适宜专利保护的工艺、方法等，", none, none, .method, "采取", "技术秘密的方式实施保护"⟩
theorem rule_6d8b49744c72_42 (e : Evidence) (c : Claim) :
    review check_6d8b49744c72_42 e c = .supported ↔ supported check_6d8b49744c72_42 e c :=
  supported_iff check_6d8b49744c72_42 e c
example : tests check_6d8b49744c72_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第八条（节选）　其他有关单位负责人，经大会主席团决定，可以列席乡镇人民代表大会会议。
可选议事与提交程序
-/
def check_7056a9596333_8 : Rule := ⟨"其他有关单位负责人，经大会主席团决定，", some "经大会主席团决定", none, .convene, "列席", "乡镇人民代表大会会议"⟩
theorem rule_7056a9596333_8 (e : Evidence) (c : Claim) :
    review check_7056a9596333_8 e c = .supported ↔ supported check_7056a9596333_8 e c :=
  supported_iff check_7056a9596333_8 e c
example : tests check_7056a9596333_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第三条（节选）　常务委员会主任可以委托一位副主任召集并主持主任会议。
可选委托、授权及邀请
-/
def check_cd2936a0c4cb_3 : Rule := ⟨"常务委员会主任", none, none, .entrust, "委托", "一位副主任召集并主持主任会议"⟩
theorem rule_cd2936a0c4cb_3 (e : Evidence) (c : Claim) :
    review check_cd2936a0c4cb_3 e c = .supported ↔ supported check_cd2936a0c4cb_3 e c :=
  supported_iff check_cd2936a0c4cb_3 e c
example : tests check_cd2936a0c4cb_3 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第九条（节选）　常务委员会举行会议时，召开全体会议、分组会议，根据需要可以召开联组会议。
可选议事与提交程序
-/
def check_5b9d75f7c1e4_9 : Rule := ⟨"常务委员会举行会议时，召开全体会议、分组会议，根据需要", some "根据需要", none, .convene, "召开", "联组会议"⟩
theorem rule_5b9d75f7c1e4_9 (e : Evidence) (c : Claim) :
    review check_5b9d75f7c1e4_9 e c = .supported ↔ supported check_5b9d75f7c1e4_9 e c :=
  supported_iff check_5b9d75f7c1e4_9 e c
example : tests check_5b9d75f7c1e4_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第二十七条（节选）　专门委员会审议议案和有关报告，涉及专门性问题的，可以邀请有关方面的代表和专家到会，
可选委托、授权及邀请
-/
def check_c00bf9c04d49_27 : Rule := ⟨"专门委员会审议议案和有关报告，涉及专门性问题的，", none, none, .entrust, "邀请", "有关方面的代表和专家到会"⟩
theorem rule_c00bf9c04d49_27 (e : Evidence) (c : Claim) :
    review check_c00bf9c04d49_27 e c = .supported ↔ supported check_c00bf9c04d49_27 e c :=
  supported_iff check_c00bf9c04d49_27 e c
example : tests check_c00bf9c04d49_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十条（节选）　无固定用人单位的货运司机、网约车司机、快递员、网约送餐员、护工护理员、家政服务员、商场信息员、房产中介员、保安员、创客等灵活就业人员，可以申请加入工作时间较长或者具有挂靠关系的所在企业的工会，
可选申请及提议
-/
def check_12f2dd1ceadb_10 : Rule := ⟨"无固定用人单位的货运司机、网约车司机、快递员、网约送餐员、护工护理员、家政服务员、商场信息员、房产中介员、保安员、创客等灵活就业人员，", none, none, .request, "申请", "加入工作时间较长或者具有挂靠关系的所在企业的工会"⟩
theorem rule_12f2dd1ceadb_10 (e : Evidence) (c : Claim) :
    review check_12f2dd1ceadb_10 e c = .supported ↔ supported check_12f2dd1ceadb_10 e c :=
  supported_iff check_12f2dd1ceadb_10 e c
example : tests check_12f2dd1ceadb_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十二条（节选）　企业工会及其所属分公司（厂）、车间（科室）工会、班组可以设立工会劳动保护监督检查委员会、工会劳动保护监督检查小组或者工会劳动保护监督检查员，
可选组织及规划
-/
def check_12f2dd1ceadb_32 : Rule := ⟨"企业工会及其所属分公司（厂）、车间（科室）工会、班组", none, none, .organization, "设立", "工会劳动保护监督检查委员会、工会劳动保护监督检查小组或者工会劳动保护监督检查员"⟩
theorem rule_12f2dd1ceadb_32 (e : Evidence) (c : Claim) :
    review check_12f2dd1ceadb_32 e c = .supported ↔ supported check_12f2dd1ceadb_32 e c :=
  supported_iff check_12f2dd1ceadb_32 e c
example : tests check_12f2dd1ceadb_32 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第十条（节选）　法定代表人因故不能参加协商的,可以书面委托本方其他协商代表代理。
可选委托、授权及邀请
-/
def check_835ef11d152a_10 : Rule := ⟨"法定代表人因故不能参加协商的,", none, some "书面", .entrust, "委托", "本方其他协商代表代理"⟩
theorem rule_835ef11d152a_10 (e : Evidence) (c : Claim) :
    review check_835ef11d152a_10 e c = .supported ↔ supported check_835ef11d152a_10 e c :=
  supported_iff check_835ef11d152a_10 e c
example : tests check_835ef11d152a_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第二十条（节选）　工资集体协商一方在协商前可以要求对方提供其掌握的与协商有关的情况和资料，
可选申请及提议
-/
def check_835ef11d152a_20 : Rule := ⟨"工资集体协商一方在协商前", none, none, .request, "要求", "对方提供其掌握的与协商有关的情况和资料"⟩
theorem rule_835ef11d152a_20 (e : Evidence) (c : Claim) :
    review check_835ef11d152a_20 e c = .supported ↔ supported check_835ef11d152a_20 e c :=
  supported_iff check_835ef11d152a_20 e c
example : tests check_835ef11d152a_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第十二条（节选）　农民专业合作社可以设立分支机构，
可选组织及规划
-/
def check_b3e0c991adfe_12 : Rule := ⟨"农民专业合作社", none, none, .organization, "设立", "分支机构"⟩
theorem rule_b3e0c991adfe_12 (e : Evidence) (c : Claim) :
    review check_b3e0c991adfe_12 e c = .supported ↔ supported check_b3e0c991adfe_12 e c :=
  supported_iff check_b3e0c991adfe_12 e c
example : tests check_b3e0c991adfe_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十三条（节选）　有生产经营规模和出口能力的农民专业合作社，可以依法申请办理对外贸易经营者备案登记，
可选申请及提议
-/
def check_b3e0c991adfe_23 : Rule := ⟨"有生产经营规模和出口能力的农民专业合作社，", none, some "依法", .request, "申请", "办理对外贸易经营者备案登记"⟩
theorem rule_b3e0c991adfe_23 (e : Evidence) (c : Claim) :
    review check_b3e0c991adfe_23 e c = .supported ↔ supported check_b3e0c991adfe_23 e c :=
  supported_iff check_b3e0c991adfe_23 e c
example : tests check_b3e0c991adfe_23 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a2491808ca
原文节选
第二十五条（节选）　成员大会可以决定委托审计机构对本社的财务进行年度审计、专项审计和离任审计。
可选决策程序
-/
def check_b3e0c991adfe_25 : Rule := ⟨"成员大会", none, none, .decision, "决定", "委托审计机构对本社的财务进行年度审计、专项审计和离任审计"⟩
theorem rule_b3e0c991adfe_25 (e : Evidence) (c : Claim) :
    review check_b3e0c991adfe_25 e c = .supported ↔ supported check_b3e0c991adfe_25 e c :=
  supported_iff check_b3e0c991adfe_25 e c
example : tests check_b3e0c991adfe_25 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十二条（节选）　县级以上人民政府对筹资筹劳项目可以采取项目补助、以奖代补等办法给予支持，
可选办理方式
-/
def check_56059db365a8_12 : Rule := ⟨"县级以上人民政府对筹资筹劳项目", none, none, .method, "采取", "项目补助、以奖代补等办法给予支持"⟩
theorem rule_56059db365a8_12 (e : Evidence) (c : Claim) :
    review check_56059db365a8_12 e c = .supported ↔ supported check_56059db365a8_12 e c :=
  supported_iff check_56059db365a8_12 e c
example : tests check_56059db365a8_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第十五条（节选）　下级人力资源和社会保障主管部门对其管辖的劳动保障监察事项，认为需要上一级人力资源和社会保障主管部门查处的，可以提请上一级人力资源和社会保障主管部门查处；
可选议事与提交程序
-/
def check_03cd4416a7de_15 : Rule := ⟨"下级人力资源和社会保障主管部门对其管辖的劳动保障监察事项，认为需要上一级人力资源和社会保障主管部门查处的，", none, none, .convene, "提请", "上一级人力资源和社会保障主管部门查处"⟩
theorem rule_03cd4416a7de_15 (e : Evidence) (c : Claim) :
    review check_03cd4416a7de_15 e c = .supported ↔ supported check_03cd4416a7de_15 e c :=
  supported_iff check_03cd4416a7de_15 e c
example : tests check_03cd4416a7de_15 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701922d71d1f10f22
原文节选
第四十七条（节选）　国家安全机关因反间谍工作需要，根据国家有关规定，可以提请海关、移民管理等检查机关对有关人员提供通关便利，
可选议事与提交程序
-/
def check_a2d805f53855_47 : Rule := ⟨"国家安全机关因反间谍工作需要，根据国家有关规定，", none, none, .convene, "提请", "海关、移民管理等检查机关对有关人员提供通关便利"⟩
theorem rule_a2d805f53855_47 (e : Evidence) (c : Claim) :
    review check_a2d805f53855_47 e c = .supported ↔ supported check_a2d805f53855_47 e c :=
  supported_iff check_a2d805f53855_47 e c
example : tests check_a2d805f53855_47 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128071ad848de
原文节选
第十三条（节选）　人民代表大会专门委员会、常务委员会工作机构和备案审查工作机构审查时，可以要求规范性文件制定机关提交补充材料或者说明情况，
可选申请及提议
-/
def check_19dd859fe38f_13 : Rule := ⟨"人民代表大会专门委员会、常务委员会工作机构和备案审查工作机构审查时，", none, none, .request, "要求", "规范性文件制定机关提交补充材料或者说明情况"⟩
theorem rule_19dd859fe38f_13 (e : Evidence) (c : Claim) :
    review check_19dd859fe38f_13 e c = .supported ↔ supported check_19dd859fe38f_13 e c :=
  supported_iff check_19dd859fe38f_13 e c
example : tests check_19dd859fe38f_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee26c52df2
原文节选
第十条（节选）　对存在较大争议的事项，可以组织专家论证、举行听证会，
可选组织及规划
-/
def check_fb2e093ab1c9_10 : Rule := ⟨"对存在较大争议的事项，", none, none, .organization, "组织", "专家论证、举行听证会"⟩
theorem rule_fb2e093ab1c9_10 (e : Evidence) (c : Claim) :
    review check_fb2e093ab1c9_10 e c = .supported ↔ supported check_fb2e093ab1c9_10 e c :=
  supported_iff check_fb2e093ab1c9_10 e c
example : tests check_fb2e093ab1c9_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第三十五条（节选）　学生人身伤害事故纠纷人民调解委员会根据调解纠纷的需要，可以指定一名或者数名人民调解员进行调解，
可选委托、授权及邀请
-/
def check_16bc05201aec_35 : Rule := ⟨"学生人身伤害事故纠纷人民调解委员会根据调解纠纷的需要，", none, none, .entrust, "指定", "一名或者数名人民调解员进行调解"⟩
theorem rule_16bc05201aec_35 (e : Evidence) (c : Claim) :
    review check_16bc05201aec_35 e c = .supported ↔ supported check_16bc05201aec_35 e c :=
  supported_iff check_16bc05201aec_35 e c
example : tests check_16bc05201aec_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第十七条（节选）　已登记为宗教活动场所的寺观教堂，可以举办宗教培训班、编印宗教内部资料性出版物。
可选组织及规划
-/
def check_6d7e5fd787dc_17 : Rule := ⟨"已登记为宗教活动场所的寺观教堂，", none, none, .organization, "举办", "宗教培训班、编印宗教内部资料性出版物"⟩
theorem rule_6d7e5fd787dc_17 (e : Evidence) (c : Claim) :
    review check_6d7e5fd787dc_17 e c = .supported ↔ supported check_6d7e5fd787dc_17 e c :=
  supported_iff check_6d7e5fd787dc_17 e c
example : tests check_6d7e5fd787dc_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第三十二条（节选）　会计机构负责人(会计主管人员)办理交接手续，由单位负责人监交，必要时主管单位可以派人会同监交。
可选委托、授权及邀请
-/
def check_306f0468118d_32 : Rule := ⟨"会计机构负责人(会计主管人员)办理交接手续，由单位负责人监交，必要时主管单位", none, none, .entrust, "派人", "会同监交"⟩
theorem rule_306f0468118d_32 (e : Evidence) (c : Claim) :
    review check_306f0468118d_32 e c = .supported ↔ supported check_306f0468118d_32 e c :=
  supported_iff check_306f0468118d_32 e c
example : tests check_306f0468118d_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第三十一条（节选）　从事农业技术推广工作有突出贡献的单位和个人，可以申请科技进步奖。
可选申请及提议
-/
def check_87477599c5d5_31 : Rule := ⟨"从事农业技术推广工作有突出贡献的单位和个人，", none, none, .request, "申请", "科技进步奖"⟩
theorem rule_87477599c5d5_31 (e : Evidence) (c : Claim) :
    review check_87477599c5d5_31 e c = .supported ↔ supported check_87477599c5d5_31 e c :=
  supported_iff check_87477599c5d5_31 e c
example : tests check_87477599c5d5_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第十五条（节选）　承包期内，承包方家庭成员分户的，可以申请发包方对分户前的承包土地进行分户承包，
可选申请及提议
-/
def check_e091b4510f99_15 : Rule := ⟨"承包期内，承包方家庭成员分户的，", none, none, .request, "申请", "发包方对分户前的承包土地进行分户承包"⟩
theorem rule_e091b4510f99_15 (e : Evidence) (c : Claim) :
    review check_e091b4510f99_15 e c = .supported ↔ supported check_e091b4510f99_15 e c :=
  supported_iff check_e091b4510f99_15 e c
example : tests check_e091b4510f99_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二十条（节选）　台湾同胞投资者和在本省合法就业的台湾同胞可以申请加入本省经济、科技、文化、艺术类专业性社会团体组织，
可选申请及提议
-/
def check_287fae14f6aa_20 : Rule := ⟨"台湾同胞投资者和在本省合法就业的台湾同胞", none, none, .request, "申请", "加入本省经济、科技、文化、艺术类专业性社会团体组织"⟩
theorem rule_287fae14f6aa_20 (e : Evidence) (c : Claim) :
    review check_287fae14f6aa_20 e c = .supported ↔ supported check_287fae14f6aa_20 e c :=
  supported_iff check_287fae14f6aa_20 e c
example : tests check_287fae14f6aa_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第二十三条（节选）　台湾同胞投资者可以委托投资代理人。
可选委托、授权及邀请
-/
def check_287fae14f6aa_23 : Rule := ⟨"台湾同胞投资者", none, none, .entrust, "委托", "投资代理人"⟩
theorem rule_287fae14f6aa_23 (e : Evidence) (c : Claim) :
    review check_287fae14f6aa_23 e c = .supported ↔ supported check_287fae14f6aa_23 e c :=
  supported_iff check_287fae14f6aa_23 e c
example : tests check_287fae14f6aa_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第二十九条（节选）　常务委员会可以听取本级人民政府国民经济和社会发展计划安排的重大工程项目以及涉及面广、影响深远、投资巨大的重大建设项目执行情况的报告，
可选议事与提交程序
-/
def check_269aa5382a83_29 : Rule := ⟨"常务委员会", none, none, .convene, "听取", "本级人民政府国民经济和社会发展计划安排的重大工程项目以及涉及面广、影响深远、投资巨大的重大建设项目执行情况的报告"⟩
theorem rule_269aa5382a83_29 (e : Evidence) (c : Claim) :
    review check_269aa5382a83_29 e c = .supported ↔ supported check_269aa5382a83_29 e c :=
  supported_iff check_269aa5382a83_29 e c
example : tests check_269aa5382a83_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四十一条（节选）　必要时，可以召开执法检查动员会。
可选议事与提交程序
-/
def check_269aa5382a83_41 : Rule := ⟨"必要时，", some "必要时", none, .convene, "召开", "执法检查动员会"⟩
theorem rule_269aa5382a83_41 (e : Evidence) (c : Claim) :
    review check_269aa5382a83_41 e c = .supported ↔ supported check_269aa5382a83_41 e c :=
  supported_iff check_269aa5382a83_41 e c
example : tests check_269aa5382a83_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十四条（节选）　专题询问可以通过电视、网络等媒体或者邀请公民旁听等方式进行公开，
可选办理方式
-/
def check_269aa5382a83_54 : Rule := ⟨"专题询问", none, none, .method, "通过", "电视、网络等媒体或者邀请公民旁听等方式进行公开"⟩
theorem rule_269aa5382a83_54 (e : Evidence) (c : Claim) :
    review check_269aa5382a83_54 e c = .supported ↔ supported check_269aa5382a83_54 e c :=
  supported_iff check_269aa5382a83_54 e c
example : tests check_269aa5382a83_54 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第五十八条（节选）　必要时，主任会议可以决定将研究处理情况报告提请常务委员会审议。
可选决策程序
-/
def check_269aa5382a83_58 : Rule := ⟨"必要时，主任会议", some "必要时", none, .decision, "决定", "将研究处理情况报告提请常务委员会审议"⟩
theorem rule_269aa5382a83_58 (e : Evidence) (c : Claim) :
    review check_269aa5382a83_58 e c = .supported ↔ supported check_269aa5382a83_58 e c :=
  supported_iff check_269aa5382a83_58 e c
example : tests check_269aa5382a83_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第七条（节选）　县级以上人民政府语言文字工作委员会根据需要可以聘请有关人员担任社会监督员，
可选委托、授权及邀请
-/
def check_5347b250296c_7 : Rule := ⟨"县级以上人民政府语言文字工作委员会根据需要", none, none, .entrust, "聘请", "有关人员担任社会监督员"⟩
theorem rule_5347b250296c_7 (e : Evidence) (c : Claim) :
    review check_5347b250296c_7 e c = .supported ↔ supported check_5347b250296c_7 e c :=
  supported_iff check_5347b250296c_7 e c
example : tests check_5347b250296c_7 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第七条（节选）　职工人数较多的社区、村可以建立基层工会联合会。
可选组织及规划
-/
def check_3d0fd4af6e80_7 : Rule := ⟨"职工人数较多的社区、村", none, none, .organization, "建立", "基层工会联合会"⟩
theorem rule_3d0fd4af6e80_7 (e : Evidence) (c : Claim) :
    review check_3d0fd4af6e80_7 e c = .supported ↔ supported check_3d0fd4af6e80_7 e c :=
  supported_iff check_3d0fd4af6e80_7 e c
example : tests check_3d0fd4af6e80_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三十五条（节选）　慈善组织、志愿者、受益人可以根据需要签订书面协议，
可选办理方式
-/
def check_b7594f51f245_35 : Rule := ⟨"慈善组织、志愿者、受益人", none, some "根据需要", .method, "签订", "书面协议"⟩
theorem rule_b7594f51f245_35 (e : Evidence) (c : Claim) :
    review check_b7594f51f245_35 e c = .supported ↔ supported check_b7594f51f245_35 e c :=
  supported_iff check_b7594f51f245_35 e c
example : tests check_b7594f51f245_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第十一条（节选）　人数较多或者居住分散的村，可以设立村民代表会议，
可选组织及规划
-/
def check_a76189e16ff2_11 : Rule := ⟨"人数较多或者居住分散的村，", none, none, .organization, "设立", "村民代表会议"⟩
theorem rule_a76189e16ff2_11 (e : Evidence) (c : Claim) :
    review check_a76189e16ff2_11 e c = .supported ↔ supported check_a76189e16ff2_11 e c :=
  supported_iff check_a76189e16ff2_11 e c
example : tests check_a76189e16ff2_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第五条（节选）　全省性行业组织可以建立行业红十字会，
可选组织及规划
-/
def check_161d08e058a3_5 : Rule := ⟨"全省性行业组织", none, none, .organization, "建立", "行业红十字会"⟩
theorem rule_161d08e058a3_5 (e : Evidence) (c : Claim) :
    review check_161d08e058a3_5 e c = .supported ↔ supported check_161d08e058a3_5 e c :=
  supported_iff check_161d08e058a3_5 e c
example : tests check_161d08e058a3_5 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第二十条（节选）　县级以上红十字会可以依法设立红十字基金或者基金会。
可选组织及规划
-/
def check_161d08e058a3_20 : Rule := ⟨"县级以上红十字会", none, some "依法", .organization, "设立", "红十字基金或者基金会"⟩
theorem rule_161d08e058a3_20 (e : Evidence) (c : Claim) :
    review check_161d08e058a3_20 e c = .supported ↔ supported check_161d08e058a3_20 e c :=
  supported_iff check_161d08e058a3_20 e c
example : tests check_161d08e058a3_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第十条（节选）　未列入年度财政预算安排的本级人民政府交办的特定审计事项，审计机关可以提出专项经费申请，
可选申请及提议
-/
def check_b27ad4300a79_10 : Rule := ⟨"未列入年度财政预算安排的本级人民政府交办的特定审计事项，审计机关", none, none, .request, "提出", "专项经费申请"⟩
theorem rule_b27ad4300a79_10 (e : Evidence) (c : Claim) :
    review check_b27ad4300a79_10 e c = .supported ↔ supported check_b27ad4300a79_10 e c :=
  supported_iff check_b27ad4300a79_10 e c
example : tests check_b27ad4300a79_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十二条（节选）　年龄在十八周岁至三十周岁未就业的大中专院校毕业生，可以申请参加青年职业见习。
可选申请及提议
-/
def check_57e3d3b5b0ff_42 : Rule := ⟨"年龄在十八周岁至三十周岁未就业的大中专院校毕业生，", none, none, .request, "申请", "参加青年职业见习"⟩
theorem rule_57e3d3b5b0ff_42 (e : Evidence) (c : Claim) :
    review check_57e3d3b5b0ff_42 e c = .supported ↔ supported check_57e3d3b5b0ff_42 e c :=
  supported_iff check_57e3d3b5b0ff_42 e c
example : tests check_57e3d3b5b0ff_42 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第十条（节选）　对开发区内的低效等存量建设用地，可以按照有关规定通过收购储备、流转、协议置换、合作经营、自主开发等方式进行再开发。
可选办理方式
-/
def check_6acfc96cd556_10 : Rule := ⟨"对开发区内的低效等存量建设用地，", none, some "按照有关规定", .method, "通过", "收购储备、流转、协议置换、合作经营、自主开发等方式进行再开发"⟩
theorem rule_6acfc96cd556_10 (e : Evidence) (c : Claim) :
    review check_6acfc96cd556_10 e c = .supported ↔ supported check_6acfc96cd556_10 e c :=
  supported_iff check_6acfc96cd556_10 e c
example : tests check_6acfc96cd556_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e9701864a62a24d000e
原文节选
第二十七条（节选）　开发区所在地县级以上人民政府有关行政执法部门，根据开发区的实际需要和承担能力，可以依法委托开发区管理机构行使相应的行政执法权。
可选委托、授权及邀请
-/
def check_6acfc96cd556_27 : Rule := ⟨"开发区所在地县级以上人民政府有关行政执法部门，根据开发区的实际需要和承担能力，", none, some "依法", .entrust, "委托", "开发区管理机构行使相应的行政执法权"⟩
theorem rule_6acfc96cd556_27 (e : Evidence) (c : Claim) :
    review check_6acfc96cd556_27 e c = .supported ↔ supported check_6acfc96cd556_27 e c :=
  supported_iff check_6acfc96cd556_27 e c
example : tests check_6acfc96cd556_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第十八条（节选）　志愿者可以参与志愿服务组织和其他组织开展的志愿服务活动，
可选组织及规划
-/
def check_d543a621503f_18 : Rule := ⟨"志愿者", none, none, .organization, "参与", "志愿服务组织和其他组织开展的志愿服务活动"⟩
theorem rule_d543a621503f_18 (e : Evidence) (c : Claim) :
    review check_d543a621503f_18 e c = .supported ↔ supported check_d543a621503f_18 e c :=
  supported_iff check_d543a621503f_18 e c
example : tests check_d543a621503f_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二十三条（节选）　举办公益性大型活动和其他社会公益活动需要志愿服务的，举办者可以委托志愿服务组织招募志愿者，
可选委托、授权及邀请
-/
def check_d543a621503f_23 : Rule := ⟨"举办公益性大型活动和其他社会公益活动需要志愿服务的，举办者", none, none, .entrust, "委托", "志愿服务组织招募志愿者"⟩
theorem rule_d543a621503f_23 (e : Evidence) (c : Claim) :
    review check_d543a621503f_23 e c = .supported ↔ supported check_d543a621503f_23 e c :=
  supported_iff check_d543a621503f_23 e c
example : tests check_d543a621503f_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第三十九条（节选）　参加导游资格考试成绩合格，与旅行社订立劳动合同或者在相关旅游行业组织注册的人员，可以申请取得导游证。
可选申请及提议
-/
def check_d2e73a7c2a80_39 : Rule := ⟨"参加导游资格考试成绩合格，与旅行社订立劳动合同或者在相关旅游行业组织注册的人员，", none, none, .request, "申请", "取得导游证"⟩
theorem rule_d2e73a7c2a80_39 (e : Evidence) (c : Claim) :
    review check_d2e73a7c2a80_39 e c = .supported ↔ supported check_d2e73a7c2a80_39 e c :=
  supported_iff check_d2e73a7c2a80_39 e c
example : tests check_d2e73a7c2a80_39 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十条（节选）　对商用无线电频率，省无线电管理机构可以依法采取招标、拍卖的方式实施无线电频率使用许可。
可选办理方式
-/
def check_7afb6123e475_10 : Rule := ⟨"对商用无线电频率，省无线电管理机构", none, some "依法", .method, "采取", "招标、拍卖的方式实施无线电频率使用许可"⟩
theorem rule_7afb6123e475_10 (e : Evidence) (c : Claim) :
    review check_7afb6123e475_10 e c = .supported ↔ supported check_7afb6123e475_10 e c :=
  supported_iff check_7afb6123e475_10 e c
example : tests check_7afb6123e475_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十二条（节选）　省无线电管理机构根据需要可以组织开展无线电频率使用评估，
可选组织及规划
-/
def check_7afb6123e475_12 : Rule := ⟨"省无线电管理机构根据需要", none, none, .organization, "组织开展", "无线电频率使用评估"⟩
theorem rule_7afb6123e475_12 (e : Evidence) (c : Claim) :
    review check_7afb6123e475_12 e c = .supported ↔ supported check_7afb6123e475_12 e c :=
  supported_iff check_7afb6123e475_12 e c
example : tests check_7afb6123e475_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第七条（节选）　村民委员会的选举费用在村级经费中支出，县（市、区）和乡、民族乡、镇人民政府可以给予适当补助。
可选办理方式
-/
def check_996a48c15d98_7 : Rule := ⟨"村民委员会的选举费用在村级经费中支出，县（市、区）和乡、民族乡、镇人民政府", none, none, .method, "给予", "适当补助"⟩
theorem rule_996a48c15d98_7 (e : Evidence) (c : Claim) :
    review check_996a48c15d98_7 e c = .supported ↔ supported check_996a48c15d98_7 e c :=
  supported_iff check_996a48c15d98_7 e c
example : tests check_996a48c15d98_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第二十三条（节选）　非天然阔叶林及其他林木仅限于景观培育和旅游活动的需要，可以进行抚育性或者更新性采伐，
可选办理方式
-/
def check_afc61c98027f_23 : Rule := ⟨"非天然阔叶林及其他林木仅限于景观培育和旅游活动的需要，", none, none, .method, "进行", "抚育性或者更新性采伐"⟩
theorem rule_afc61c98027f_23 (e : Evidence) (c : Claim) :
    review check_afc61c98027f_23 e c = .supported ↔ supported check_afc61c98027f_23 e c :=
  supported_iff check_afc61c98027f_23 e c
example : tests check_afc61c98027f_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第二十三条（节选）　必要时，县级以上人民政府可以根据需要发布命令，
可选办理方式
-/
def check_06fceebdb4c2_23 : Rule := ⟨"必要时，县级以上人民政府", some "必要时", some "根据需要", .method, "发布", "命令"⟩
theorem rule_06fceebdb4c2_23 (e : Evidence) (c : Claim) :
    review check_06fceebdb4c2_23 e c = .supported ↔ supported check_06fceebdb4c2_23 e c :=
  supported_iff check_06fceebdb4c2_23 e c
example : tests check_06fceebdb4c2_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第二十八条（节选）　在森林火灾现场，可以根据需要设立扑火前线指挥部。
可选组织及规划
-/
def check_06fceebdb4c2_28 : Rule := ⟨"在森林火灾现场，", none, some "根据需要", .organization, "设立", "扑火前线指挥部"⟩
theorem rule_06fceebdb4c2_28 (e : Evidence) (c : Claim) :
    review check_06fceebdb4c2_28 e c = .supported ↔ supported check_06fceebdb4c2_28 e c :=
  supported_iff check_06fceebdb4c2_28 e c
example : tests check_06fceebdb4c2_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe77583f9f
原文节选
第二十三条（节选）　民办学校可以自行确定非学历教育的学费、住宿费等收费项目标准，
可选决策程序
-/
def check_f367c1328ca0_23 : Rule := ⟨"民办学校", none, some "自行", .decision, "确定", "非学历教育的学费、住宿费等收费项目标准"⟩
theorem rule_f367c1328ca0_23 (e : Evidence) (c : Claim) :
    review check_f367c1328ca0_23 e c = .supported ↔ supported check_f367c1328ca0_23 e c :=
  supported_iff check_f367c1328ca0_23 e c
example : tests check_f367c1328ca0_23 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第三十三条（节选）　法律援助机构可以根据法律援助人员的申请委托异地法律援助机构办理调查取证等法律事务，
可选委托、授权及邀请
-/
def check_95320414b178_33 : Rule := ⟨"法律援助机构", none, some "根据法律援助人员的申请", .entrust, "委托", "异地法律援助机构办理调查取证等法律事务"⟩
theorem rule_95320414b178_33 (e : Evidence) (c : Claim) :
    review check_95320414b178_33 e c = .supported ↔ supported check_95320414b178_33 e c :=
  supported_iff check_95320414b178_33 e c
example : tests check_95320414b178_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第三十五条（节选）　一般保护的永久性测量标志，省人民政府自然资源主管部门可以委托设区的市人民政府自然资源主管部门受理和审查。
可选委托、授权及邀请
-/
def check_7233263cad29_35 : Rule := ⟨"一般保护的永久性测量标志，省人民政府自然资源主管部门", none, none, .entrust, "委托", "设区的市人民政府自然资源主管部门受理和审查"⟩
theorem rule_7233263cad29_35 (e : Evidence) (c : Claim) :
    review check_7233263cad29_35 e c = .supported ↔ supported check_7233263cad29_35 e c :=
  supported_iff check_7233263cad29_35 e c
example : tests check_7233263cad29_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第七十三条（节选）　消防救援机构对消防监督检查的结果，可以通过适当方式向社会公告；
可选办理方式
-/
def check_af7a4912421b_73 : Rule := ⟨"消防救援机构对消防监督检查的结果，", none, none, .method, "通过", "适当方式向社会公告"⟩
theorem rule_af7a4912421b_73 (e : Evidence) (c : Claim) :
    review check_af7a4912421b_73 e c = .supported ↔ supported check_af7a4912421b_73 e c :=
  supported_iff check_af7a4912421b_73 e c
example : tests check_af7a4912421b_73 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第五十一条（节选）　供水、供电、供气、供热、通信、有线电视等企业可以委托物业服务企业代收有关费用，
可选委托、授权及邀请
-/
def check_6f620ce6e5e2_51 : Rule := ⟨"供水、供电、供气、供热、通信、有线电视等企业", none, none, .entrust, "委托", "物业服务企业代收有关费用"⟩
theorem rule_6f620ce6e5e2_51 (e : Evidence) (c : Claim) :
    review check_6f620ce6e5e2_51 e c = .supported ↔ supported check_6f620ce6e5e2_51 e c :=
  supported_iff check_6f620ce6e5e2_51 e c
example : tests check_6f620ce6e5e2_51 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第二十二条（节选）　血站可以开展献血者招募工作，
可选组织及规划
-/
def check_4cf6228e3d8f_22 : Rule := ⟨"血站", none, none, .organization, "开展", "献血者招募工作"⟩
theorem rule_4cf6228e3d8f_22 (e : Evidence) (c : Claim) :
    review check_4cf6228e3d8f_22 e c = .supported ↔ supported check_4cf6228e3d8f_22 e c :=
  supported_iff check_4cf6228e3d8f_22 e c
example : tests check_4cf6228e3d8f_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d7f3e58e50333
原文节选
第五十九条（节选）　有条件的乡（镇），农村生活垃圾可以实行日产日清。
可选办理方式
-/
def check_65e1f07e5d9b_59 : Rule := ⟨"有条件的乡（镇），农村生活垃圾", none, none, .method, "实行", "日产日清"⟩
theorem rule_65e1f07e5d9b_59 (e : Evidence) (c : Claim) :
    review check_65e1f07e5d9b_59 e c = .supported ↔ supported check_65e1f07e5d9b_59 e c :=
  supported_iff check_65e1f07e5d9b_59 e c
example : tests check_65e1f07e5d9b_59 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第二十一条（节选）　报刊、广播、电视、网络等媒体可以利用各自的特点和优势，
可选办理方式
-/
def check_0c592052d1b8_21 : Rule := ⟨"报刊、广播、电视、网络等媒体", none, none, .method, "利用", "各自的特点和优势"⟩
theorem rule_0c592052d1b8_21 (e : Evidence) (c : Claim) :
    review check_0c592052d1b8_21 e c = .supported ↔ supported check_0c592052d1b8_21 e c :=
  supported_iff check_0c592052d1b8_21 e c
example : tests check_0c592052d1b8_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第十条（节选）　持卡人可以通过社会保障卡服务网点、网上服务平台、咨询服务电话等渠道开通社会保障卡应用功能。
可选办理方式
-/
def check_d885dd701812_10 : Rule := ⟨"持卡人", none, none, .method, "通过", "社会保障卡服务网点、网上服务平台、咨询服务电话等渠道开通社会保障卡应用功能"⟩
theorem rule_d885dd701812_10 (e : Evidence) (c : Claim) :
    review check_d885dd701812_10 e c = .supported ↔ supported check_d885dd701812_10 e c :=
  supported_iff check_d885dd701812_10 e c
example : tests check_d885dd701812_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第二十六条（节选）　市场主体在办理注销登记中提交虚假材料或者采取其他欺诈手段隐瞒重要事实，取得注销登记，造成未缴少缴税费款的，税务机关可以提请市场监督管理部门或者其他承担市场主体登记工作的部门依法撤销注销登记，
可选议事与提交程序
-/
def check_10edd4804f41_26 : Rule := ⟨"市场主体在办理注销登记中提交虚假材料或者采取其他欺诈手段隐瞒重要事实，取得注销登记，造成未缴少缴税费款的，税务机关", none, none, .convene, "提请", "市场监督管理部门或者其他承担市场主体登记工作的部门依法撤销注销登记"⟩
theorem rule_10edd4804f41_26 (e : Evidence) (c : Claim) :
    review check_10edd4804f41_26 e c = .supported ↔ supported check_10edd4804f41_26 e c :=
  supported_iff check_10edd4804f41_26 e c
example : tests check_10edd4804f41_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十六条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_797d3d25c0f4_26 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_797d3d25c0f4_26 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_26 e c = .supported ↔ supported check_797d3d25c0f4_26 e c :=
  supported_iff check_797d3d25c0f4_26 e c
example : tests check_797d3d25c0f4_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十一条（节选）　列入省人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_797d3d25c0f4_31 : Rule := ⟨"列入省人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_797d3d25c0f4_31 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_31 e c = .supported ↔ supported check_797d3d25c0f4_31 e c :=
  supported_iff check_797d3d25c0f4_31 e c
example : tests check_797d3d25c0f4_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第三十三条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见作进一步审议，
可选委托、授权及邀请
-/
def check_797d3d25c0f4_33 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见作进一步审议"⟩
theorem rule_797d3d25c0f4_33 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_33 e c = .supported ↔ supported check_797d3d25c0f4_33 e c :=
  supported_iff check_797d3d25c0f4_33 e c
example : tests check_797d3d25c0f4_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第四十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_797d3d25c0f4_41 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_797d3d25c0f4_41 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_41 e c = .supported ↔ supported check_797d3d25c0f4_41 e c :=
  supported_iff check_797d3d25c0f4_41 e c
example : tests check_797d3d25c0f4_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十一条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_797d3d25c0f4_51 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_797d3d25c0f4_51 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_51 e c = .supported ↔ supported check_797d3d25c0f4_51 e c :=
  supported_iff check_797d3d25c0f4_51 e c
example : tests check_797d3d25c0f4_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十二条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_797d3d25c0f4_52 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_797d3d25c0f4_52 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_52 e c = .supported ↔ supported check_797d3d25c0f4_52 e c :=
  supported_iff check_797d3d25c0f4_52 e c
example : tests check_797d3d25c0f4_52 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第五十四条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_797d3d25c0f4_54 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_797d3d25c0f4_54 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_54 e c = .supported ↔ supported check_797d3d25c0f4_54 e c :=
  supported_iff check_797d3d25c0f4_54 e c
example : tests check_797d3d25c0f4_54 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十三条（节选）　报请批准的地方性法规同省人民政府规章相抵触的，省人民代表大会常务委员会认为省人民政府规章的规定不适当，可以撤销省人民政府规章或者责成省人民政府对规章进行修改；
可选决策程序
-/
def check_797d3d25c0f4_63 : Rule := ⟨"报请批准的地方性法规同省人民政府规章相抵触的，省人民代表大会常务委员会认为省人民政府规章的规定不适当，", none, none, .decision, "撤销", "省人民政府规章或者责成省人民政府对规章进行修改"⟩
theorem rule_797d3d25c0f4_63 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_63 e c = .supported ↔ supported check_797d3d25c0f4_63 e c :=
  supported_iff check_797d3d25c0f4_63 e c
example : tests check_797d3d25c0f4_63 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十五条（节选）　省人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，可以开展立法协商，
可选组织及规划
-/
def check_797d3d25c0f4_75 : Rule := ⟨"省人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_797d3d25c0f4_75 (e : Evidence) (c : Claim) :
    review check_797d3d25c0f4_75 e c = .supported ↔ supported check_797d3d25c0f4_75 e c :=
  supported_iff check_797d3d25c0f4_75 e c
example : tests check_797d3d25c0f4_75 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第二十条（节选）　行政执法监督机构根据工作需要，可以邀请人大代表、政协委员、行业代表、专家学者、律师、新闻工作者等参加行政执法监督活动，
可选委托、授权及邀请
-/
def check_a6f93a69e05a_20 : Rule := ⟨"行政执法监督机构根据工作需要，", none, none, .entrust, "邀请", "人大代表、政协委员、行业代表、专家学者、律师、新闻工作者等参加行政执法监督活动"⟩
theorem rule_a6f93a69e05a_20 (e : Evidence) (c : Claim) :
    review check_a6f93a69e05a_20 e c = .supported ↔ supported check_a6f93a69e05a_20 e c :=
  supported_iff check_a6f93a69e05a_20 e c
example : tests check_a6f93a69e05a_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省赣抚平原灌区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad73dd024c7
原文节选
第九条（节选）　对在灌区建设、管理和保护工作中做出重要贡献的单位和个人，可以按照国家有关规定给予表彰、奖励。
可选办理方式
-/
def check_8b6d3b098901_9 : Rule := ⟨"对在灌区建设、管理和保护工作中做出重要贡献的单位和个人，", none, some "按照国家有关规定", .method, "给予", "表彰、奖励"⟩
theorem rule_8b6d3b098901_9 (e : Evidence) (c : Claim) :
    review check_8b6d3b098901_9 e c = .supported ↔ supported check_8b6d3b098901_9 e c :=
  supported_iff check_8b6d3b098901_9 e c
example : tests check_8b6d3b098901_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第十条（节选）　班线客运、包车客运经营者可以利用移动互联网等信息技术为乘客提供专业化、个性化的出行设计、出行预约等客运定制服务，
可选办理方式
-/
def check_27675f8628bd_10 : Rule := ⟨"班线客运、包车客运经营者", none, none, .method, "利用", "移动互联网等信息技术为乘客提供专业化、个性化的出行设计、出行预约等客运定制服务"⟩
theorem rule_27675f8628bd_10 (e : Evidence) (c : Claim) :
    review check_27675f8628bd_10 e c = .supported ↔ supported check_27675f8628bd_10 e c :=
  supported_iff check_27675f8628bd_10 e c
example : tests check_27675f8628bd_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《江西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0bf1733acd
原文节选
第四十条（节选）　地震灾害发生后，由省人民政府宣布灾区进入应急期，震后应急期一般为十日，必要时可以延长二十日。
可选决策程序
-/
def check_ee0c0e3e8790_40 : Rule := ⟨"地震灾害发生后，由省人民政府宣布灾区进入应急期，震后应急期一般为十日，必要时", some "必要时", none, .decision, "延长", "二十日"⟩
theorem rule_ee0c0e3e8790_40 (e : Evidence) (c : Claim) :
    review check_ee0c0e3e8790_40 e c = .supported ↔ supported check_ee0c0e3e8790_40 e c :=
  supported_iff check_ee0c0e3e8790_40 e c
example : tests check_ee0c0e3e8790_40 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
