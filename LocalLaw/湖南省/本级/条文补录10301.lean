import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十一条（节选）　对台湾同胞投资企业收费的项目和标准，应当与本省其他同类企业相同，任何单位不得向台湾同胞投资企业另立收费项目或者提高收费标准。
义务和禁令分句分别核对
-/
def check_48b801e6f720_21 : Rule :=
  ⟨⟨"对台湾同胞投资企业收费的项目和标准，", .duty, "与本省其他同类企业相同"⟩, ⟨"任何单位", .ban, "向台湾同胞投资企业另立收费项目或者提高收费标准"⟩⟩
theorem rule_48b801e6f720_21 (a b : Evidence) :
    verified check_48b801e6f720_21.first a (review check_48b801e6f720_21 a b).1 ∧
    verified check_48b801e6f720_21.second b (review check_48b801e6f720_21 a b).2 :=
  verified_pair check_48b801e6f720_21 a b
example : tests check_48b801e6f720_21 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第二十二条（节选）　居民委员会办理本居住地区公益事业所需的经费，经居民会议讨论决定，本着自愿原则，可以向居民筹集；经居民委员会辖区内受益单位同意，也可以向受益单位筹集。
选项和选项分句分别核对
-/
def check_6751b24836d2_22 : Rule :=
  ⟨⟨"居民委员会办理本居住地区公益事业所需的经费，经居民会议讨论决定，本着自愿原则，", .option, "向居民筹集"⟩, ⟨"经居民委员会辖区内受益单位同意，也", .option, "向受益单位筹集"⟩⟩
theorem rule_6751b24836d2_22 (a b : Evidence) :
    verified check_6751b24836d2_22.first a (review check_6751b24836d2_22 a b).1 ∧
    verified check_6751b24836d2_22.second b (review check_6751b24836d2_22 a b).2 :=
  verified_pair check_6751b24836d2_22 a b
example : tests check_6751b24836d2_22 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《湖南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875ee6c33d0
原文节选
第三条（节选）　村民会议向村民代表会议授权，可以通过召开村民会议或者村民书面表决形式进行，也可以在村民会议通过的村民自治章程中明确。
选项和选项分句分别核对
-/
def check_6e5d76538edc_3 : Rule :=
  ⟨⟨"村民会议向村民代表会议授权，", .option, "通过召开村民会议或者村民书面表决形式进行"⟩, ⟨"也", .option, "在村民会议通过的村民自治章程中明确"⟩⟩
theorem rule_6e5d76538edc_3 (a b : Evidence) :
    verified check_6e5d76538edc_3.first a (review check_6e5d76538edc_3 a b).1 ∧
    verified check_6e5d76538edc_3.second b (review check_6e5d76538edc_3 a b).2 :=
  verified_pair check_6e5d76538edc_3 a b
example : tests check_6e5d76538edc_3 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十五条（节选）　项目法人可以委托监理单位承担建设工程全部阶段的监理，也可以委托监理单位承担建设工程部分阶段或者某个阶段的某项内容的监理。
选项和选项分句分别核对
-/
def check_abcd02e455d4_15 : Rule :=
  ⟨⟨"项目法人", .option, "委托监理单位承担建设工程全部阶段的监理"⟩, ⟨"也", .option, "委托监理单位承担建设工程部分阶段或者某个阶段的某项内容的监理"⟩⟩
theorem rule_abcd02e455d4_15 (a b : Evidence) :
    verified check_abcd02e455d4_15.first a (review check_abcd02e455d4_15 a b).1 ∧
    verified check_abcd02e455d4_15.second b (review check_abcd02e455d4_15 a b).2 :=
  verified_pair check_abcd02e455d4_15 a b
example : tests check_abcd02e455d4_15 =
    [.chosen, .chosen, .chosen, .unused, .unused, .chosen, .unused, .unused, .outside, .chosen,
     .unused, .outside, .pending, .chosen, .unused, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第十三条（节选）　建设工程选址，应当尽可能避开不可移动文物；因特殊情况不能避开的，对文物保护单位应当尽可能实施原址保护。
义务和义务分句分别核对
-/
def check_62f449e0197c_13 : Rule :=
  ⟨⟨"建设工程选址，", .duty, "尽可能避开不可移动文物"⟩, ⟨"因特殊情况不能避开的，对文物保护单位", .duty, "尽可能实施原址保护"⟩⟩
theorem rule_62f449e0197c_13 (a b : Evidence) :
    verified check_62f449e0197c_13.first a (review check_62f449e0197c_13 a b).1 ∧
    verified check_62f449e0197c_13.second b (review check_62f449e0197c_13 a b).2 :=
  verified_pair check_62f449e0197c_13 a b
example : tests check_62f449e0197c_13 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二十二条（节选）　禁止伪造、涂改河道采砂许可证，禁止买卖、出租、出借或者以其他方式转让河道采砂许可证。
禁令和禁令分句分别核对
-/
def check_21f949f58c39_22 : Rule :=
  ⟨⟨"", .ban, "伪造、涂改河道采砂许可证"⟩, ⟨"", .ban, "买卖、出租、出借或者以其他方式转让河道采砂许可证"⟩⟩
theorem rule_21f949f58c39_22 (a b : Evidence) :
    verified check_21f949f58c39_22.first a (review check_21f949f58c39_22 a b).1 ∧
    verified check_21f949f58c39_22.second b (review check_21f949f58c39_22 a b).2 :=
  verified_pair check_21f949f58c39_22 a b
example : tests check_21f949f58c39_22 =
    [.prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .notSeen, .notSeen, .prohibitedSeen, .notSeen, .notSeen, .outside, .prohibitedSeen,
     .notSeen, .outside, .pending, .prohibitedSeen, .notSeen, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第十条（节选）　消费者在购买商品或者接受服务时，有权进行比较、鉴别和挑选，有权拒绝经营者搭售商品或者服务。
权利和权利分句分别核对
-/
def check_9719d3949c56_10 : Rule :=
  ⟨⟨"消费者在购买商品或者接受服务时，", .right, "进行比较、鉴别和挑选"⟩, ⟨"", .right, "拒绝经营者搭售商品或者服务"⟩⟩
theorem rule_9719d3949c56_10 (a b : Evidence) :
    verified check_9719d3949c56_10.first a (review check_9719d3949c56_10 a b).1 ∧
    verified check_9719d3949c56_10.second b (review check_9719d3949c56_10 a b).2 :=
  verified_pair check_9719d3949c56_10 a b
example : tests check_9719d3949c56_10 =
    [.exercised, .exercised, .exercised, .unexercised, .unexercised, .exercised, .unexercised, .unexercised, .outside, .exercised,
     .unexercised, .outside, .pending, .exercised, .unexercised, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十五条（节选）　对取用水总量已达到或者超过控制指标的地区，县级以上人民政府水行政主管部门应当暂停审批建设项目新增取水；对取用水总量接近控制指标的地区，县级以上人民政府水行政主管部门应当限制审批建设项目新增取水。
义务和义务分句分别核对
-/
def check_e44140fc931c_15 : Rule :=
  ⟨⟨"对取用水总量已达到或者超过控制指标的地区，县级以上人民政府水行政主管部门", .duty, "暂停审批建设项目新增取水"⟩, ⟨"对取用水总量接近控制指标的地区，县级以上人民政府水行政主管部门", .duty, "限制审批建设项目新增取水"⟩⟩
theorem rule_e44140fc931c_15 (a b : Evidence) :
    verified check_e44140fc931c_15.first a (review check_e44140fc931c_15 a b).1 ∧
    verified check_e44140fc931c_15.second b (review check_e44140fc931c_15 a b).2 :=
  verified_pair check_e44140fc931c_15 a b
example : tests check_e44140fc931c_15 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第十七条（节选）　湘江流域依法应当安装取水计量设施的取水单位和个人，应当保证计量设施的正常运行。
义务和义务分句分别核对
-/
def check_e44140fc931c_17 : Rule :=
  ⟨⟨"湘江流域依法", .duty, "安装取水计量设施的取水单位和个人"⟩, ⟨"", .duty, "保证计量设施的正常运行"⟩⟩
theorem rule_e44140fc931c_17 (a b : Evidence) :
    verified check_e44140fc931c_17.first a (review check_e44140fc931c_17 a b).1 ∧
    verified check_e44140fc931c_17.second b (review check_e44140fc931c_17 a b).2 :=
  verified_pair check_e44140fc931c_17 a b
example : tests check_e44140fc931c_17 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第六条（节选）　城市新区开发、旧区改造工程，新建、扩建、改建道路、桥梁等市政工程和住宅工程，按照燃气专业规划必须建设的管道燃气设施，应当与主体工程同时设计、同时施工、同时竣工验收。
义务和义务分句分别核对
-/
def check_f34796336f02_6 : Rule :=
  ⟨⟨"城市新区开发、旧区改造工程，新建、扩建、改建道路、桥梁等市政工程和住宅工程，按照燃气专业规划", .duty, "建设的管道燃气设施"⟩, ⟨"", .duty, "与主体工程同时设计、同时施工、同时竣工验收"⟩⟩
theorem rule_f34796336f02_6 (a b : Evidence) :
    verified check_f34796336f02_6.first a (review check_f34796336f02_6 a b).1 ∧
    verified check_f34796336f02_6.second b (review check_f34796336f02_6 a b).2 :=
  verified_pair check_f34796336f02_6 a b
example : tests check_f34796336f02_6 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第四条（节选）　开展科普工作应当坚持科学态度，反对封建迷信，不得将尚无科学定论、违背科学原则和科学精神的主张或者观点，作为科普知识传播和推广。
义务和禁令分句分别核对
-/
def check_b78ca03ad620_4 : Rule :=
  ⟨⟨"开展科普工作", .duty, "坚持科学态度，反对封建迷信"⟩, ⟨"", .ban, "将尚无科学定论、违背科学原则和科学精神的主张或者观点，作为科普知识传播和推广"⟩⟩
theorem rule_b78ca03ad620_4 (a b : Evidence) :
    verified check_b78ca03ad620_4.first a (review check_b78ca03ad620_4 a b).1 ∧
    verified check_b78ca03ad620_4.second b (review check_b78ca03ad620_4 a b).2 :=
  verified_pair check_b78ca03ad620_4 a b
example : tests check_b78ca03ad620_4 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十条（节选）　因见义勇为伤亡造成家庭生活困难的，见义勇为人员户籍所在地县级人民政府应当将其纳入社会救助体系，落实相关待遇，基层组织和所在单位应当给予扶助。
义务和义务分句分别核对
-/
def check_8e02ce192b2c_20 : Rule :=
  ⟨⟨"因见义勇为伤亡造成家庭生活困难的，见义勇为人员户籍所在地县级人民政府", .duty, "将其纳入社会救助体系，落实相关待遇"⟩, ⟨"基层组织和所在单位", .duty, "给予扶助"⟩⟩
theorem rule_8e02ce192b2c_20 (a b : Evidence) :
    verified check_8e02ce192b2c_20.first a (review check_8e02ce192b2c_20 a b).1 ∧
    verified check_8e02ce192b2c_20.second b (review check_8e02ce192b2c_20 a b).2 :=
  verified_pair check_8e02ce192b2c_20 a b
example : tests check_8e02ce192b2c_20 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第二十八条（节选）　高新区应当主要发展高新技术产业，并可以根据高新技术产业发展需要，发展配套产业，促进产业集群的形成。
义务和选项分句分别核对
-/
def check_416b856e0530_28 : Rule :=
  ⟨⟨"高新区", .duty, "主要发展高新技术产业"⟩, ⟨"并", .option, "根据高新技术产业发展需要，发展配套产业，促进产业集群的形成"⟩⟩
theorem rule_416b856e0530_28 (a b : Evidence) :
    verified check_416b856e0530_28.first a (review check_416b856e0530_28 a b).1 ∧
    verified check_416b856e0530_28.second b (review check_416b856e0530_28 a b).2 :=
  verified_pair check_416b856e0530_28 a b
example : tests check_416b856e0530_28 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
