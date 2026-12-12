import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第十七条（节选）　依法取得许可在山区河道进行的采石、修路、采砂等活动，不得阻碍河道和妨碍行洪。
直接禁止行为
-/
def check_69225fb6b000_17 : Rule := ⟨.direct, "依法取得许可在山区河道进行的采石、修路、采砂等活动，", "", "阻碍河道和妨碍行洪"⟩
theorem rule_69225fb6b000_17 (e : Evidence) :
    review check_69225fb6b000_17 e = .conflict ↔ conflictFacts check_69225fb6b000_17 e :=
  conflict_iff check_69225fb6b000_17 e
example : tests check_69225fb6b000_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第十八条（节选）　严禁破坏他人的养殖水体、养殖设施和养鱼标志。
直接禁止行为
-/
def check_10943c2a2fd2_18 : Rule := ⟨.direct, "", "", "破坏他人的养殖水体、养殖设施和养鱼标志"⟩
theorem rule_10943c2a2fd2_18 (e : Evidence) :
    review check_10943c2a2fd2_18 e = .conflict ↔ conflictFacts check_10943c2a2fd2_18 e :=
  conflict_iff check_10943c2a2fd2_18 e
example : tests check_10943c2a2fd2_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十二条（节选）　禁止在三岔湖区域内新建、扩建不符合环境准入标准的项目。
直接禁止行为
-/
def check_fd93cda3a578_12 : Rule := ⟨.direct, "", "", "在三岔湖区域内新建、扩建不符合环境准入标准的项目"⟩
theorem rule_fd93cda3a578_12 (e : Evidence) :
    review check_fd93cda3a578_12 e = .conflict ↔ conflictFacts check_fd93cda3a578_12 e :=
  conflict_iff check_fd93cda3a578_12 e
example : tests check_fd93cda3a578_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第十五条（节选）　禁止个人向湖中乱扔生活垃圾和在岛屿内丢弃生活垃圾。
直接禁止行为
-/
def check_fd93cda3a578_15 : Rule := ⟨.direct, "", "", "个人向湖中乱扔生活垃圾和在岛屿内丢弃生活垃圾"⟩
theorem rule_fd93cda3a578_15 (e : Evidence) :
    review check_fd93cda3a578_15 e = .conflict ↔ conflictFacts check_fd93cda3a578_15 e :=
  conflict_iff check_fd93cda3a578_15 e
example : tests check_fd93cda3a578_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第二十二条（节选）　尊重员工的非职务发明，不得压制员工的非职务发明创造申请专利。
直接禁止行为
-/
def check_44591fc634ca_22 : Rule := ⟨.direct, "尊重员工的非职务发明，", "", "压制员工的非职务发明创造申请专利"⟩
theorem rule_44591fc634ca_22 (e : Evidence) :
    review check_44591fc634ca_22 e = .conflict ↔ conflictFacts check_44591fc634ca_22 e :=
  conflict_iff check_44591fc634ca_22 e
example : tests check_44591fc634ca_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0cfda023a6
原文节选
第二十四条（节选）　任何人未经单位许可不得将与职务发明创造有关的、不对外公开的技术资料泄露或者出卖给其他单位或者个人。
须事先办理手续
-/
def check_44591fc634ca_24 : Rule := ⟨.prior .procedure, "任何人未经单位许可", "未经单位许可", "将与职务发明创造有关的、不对外公开的技术资料泄露或者出卖给其他单位或者个人"⟩
theorem rule_44591fc634ca_24 (e : Evidence) :
    review check_44591fc634ca_24 e = .conflict ↔ conflictFacts check_44591fc634ca_24 e :=
  conflict_iff check_44591fc634ca_24 e
example : tests check_44591fc634ca_24 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第十五条（节选）　不得对产品质量作虚假宣传。
直接禁止行为
-/
def check_6c9af649edd1_15 : Rule := ⟨.direct, "", "", "对产品质量作虚假宣传"⟩
theorem rule_6c9af649edd1_15 (e : Evidence) :
    review check_6c9af649edd1_15 e = .conflict ↔ conflictFacts check_6c9af649edd1_15 e :=
  conflict_iff check_6c9af649edd1_15 e
example : tests check_6c9af649edd1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第五条（节选）　在市人民代表大会上未当选的副市长候选人，不得提请本届市人大常委会个别任命为同一职务。
直接禁止行为
-/
def check_fd803b1c39d5_5 : Rule := ⟨.direct, "在市人民代表大会上未当选的副市长候选人，", "", "提请本届市人大常委会个别任命为同一职务"⟩
theorem rule_fd803b1c39d5_5 (e : Evidence) :
    review check_fd803b1c39d5_5 e = .conflict ↔ conflictFacts check_fd803b1c39d5_5 e :=
  conflict_iff check_fd803b1c39d5_5 e
example : tests check_fd803b1c39d5_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第二十四条（节选）　市人大常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_fd803b1c39d5_24 : Rule := ⟨.direct, "市人大常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_fd803b1c39d5_24 (e : Evidence) :
    review check_fd803b1c39d5_24 e = .conflict ↔ conflictFacts check_fd803b1c39d5_24 e :=
  conflict_iff check_fd803b1c39d5_24 e
example : tests check_fd803b1c39d5_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第二十八条（节选）　不得违反合同约定拖欠或者变相拖欠市场主体的货物、工程、服务等账款。
直接禁止行为
-/
def check_aafa900937ca_28 : Rule := ⟨.direct, "", "", "违反合同约定拖欠或者变相拖欠市场主体的货物、工程、服务等账款"⟩
theorem rule_aafa900937ca_28 (e : Evidence) :
    review check_aafa900937ca_28 e = .conflict ↔ conflictFacts check_aafa900937ca_28 e :=
  conflict_iff check_aafa900937ca_28 e
example : tests check_aafa900937ca_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第二十二条（节选）　自建供水设施不得擅自对外有偿供水、扩大原供水范围谋取利益。
擅自行为限制
-/
def check_2b41c3236617_22 : Rule := ⟨.unilateral, "自建供水设施", "擅自", "对外有偿供水、扩大原供水范围谋取利益"⟩
theorem rule_2b41c3236617_22 (e : Evidence) :
    review check_2b41c3236617_22 e = .conflict ↔ conflictFacts check_2b41c3236617_22 e :=
  conflict_iff check_2b41c3236617_22 e
example : tests check_2b41c3236617_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第十一条（节选）　禁止在大众传播媒介或者公共场所、户外发布烟草广告。
直接禁止行为
-/
def check_c70095156d47_11 : Rule := ⟨.direct, "", "", "在大众传播媒介或者公共场所、户外发布烟草广告"⟩
theorem rule_c70095156d47_11 (e : Evidence) :
    review check_c70095156d47_11 e = .conflict ↔ conflictFacts check_c70095156d47_11 e :=
  conflict_iff check_c70095156d47_11 e
example : tests check_c70095156d47_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cf5b2ce3a31
原文节选
第十二条（节选）　公务活动承办单位不得提供烟草制品。
直接禁止行为
-/
def check_c70095156d47_12 : Rule := ⟨.direct, "公务活动承办单位", "", "提供烟草制品"⟩
theorem rule_c70095156d47_12 (e : Evidence) :
    review check_c70095156d47_12 e = .conflict ↔ conflictFacts check_c70095156d47_12 e :=
  conflict_iff check_c70095156d47_12 e
example : tests check_c70095156d47_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第十三条（节选）　禁止违反规划将实施土地整治复垦后的土地再次用于非农业建设。
直接禁止行为
-/
def check_4c9598dcd48e_13 : Rule := ⟨.direct, "", "", "违反规划将实施土地整治复垦后的土地再次用于非农业建设"⟩
theorem rule_4c9598dcd48e_13 (e : Evidence) :
    review check_4c9598dcd48e_13 e = .conflict ↔ conflictFacts check_4c9598dcd48e_13 e :=
  conflict_iff check_4c9598dcd48e_13 e
example : tests check_4c9598dcd48e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二十条（节选）　一般保护的历史建筑，不得改变建筑的外部造型、色彩和重要饰面材料。
直接禁止行为
-/
def check_25e98c4a04dc_20 : Rule := ⟨.direct, "一般保护的历史建筑，", "", "改变建筑的外部造型、色彩和重要饰面材料"⟩
theorem rule_25e98c4a04dc_20 (e : Evidence) :
    review check_25e98c4a04dc_20 e = .conflict ↔ conflictFacts check_25e98c4a04dc_20 e :=
  conflict_iff check_25e98c4a04dc_20 e
example : tests check_25e98c4a04dc_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十七条（节选）　禁止擅自改变历史建筑的使用性质。
擅自行为限制
-/
def check_25e98c4a04dc_37 : Rule := ⟨.unilateral, "", "擅自", "改变历史建筑的使用性质"⟩
theorem rule_25e98c4a04dc_37 (e : Evidence) :
    review check_25e98c4a04dc_37 e = .conflict ↔ conflictFacts check_25e98c4a04dc_37 e :=
  conflict_iff check_25e98c4a04dc_37 e
example : tests check_25e98c4a04dc_37 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第五十四条（节选）　法规解释不得针对具体司法、行政执法案件作出指导性意见。
直接禁止行为
-/
def check_13842227fe27_54 : Rule := ⟨.direct, "法规解释", "", "针对具体司法、行政执法案件作出指导性意见"⟩
theorem rule_13842227fe27_54 (e : Evidence) :
    review check_13842227fe27_54 e = .conflict ↔ conflictFacts check_13842227fe27_54 e :=
  conflict_iff check_13842227fe27_54 e
example : tests check_13842227fe27_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a267315332e5d
原文节选
第十九条（节选）　城市照明工程施工不得影响周边环境和建（构）筑物的使用安全。
直接禁止行为
-/
def check_3c7f56a488ab_19 : Rule := ⟨.direct, "城市照明工程施工", "", "影响周边环境和建（构）筑物的使用安全"⟩
theorem rule_3c7f56a488ab_19 (e : Evidence) :
    review check_3c7f56a488ab_19 e = .conflict ↔ conflictFacts check_3c7f56a488ab_19 e :=
  conflict_iff check_3c7f56a488ab_19 e
example : tests check_3c7f56a488ab_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第六十二条（节选）　禁止非机动车和行人进入有轨电车专用车道及其禁入区域。
直接禁止行为
-/
def check_41d7b33bcc53_62 : Rule := ⟨.direct, "", "", "非机动车和行人进入有轨电车专用车道及其禁入区域"⟩
theorem rule_41d7b33bcc53_62 (e : Evidence) :
    review check_41d7b33bcc53_62 e = .conflict ↔ conflictFacts check_41d7b33bcc53_62 e :=
  conflict_iff check_41d7b33bcc53_62 e
example : tests check_41d7b33bcc53_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第十五条（节选）　已实现雨污分流排放的区域，禁止任何单位和个人将污水排入雨水管网、将污水管与雨水管混接。
直接禁止行为
-/
def check_c61c57343173_15 : Rule := ⟨.direct, "已实现雨污分流排放的区域，", "", "任何单位和个人将污水排入雨水管网、将污水管与雨水管混接"⟩
theorem rule_c61c57343173_15 (e : Evidence) :
    review check_c61c57343173_15 e = .conflict ↔ conflictFacts check_c61c57343173_15 e :=
  conflict_iff check_c61c57343173_15 e
example : tests check_c61c57343173_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第三十九条（节选）　任何单位和个人不得将树叶、泥沙、餐厨垃圾等废弃物倒入雨水口；
直接禁止行为
-/
def check_c61c57343173_39 : Rule := ⟨.direct, "任何单位和个人", "", "将树叶、泥沙、餐厨垃圾等废弃物倒入雨水口"⟩
theorem rule_c61c57343173_39 (e : Evidence) :
    review check_c61c57343173_39 e = .conflict ↔ conflictFacts check_c61c57343173_39 e :=
  conflict_iff check_c61c57343173_39 e
example : tests check_c61c57343173_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第二十条（节选）　本市绕城高速公路（G4202）以内区域，禁止新建大型物流基地、物流集散中心或者商品批发市场。
直接禁止行为
-/
def check_e5d34c41c2db_20 : Rule := ⟨.direct, "本市绕城高速公路（G4202）以内区域，", "", "新建大型物流基地、物流集散中心或者商品批发市场"⟩
theorem rule_e5d34c41c2db_20 (e : Evidence) :
    review check_e5d34c41c2db_20 e = .conflict ↔ conflictFacts check_e5d34c41c2db_20 e :=
  conflict_iff check_e5d34c41c2db_20 e
example : tests check_e5d34c41c2db_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第四十一条（节选）　禁止在城市建成区、人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_e5d34c41c2db_41 : Rule := ⟨.direct, "", "", "在城市建成区、人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾等产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_e5d34c41c2db_41 (e : Evidence) :
    review check_e5d34c41c2db_41 e = .conflict ↔ conflictFacts check_e5d34c41c2db_41 e :=
  conflict_iff check_e5d34c41c2db_41 e
example : tests check_e5d34c41c2db_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第十七条（节选）　任何单位不得因为女职工经期、孕期、产期、哺乳期的劳动保护降低工资标准或者减少劳动报酬。
直接禁止行为
-/
def check_02a158a1f9fd_17 : Rule := ⟨.direct, "任何单位", "", "因为女职工经期、孕期、产期、哺乳期的劳动保护降低工资标准或者减少劳动报酬"⟩
theorem rule_02a158a1f9fd_17 (e : Evidence) :
    review check_02a158a1f9fd_17 e = .conflict ↔ conflictFacts check_02a158a1f9fd_17 e :=
  conflict_iff check_02a158a1f9fd_17 e
example : tests check_02a158a1f9fd_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第六条（节选）　依法设立登记的宗教活动场所的合法权益受法律保护，任何组织和个人不得侵犯和干预。
直接禁止行为
-/
def check_6703b884312d_6 : Rule := ⟨.direct, "依法设立登记的宗教活动场所的合法权益受法律保护，任何组织和个人", "", "侵犯和干预"⟩
theorem rule_6703b884312d_6 (e : Evidence) :
    review check_6703b884312d_6 e = .conflict ↔ conflictFacts check_6703b884312d_6 e :=
  conflict_iff check_6703b884312d_6 e
example : tests check_6703b884312d_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第八条（节选）　宗教教职人员和信教公民不得在宗教活动场所以外布道、传教或散发宗教宣传品。
直接禁止行为
-/
def check_6703b884312d_8 : Rule := ⟨.direct, "宗教教职人员和信教公民", "", "在宗教活动场所以外布道、传教或散发宗教宣传品"⟩
theorem rule_6703b884312d_8 (e : Evidence) :
    review check_6703b884312d_8 e = .conflict ↔ conflictFacts check_6703b884312d_8 e :=
  conflict_iff check_6703b884312d_8 e
example : tests check_6703b884312d_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第九条（节选）　任何人不得利用宗教活动场所进行破坏国家统一、民族团结、社会稳定或者损害公民身体健康或妨碍国家教育制度的活动。
直接禁止行为
-/
def check_6703b884312d_9 : Rule := ⟨.direct, "任何人", "", "利用宗教活动场所进行破坏国家统一、民族团结、社会稳定或者损害公民身体健康或妨碍国家教育制度的活动"⟩
theorem rule_6703b884312d_9 (e : Evidence) :
    review check_6703b884312d_9 e = .conflict ↔ conflictFacts check_6703b884312d_9 e :=
  conflict_iff check_6703b884312d_9 e
example : tests check_6703b884312d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第六十九条（节选）　经营许可证、车辆运输证或者驾驶员从业资格证被吊销的，被许可人自吊销之日起五年内不得重新申领。
直接禁止行为
-/
def check_113683b3c590_69 : Rule := ⟨.direct, "经营许可证、车辆运输证或者驾驶员从业资格证被吊销的，被许可人自吊销之日起五年内", "", "重新申领"⟩
theorem rule_113683b3c590_69 (e : Evidence) :
    review check_113683b3c590_69 e = .conflict ↔ conflictFacts check_113683b3c590_69 e :=
  conflict_iff check_113683b3c590_69 e
example : tests check_113683b3c590_69 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十条（节选）　建筑物临街面不得设置外置式烟道、外置式防护栏（网）。
直接禁止行为
-/
def check_20990d653258_20 : Rule := ⟨.direct, "建筑物临街面", "", "设置外置式烟道、外置式防护栏（网）"⟩
theorem rule_20990d653258_20 (e : Evidence) :
    review check_20990d653258_20 e = .conflict ↔ conflictFacts check_20990d653258_20 e :=
  conflict_iff check_20990d653258_20 e
example : tests check_20990d653258_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十四条（节选）　临街的商场、商店、餐馆等经营场所的经营者不得超出门窗、外墙摆卖物品或者进行其他经营活动。
直接禁止行为
-/
def check_20990d653258_24 : Rule := ⟨.direct, "临街的商场、商店、餐馆等经营场所的经营者", "", "超出门窗、外墙摆卖物品或者进行其他经营活动"⟩
theorem rule_20990d653258_24 (e : Evidence) :
    review check_20990d653258_24 e = .conflict ↔ conflictFacts check_20990d653258_24 e :=
  conflict_iff check_20990d653258_24 e
example : tests check_20990d653258_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十八条（节选）　禁止在城市道路、桥梁、护栏、路名牌、电线杆、路灯杆、树木、绿篱等设施上晾晒、吊挂衣物和其他物品。
直接禁止行为
-/
def check_20990d653258_28 : Rule := ⟨.direct, "", "", "在城市道路、桥梁、护栏、路名牌、电线杆、路灯杆、树木、绿篱等设施上晾晒、吊挂衣物和其他物品"⟩
theorem rule_20990d653258_28 (e : Evidence) :
    review check_20990d653258_28 e = .conflict ↔ conflictFacts check_20990d653258_28 e :=
  conflict_iff check_20990d653258_28 e
example : tests check_20990d653258_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第二十九条（节选）　禁止在主街干道等场所设置公共信息栏。
直接禁止行为
-/
def check_20990d653258_29 : Rule := ⟨.direct, "", "", "在主街干道等场所设置公共信息栏"⟩
theorem rule_20990d653258_29 (e : Evidence) :
    review check_20990d653258_29 e = .conflict ↔ conflictFacts check_20990d653258_29 e :=
  conflict_iff check_20990d653258_29 e
example : tests check_20990d653258_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第三十七条（节选）　在已建管廊路段不得再批准同类廊外管线敷设。
直接禁止行为
-/
def check_9d62371b0773_37 : Rule := ⟨.direct, "在已建管廊路段", "", "再批准同类廊外管线敷设"⟩
theorem rule_9d62371b0773_37 (e : Evidence) :
    review check_9d62371b0773_37 e = .conflict ↔ conflictFacts check_9d62371b0773_37 e :=
  conflict_iff check_9d62371b0773_37 e
example : tests check_9d62371b0773_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第十四条（节选）　禁止涂改、出租、出借、转让或者倒卖《建筑垃圾处置（排放）证》。
直接禁止行为
-/
def check_56daf865b7ca_14 : Rule := ⟨.direct, "", "", "涂改、出租、出借、转让或者倒卖《建筑垃圾处置（排放）证》"⟩
theorem rule_56daf865b7ca_14 (e : Evidence) :
    review check_56daf865b7ca_14 e = .conflict ↔ conflictFacts check_56daf865b7ca_14 e :=
  conflict_iff check_56daf865b7ca_14 e
example : tests check_56daf865b7ca_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第十八条（节选）　禁止擅自倾倒建筑垃圾。
擅自行为限制
-/
def check_56daf865b7ca_18 : Rule := ⟨.unilateral, "", "擅自", "倾倒建筑垃圾"⟩
theorem rule_56daf865b7ca_18 (e : Evidence) :
    review check_56daf865b7ca_18 e = .conflict ↔ conflictFacts check_56daf865b7ca_18 e :=
  conflict_iff check_56daf865b7ca_18 e
example : tests check_56daf865b7ca_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第三十条（节选）　本市中、高考期间，禁止夜间施工；
直接禁止行为
-/
def check_d299359a93b4_30 : Rule := ⟨.direct, "本市中、高考期间，", "", "夜间施工"⟩
theorem rule_d299359a93b4_30 (e : Evidence) :
    review check_d299359a93b4_30 e = .conflict ↔ conflictFacts check_d299359a93b4_30 e :=
  conflict_iff check_d299359a93b4_30 e
example : tests check_d299359a93b4_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第三十六条（节选）　禁止向饮用水源及河道、湖泊等水域排放污水。
直接禁止行为
-/
def check_d299359a93b4_36 : Rule := ⟨.direct, "", "", "向饮用水源及河道、湖泊等水域排放污水"⟩
theorem rule_d299359a93b4_36 (e : Evidence) :
    review check_d299359a93b4_36 e = .conflict ↔ conflictFacts check_d299359a93b4_36 e :=
  conflict_iff check_d299359a93b4_36 e
example : tests check_d299359a93b4_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d8a9f745ee
原文节选
第三十六条（节选）　对存在明显险情的房屋，鉴定期间不得停止原已采取的房屋使用安全防护措施。
直接禁止行为
-/
def check_fdf4e9e1e583_36 : Rule := ⟨.direct, "对存在明显险情的房屋，鉴定期间", "", "停止原已采取的房屋使用安全防护措施"⟩
theorem rule_fdf4e9e1e583_36 (e : Evidence) :
    review check_fdf4e9e1e583_36 e = .conflict ↔ conflictFacts check_fdf4e9e1e583_36 e :=
  conflict_iff check_fdf4e9e1e583_36 e
example : tests check_fdf4e9e1e583_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
原文节选
第六条（节选）　禁止生产、销售不符合国家机动车安全技术标准的摩托车。
直接禁止行为
-/
def check_e4e65d7c4a9f_6 : Rule := ⟨.direct, "", "", "生产、销售不符合国家机动车安全技术标准的摩托车"⟩
theorem rule_e4e65d7c4a9f_6 (e : Evidence) :
    review check_e4e65d7c4a9f_6 e = .conflict ↔ conflictFacts check_e4e65d7c4a9f_6 e :=
  conflict_iff check_e4e65d7c4a9f_6 e
example : tests check_e4e65d7c4a9f_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第九条（节选）　开展经营活动，不得强制或者变相强制索要用户数据授权；
直接禁止行为
-/
def check_d102e837a934_9 : Rule := ⟨.direct, "开展经营活动，", "", "强制或者变相强制索要用户数据授权"⟩
theorem rule_d102e837a934_9 (e : Evidence) :
    review check_d102e837a934_9 e = .conflict ↔ conflictFacts check_d102e837a934_9 e :=
  conflict_iff check_d102e837a934_9 e
example : tests check_d102e837a934_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第三十二条（节选）　学校不得雇用有酒后驾车等违法记录或者承担过交通事故责任的人员担任校车司机。
直接禁止行为
-/
def check_999769ae7558_32 : Rule := ⟨.direct, "学校", "", "雇用有酒后驾车等违法记录或者承担过交通事故责任的人员担任校车司机"⟩
theorem rule_999769ae7558_32 (e : Evidence) :
    review check_999769ae7558_32 e = .conflict ↔ conflictFacts check_999769ae7558_32 e :=
  conflict_iff check_999769ae7558_32 e
example : tests check_999769ae7558_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第五十一条（节选）　食品和玩具、用具等儿童用品，不得有害未成年人的安全。
直接禁止行为
-/
def check_999769ae7558_51 : Rule := ⟨.direct, "食品和玩具、用具等儿童用品，", "", "有害未成年人的安全"⟩
theorem rule_999769ae7558_51 (e : Evidence) :
    review check_999769ae7558_51 e = .conflict ↔ conflictFacts check_999769ae7558_51 e :=
  conflict_iff check_999769ae7558_51 e
example : tests check_999769ae7558_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第四十三条（节选）　禁止在本区域开放水域养殖、投放外来物种和其他非本地物种种质资源。
直接禁止行为
-/
def check_709a0cf85ff7_43 : Rule := ⟨.direct, "", "", "在本区域开放水域养殖、投放外来物种和其他非本地物种种质资源"⟩
theorem rule_709a0cf85ff7_43 (e : Evidence) :
    review check_709a0cf85ff7_43 e = .conflict ↔ conflictFacts check_709a0cf85ff7_43 e :=
  conflict_iff check_709a0cf85ff7_43 e
example : tests check_709a0cf85ff7_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第三十一条（节选）　法律援助服务机构及其法律援助人员无正当理由，不得拒绝本行政区域内的法律援助机构指派或者安排的法律援助事项。
直接禁止行为
-/
def check_05f22fa19209_31 : Rule := ⟨.direct, "法律援助服务机构及其法律援助人员无正当理由，", "", "拒绝本行政区域内的法律援助机构指派或者安排的法律援助事项"⟩
theorem rule_05f22fa19209_31 (e : Evidence) :
    review check_05f22fa19209_31 e = .conflict ↔ conflictFacts check_05f22fa19209_31 e :=
  conflict_iff check_05f22fa19209_31 e
example : tests check_05f22fa19209_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第九条（节选）　未依法取得清真食品登记证的经营者，不得以清真名义从事生产经营；
直接禁止行为
-/
def check_9deddc531d50_9 : Rule := ⟨.direct, "未依法取得清真食品登记证的经营者，", "", "以清真名义从事生产经营"⟩
theorem rule_9deddc531d50_9 (e : Evidence) :
    review check_9deddc531d50_9 e = .conflict ↔ conflictFacts check_9deddc531d50_9 e :=
  conflict_iff check_9deddc531d50_9 e
example : tests check_9deddc531d50_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市清真食品管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881863b3abd
原文节选
第十条（节选）　清真食品登记证由市民族事务行政主管部门负责统一制作，任何单位和个人不得伪造、转让、出租。
直接禁止行为
-/
def check_9deddc531d50_10 : Rule := ⟨.direct, "清真食品登记证由市民族事务行政主管部门负责统一制作，任何单位和个人", "", "伪造、转让、出租"⟩
theorem rule_9deddc531d50_10 (e : Evidence) :
    review check_9deddc531d50_10 e = .conflict ↔ conflictFacts check_9deddc531d50_10 e :=
  conflict_iff check_9deddc531d50_10 e
example : tests check_9deddc531d50_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第十条（节选）　禁止非法存储烟草专卖品或者为非法经营烟草专卖品行为提供存储条件。
直接禁止行为
-/
def check_ccabcc784b16_10 : Rule := ⟨.direct, "", "", "非法存储烟草专卖品或者为非法经营烟草专卖品行为提供存储条件"⟩
theorem rule_ccabcc784b16_10 (e : Evidence) :
    review check_ccabcc784b16_10 e = .conflict ↔ conflictFacts check_ccabcc784b16_10 e :=
  conflict_iff check_ccabcc784b16_10 e
example : tests check_ccabcc784b16_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第十五条（节选）　禁止生产、运输、邮寄、存储、销售假冒伪劣烟草制品、走私烟草制品、出口倒流国产烟草制品、未缴付关税而流出免税店和保税区的烟草制品。
直接禁止行为
-/
def check_ccabcc784b16_15 : Rule := ⟨.direct, "", "", "生产、运输、邮寄、存储、销售假冒伪劣烟草制品、走私烟草制品、出口倒流国产烟草制品、未缴付关税而流出免税店和保税区的烟草制品"⟩
theorem rule_ccabcc784b16_15 (e : Evidence) :
    review check_ccabcc784b16_15 e = .conflict ↔ conflictFacts check_ccabcc784b16_15 e :=
  conflict_iff check_ccabcc784b16_15 e
example : tests check_ccabcc784b16_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第十七条（节选）　中（小）学校、网吧、医院内不得设置烟草制品零售经营点。
直接禁止行为
-/
def check_ccabcc784b16_17 : Rule := ⟨.direct, "中（小）学校、网吧、医院内", "", "设置烟草制品零售经营点"⟩
theorem rule_ccabcc784b16_17 (e : Evidence) :
    review check_ccabcc784b16_17 e = .conflict ↔ conflictFacts check_ccabcc784b16_17 e :=
  conflict_iff check_ccabcc784b16_17 e
example : tests check_ccabcc784b16_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第十七条（节选）　任何个人不得从事管道燃气经营活动。
直接禁止行为
-/
def check_4188d2d5268c_17 : Rule := ⟨.direct, "任何个人", "", "从事管道燃气经营活动"⟩
theorem rule_4188d2d5268c_17 (e : Evidence) :
    review check_4188d2d5268c_17 e = .conflict ↔ conflictFacts check_4188d2d5268c_17 e :=
  conflict_iff check_4188d2d5268c_17 e
example : tests check_4188d2d5268c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十五条（节选）　禁止将环城生态区生态用地用于农业生产、绿化和水体、应急避难、公共文化体育或者市政基础设施建设之外的其他用途。
直接禁止行为
-/
def check_ab30fc61aa5b_15 : Rule := ⟨.direct, "", "", "将环城生态区生态用地用于农业生产、绿化和水体、应急避难、公共文化体育或者市政基础设施建设之外的其他用途"⟩
theorem rule_ab30fc61aa5b_15 (e : Evidence) :
    review check_ab30fc61aa5b_15 e = .conflict ↔ conflictFacts check_ab30fc61aa5b_15 e :=
  conflict_iff check_ab30fc61aa5b_15 e
example : tests check_ab30fc61aa5b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十六条（节选）　禁止将非经营性配套服务设施用房改变为经营性用房。
直接禁止行为
-/
def check_ab30fc61aa5b_16 : Rule := ⟨.direct, "", "", "将非经营性配套服务设施用房改变为经营性用房"⟩
theorem rule_ab30fc61aa5b_16 (e : Evidence) :
    review check_ab30fc61aa5b_16 e = .conflict ↔ conflictFacts check_ab30fc61aa5b_16 e :=
  conflict_iff check_ab30fc61aa5b_16 e
example : tests check_ab30fc61aa5b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十七条（节选）　禁止违反规划新建高层建筑。
直接禁止行为
-/
def check_ab30fc61aa5b_17 : Rule := ⟨.direct, "", "", "违反规划新建高层建筑"⟩
theorem rule_ab30fc61aa5b_17 (e : Evidence) :
    review check_ab30fc61aa5b_17 e = .conflict ↔ conflictFacts check_ab30fc61aa5b_17 e :=
  conflict_iff check_ab30fc61aa5b_17 e
example : tests check_ab30fc61aa5b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十九条（节选）　禁止违反规划将实施土地整治拆除复垦后的土地再次用于非农业建设。
直接禁止行为
-/
def check_ab30fc61aa5b_19 : Rule := ⟨.direct, "", "", "违反规划将实施土地整治拆除复垦后的土地再次用于非农业建设"⟩
theorem rule_ab30fc61aa5b_19 (e : Evidence) :
    review check_ab30fc61aa5b_19 e = .conflict ↔ conflictFacts check_ab30fc61aa5b_19 e :=
  conflict_iff check_ab30fc61aa5b_19 e
example : tests check_ab30fc61aa5b_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第二十九条（节选）　禁止私设暗管或者采取其他规避监管的方式排放水污染物。
直接禁止行为
-/
def check_ab30fc61aa5b_29 : Rule := ⟨.direct, "", "", "私设暗管或者采取其他规避监管的方式排放水污染物"⟩
theorem rule_ab30fc61aa5b_29 (e : Evidence) :
    review check_ab30fc61aa5b_29 e = .conflict ↔ conflictFacts check_ab30fc61aa5b_29 e :=
  conflict_iff check_ab30fc61aa5b_29 e
example : tests check_ab30fc61aa5b_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三十二条（节选）　禁止新增规模化畜禽养殖、工厂化作物栽培等设施农业。
直接禁止行为
-/
def check_ab30fc61aa5b_32 : Rule := ⟨.direct, "", "", "新增规模化畜禽养殖、工厂化作物栽培等设施农业"⟩
theorem rule_ab30fc61aa5b_32 (e : Evidence) :
    review check_ab30fc61aa5b_32 e = .conflict ↔ conflictFacts check_ab30fc61aa5b_32 e :=
  conflict_iff check_ab30fc61aa5b_32 e
example : tests check_ab30fc61aa5b_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三十四条（节选）　禁止在环城生态区内新建工业项目。
直接禁止行为
-/
def check_ab30fc61aa5b_34 : Rule := ⟨.direct, "", "", "在环城生态区内新建工业项目"⟩
theorem rule_ab30fc61aa5b_34 (e : Evidence) :
    review check_ab30fc61aa5b_34 e = .conflict ↔ conflictFacts check_ab30fc61aa5b_34 e :=
  conflict_iff check_ab30fc61aa5b_34 e
example : tests check_ab30fc61aa5b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第三十九条（节选）　禁止在环城生态区内新建生活垃圾、建筑垃圾处置场；
直接禁止行为
-/
def check_ab30fc61aa5b_39 : Rule := ⟨.direct, "", "", "在环城生态区内新建生活垃圾、建筑垃圾处置场"⟩
theorem rule_ab30fc61aa5b_39 (e : Evidence) :
    review check_ab30fc61aa5b_39 e = .conflict ↔ conflictFacts check_ab30fc61aa5b_39 e :=
  conflict_iff check_ab30fc61aa5b_39 e
example : tests check_ab30fc61aa5b_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第二十二条（节选）　本市商场、超市等商品零售场所不得免费提供塑料袋。
直接禁止行为
-/
def check_2a90d6335968_22 : Rule := ⟨.direct, "本市商场、超市等商品零售场所", "", "免费提供塑料袋"⟩
theorem rule_2a90d6335968_22 (e : Evidence) :
    review check_2a90d6335968_22 e = .conflict ↔ conflictFacts check_2a90d6335968_22 e :=
  conflict_iff check_2a90d6335968_22 e
example : tests check_2a90d6335968_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第三十二条（节选）　禁止将不同类别的生活垃圾混合进行投放。
直接禁止行为
-/
def check_2a90d6335968_32 : Rule := ⟨.direct, "", "", "将不同类别的生活垃圾混合进行投放"⟩
theorem rule_2a90d6335968_32 (e : Evidence) :
    review check_2a90d6335968_32 e = .conflict ↔ conflictFacts check_2a90d6335968_32 e :=
  conflict_iff check_2a90d6335968_32 e
example : tests check_2a90d6335968_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第十八条（节选）　禁止任何单位和个人冒用120急救标识。
直接禁止行为
-/
def check_584a32c36a02_18 : Rule := ⟨.direct, "", "", "任何单位和个人冒用120急救标识"⟩
theorem rule_584a32c36a02_18 (e : Evidence) :
    review check_584a32c36a02_18 e = .conflict ↔ conflictFacts check_584a32c36a02_18 e :=
  conflict_iff check_584a32c36a02_18 e
example : tests check_584a32c36a02_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第二十条（节选）　不得直接排放间接冷却水。
直接禁止行为
-/
def check_62f076ed3d17_20 : Rule := ⟨.direct, "", "", "直接排放间接冷却水"⟩
theorem rule_62f076ed3d17_20 (e : Evidence) :
    review check_62f076ed3d17_20 e = .conflict ↔ conflictFacts check_62f076ed3d17_20 e :=
  conflict_iff check_62f076ed3d17_20 e
example : tests check_62f076ed3d17_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十条（节选）　禁止伪造、冒用或者利用他人产品、生产设备和技术文件骗取《制造计量器具许可证》、《修理计量器具许可证》。
直接禁止行为
-/
def check_0cf9e7f12707_10 : Rule := ⟨.direct, "", "", "伪造、冒用或者利用他人产品、生产设备和技术文件骗取《制造计量器具许可证》、《修理计量器具许可证》"⟩
theorem rule_0cf9e7f12707_10 (e : Evidence) :
    review check_0cf9e7f12707_10 e = .conflict ↔ conflictFacts check_0cf9e7f12707_10 e :=
  conflict_iff check_0cf9e7f12707_10 e
example : tests check_0cf9e7f12707_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十二条（节选）　任何单位和个人不得损坏使用中的计量器具检定或者校准封印、标记；
直接禁止行为
-/
def check_0cf9e7f12707_12 : Rule := ⟨.direct, "任何单位和个人", "", "损坏使用中的计量器具检定或者校准封印、标记"⟩
theorem rule_0cf9e7f12707_12 (e : Evidence) :
    review check_0cf9e7f12707_12 e = .conflict ↔ conflictFacts check_0cf9e7f12707_12 e :=
  conflict_iff check_0cf9e7f12707_12 e
example : tests check_0cf9e7f12707_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第八条（节选）　电动自行车生产者不得出厂销售不含蓄电池、充电器等关键零部件的非完整电动自行车。
直接禁止行为
-/
def check_096caa27ca8f_8 : Rule := ⟨.direct, "电动自行车生产者", "", "出厂销售不含蓄电池、充电器等关键零部件的非完整电动自行车"⟩
theorem rule_096caa27ca8f_8 (e : Evidence) :
    review check_096caa27ca8f_8 e = .conflict ↔ conflictFacts check_096caa27ca8f_8 e :=
  conflict_iff check_096caa27ca8f_8 e
example : tests check_096caa27ca8f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第十条（节选）　禁止在非机动车上加装、改装动力装置或者拆除、改动电动自行车限速装置等更改技术参数影响行驶安全的行为；
直接禁止行为
-/
def check_096caa27ca8f_10 : Rule := ⟨.direct, "", "", "在非机动车上加装、改装动力装置或者拆除、改动电动自行车限速装置等更改技术参数影响行驶安全的行为"⟩
theorem rule_096caa27ca8f_10 (e : Evidence) :
    review check_096caa27ca8f_10 e = .conflict ↔ conflictFacts check_096caa27ca8f_10 e :=
  conflict_iff check_096caa27ca8f_10 e
example : tests check_096caa27ca8f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28fe49bc288e
原文节选
第二十六条（节选）　其他任何单位和个人不得擅自占用道路设置非机动车停车场所。
擅自行为限制
-/
def check_096caa27ca8f_26 : Rule := ⟨.unilateral, "其他任何单位和个人", "擅自", "占用道路设置非机动车停车场所"⟩
theorem rule_096caa27ca8f_26 (e : Evidence) :
    review check_096caa27ca8f_26 e = .conflict ↔ conflictFacts check_096caa27ca8f_26 e :=
  conflict_iff check_096caa27ca8f_26 e
example : tests check_096caa27ca8f_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第二十二条（节选）　复检不得采用快速检测方法。
直接禁止行为
-/
def check_1c42001855f0_22 : Rule := ⟨.direct, "复检", "", "采用快速检测方法"⟩
theorem rule_1c42001855f0_22 (e : Evidence) :
    review check_1c42001855f0_22 e = .conflict ↔ conflictFacts check_1c42001855f0_22 e :=
  conflict_iff check_1c42001855f0_22 e
example : tests check_1c42001855f0_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第二十五条（节选）　例行监测所需经费列入同级财政预算，不得向被监测方收取。
直接禁止行为
-/
def check_1c42001855f0_25 : Rule := ⟨.direct, "例行监测所需经费列入同级财政预算，", "", "向被监测方收取"⟩
theorem rule_1c42001855f0_25 (e : Evidence) :
    review check_1c42001855f0_25 e = .conflict ↔ conflictFacts check_1c42001855f0_25 e :=
  conflict_iff check_1c42001855f0_25 e
example : tests check_1c42001855f0_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
