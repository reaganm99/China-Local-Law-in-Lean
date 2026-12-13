import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第十一条（节选）　除国家另有规定外，农业投入品的生产和购销记录应当至少保存二年。
另有规定例外核对
-/
def check_bd1d39290ad4_11 : Rule :=
  ⟨"除", "国家另有规定", "外，农业投入品的生产和购销记录应当至少保存二年", .state, [], false⟩
theorem rule_bd1d39290ad4_11 (e : Evidence) :
    review check_bd1d39290ad4_11 e = branch check_bd1d39290ad4_11 ↔ matched check_bd1d39290ad4_11 e :=
  branch_iff check_bd1d39290ad4_11 e
example : tests check_bd1d39290ad4_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第二十八条（节选）　违反本规定的行为，本规定未设定处罚，有关法律法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_5222498be841_28 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚，", "有关法律法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_5222498be841_28 (e : Evidence) :
    review check_5222498be841_28 e = branch check_5222498be841_28 ↔ matched check_5222498be841_28 e :=
  branch_iff check_5222498be841_28 e
example : tests check_5222498be841_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十六条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_efdd6ec6e3bf_26 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_efdd6ec6e3bf_26 (e : Evidence) :
    review check_efdd6ec6e3bf_26 e = branch check_efdd6ec6e3bf_26 ↔ matched check_efdd6ec6e3bf_26 e :=
  branch_iff check_efdd6ec6e3bf_26 e
example : tests check_efdd6ec6e3bf_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第四十三条（节选）　行政机关、人民团体、人民调解组织、劳动人事争议仲裁机构、农村土地承包仲裁机构化解纠纷，以及人民法院对人民调解协议进行司法确认，不得向当事人收取费用，法律法规另有规定的除外。
另有规定例外核对
-/
def check_efdd6ec6e3bf_43 : Rule :=
  ⟨"行政机关、人民团体、人民调解组织、劳动人事争议仲裁机构、农村土地承包仲裁机构化解纠纷，以及人民法院对人民调解协议进行司法确认，不得向当事人收取费用，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_efdd6ec6e3bf_43 (e : Evidence) :
    review check_efdd6ec6e3bf_43 e = branch check_efdd6ec6e3bf_43 ↔ matched check_efdd6ec6e3bf_43 e :=
  branch_iff check_efdd6ec6e3bf_43 e
example : tests check_efdd6ec6e3bf_43 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第二十一条（节选）　除法律法规另有规定外，大数据生产经营单位不得采集与其提供服务无关的个人信息，不得以被采集人拒绝提供相关信息而限制或者拒绝其享受普遍服务。
另有规定例外核对
-/
def check_9693e8ff41f2_21 : Rule :=
  ⟨"除", "法律法规另有规定", "外，大数据生产经营单位不得采集与其提供服务无关的个人信息，不得以被采集人拒绝提供相关信息而限制或者拒绝其享受普遍服务", .law, [.regulation], false⟩
theorem rule_9693e8ff41f2_21 (e : Evidence) :
    review check_9693e8ff41f2_21 e = branch check_9693e8ff41f2_21 ↔ matched check_9693e8ff41f2_21 e :=
  branch_iff check_9693e8ff41f2_21 e
example : tests check_9693e8ff41f2_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第三十条（节选）　违反本办法规定的行为，本办法未设定处罚的，有关法律法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_e7f397a13336_30 : Rule :=
  ⟨"违反本办法规定的行为，本办法未设定处罚的，", "有关法律法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_e7f397a13336_30 (e : Evidence) :
    review check_e7f397a13336_30 e = branch check_e7f397a13336_30 ↔ matched check_e7f397a13336_30 e :=
  branch_iff check_e7f397a13336_30 e
example : tests check_e7f397a13336_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第二十九条（节选）　企业应当依法提取和使用职工教育经费，对劳动者进行职业技能培训和继续教育培训，用于一线职工教育培训的经费不得低于职工教育培训经费总额的百分之六十，国家另有规定的从其规定。
另有规定援引核对
-/
def check_b63f335a2243_29 : Rule :=
  ⟨"企业应当依法提取和使用职工教育经费，对劳动者进行职业技能培训和继续教育培训，用于一线职工教育培训的经费不得低于职工教育培训经费总额的百分之六十，", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_b63f335a2243_29 (e : Evidence) :
    review check_b63f335a2243_29 e = branch check_b63f335a2243_29 ↔ matched check_b63f335a2243_29 e :=
  branch_iff check_b63f335a2243_29 e
example : tests check_b63f335a2243_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第三十七条（节选）　违反本办法的行为，本办法未设处罚，其他法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_b63f335a2243_37 : Rule :=
  ⟨"违反本办法的行为，本办法未设处罚，", "其他法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_b63f335a2243_37 (e : Evidence) :
    review check_b63f335a2243_37 e = branch check_b63f335a2243_37 ↔ matched check_b63f335a2243_37 e :=
  branch_iff check_b63f335a2243_37 e
example : tests check_b63f335a2243_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第二条（节选）　法律、行政法规对河道采砂管理另有规定的，从其规定。
另有规定援引核对
-/
def check_b021d08ccdaf_2 : Rule :=
  ⟨"", "法律、行政法规对河道采砂管理另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_b021d08ccdaf_2 (e : Evidence) :
    review check_b021d08ccdaf_2 e = branch check_b021d08ccdaf_2 ↔ matched check_b021d08ccdaf_2 e :=
  branch_iff check_b021d08ccdaf_2 e
example : tests check_b021d08ccdaf_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第三十四条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_91fccf5c65b4_34 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_91fccf5c65b4_34 (e : Evidence) :
    review check_91fccf5c65b4_34 e = branch check_91fccf5c65b4_34 ↔ matched check_91fccf5c65b4_34 e :=
  branch_iff check_91fccf5c65b4_34 e
example : tests check_91fccf5c65b4_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第四十九条（节选）　违反本条例规定的行为，本条例未设定处罚，其他法律、法规另有处罚规定的，从其规定。
另有规定援引核对
-/
def check_3ea86ae5dc84_49 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚，", "其他法律、法规另有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_3ea86ae5dc84_49 (e : Evidence) :
    review check_3ea86ae5dc84_49 e = branch check_3ea86ae5dc84_49 ↔ matched check_3ea86ae5dc84_49 e :=
  branch_iff check_3ea86ae5dc84_49 e
example : tests check_3ea86ae5dc84_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第三十九条（节选）　当事人对验收快件有约定的，从其约定。
另有约定援引核对
-/
def check_54f7ec134c97_39 : Rule :=
  ⟨"", "当事人对验收快件有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_54f7ec134c97_39 (e : Evidence) :
    review check_54f7ec134c97_39 e = branch check_54f7ec134c97_39 ↔ matched check_54f7ec134c97_39 e :=
  branch_iff check_54f7ec134c97_39 e
example : tests check_54f7ec134c97_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
