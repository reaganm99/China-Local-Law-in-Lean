import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第十条（节选）　代表议案一般应当在市人民代表大会会议期间（以下简称会议期间）提出；符合议案基本条件、准备成熟的议案，也可以在市人民代表大会闭会期间（以下简称闭会期间）提出。
义务和选项分句分别核对
-/
def check_60e5784da9e6_10 : Rule :=
  ⟨⟨"代表议案一般", .duty, "在市人民代表大会会议期间（以下简称会议期间）提出"⟩, ⟨"符合议案基本条件、准备成熟的议案，也", .option, "在市人民代表大会闭会期间（以下简称闭会期间）提出"⟩⟩
theorem rule_60e5784da9e6_10 (a b : Evidence) :
    verified check_60e5784da9e6_10.first a (review check_60e5784da9e6_10 a b).1 ∧
    verified check_60e5784da9e6_10.second b (review check_60e5784da9e6_10 a b).2 :=
  verified_pair check_60e5784da9e6_10 a b
example : tests check_60e5784da9e6_10 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十四条（节选）　电子证照、电子证明和加盖电子印章或者使用符合《中华人民共和国电子签名法》要求的电子签名进行确认的电子材料，可以作为办理政务服务事项的依据，有关单位不得拒绝办理或者要求申请人提供实体材料。
选项和禁令分句分别核对
-/
def check_f5a18c8da102_44 : Rule :=
  ⟨⟨"电子证照、电子证明和加盖电子印章或者使用符合《中华人民共和国电子签名法》要求的电子签名进行确认的电子材料，", .option, "作为办理政务服务事项的依据"⟩, ⟨"有关单位", .ban, "拒绝办理或者要求申请人提供实体材料"⟩⟩
theorem rule_f5a18c8da102_44 (a b : Evidence) :
    verified check_f5a18c8da102_44.first a (review check_f5a18c8da102_44 a b).1 ∧
    verified check_f5a18c8da102_44.second b (review check_f5a18c8da102_44 a b).2 :=
  verified_pair check_f5a18c8da102_44 a b
example : tests check_f5a18c8da102_44 =
    [.chosen, .prohibitedSeen, .chosen, .notSeen, .unused, .prohibitedSeen, .unused, .notSeen, .outside, .prohibitedSeen,
     .unused, .outside, .pending, .prohibitedSeen, .unused, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第十条（节选）　经批准的公园规划必须严格执行，任何单位和个人不得擅自变更，确需变更的应报原批准部门批准。
义务和禁令分句分别核对
-/
def check_52d3e02b61e6_10 : Rule :=
  ⟨⟨"经批准的公园规划", .duty, "严格执行"⟩, ⟨"任何单位和个人", .ban, "擅自变更，确需变更的应报原批准部门批准"⟩⟩
theorem rule_52d3e02b61e6_10 (a b : Evidence) :
    verified check_52d3e02b61e6_10.first a (review check_52d3e02b61e6_10 a b).1 ∧
    verified check_52d3e02b61e6_10.second b (review check_52d3e02b61e6_10 a b).2 :=
  verified_pair check_52d3e02b61e6_10 a b
example : tests check_52d3e02b61e6_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《重庆市公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5c6f1b590e16
原文节选
第二十七条（节选）　辅警有权参加工会，用人单位应当依法保障辅警参加工会的合法权益。
权利和义务分句分别核对
-/
def check_bbf1aaed97cc_27 : Rule :=
  ⟨⟨"辅警", .right, "参加工会"⟩, ⟨"用人单位", .duty, "依法保障辅警参加工会的合法权益"⟩⟩
theorem rule_bbf1aaed97cc_27 (a b : Evidence) :
    verified check_bbf1aaed97cc_27.first a (review check_bbf1aaed97cc_27 a b).1 ∧
    verified check_bbf1aaed97cc_27.second b (review check_bbf1aaed97cc_27 a b).2 :=
  verified_pair check_bbf1aaed97cc_27 a b
example : tests check_bbf1aaed97cc_27 =
    [.exercised, .fulfilled, .exercised, .missing, .unexercised, .fulfilled, .unexercised, .missing, .outside, .fulfilled,
     .unexercised, .outside, .pending, .fulfilled, .unexercised, .pending] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十六条（节选）　农村必须销售食用碘盐，禁止销售非加碘盐和不合格加碘盐。
义务和禁令分句分别核对
-/
def check_d6e6436cdffa_16 : Rule :=
  ⟨⟨"农村", .duty, "销售食用碘盐"⟩, ⟨"", .ban, "销售非加碘盐和不合格加碘盐"⟩⟩
theorem rule_d6e6436cdffa_16 (a b : Evidence) :
    verified check_d6e6436cdffa_16.first a (review check_d6e6436cdffa_16 a b).1 ∧
    verified check_d6e6436cdffa_16.second b (review check_d6e6436cdffa_16 a b).2 :=
  verified_pair check_d6e6436cdffa_16 a b
example : tests check_d6e6436cdffa_16 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《重庆市台湾同胞投资促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ba2703867f11
原文节选
第十一条（节选）　台湾同胞投资企业可以公平参与政府采购，可以按照规定参与政府购买公共服务活动。
选项和选项分句分别核对
-/
def check_da46986c004a_11 : Rule :=
  ⟨⟨"台湾同胞投资企业", .option, "公平参与政府采购"⟩, ⟨"", .option, "按照规定参与政府购买公共服务活动"⟩⟩
theorem rule_da46986c004a_11 (a b : Evidence) :
    verified check_da46986c004a_11.first a (review check_da46986c004a_11 a b).1 ∧
    verified check_da46986c004a_11.second b (review check_da46986c004a_11 a b).2 :=
  verified_pair check_da46986c004a_11 a b
example : tests check_da46986c004a_11 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第十四条（节选）　（六）具有重要地理方位意义的铁路、公路、机场、桥梁、隧道、索道、轨道、立交桥、人行天桥、水库、台、站、港、场、码头等交通运输、水利、电力、通信、气象及其他设施的命名、更名，由市级有关部门批准的，批准前应当根据情况征求所在地区县（自治县）人民政府和市民政部门的意见；按照国家规定需要上报国家有关部门批准的，上报前应当报经市人民政府同意。
义务和义务分句分别核对
-/
def check_57ba35863e8a_14 : Rule :=
  ⟨⟨"（六）具有重要地理方位意义的铁路、公路、机场、桥梁、隧道、索道、轨道、立交桥、人行天桥、水库、台、站、港、场、码头等交通运输、水利、电力、通信、气象及其他设施的命名、更名，由市级有关部门批准的，批准前", .duty, "根据情况征求所在地区县（自治县）人民政府和市民政部门的意见"⟩, ⟨"按照国家规定需要上报国家有关部门批准的，上报前", .duty, "报经市人民政府同意"⟩⟩
theorem rule_57ba35863e8a_14 (a b : Evidence) :
    verified check_57ba35863e8a_14.first a (review check_57ba35863e8a_14 a b).1 ∧
    verified check_57ba35863e8a_14.second b (review check_57ba35863e8a_14 a b).2 :=
  verified_pair check_57ba35863e8a_14 a b
example : tests check_57ba35863e8a_14 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第二十六条（节选）　经依法批准的控制性详细规划不得擅自修改；确需修改的，应当按照本市有关规定执行。
禁令和义务分句分别核对
-/
def check_be7bfb6ca5d0_26 : Rule :=
  ⟨⟨"经依法批准的控制性详细规划", .ban, "擅自修改"⟩, ⟨"确需修改的，", .duty, "按照本市有关规定执行"⟩⟩
theorem rule_be7bfb6ca5d0_26 (a b : Evidence) :
    verified check_be7bfb6ca5d0_26.first a (review check_be7bfb6ca5d0_26 a b).1 ∧
    verified check_be7bfb6ca5d0_26.second b (review check_be7bfb6ca5d0_26 a b).2 :=
  verified_pair check_be7bfb6ca5d0_26 a b
example : tests check_be7bfb6ca5d0_26 =
    [.prohibitedSeen, .fulfilled, .prohibitedSeen, .missing, .notSeen, .fulfilled, .notSeen, .missing, .outside, .fulfilled,
     .notSeen, .outside, .pending, .fulfilled, .notSeen, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第七十一条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益。
义务和禁令分句分别核对
-/
def check_a75e051f3c19_71 : Rule :=
  ⟨⟨"代表", .duty, "正确处理从事个人职业活动与执行代表职务的关系"⟩, ⟨"", .ban, "利用执行代表职务干预具体执法、司法案件，插手招标投标等经济活动或者变相从事商业活动牟取个人利益"⟩⟩
theorem rule_a75e051f3c19_71 (a b : Evidence) :
    verified check_a75e051f3c19_71.first a (review check_a75e051f3c19_71 a b).1 ∧
    verified check_a75e051f3c19_71.second b (review check_a75e051f3c19_71 a b).2 :=
  verified_pair check_a75e051f3c19_71 a b
example : tests check_a75e051f3c19_71 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第七十二条（节选）　对人民政府相关监督议题报告的审议意见，应当由政府市长、区县（自治县）长办公会议或者政府常务会议研究处理；对监察委员会、人民法院、人民检察院相关监督议题报告的审议意见，应当由监察委员会委务会议、审判委员会会议或者院长办公会、检察委员会会议或者检察长办公会研究处理。
义务和义务分句分别核对
-/
def check_5da8a2c44507_72 : Rule :=
  ⟨⟨"对人民政府相关监督议题报告的审议意见，", .duty, "由政府市长、区县（自治县）长办公会议或者政府常务会议研究处理"⟩, ⟨"对监察委员会、人民法院、人民检察院相关监督议题报告的审议意见，", .duty, "由监察委员会委务会议、审判委员会会议或者院长办公会、检察委员会会议或者检察长办公会研究处理"⟩⟩
theorem rule_5da8a2c44507_72 (a b : Evidence) :
    verified check_5da8a2c44507_72.first a (review check_5da8a2c44507_72 a b).1 ∧
    verified check_5da8a2c44507_72.second b (review check_5da8a2c44507_72 a b).2 :=
  verified_pair check_5da8a2c44507_72 a b
example : tests check_5da8a2c44507_72 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4c26a20384
原文节选
第二十五条（节选）　依法应当编制水土保持方案的生产建设项目中的水土保持设施，应当与主体工程同时设计、同时施工、同时投产使用。
义务和义务分句分别核对
-/
def check_8216a44c56b8_25 : Rule :=
  ⟨⟨"依法", .duty, "编制水土保持方案的生产建设项目中的水土保持设施"⟩, ⟨"", .duty, "与主体工程同时设计、同时施工、同时投产使用"⟩⟩
theorem rule_8216a44c56b8_25 (a b : Evidence) :
    verified check_8216a44c56b8_25.first a (review check_8216a44c56b8_25 a b).1 ∧
    verified check_8216a44c56b8_25.second b (review check_8216a44c56b8_25 a b).2 :=
  verified_pair check_8216a44c56b8_25 a b
example : tests check_8216a44c56b8_25 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第九条（节选）　申请举行集会、游行、示威要求解决具体问题的，主管机关可以通知有关机关或者单位同申请集会、游行、示威的负责人协商解决，并可以将申请举行的时间推迟五日。
选项和选项分句分别核对
-/
def check_bdcd4dad9c90_9 : Rule :=
  ⟨⟨"申请举行集会、游行、示威要求解决具体问题的，主管机关", .option, "通知有关机关或者单位同申请集会、游行、示威的负责人协商解决"⟩, ⟨"并", .option, "将申请举行的时间推迟五日"⟩⟩
theorem rule_bdcd4dad9c90_9 (a b : Evidence) :
    verified check_bdcd4dad9c90_9.first a (review check_bdcd4dad9c90_9 a b).1 ∧
    verified check_bdcd4dad9c90_9.second b (review check_bdcd4dad9c90_9 a b).2 :=
  verified_pair check_bdcd4dad9c90_9 a b
example : tests check_bdcd4dad9c90_9 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十三条（节选）　移民资金必须专项用于移民项目和移民工作，任何单位和个人不得挤占、截留和挪用移民资金。
义务和禁令分句分别核对
-/
def check_540e00300e52_43 : Rule :=
  ⟨⟨"移民资金", .duty, "专项用于移民项目和移民工作"⟩, ⟨"任何单位和个人", .ban, "挤占、截留和挪用移民资金"⟩⟩
theorem rule_540e00300e52_43 (a b : Evidence) :
    verified check_540e00300e52_43.first a (review check_540e00300e52_43 a b).1 ∧
    verified check_540e00300e52_43.second b (review check_540e00300e52_43 a b).2 :=
  verified_pair check_540e00300e52_43 a b
example : tests check_540e00300e52_43 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《重庆市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0752d89a38fe
原文节选
第二十五条（节选）　居民委员会选举，可以一次性投票选举主任、副主任和委员；也可以分次投票先选主任，再选副主任，最后选委员。
选项和选项分句分别核对
-/
def check_5dc78122069b_25 : Rule :=
  ⟨⟨"居民委员会选举，", .option, "一次性投票选举主任、副主任和委员"⟩, ⟨"也", .option, "分次投票先选主任，再选副主任，最后选委员"⟩⟩
theorem rule_5dc78122069b_25 (a b : Evidence) :
    verified check_5dc78122069b_25.first a (review check_5dc78122069b_25 a b).1 ∧
    verified check_5dc78122069b_25.second b (review check_5dc78122069b_25 a b).2 :=
  verified_pair check_5dc78122069b_25 a b
example : tests check_5dc78122069b_25 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第二十九条（节选）　户外广告应当保持安全完好，无破损、污迹和严重褪色；霓虹灯、电子显示屏（牌）、灯箱等形式的户外广告应当保持显示完好。
义务和义务分句分别核对
-/
def check_2d3be3925d68_29 : Rule :=
  ⟨⟨"户外广告", .duty, "保持安全完好，无破损、污迹和严重褪色"⟩, ⟨"霓虹灯、电子显示屏（牌）、灯箱等形式的户外广告", .duty, "保持显示完好"⟩⟩
theorem rule_2d3be3925d68_29 (a b : Evidence) :
    verified check_2d3be3925d68_29.first a (review check_2d3be3925d68_29 a b).1 ∧
    verified check_2d3be3925d68_29.second b (review check_2d3be3925d68_29 a b).2 :=
  verified_pair check_2d3be3925d68_29 a b
example : tests check_2d3be3925d68_29 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第五十四条（节选）　废品收购、堆放场所应当对废品围挡、遮盖，不得在居民社区、公共场所堆放、晾晒、焚烧废品，污染周围环境。
义务和禁令分句分别核对
-/
def check_2d3be3925d68_54 : Rule :=
  ⟨⟨"废品收购、堆放场所", .duty, "对废品围挡、遮盖"⟩, ⟨"", .ban, "在居民社区、公共场所堆放、晾晒、焚烧废品，污染周围环境"⟩⟩
theorem rule_2d3be3925d68_54 (a b : Evidence) :
    verified check_2d3be3925d68_54.first a (review check_2d3be3925d68_54 a b).1 ∧
    verified check_2d3be3925d68_54.second b (review check_2d3be3925d68_54 a b).2 :=
  verified_pair check_2d3be3925d68_54 a b
example : tests check_2d3be3925d68_54 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第十条（节选）　国有资金占控股或者主导地位的依法必须进行招标的项目，应当公开招标。
义务和义务分句分别核对
-/
def check_52e643524797_10 : Rule :=
  ⟨⟨"国有资金占控股或者主导地位的依法", .duty, "进行招标的项目"⟩, ⟨"", .duty, "公开招标"⟩⟩
theorem rule_52e643524797_10 (a b : Evidence) :
    verified check_52e643524797_10.first a (review check_52e643524797_10 a b).1 ∧
    verified check_52e643524797_10.second b (review check_52e643524797_10 a b).2 :=
  verified_pair check_52e643524797_10 a b
example : tests check_52e643524797_10 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五十七条（节选）　依法必须进行招标的项目，招标人应当在招标公告发布媒介上，公示中标候选人及其投标报价、拟任项目负责人、响应招标文件的资格能力条件、投标人撤销投标文件或者部分投标被否决导致有效投标人不足三个的竞争性论证结果等内容。
义务和义务分句分别核对
-/
def check_52e643524797_57 : Rule :=
  ⟨⟨"依法", .duty, "进行招标的项目"⟩, ⟨"招标人", .duty, "在招标公告发布媒介上，公示中标候选人及其投标报价、拟任项目负责人、响应招标文件的资格能力条件、投标人撤销投标文件或者部分投标被否决导致有效投标人不足三个的竞争性论证结果等内容"⟩⟩
theorem rule_52e643524797_57 (a b : Evidence) :
    verified check_52e643524797_57.first a (review check_52e643524797_57 a b).1 ∧
    verified check_52e643524797_57.second b (review check_52e643524797_57 a b).2 :=
  verified_pair check_52e643524797_57 a b
example : tests check_52e643524797_57 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第二十八条（节选）　学校的文化、体育设施应当在教学时间和课余时间免费向本校未成年学生开放；寒暑假、公休日、节假日期间，学校的文化体育场所、互联网上网设施应当向本校未成年学生免费开放，相关费用由财政适当补助。
义务和义务分句分别核对
-/
def check_3319b6f498f7_28 : Rule :=
  ⟨⟨"学校的文化、体育设施", .duty, "在教学时间和课余时间免费向本校未成年学生开放"⟩, ⟨"寒暑假、公休日、节假日期间，学校的文化体育场所、互联网上网设施", .duty, "向本校未成年学生免费开放，相关费用由财政适当补助"⟩⟩
theorem rule_3319b6f498f7_28 (a b : Evidence) :
    verified check_3319b6f498f7_28.first a (review check_3319b6f498f7_28 a b).1 ∧
    verified check_3319b6f498f7_28.second b (review check_3319b6f498f7_28 a b).2 :=
  verified_pair check_3319b6f498f7_28 a b
example : tests check_3319b6f498f7_28 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第二十九条（节选）　房屋所有人或者使用人应当保证房屋的使用安全，禁止危及公共安全的房屋使用行为。
义务和禁令分句分别核对
-/
def check_1130839cb8ba_29 : Rule :=
  ⟨⟨"房屋所有人或者使用人", .duty, "保证房屋的使用安全"⟩, ⟨"", .ban, "危及公共安全的房屋使用行为"⟩⟩
theorem rule_1130839cb8ba_29 (a b : Evidence) :
    verified check_1130839cb8ba_29.first a (review check_1130839cb8ba_29 a b).1 ∧
    verified check_1130839cb8ba_29.second b (review check_1130839cb8ba_29 a b).2 :=
  verified_pair check_1130839cb8ba_29 a b
example : tests check_1130839cb8ba_29 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《重庆市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d53a870061d
原文节选
第四条（节选）　各级人民政府和社会组织应加强吸烟有害健康的宣传教育，禁止或者限制在公共交通工具上和公共场所内吸烟，禁止中小学生吸烟。
禁令和禁令分句分别核对
-/
def check_a833291cc530_4 : Rule :=
  ⟨⟨"各级人民政府和社会组织应加强吸烟有害健康的宣传教育，", .ban, "或者限制在公共交通工具上和公共场所内吸烟"⟩, ⟨"", .ban, "中小学生吸烟"⟩⟩
theorem rule_a833291cc530_4 (a b : Evidence) :
    verified check_a833291cc530_4.first a (review check_a833291cc530_4 a b).1 ∧
    verified check_a833291cc530_4.second b (review check_a833291cc530_4 a b).2 :=
  verified_pair check_a833291cc530_4 a b
example : tests check_a833291cc530_4 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第十四条（节选）　生态环境保护规划、生态环境功能区划的调整和修改，应当按照原制定程序进行，任何单位和个人不得擅自变更。
义务和禁令分句分别核对
-/
def check_35b3ceb95a12_14 : Rule :=
  ⟨⟨"生态环境保护规划、生态环境功能区划的调整和修改，", .duty, "按照原制定程序进行"⟩, ⟨"任何单位和个人", .ban, "擅自变更"⟩⟩
theorem rule_35b3ceb95a12_14 (a b : Evidence) :
    verified check_35b3ceb95a12_14.first a (review check_35b3ceb95a12_14 a b).1 ∧
    verified check_35b3ceb95a12_14.second b (review check_35b3ceb95a12_14 a b).2 :=
  verified_pair check_35b3ceb95a12_14 a b
example : tests check_35b3ceb95a12_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第九条（节选）　船舶应当将船舶垃圾、生活污水、含油污水、残油、废油等船舶水污染物按照国家和本市有关规定收集、储存，并交由港口、码头、装卸站、水上服务区或者其他水污染物接收单位依法处理，禁止向水体排放。
义务和禁令分句分别核对
-/
def check_f2ca92bce3e8_9 : Rule :=
  ⟨⟨"船舶", .duty, "将船舶垃圾、生活污水、含油污水、残油、废油等船舶水污染物按照国家和本市有关规定收集、储存，并交由港口、码头、装卸站、水上服务区或者其他水污染物接收单位依法处理"⟩, ⟨"", .ban, "向水体排放"⟩⟩
theorem rule_f2ca92bce3e8_9 (a b : Evidence) :
    verified check_f2ca92bce3e8_9.first a (review check_f2ca92bce3e8_9 a b).1 ∧
    verified check_f2ca92bce3e8_9.second b (review check_f2ca92bce3e8_9 a b).2 :=
  verified_pair check_f2ca92bce3e8_9 a b
example : tests check_f2ca92bce3e8_9 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第三十五条（节选）　被检查单位和个人有提供样机或者规定数量的定量包装商品的义务，不得拒绝、阻碍检查，不得擅自启封、转移、隐匿、销毁、销售被封存的计量器具和相关物品。
禁令和禁令分句分别核对
-/
def check_450c84cac489_35 : Rule :=
  ⟨⟨"被检查单位和个人有提供样机或者规定数量的定量包装商品的义务，", .ban, "拒绝、阻碍检查"⟩, ⟨"", .ban, "擅自启封、转移、隐匿、销毁、销售被封存的计量器具和相关物品"⟩⟩
theorem rule_450c84cac489_35 (a b : Evidence) :
    verified check_450c84cac489_35.first a (review check_450c84cac489_35 a b).1 ∧
    verified check_450c84cac489_35.second b (review check_450c84cac489_35 a b).2 :=
  verified_pair check_450c84cac489_35 a b
example : tests check_450c84cac489_35 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第六十五条（节选）　交通运输综合行政执法机构应当严格按照职责权限和程序，对道路运输和道路运输相关业务经营者、驾驶员的运输经营行为、运输车辆技术状况等情况进行监督检查；应当重点在道路运输以及相关业务经营场所、道路、客货集散地、公路收费站区、高速公路服务区进行监督检查。
义务和义务分句分别核对
-/
def check_054a00526d21_65 : Rule :=
  ⟨⟨"交通运输综合行政执法机构", .duty, "严格按照职责权限和程序，对道路运输和道路运输相关业务经营者、驾驶员的运输经营行为、运输车辆技术状况等情况进行监督检查"⟩, ⟨"", .duty, "重点在道路运输以及相关业务经营场所、道路、客货集散地、公路收费站区、高速公路服务区进行监督检查"⟩⟩
theorem rule_054a00526d21_65 (a b : Evidence) :
    verified check_054a00526d21_65.first a (review check_054a00526d21_65 a b).1 ∧
    verified check_054a00526d21_65.second b (review check_054a00526d21_65 a b).2 :=
  verified_pair check_054a00526d21_65 a b
example : tests check_054a00526d21_65 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第二十一条（节选）　按照地名标志国家标准设置大门地名标志牌应当附注邮政编码；大门地名标志牌上未附注邮政编码的应当由设置部门及时更换。
义务和义务分句分别核对
-/
def check_579a902cfc87_21 : Rule :=
  ⟨⟨"按照地名标志国家标准设置大门地名标志牌", .duty, "附注邮政编码"⟩, ⟨"大门地名标志牌上未附注邮政编码的", .duty, "由设置部门及时更换"⟩⟩
theorem rule_579a902cfc87_21 (a b : Evidence) :
    verified check_579a902cfc87_21.first a (review check_579a902cfc87_21 a b).1 ∧
    verified check_579a902cfc87_21.second b (review check_579a902cfc87_21 a b).2 :=
  verified_pair check_579a902cfc87_21 a b
example : tests check_579a902cfc87_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
