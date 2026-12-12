import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第二十四条（节选）　为扶持生活困难的归侨、侨眷，以及安置归侨、侨眷及其子女就业而兴办的侨属企业，持省或市人民政府负责侨务工作的机构出具的证明，有关部门应当按照有关规定给予照顾。
明示办理依据核对
-/
def check_81124c499603_24 : Rule :=
  ⟨"为扶持生活困难的归侨、侨眷，以及安置归侨、侨眷及其子女就业而兴办的侨属企业，持省或市人民政府负责侨务工作的机构出具的证明，有关部门应当", false, "按照有关规定", "给予照顾", .rules, false⟩
theorem rule_81124c499603_24 (e : Evidence) :
    review check_81124c499603_24 e = .met ↔ observed check_81124c499603_24 e :=
  met_iff check_81124c499603_24 e
example : tests check_81124c499603_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第三十四条（节选）　企业应当按照有关规定足额提取并合理使用职工教育经费，
明示办理依据核对
-/
def check_baf4a6cf44c1_34 : Rule :=
  ⟨"企业应当", false, "按照有关规定", "足额提取并合理使用职工教育经费", .rules, false⟩
theorem rule_baf4a6cf44c1_34 (e : Evidence) :
    review check_baf4a6cf44c1_34 e = .met ↔ observed check_baf4a6cf44c1_34 e :=
  met_iff check_baf4a6cf44c1_34 e
example : tests check_baf4a6cf44c1_34 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第十二条（节选）　流动人口从事经营活动，必须按有关规定到暂住地工商部门申领营业执照。
明示办理依据核对
-/
def check_b3c01b660b25_12 : Rule :=
  ⟨"流动人口从事经营活动，必须", false, "按有关规定", "到暂住地工商部门申领营业执照", .rules, false⟩
theorem rule_b3c01b660b25_12 (e : Evidence) :
    review check_b3c01b660b25_12 e = .met ↔ observed check_b3c01b660b25_12 e :=
  met_iff check_b3c01b660b25_12 e
example : tests check_b3c01b660b25_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第十三条（节选）　流动人口中适龄儿童，必须按规定接受预防接种。
明示办理依据核对
-/
def check_b3c01b660b25_13 : Rule :=
  ⟨"流动人口中适龄儿童，必须", false, "按规定", "接受预防接种", .rules, false⟩
theorem rule_b3c01b660b25_13 (e : Evidence) :
    review check_b3c01b660b25_13 e = .met ↔ observed check_b3c01b660b25_13 e :=
  met_iff check_b3c01b660b25_13 e
example : tests check_b3c01b660b25_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第三十三条（节选）　省渔业渔政主管部门应当按照有关规定，根据海洋渔业船舶安全管理实际，
明示办理依据核对
-/
def check_5b40b9fb44f8_33 : Rule :=
  ⟨"省渔业渔政主管部门应当", false, "按照有关规定", "根据海洋渔业船舶安全管理实际", .rules, false⟩
theorem rule_5b40b9fb44f8_33 (e : Evidence) :
    review check_5b40b9fb44f8_33 e = .met ↔ observed check_5b40b9fb44f8_33 e :=
  met_iff check_5b40b9fb44f8_33 e
example : tests check_5b40b9fb44f8_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第三十四条（节选）　探矿权人或采矿权人应当按照有关规定到自然资源主管部门办理年检手续。
明示办理依据核对
-/
def check_4d35f96b8c0c_34 : Rule :=
  ⟨"探矿权人或采矿权人应当", false, "按照有关规定", "到自然资源主管部门办理年检手续", .rules, false⟩
theorem rule_4d35f96b8c0c_34 (e : Evidence) :
    review check_4d35f96b8c0c_34 e = .met ↔ observed check_4d35f96b8c0c_34 e :=
  met_iff check_4d35f96b8c0c_34 e
example : tests check_4d35f96b8c0c_34 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第九条（节选）　省、市、县人民政府应当按照权限定期对中介服务事项组织评估，
明示办理依据核对
-/
def check_01a393f85d34_9 : Rule :=
  ⟨"省、市、县人民政府应当", false, "按照权限", "定期对中介服务事项组织评估", .power, false⟩
theorem rule_01a393f85d34_9 (e : Evidence) :
    review check_01a393f85d34_9 e = .met ↔ observed check_01a393f85d34_9 e :=
  met_iff check_01a393f85d34_9 e
example : tests check_01a393f85d34_9 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第三十四条（节选）　省及铁路沿线市、县人民政府及其有关部门、铁路监督管理部门和铁路运输企业应当按照规定建立健全铁路信用信息管理制度，
明示办理依据核对
-/
def check_6c13638bc8ac_34 : Rule :=
  ⟨"省及铁路沿线市、县人民政府及其有关部门、铁路监督管理部门和铁路运输企业应当", false, "按照规定", "建立健全铁路信用信息管理制度", .rules, false⟩
theorem rule_6c13638bc8ac_34 (e : Evidence) :
    review check_6c13638bc8ac_34 e = .met ↔ observed check_6c13638bc8ac_34 e :=
  met_iff check_6c13638bc8ac_34 e
example : tests check_6c13638bc8ac_34 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
