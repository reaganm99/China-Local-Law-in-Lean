import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《济南市12345市民服务热线条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601655628488f04ea
原文节选
第二十九条（节选）　对涉及多个承办单位的热线事项，市热线工作机构应当召集有关方面进行协调解决，确定一个主办单位办理，其他承办单位应当予以配合。
义务和义务分句分别核对
-/
def check_55188a4fd589_29 : Rule :=
  ⟨⟨"对涉及多个承办单位的热线事项，市热线工作机构", .duty, "召集有关方面进行协调解决，确定一个主办单位办理"⟩, ⟨"其他承办单位", .duty, "予以配合"⟩⟩
theorem rule_55188a4fd589_29 (a b : Evidence) :
    verified check_55188a4fd589_29.first a (review check_55188a4fd589_29 a b).1 ∧
    verified check_55188a4fd589_29.second b (review check_55188a4fd589_29 a b).2 :=
  verified_pair check_55188a4fd589_29 a b
example : tests check_55188a4fd589_29 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《济南市停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df937b4303588
原文节选
第三十五条（节选）　政府投资建设或者依托公共资源设置的公共停车场、施划的道路停车泊位，应当通过招标、拍卖、政府购买服务等方式公开选择经营者或者管理者，所得有偿使用收入为政府非税收入，应当及时足额缴入国库，纳入财政预算管理。
义务和义务分句分别核对
-/
def check_097c51d32d21_35 : Rule :=
  ⟨⟨"政府投资建设或者依托公共资源设置的公共停车场、施划的道路停车泊位，", .duty, "通过招标、拍卖、政府购买服务等方式公开选择经营者或者管理者，所得有偿使用收入为政府非税收入"⟩, ⟨"", .duty, "及时足额缴入国库，纳入财政预算管理"⟩⟩
theorem rule_097c51d32d21_35 (a b : Evidence) :
    verified check_097c51d32d21_35.first a (review check_097c51d32d21_35 a b).1 ∧
    verified check_097c51d32d21_35.second b (review check_097c51d32d21_35 a b).2 :=
  verified_pair check_097c51d32d21_35 a b
example : tests check_097c51d32d21_35 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第四十六条（节选）　城市绿地环境应当整洁美观、无垃圾杂物，严禁露天焚烧枯枝落叶。
义务和禁令分句分别核对
-/
def check_62465ef20e47_46 : Rule :=
  ⟨⟨"城市绿地环境", .duty, "整洁美观、无垃圾杂物"⟩, ⟨"", .ban, "露天焚烧枯枝落叶"⟩⟩
theorem rule_62465ef20e47_46 (a b : Evidence) :
    verified check_62465ef20e47_46.first a (review check_62465ef20e47_46 a b).1 ∧
    verified check_62465ef20e47_46.second b (review check_62465ef20e47_46 a b).2 :=
  verified_pair check_62465ef20e47_46 a b
example : tests check_62465ef20e47_46 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《济南市城市建设档案管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b143109ea
原文节选
第十三条（节选）　向城建档案管理机构移交、捐赠、寄存档案的单位和个人，对其档案享有优先利用权，并可以对其档案中不宜向社会开放的部分提出限制利用的意见，城建档案管理机构应当维护其合法权益。
选项和义务分句分别核对
-/
def check_5c7b1c73ca37_13 : Rule :=
  ⟨⟨"向城建档案管理机构移交、捐赠、寄存档案的单位和个人，对其档案享有优先利用权，并", .option, "对其档案中不宜向社会开放的部分提出限制利用的意见"⟩, ⟨"城建档案管理机构", .duty, "维护其合法权益"⟩⟩
theorem rule_5c7b1c73ca37_13 (a b : Evidence) :
    verified check_5c7b1c73ca37_13.first a (review check_5c7b1c73ca37_13 a b).1 ∧
    verified check_5c7b1c73ca37_13.second b (review check_5c7b1c73ca37_13 a b).2 :=
  verified_pair check_5c7b1c73ca37_13 a b
example : tests check_5c7b1c73ca37_13 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《济南市妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6bab425de
原文节选
第三十条（节选）　妇女的合法权益受到侵害时，当事人有权向妇女组织投诉或者要求有关部门依法处理，也可以依法申请仲裁或者提起诉讼。
权利和选项分句分别核对
-/
def check_579dbfe4c4c3_30 : Rule :=
  ⟨⟨"妇女的合法权益受到侵害时，当事人", .right, "向妇女组织投诉或者要求有关部门依法处理"⟩, ⟨"也", .option, "依法申请仲裁或者提起诉讼"⟩⟩
theorem rule_579dbfe4c4c3_30 (a b : Evidence) :
    verified check_579dbfe4c4c3_30.first a (review check_579dbfe4c4c3_30 a b).1 ∧
    verified check_579dbfe4c4c3_30.second b (review check_579dbfe4c4c3_30 a b).2 :=
  verified_pair check_579dbfe4c4c3_30 a b
example : tests check_579dbfe4c4c3_30 =
    [.exercised, .chosen, .exercised, .unused, .unexercised, .chosen, .unexercised, .unused, .outside, .chosen,
     .unexercised, .outside, .pending, .chosen, .unexercised, .pending] := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第十四条（节选）　单位和个人应当按照国家规定，禁止或者限制生产、销售和使用不可降解一次性塑料制品。
义务和禁令分句分别核对
-/
def check_5792722dfe78_14 : Rule :=
  ⟨⟨"单位和个人", .duty, "按照国家规定"⟩, ⟨"", .ban, "或者限制生产、销售和使用不可降解一次性塑料制品"⟩⟩
theorem rule_5792722dfe78_14 (a b : Evidence) :
    verified check_5792722dfe78_14.first a (review check_5792722dfe78_14 a b).1 ∧
    verified check_5792722dfe78_14.second b (review check_5792722dfe78_14 a b).2 :=
  verified_pair check_5792722dfe78_14 a b
example : tests check_5792722dfe78_14 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《济南市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e65c70257e
原文节选
第二十一条（节选）　依法必须进行地震安全性评价的建设工程，建设单位应当将地震安全性评价业务委托给具有相应资质的地震安全性评价单位。
义务和义务分句分别核对
-/
def check_6130f85cc416_21 : Rule :=
  ⟨⟨"依法", .duty, "进行地震安全性评价的建设工程"⟩, ⟨"建设单位", .duty, "将地震安全性评价业务委托给具有相应资质的地震安全性评价单位"⟩⟩
theorem rule_6130f85cc416_21 (a b : Evidence) :
    verified check_6130f85cc416_21.first a (review check_6130f85cc416_21 a b).1 ∧
    verified check_6130f85cc416_21.second b (review check_6130f85cc416_21 a b).2 :=
  verified_pair check_6130f85cc416_21 a b
example : tests check_6130f85cc416_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第四十二条（节选）　孵化器应当按照约定，为孵化企业提供各种服务，并可以对所孵化企业占有适当比例的风险股或者享有一定比例的优先投资权及其转让权。
义务和选项分句分别核对
-/
def check_83f3af86cb9d_42 : Rule :=
  ⟨⟨"孵化器", .duty, "按照约定，为孵化企业提供各种服务"⟩, ⟨"并", .option, "对所孵化企业占有适当比例的风险股或者享有一定比例的优先投资权及其转让权"⟩⟩
theorem rule_83f3af86cb9d_42 (a b : Evidence) :
    verified check_83f3af86cb9d_42.first a (review check_83f3af86cb9d_42 a b).1 ∧
    verified check_83f3af86cb9d_42.second b (review check_83f3af86cb9d_42 a b).2 :=
  verified_pair check_83f3af86cb9d_42 a b
example : tests check_83f3af86cb9d_42 =
    [.fulfilled, .chosen, .fulfilled, .unused, .missing, .chosen, .missing, .unused, .outside, .chosen,
     .missing, .outside, .pending, .chosen, .missing, .pending] := by rfl

end LocalLaw.Supplement
