import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第三十四条（节选）　在举行集会、游行、示威过程中，破坏公私财物或者侵害他人身体造成伤亡的，除依照刑法或者治安管理处罚法的有关规定予以处罚外，还应当依法承担赔偿责任。
明示条件分句·处罚条件及认定核对
-/
def check_8fdd60fcc0de_34 : Rule :=
  ⟨"在举行集会、游行、示威过程中，破坏公私财物或者侵害他人身体造成伤亡的", "除依照刑法或者治安管理处罚法的有关规定予以处罚外，还应当依法承担赔偿责任", .impose⟩
theorem rule_8fdd60fcc0de_34 (e : Evidence) :
    inspectCase check_8fdd60fcc0de_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8fdd60fcc0de_34.situation = .yes ∧ e.responseScope check_8fdd60fcc0de_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8fdd60fcc0de_34.branch e = .yes ∧
    e.record check_8fdd60fcc0de_34.branch check_8fdd60fcc0de_34.response = .yes :=
  documented_iff check_8fdd60fcc0de_34 e
example : tests check_8fdd60fcc0de_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第六十三条（节选）　县级以上人民政府中医药主管部门及其他有关部门未履行本条例规定职责的，由本级人民政府或者上级人民政府有关部门责令改正；
明示条件分句·责令事项及前提核对
-/
def check_43f39eac41b4_63 : Rule :=
  ⟨"县级以上人民政府中医药主管部门及其他有关部门未履行本条例规定职责的", "由本级人民政府或者上级人民政府有关部门责令改正", .rectify⟩
theorem rule_43f39eac41b4_63 (e : Evidence) :
    inspectCase check_43f39eac41b4_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43f39eac41b4_63.situation = .yes ∧ e.responseScope check_43f39eac41b4_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43f39eac41b4_63.branch e = .yes ∧
    e.record check_43f39eac41b4_63.branch check_43f39eac41b4_63.response = .yes :=
  documented_iff check_43f39eac41b4_63 e
example : tests check_43f39eac41b4_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第三十四条（节选）　违反本条例第二十条、第二十一条、第二十二条有关规定，情节特别严重的，除按本条例规定处罚外，县级以上物价管理部门可以责令停业整顿或吊销收费许可证。
明示条件分句·处罚条件及认定核对
-/
def check_36cc2c82e290_34 : Rule :=
  ⟨"违反本条例第二十条、第二十一条、第二十二条有关规定，情节特别严重的", "除按本条例规定处罚外，县级以上物价管理部门可以责令停业整顿或吊销收费许可证", .impose⟩
theorem rule_36cc2c82e290_34 (e : Evidence) :
    inspectCase check_36cc2c82e290_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36cc2c82e290_34.situation = .yes ∧ e.responseScope check_36cc2c82e290_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36cc2c82e290_34.branch e = .yes ∧
    e.record check_36cc2c82e290_34.branch check_36cc2c82e290_34.response = .yes :=
  documented_iff check_36cc2c82e290_34 e
example : tests check_36cc2c82e290_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第三十四条（节选）　因一方过错致使集体合同未履行或未完全履行的，有过错的一方除应履行集体合同外，还应承担违约责任。
明示条件分句·追责前提及认定核对
-/
def check_7badb2e6bccf_34 : Rule :=
  ⟨"因一方过错致使集体合同未履行或未完全履行的", "有过错的一方除应履行集体合同外，还应承担违约责任", .liability⟩
theorem rule_7badb2e6bccf_34 (e : Evidence) :
    inspectCase check_7badb2e6bccf_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7badb2e6bccf_34.situation = .yes ∧ e.responseScope check_7badb2e6bccf_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7badb2e6bccf_34.branch e = .yes ∧
    e.record check_7badb2e6bccf_34.branch check_7badb2e6bccf_34.response = .yes :=
  documented_iff check_7badb2e6bccf_34 e
example : tests check_7badb2e6bccf_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第四十九条（节选）　住房公积金管理委员会在职责范围内作出的决议违反法律、法规规定的，由省建设行政主管部门会同省财政部门，依据管理职权责令住房公积金管理委员会限期改正。
明示条件分句·责令事项及前提核对
-/
def check_df76a975640b_49 : Rule :=
  ⟨"住房公积金管理委员会在职责范围内作出的决议违反法律、法规规定的", "由省建设行政主管部门会同省财政部门，依据管理职权责令住房公积金管理委员会限期改正", .rectify⟩
theorem rule_df76a975640b_49 (e : Evidence) :
    inspectCase check_df76a975640b_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df76a975640b_49.situation = .yes ∧ e.responseScope check_df76a975640b_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df76a975640b_49.branch e = .yes ∧
    e.record check_df76a975640b_49.branch check_df76a975640b_49.response = .yes :=
  documented_iff check_df76a975640b_49 e
example : tests check_df76a975640b_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第五十条（节选）　违反本条例规定，挪用住房公积金的，由省建设行政主管部门依据管理职权，追回挪用的住房公积金本息，没收违法所得；
明示条件分句·处罚条件及认定核对
-/
def check_df76a975640b_50 : Rule :=
  ⟨"违反本条例规定，挪用住房公积金的", "由省建设行政主管部门依据管理职权，追回挪用的住房公积金本息，没收违法所得", .impose⟩
theorem rule_df76a975640b_50 (e : Evidence) :
    inspectCase check_df76a975640b_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_df76a975640b_50.situation = .yes ∧ e.responseScope check_df76a975640b_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_df76a975640b_50.branch e = .yes ∧
    e.record check_df76a975640b_50.branch check_df76a975640b_50.response = .yes :=
  documented_iff check_df76a975640b_50 e
example : tests check_df76a975640b_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第十五条（节选）　建筑物及其设施不符合国家有关安全标准和消防管理规定、限员的场所严重超员经营出现事故隐患的，由公安机关责令限期改正。
明示条件分句·责令事项及前提核对
-/
def check_3cac3d42e318_15 : Rule :=
  ⟨"建筑物及其设施不符合国家有关安全标准和消防管理规定、限员的场所严重超员经营出现事故隐患的", "由公安机关责令限期改正", .rectify⟩
theorem rule_3cac3d42e318_15 (e : Evidence) :
    inspectCase check_3cac3d42e318_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3cac3d42e318_15.situation = .yes ∧ e.responseScope check_3cac3d42e318_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3cac3d42e318_15.branch e = .yes ∧
    e.record check_3cac3d42e318_15.branch check_3cac3d42e318_15.response = .yes :=
  documented_iff check_3cac3d42e318_15 e
example : tests check_3cac3d42e318_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第二十八条（节选）　违反本条例第二十二条规定的，由县级以上公安机关对单位处以五千元以上三万元以下罚款，对个人处以一千元以上五千元以下罚款；
明示条件分句·处罚条件及认定核对
-/
def check_c5560bdb8e23_28 : Rule :=
  ⟨"违反本条例第二十二条规定的", "由县级以上公安机关对单位处以五千元以上三万元以下罚款，对个人处以一千元以上五千元以下罚款", .impose⟩
theorem rule_c5560bdb8e23_28 (e : Evidence) :
    inspectCase check_c5560bdb8e23_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c5560bdb8e23_28.situation = .yes ∧ e.responseScope check_c5560bdb8e23_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c5560bdb8e23_28.branch e = .yes ∧
    e.record check_c5560bdb8e23_28.branch check_c5560bdb8e23_28.response = .yes :=
  documented_iff check_c5560bdb8e23_28 e
example : tests check_c5560bdb8e23_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第四十二条（节选）　违反本条例第十八条规定，通过大众传播媒介或者其他方式，诋毁、贬损军人和烈士、因公牺牲军人、病故军人荣誉，侮辱、诽谤军人和烈士、因公牺牲军人、病故军人名誉，或者故意毁损、玷污军人和烈士、因公牺牲军人、病故军人的荣誉标识的，由公安、文化和旅游、新闻出版、电影、广播电视、网信或者其他有关主管部门依据各自的职权责令改正，并依法予以处理；
明示条件分句·责令事项及前提核对
-/
def check_8de74ae6bae2_42 : Rule :=
  ⟨"违反本条例第十八条规定，通过大众传播媒介或者其他方式，诋毁、贬损军人和烈士、因公牺牲军人、病故军人荣誉，侮辱、诽谤军人和烈士、因公牺牲军人、病故军人名誉，或者故意毁损、玷污军人和烈士、因公牺牲军人、病故军人的荣誉标识的", "由公安、文化和旅游、新闻出版、电影、广播电视、网信或者其他有关主管部门依据各自的职权责令改正，并依法予以处理", .rectify⟩
theorem rule_8de74ae6bae2_42 (e : Evidence) :
    inspectCase check_8de74ae6bae2_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8de74ae6bae2_42.situation = .yes ∧ e.responseScope check_8de74ae6bae2_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8de74ae6bae2_42.branch e = .yes ∧
    e.record check_8de74ae6bae2_42.branch check_8de74ae6bae2_42.response = .yes :=
  documented_iff check_8de74ae6bae2_42 e
example : tests check_8de74ae6bae2_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第二十七条（节选）　民营科技企业违反法律、法规，损害国家利益和社会公共利益，侵害他人合法权益的，依法承担相应的责任。
明示条件分句·追责前提及认定核对
-/
def check_dbcb42a5546b_27 : Rule :=
  ⟨"民营科技企业违反法律、法规，损害国家利益和社会公共利益，侵害他人合法权益的", "依法承担相应的责任", .liability⟩
theorem rule_dbcb42a5546b_27 (e : Evidence) :
    inspectCase check_dbcb42a5546b_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_dbcb42a5546b_27.situation = .yes ∧ e.responseScope check_dbcb42a5546b_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_dbcb42a5546b_27.branch e = .yes ∧
    e.record check_dbcb42a5546b_27.branch check_dbcb42a5546b_27.response = .yes :=
  documented_iff check_dbcb42a5546b_27 e
example : tests check_dbcb42a5546b_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十八条（节选）　违反国家铁路法律、法规和本条例的规定，应给予治安管理处罚的，依照《治安管理处罚法》的规定处罚。
明示条件分句·处理依据转引核对
-/
def check_0a94fb1f6351_38 : Rule :=
  ⟨"违反国家铁路法律、法规和本条例的规定，应给予治安管理处罚的", "依照《治安管理处罚法》的规定处罚", .refer⟩
theorem rule_0a94fb1f6351_38 (e : Evidence) :
    inspectCase check_0a94fb1f6351_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a94fb1f6351_38.situation = .yes ∧ e.responseScope check_0a94fb1f6351_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a94fb1f6351_38.branch e = .yes ∧
    e.record check_0a94fb1f6351_38.branch check_0a94fb1f6351_38.response = .yes :=
  documented_iff check_0a94fb1f6351_38 e
example : tests check_0a94fb1f6351_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第三十九条（节选）　擅自在铁路线路上铺设平交道口、人行过道的，由地方铁路公安机关或地方公安机关责令限期拆除，并处以五百元至二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_0a94fb1f6351_39 : Rule :=
  ⟨"擅自在铁路线路上铺设平交道口、人行过道的", "由地方铁路公安机关或地方公安机关责令限期拆除，并处以五百元至二千元罚款", .impose⟩
theorem rule_0a94fb1f6351_39 (e : Evidence) :
    inspectCase check_0a94fb1f6351_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a94fb1f6351_39.situation = .yes ∧ e.responseScope check_0a94fb1f6351_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a94fb1f6351_39.branch e = .yes ∧
    e.record check_0a94fb1f6351_39.branch check_0a94fb1f6351_39.response = .yes :=
  documented_iff check_0a94fb1f6351_39 e
example : tests check_0a94fb1f6351_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十八条（节选）　擅自转让、出租、抵押划拨土地使用权的，转让、出租、抵押无效，由县级以上人民政府土地管理部门没收其非法收入，并可处以非法收入额百分之五十以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_169e13b00238_48 : Rule :=
  ⟨"擅自转让、出租、抵押划拨土地使用权的", "转让、出租、抵押无效，由县级以上人民政府土地管理部门没收其非法收入，并可处以非法收入额百分之五十以下的罚款", .impose⟩
theorem rule_169e13b00238_48 (e : Evidence) :
    inspectCase check_169e13b00238_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_169e13b00238_48.situation = .yes ∧ e.responseScope check_169e13b00238_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_169e13b00238_48.branch e = .yes ∧
    e.record check_169e13b00238_48.branch check_169e13b00238_48.response = .yes :=
  documented_iff check_169e13b00238_48 e
example : tests check_169e13b00238_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第四十九条（节选）　未按规定办理有关手续和权属变更登记的，分别由县级以上人民政府土地管理部门和房产管理部门责令限期补办手续及登记，并可依照国家和省有关规定处罚。
明示条件分句·处罚条件及认定核对
-/
def check_169e13b00238_49 : Rule :=
  ⟨"未按规定办理有关手续和权属变更登记的", "分别由县级以上人民政府土地管理部门和房产管理部门责令限期补办手续及登记，并可依照国家和省有关规定处罚", .impose⟩
theorem rule_169e13b00238_49 (e : Evidence) :
    inspectCase check_169e13b00238_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_169e13b00238_49.situation = .yes ∧ e.responseScope check_169e13b00238_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_169e13b00238_49.branch e = .yes ∧
    e.record check_169e13b00238_49.branch check_169e13b00238_49.response = .yes :=
  documented_iff check_169e13b00238_49 e
example : tests check_169e13b00238_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第五十九条（节选）　生产经营单位未按照生产安全事故隐患排查治理制度组织事故隐患排查的，责令限期改正；
明示条件分句·责令事项及前提核对
-/
def check_7112b0c8b543_59 : Rule :=
  ⟨"生产经营单位未按照生产安全事故隐患排查治理制度组织事故隐患排查的", "责令限期改正", .rectify⟩
theorem rule_7112b0c8b543_59 (e : Evidence) :
    inspectCase check_7112b0c8b543_59 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7112b0c8b543_59.situation = .yes ∧ e.responseScope check_7112b0c8b543_59.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7112b0c8b543_59.branch e = .yes ∧
    e.record check_7112b0c8b543_59.branch check_7112b0c8b543_59.response = .yes :=
  documented_iff check_7112b0c8b543_59 e
example : tests check_7112b0c8b543_59 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十七条（节选）　违反《野生动物保护法》及有关法规，《野生动物保护法》及有关法规有明确处罚规定的，按其规定进行处罚。
明示条件分句·处理依据转引核对
-/
def check_e509b97f3bfb_27 : Rule :=
  ⟨"违反《野生动物保护法》及有关法规，《野生动物保护法》及有关法规有明确处罚规定的", "按其规定进行处罚", .refer⟩
theorem rule_e509b97f3bfb_27 (e : Evidence) :
    inspectCase check_e509b97f3bfb_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e509b97f3bfb_27.situation = .yes ∧ e.responseScope check_e509b97f3bfb_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e509b97f3bfb_27.branch e = .yes ∧
    e.record check_e509b97f3bfb_27.branch check_e509b97f3bfb_27.response = .yes :=
  documented_iff check_e509b97f3bfb_27 e
example : tests check_e509b97f3bfb_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十八条（节选）　非法捕杀省重点保护野生动物的，由野生动物主管部门没收猎获物、猎捕工具和违法所得，吊销狩猎证或者捕捉证，并处以相当于实物价值十倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e509b97f3bfb_28 : Rule :=
  ⟨"非法捕杀省重点保护野生动物的", "由野生动物主管部门没收猎获物、猎捕工具和违法所得，吊销狩猎证或者捕捉证，并处以相当于实物价值十倍以下的罚款", .impose⟩
theorem rule_e509b97f3bfb_28 (e : Evidence) :
    inspectCase check_e509b97f3bfb_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e509b97f3bfb_28.situation = .yes ∧ e.responseScope check_e509b97f3bfb_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e509b97f3bfb_28.branch e = .yes ∧
    e.record check_e509b97f3bfb_28.branch check_e509b97f3bfb_28.response = .yes :=
  documented_iff check_e509b97f3bfb_28 e
example : tests check_e509b97f3bfb_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第二十九条（节选）　非法捕杀有重要生态、科学、社会价值的陆生野生动物的，由野生动物主管部门没收猎获物、猎捕工具和违法所得，吊销狩猎证，并处以相当于实物价值七倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e509b97f3bfb_29 : Rule :=
  ⟨"非法捕杀有重要生态、科学、社会价值的陆生野生动物的", "由野生动物主管部门没收猎获物、猎捕工具和违法所得，吊销狩猎证，并处以相当于实物价值七倍以下的罚款", .impose⟩
theorem rule_e509b97f3bfb_29 (e : Evidence) :
    inspectCase check_e509b97f3bfb_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e509b97f3bfb_29.situation = .yes ∧ e.responseScope check_e509b97f3bfb_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e509b97f3bfb_29.branch e = .yes ∧
    e.record check_e509b97f3bfb_29.branch check_e509b97f3bfb_29.response = .yes :=
  documented_iff check_e509b97f3bfb_29 e
example : tests check_e509b97f3bfb_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第三十四条（节选）　在自然保护地、禁猎区、禁渔区破坏野生动物主要生息、繁衍场所的，由野生动物主管部门责令其停止破坏行为，限期恢复原状或者赔偿损失，并处以相当于恢复原状所需费用三倍以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_e509b97f3bfb_34 : Rule :=
  ⟨"在自然保护地、禁猎区、禁渔区破坏野生动物主要生息、繁衍场所的", "由野生动物主管部门责令其停止破坏行为，限期恢复原状或者赔偿损失，并处以相当于恢复原状所需费用三倍以下的罚款", .impose⟩
theorem rule_e509b97f3bfb_34 (e : Evidence) :
    inspectCase check_e509b97f3bfb_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e509b97f3bfb_34.situation = .yes ∧ e.responseScope check_e509b97f3bfb_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e509b97f3bfb_34.branch e = .yes ∧
    e.record check_e509b97f3bfb_34.branch check_e509b97f3bfb_34.response = .yes :=
  documented_iff check_e509b97f3bfb_34 e
example : tests check_e509b97f3bfb_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十五条（节选）　违反本条例规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的，由劳动行政部门责令其限期改正；
明示条件分句·责令事项及前提核对
-/
def check_7ed7c9915be5_45 : Rule :=
  ⟨"违反本条例规定，阻挠职工依法参加和组织工会或者阻挠上级工会帮助、指导职工筹建工会的", "由劳动行政部门责令其限期改正", .rectify⟩
theorem rule_7ed7c9915be5_45 (e : Evidence) :
    inspectCase check_7ed7c9915be5_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7ed7c9915be5_45.situation = .yes ∧ e.responseScope check_7ed7c9915be5_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7ed7c9915be5_45.branch e = .yes ∧
    e.record check_7ed7c9915be5_45.branch check_7ed7c9915be5_45.response = .yes :=
  documented_iff check_7ed7c9915be5_45 e
example : tests check_7ed7c9915be5_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第四十三条（节选）　火葬区的医院未经殡葬管理机构同意，擅自允许运走遗体的，由卫生行政部门或者监察部门给予有关责任人行政处分。
明示条件分句·处分对象及认定核对
-/
def check_64bafba1d763_43 : Rule :=
  ⟨"火葬区的医院未经殡葬管理机构同意，擅自允许运走遗体的", "由卫生行政部门或者监察部门给予有关责任人行政处分", .discipline⟩
theorem rule_64bafba1d763_43 (e : Evidence) :
    inspectCase check_64bafba1d763_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_64bafba1d763_43.situation = .yes ∧ e.responseScope check_64bafba1d763_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_64bafba1d763_43.branch e = .yes ∧
    e.record check_64bafba1d763_43.branch check_64bafba1d763_43.response = .yes :=
  documented_iff check_64bafba1d763_43 e
example : tests check_64bafba1d763_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第七十一条（节选）　违反本条例规定，在居住建筑物的公共走道、楼梯间、门厅内为电动自行车、电动三轮车充电，在城市建成区燃放孔明灯等携带明火且不可控制的空中飘移物的，由公安机关消防机构或公安派出所责令改正；
明示条件分句·责令事项及前提核对
-/
def check_c61207ddad50_71 : Rule :=
  ⟨"违反本条例规定，在居住建筑物的公共走道、楼梯间、门厅内为电动自行车、电动三轮车充电，在城市建成区燃放孔明灯等携带明火且不可控制的空中飘移物的", "由公安机关消防机构或公安派出所责令改正", .rectify⟩
theorem rule_c61207ddad50_71 (e : Evidence) :
    inspectCase check_c61207ddad50_71 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c61207ddad50_71.situation = .yes ∧ e.responseScope check_c61207ddad50_71.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c61207ddad50_71.branch e = .yes ∧
    e.record check_c61207ddad50_71.branch check_c61207ddad50_71.response = .yes :=
  documented_iff check_c61207ddad50_71 e
example : tests check_c61207ddad50_71 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第七十五条（节选）　公安机关消防机构的工作人员违反本条例第六十七条规定的，依法给予行政处分；
明示条件分句·处分对象及认定核对
-/
def check_c61207ddad50_75 : Rule :=
  ⟨"公安机关消防机构的工作人员违反本条例第六十七条规定的", "依法给予行政处分", .discipline⟩
theorem rule_c61207ddad50_75 (e : Evidence) :
    inspectCase check_c61207ddad50_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c61207ddad50_75.situation = .yes ∧ e.responseScope check_c61207ddad50_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c61207ddad50_75.branch e = .yes ∧
    e.record check_c61207ddad50_75.branch check_c61207ddad50_75.response = .yes :=
  documented_iff check_c61207ddad50_75 e
example : tests check_c61207ddad50_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bdd366c0031
原文节选
第二十五条（节选）　拒绝、阻碍爱国卫生执法人员执行公务或者打击报复举报人员，构成违反治安管理行为的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_7c426a115fcb_25 : Rule :=
  ⟨"拒绝、阻碍爱国卫生执法人员执行公务或者打击报复举报人员，构成违反治安管理行为的", "由公安机关依照《中华人民共和国治安管理处罚法》予以处罚", .impose⟩
theorem rule_7c426a115fcb_25 (e : Evidence) :
    inspectCase check_7c426a115fcb_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7c426a115fcb_25.situation = .yes ∧ e.responseScope check_7c426a115fcb_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7c426a115fcb_25.branch e = .yes ∧
    e.record check_7c426a115fcb_25.branch check_7c426a115fcb_25.response = .yes :=
  documented_iff check_7c426a115fcb_25 e
example : tests check_7c426a115fcb_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第八十一条（节选）　业主委员会作出的决定，违反法律、法规规定或者业主大会决定，给业主、物业服务企业造成损害的，由签字同意该决定的业主委员会成员承担民事责任；
明示条件分句·追责前提及认定核对
-/
def check_f97e84ca3def_81 : Rule :=
  ⟨"业主委员会作出的决定，违反法律、法规规定或者业主大会决定，给业主、物业服务企业造成损害的", "由签字同意该决定的业主委员会成员承担民事责任", .liability⟩
theorem rule_f97e84ca3def_81 (e : Evidence) :
    inspectCase check_f97e84ca3def_81 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f97e84ca3def_81.situation = .yes ∧ e.responseScope check_f97e84ca3def_81.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f97e84ca3def_81.branch e = .yes ∧
    e.record check_f97e84ca3def_81.branch check_f97e84ca3def_81.response = .yes :=
  documented_iff check_f97e84ca3def_81 e
example : tests check_f97e84ca3def_81 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第六十六条（节选）　国家机关和法律法规授权的具有管理公共事务职能的组织及其工作人员滥用职权或者未按照法定程序认定失信联合惩戒对象名单，将不应当列入失信联合惩戒对象名单的信用主体列入失信联合惩戒对象名单的，应当立即从名单中予以移除，给信用主体造成名誉损害的应当赔礼道歉、消除影响、恢复名誉，造成财产损失的依法承担赔偿责任；
明示条件分句·追责前提及认定核对
-/
def check_d26d6050f7b1_66 : Rule :=
  ⟨"国家机关和法律法规授权的具有管理公共事务职能的组织及其工作人员滥用职权或者未按照法定程序认定失信联合惩戒对象名单，将不应当列入失信联合惩戒对象名单的信用主体列入失信联合惩戒对象名单的", "应当立即从名单中予以移除，给信用主体造成名誉损害的应当赔礼道歉、消除影响、恢复名誉，造成财产损失的依法承担赔偿责任", .liability⟩
theorem rule_d26d6050f7b1_66 (e : Evidence) :
    inspectCase check_d26d6050f7b1_66 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d26d6050f7b1_66.situation = .yes ∧ e.responseScope check_d26d6050f7b1_66.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d26d6050f7b1_66.branch e = .yes ∧
    e.record check_d26d6050f7b1_66.branch check_d26d6050f7b1_66.response = .yes :=
  documented_iff check_d26d6050f7b1_66 e
example : tests check_d26d6050f7b1_66 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第十七条（节选）　拒绝、阻碍公安人员依法查禁赌博的，依照《中华人民共和国治安管理处罚法》的规定处罚；
明示条件分句·处理依据转引核对
-/
def check_0c0869e07a9b_17 : Rule :=
  ⟨"拒绝、阻碍公安人员依法查禁赌博的", "依照《中华人民共和国治安管理处罚法》的规定处罚", .refer⟩
theorem rule_0c0869e07a9b_17 (e : Evidence) :
    inspectCase check_0c0869e07a9b_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0c0869e07a9b_17.situation = .yes ∧ e.responseScope check_0c0869e07a9b_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0c0869e07a9b_17.branch e = .yes ∧
    e.record check_0c0869e07a9b_17.branch check_0c0869e07a9b_17.response = .yes :=
  documented_iff check_0c0869e07a9b_17 e
example : tests check_0c0869e07a9b_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第四十一条（节选）　当事人故意破坏、伪造现场、毁灭证据的，承担全部责任；
明示条件分句·追责前提及认定核对
-/
def check_3964195a0ce9_41 : Rule :=
  ⟨"当事人故意破坏、伪造现场、毁灭证据的", "承担全部责任", .liability⟩
theorem rule_3964195a0ce9_41 (e : Evidence) :
    inspectCase check_3964195a0ce9_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3964195a0ce9_41.situation = .yes ∧ e.responseScope check_3964195a0ce9_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3964195a0ce9_41.branch e = .yes ∧
    e.record check_3964195a0ce9_41.branch check_3964195a0ce9_41.response = .yes :=
  documented_iff check_3964195a0ce9_41 e
example : tests check_3964195a0ce9_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第六十二条（节选）　机动车驾驶人在高速公路、城市快速路或者其他封闭的机动车专用道违反道路交通安全法律、法规关于道路通行规定的，处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3964195a0ce9_62 : Rule :=
  ⟨"机动车驾驶人在高速公路、城市快速路或者其他封闭的机动车专用道违反道路交通安全法律、法规关于道路通行规定的", "处二百元罚款", .impose⟩
theorem rule_3964195a0ce9_62 (e : Evidence) :
    inspectCase check_3964195a0ce9_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3964195a0ce9_62.situation = .yes ∧ e.responseScope check_3964195a0ce9_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3964195a0ce9_62.branch e = .yes ∧
    e.record check_3964195a0ce9_62.branch check_3964195a0ce9_62.response = .yes :=
  documented_iff check_3964195a0ce9_62 e
example : tests check_3964195a0ce9_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第六十七条（节选）　擅自设置或者占用、撤销道路临时停车泊位，或者在机动车停车泊位内设置停车障碍的，由公安机关交通管理部门处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3964195a0ce9_67 : Rule :=
  ⟨"擅自设置或者占用、撤销道路临时停车泊位，或者在机动车停车泊位内设置停车障碍的", "由公安机关交通管理部门处五百元罚款", .impose⟩
theorem rule_3964195a0ce9_67 (e : Evidence) :
    inspectCase check_3964195a0ce9_67 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3964195a0ce9_67.situation = .yes ∧ e.responseScope check_3964195a0ce9_67.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3964195a0ce9_67.branch e = .yes ∧
    e.record check_3964195a0ce9_67.branch check_3964195a0ce9_67.response = .yes :=
  documented_iff check_3964195a0ce9_67 e
example : tests check_3964195a0ce9_67 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第四十三条（节选）　违反本条例第十八条第六项规定，在革命文物保护单位保护范围内从事有损革命文物纪念环境和纪念氛围的活动的，由县级以上人民政府文物行政部门给予批评教育，责令改正；
明示条件分句·责令事项及前提核对
-/
def check_79fafb9e3bc0_43 : Rule :=
  ⟨"违反本条例第十八条第六项规定，在革命文物保护单位保护范围内从事有损革命文物纪念环境和纪念氛围的活动的", "由县级以上人民政府文物行政部门给予批评教育，责令改正", .rectify⟩
theorem rule_79fafb9e3bc0_43 (e : Evidence) :
    inspectCase check_79fafb9e3bc0_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_79fafb9e3bc0_43.situation = .yes ∧ e.responseScope check_79fafb9e3bc0_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_79fafb9e3bc0_43.branch e = .yes ∧
    e.record check_79fafb9e3bc0_43.branch check_79fafb9e3bc0_43.response = .yes :=
  documented_iff check_79fafb9e3bc0_43 e
example : tests check_79fafb9e3bc0_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第三十二条（节选）　违反本条例第十三条第二款、第二十条第二款、第二十九条第四款、第三十一条规定的，县级以上黄河河务部门除责令其纠正违法行为、采取补救措施外，可以并处警告、罚款、没收违法所得，具体罚款的标准由省人民政府依照国家法律、法规规定另行制定。
明示条件分句·处罚条件及认定核对
-/
def check_c05832e41427_32 : Rule :=
  ⟨"违反本条例第十三条第二款、第二十条第二款、第二十九条第四款、第三十一条规定的", "县级以上黄河河务部门除责令其纠正违法行为、采取补救措施外，可以并处警告、罚款、没收违法所得，具体罚款的标准由省人民政府依照国家法律、法规规定另行制定", .impose⟩
theorem rule_c05832e41427_32 (e : Evidence) :
    inspectCase check_c05832e41427_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c05832e41427_32.situation = .yes ∧ e.responseScope check_c05832e41427_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c05832e41427_32.branch e = .yes ∧
    e.record check_c05832e41427_32.branch check_c05832e41427_32.response = .yes :=
  documented_iff check_c05832e41427_32 e
example : tests check_c05832e41427_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
