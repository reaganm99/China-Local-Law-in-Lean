import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十八条（节选）　省监察委员会副主任、委员，省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员和省人民检察院副检察长、检察委员会委员、检察员的任命书，可以集中颁发，也可以委托省监察委员会主任、省高级人民法院院长、省人民检察院检察长颁发。
选项和选项分句分别核对
-/
def check_17a953c60732_28 : Rule :=
  ⟨⟨"省监察委员会副主任、委员，省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员和省人民检察院副检察长、检察委员会委员、检察员的任命书，", .option, "集中颁发"⟩, ⟨"也", .option, "委托省监察委员会主任、省高级人民法院院长、省人民检察院检察长颁发"⟩⟩
theorem rule_17a953c60732_28 (a b : Evidence) :
    verified check_17a953c60732_28.first a (review check_17a953c60732_28 a b).1 ∧
    verified check_17a953c60732_28.second b (review check_17a953c60732_28 a b).2 :=
  verified_pair check_17a953c60732_28 a b
example : tests check_17a953c60732_28 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第四条（节选）　发生劳动人事争议，劳动者可以与用人单位协商，也可以请工会或者第三方共同与用人单位协商，达成和解协议。
选项和选项分句分别核对
-/
def check_ab03911eb670_4 : Rule :=
  ⟨⟨"发生劳动人事争议，劳动者", .option, "与用人单位协商"⟩, ⟨"也", .option, "请工会或者第三方共同与用人单位协商，达成和解协议"⟩⟩
theorem rule_ab03911eb670_4 (a b : Evidence) :
    verified check_ab03911eb670_4.first a (review check_ab03911eb670_4 a b).1 ∧
    verified check_ab03911eb670_4.second b (review check_ab03911eb670_4 a b).2 :=
  verified_pair check_ab03911eb670_4 a b
example : tests check_ab03911eb670_4 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第四十五条（节选）　当事人以及其他仲裁参加人参与虚假仲裁，或者教唆、帮助他人进行虚假仲裁的，劳动人事争议仲裁委员会可以根据情节轻重给予批评教育，记入诚信档案，并可以移交相关部门依法予以处理。
选项和选项分句分别核对
-/
def check_ab03911eb670_45 : Rule :=
  ⟨⟨"当事人以及其他仲裁参加人参与虚假仲裁，或者教唆、帮助他人进行虚假仲裁的，劳动人事争议仲裁委员会", .option, "根据情节轻重给予批评教育，记入诚信档案"⟩, ⟨"并", .option, "移交相关部门依法予以处理"⟩⟩
theorem rule_ab03911eb670_45 (a b : Evidence) :
    verified check_ab03911eb670_45.first a (review check_ab03911eb670_45 a b).1 ∧
    verified check_ab03911eb670_45.second b (review check_ab03911eb670_45 a b).2 :=
  verified_pair check_ab03911eb670_45 a b
example : tests check_ab03911eb670_45 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第二十三条（节选）　选举乡级人民代表大会代表时，以一个或者几个居民区、一个或者几个村划为一个选区，规模较大的村或者居民区可以划为两个以上选区；参加乡级选举的机关、团体、企业事业单位，可以单独或者与邻近单位、居民联合划为一个选区。
选项和选项分句分别核对
-/
def check_9ec180083ac7_23 : Rule :=
  ⟨⟨"选举乡级人民代表大会代表时，以一个或者几个居民区、一个或者几个村划为一个选区，规模较大的村或者居民区", .option, "划为两个以上选区"⟩, ⟨"参加乡级选举的机关、团体、企业事业单位，", .option, "单独或者与邻近单位、居民联合划为一个选区"⟩⟩
theorem rule_9ec180083ac7_23 (a b : Evidence) :
    verified check_9ec180083ac7_23.first a (review check_9ec180083ac7_23 a b).1 ∧
    verified check_9ec180083ac7_23.second b (review check_9ec180083ac7_23 a b).2 :=
  verified_pair check_9ec180083ac7_23 a b
example : tests check_9ec180083ac7_23 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《浙江省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c621f1ba4
原文节选
第二十五条（节选）　县级以上的地方各级人民代表大会代表，可以应邀参加本级人民代表大会常务委员会组织的立法调研、执法检查等活动，列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议和常务委员会各工作委员会会议，听取专项工作报告，也可以列席或者应邀列席下级人民代表大会会议，参加下级人民代表大会常务委员会组织的相关活动，并提出意见。
选项和选项分句分别核对
-/
def check_476f77a6b93b_25 : Rule :=
  ⟨⟨"县级以上的地方各级人民代表大会代表，", .option, "应邀参加本级人民代表大会常务委员会组织的立法调研、执法检查等活动，列席本级人民代表大会常务委员会会议、本级人民代表大会各专门委员会会议和常务委员会各工作委员会会议，听取专项工作报告"⟩, ⟨"也", .option, "列席或者应邀列席下级人民代表大会会议，参加下级人民代表大会常务委员会组织的相关活动，并提出意见"⟩⟩
theorem rule_476f77a6b93b_25 (a b : Evidence) :
    verified check_476f77a6b93b_25.first a (review check_476f77a6b93b_25 a b).1 ∧
    verified check_476f77a6b93b_25.second b (review check_476f77a6b93b_25 a b).2 :=
  verified_pair check_476f77a6b93b_25 a b
example : tests check_476f77a6b93b_25 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十三条（节选）　矿山设计规定保留的矿柱、岩柱，在规定的期限内，应当予以保护，任何单位和个人不得开采或者毁坏。
义务和禁令分句分别核对
-/
def check_faaa796157c7_13 : Rule :=
  ⟨⟨"矿山设计规定保留的矿柱、岩柱，在规定的期限内，", .duty, "予以保护"⟩, ⟨"任何单位和个人", .ban, "开采或者毁坏"⟩⟩
theorem rule_faaa796157c7_13 (a b : Evidence) :
    verified check_faaa796157c7_13.first a (review check_faaa796157c7_13 a b).1 ∧
    verified check_faaa796157c7_13.second b (review check_faaa796157c7_13 a b).2 :=
  verified_pair check_faaa796157c7_13 a b
example : tests check_faaa796157c7_13 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第十三条（节选）　禁止生产、销售燃油助力车，禁止燃油助力车上道路行驶。
禁令和禁令分句分别核对
-/
def check_77ad534b25e0_13 : Rule :=
  ⟨⟨"", .ban, "生产、销售燃油助力车"⟩, ⟨"", .ban, "燃油助力车上道路行驶"⟩⟩
theorem rule_77ad534b25e0_13 (a b : Evidence) :
    verified check_77ad534b25e0_13.first a (review check_77ad534b25e0_13 a b).1 ∧
    verified check_77ad534b25e0_13.second b (review check_77ad534b25e0_13 a b).2 :=
  verified_pair check_77ad534b25e0_13 a b
example : tests check_77ad534b25e0_13 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第三十条（节选）　具有历史文化价值的水利工程，应当按照其原有的功能、建筑特点和历史风貌，加强管理和保护，任何单位和个人不得侵占、损毁。
义务和禁令分句分别核对
-/
def check_5235ea733c1f_30 : Rule :=
  ⟨⟨"具有历史文化价值的水利工程，", .duty, "按照其原有的功能、建筑特点和历史风貌，加强管理和保护"⟩, ⟨"任何单位和个人", .ban, "侵占、损毁"⟩⟩
theorem rule_5235ea733c1f_30 (a b : Evidence) :
    verified check_5235ea733c1f_30.first a (review check_5235ea733c1f_30 a b).1 ∧
    verified check_5235ea733c1f_30.second b (review check_5235ea733c1f_30 a b).2 :=
  verified_pair check_5235ea733c1f_30 a b
example : tests check_5235ea733c1f_30 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二十二条（节选）　开采零星分散的矿产资源和年产量五十万吨以下用作普通建筑材料的砂、石、粘土矿产，划定矿区范围和采矿登记的申请可以一并提出，地质矿产主管部门应当一次性审批。
选项和义务分句分别核对
-/
def check_92bb65534183_22 : Rule :=
  ⟨⟨"开采零星分散的矿产资源和年产量五十万吨以下用作普通建筑材料的砂、石、粘土矿产，划定矿区范围和采矿登记的申请", .option, "一并提出"⟩, ⟨"地质矿产主管部门", .duty, "一次性审批"⟩⟩
theorem rule_92bb65534183_22 (a b : Evidence) :
    verified check_92bb65534183_22.first a (review check_92bb65534183_22 a b).1 ∧
    verified check_92bb65534183_22.second b (review check_92bb65534183_22 a b).2 :=
  verified_pair check_92bb65534183_22 a b
example : tests check_92bb65534183_22 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

end LocalLaw.Supplement
