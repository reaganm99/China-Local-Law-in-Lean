import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第九条（节选）　乡镇人民代表大会举行会议的十日前，由上次人民代表大会主席团将开会时间和会议事项通知代表。
所列节点之前的承办核对
-/
def check_3a51a5bc3d4f_9 : Rule :=
  ⟨"乡镇人民代表大会举行会议的十日前", .earlier, "上次人民代表大会主席团将开会时间和会议事项通知代表"⟩
theorem rule_3a51a5bc3d4f_9 (e : Evidence) :
    review check_3a51a5bc3d4f_9 e = .recorded ↔ e.scope check_3a51a5bc3d4f_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3a51a5bc3d4f_9 e = .yes ∧ e.office check_3a51a5bc3d4f_9.handling = .yes ∧
      e.action check_3a51a5bc3d4f_9.handling = .yes :=
  recorded_iff check_3a51a5bc3d4f_9 e
example : tests check_3a51a5bc3d4f_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .differentStage, .differentStage, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十三条（节选）　常务委员会任命的国家机关工作人员任职期间去世的，其职务自行终止，由提请机关或者提请人报常务委员会备案。
明列事项的承办核对
-/
def check_c57462ae784f_13 : Rule :=
  ⟨"常务委员会任命的国家机关工作人员任职期间去世的，其职务自行终止", .matter, "提请机关或者提请人报常务委员会备案"⟩
theorem rule_c57462ae784f_13 (e : Evidence) :
    review check_c57462ae784f_13 e = .recorded ↔ e.scope check_c57462ae784f_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c57462ae784f_13 e = .yes ∧ e.office check_c57462ae784f_13.handling = .yes ∧
      e.action check_c57462ae784f_13.handling = .yes :=
  recorded_iff check_c57462ae784f_13 e
example : tests check_c57462ae784f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十三条（节选）　专门委员会主任委员、副主任委员和委员的人选，由主席团在代表中提名。
明列事项的承办核对
-/
def check_39dd36ea59f5_33 : Rule :=
  ⟨"专门委员会主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名"⟩
theorem rule_39dd36ea59f5_33 (e : Evidence) :
    review check_39dd36ea59f5_33 e = .recorded ↔ e.scope check_39dd36ea59f5_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_39dd36ea59f5_33 e = .yes ∧ e.office check_39dd36ea59f5_33.handling = .yes ∧
      e.action check_39dd36ea59f5_33.handling = .yes :=
  recorded_iff check_39dd36ea59f5_33 e
example : tests check_39dd36ea59f5_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第四十八条（节选）　对可能引发或者已经形成重大金融风险且未明确风险处置责任单位的，由风险发生地设区的市、县（市、区）人民政府负责组织、协调有关部门开展风险处置相关工作。
明示前提的承办核对
-/
def check_7c3dff007c0a_48 : Rule :=
  ⟨"对可能引发或者已经形成重大金融风险且未明确风险处置责任单位的", .ifCase, "风险发生地设区的市、县（市、区）人民政府负责组织、协调有关部门开展风险处置相关工作"⟩
theorem rule_7c3dff007c0a_48 (e : Evidence) :
    review check_7c3dff007c0a_48 e = .recorded ↔ e.scope check_7c3dff007c0a_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7c3dff007c0a_48 e = .yes ∧ e.office check_7c3dff007c0a_48.handling = .yes ∧
      e.action check_7c3dff007c0a_48.handling = .yes :=
  recorded_iff check_7c3dff007c0a_48 e
example : tests check_7c3dff007c0a_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十七条（节选）　地下管线综合管廊的日常维护管理，由住房城乡建设主管部门委托专业机构，或者通过招标方式择优选取维护管理单位进行。
明列事项的承办核对
-/
def check_9243aba48f93_37 : Rule :=
  ⟨"地下管线综合管廊的日常维护管理", .matter, "住房城乡建设主管部门委托专业机构，或者通过招标方式择优选取维护管理单位进行"⟩
theorem rule_9243aba48f93_37 (e : Evidence) :
    review check_9243aba48f93_37 e = .recorded ↔ e.scope check_9243aba48f93_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9243aba48f93_37 e = .yes ∧ e.office check_9243aba48f93_37.handling = .yes ∧
      e.action check_9243aba48f93_37.handling = .yes :=
  recorded_iff check_9243aba48f93_37 e
example : tests check_9243aba48f93_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第三十七条（节选）　基本养老保险基金不敷使用时，由政府财政予以支持。
所列场合的承办核对
-/
def check_2445d4f8a228_37 : Rule :=
  ⟨"基本养老保险基金不敷使用时", .atOccasion, "政府财政予以支持"⟩
theorem rule_2445d4f8a228_37 (e : Evidence) :
    review check_2445d4f8a228_37 e = .recorded ↔ e.scope check_2445d4f8a228_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2445d4f8a228_37 e = .yes ∧ e.office check_2445d4f8a228_37.handling = .yes ∧
      e.action check_2445d4f8a228_37.handling = .yes :=
  recorded_iff check_2445d4f8a228_37 e
example : tests check_2445d4f8a228_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第五条（节选）　居民委员会的设立、撤销、规模调整，应在充分征求居民意见的基础上，由街道办事处提出，报不设区的市、市辖区的人民政府决定。
明列事项的承办核对
-/
def check_2d59d7ef1b29_5 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整，应在充分征求居民意见的基础上", .matter, "街道办事处提出，报不设区的市、市辖区的人民政府决定"⟩
theorem rule_2d59d7ef1b29_5 (e : Evidence) :
    review check_2d59d7ef1b29_5 e = .recorded ↔ e.scope check_2d59d7ef1b29_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2d59d7ef1b29_5 e = .yes ∧ e.office check_2d59d7ef1b29_5.handling = .yes ∧
      e.action check_2d59d7ef1b29_5.handling = .yes :=
  recorded_iff check_2d59d7ef1b29_5 e
example : tests check_2d59d7ef1b29_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十条（节选）　居民委员会的成员，由居民会议或者居民户代表会议或者居民小组代表会议选举产生。
明列事项的承办核对
-/
def check_2d59d7ef1b29_10 : Rule :=
  ⟨"居民委员会的成员", .matter, "居民会议或者居民户代表会议或者居民小组代表会议选举产生"⟩
theorem rule_2d59d7ef1b29_10 (e : Evidence) :
    review check_2d59d7ef1b29_10 e = .recorded ↔ e.scope check_2d59d7ef1b29_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2d59d7ef1b29_10 e = .yes ∧ e.office check_2d59d7ef1b29_10.handling = .yes ∧
      e.action check_2d59d7ef1b29_10.handling = .yes :=
  recorded_iff check_2d59d7ef1b29_10 e
example : tests check_2d59d7ef1b29_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第十七条（节选）　〔提名方式〕选举村民委员会，由登记参加选举的村民直接提名候选人。
明列事项的承办核对
-/
def check_9aa1d2537adf_17 : Rule :=
  ⟨"〔提名方式〕选举村民委员会", .matter, "登记参加选举的村民直接提名候选人"⟩
theorem rule_9aa1d2537adf_17 (e : Evidence) :
    review check_9aa1d2537adf_17 e = .recorded ↔ e.scope check_9aa1d2537adf_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9aa1d2537adf_17 e = .yes ∧ e.office check_9aa1d2537adf_17.handling = .yes ∧
      e.action check_9aa1d2537adf_17.handling = .yes :=
  recorded_iff check_9aa1d2537adf_17 e
example : tests check_9aa1d2537adf_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcfb5e64e97
原文节选
第八条（节选）　价格认定机构进行价格认定确有困难的，经与提出机关协商一致，并报请上一级价格认定机构同意后，由提出机关向上一级价格认定机构提出。
所列节点之后的承办核对
-/
def check_9667a1721f6c_8 : Rule :=
  ⟨"价格认定机构进行价格认定确有困难的，经与提出机关协商一致，并报请上一级价格认定机构同意后", .later, "提出机关向上一级价格认定机构提出"⟩
theorem rule_9667a1721f6c_8 (e : Evidence) :
    review check_9667a1721f6c_8 e = .recorded ↔ e.scope check_9667a1721f6c_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9667a1721f6c_8 e = .yes ∧ e.office check_9667a1721f6c_8.handling = .yes ∧
      e.action check_9667a1721f6c_8.handling = .yes :=
  recorded_iff check_9667a1721f6c_8 e
example : tests check_9667a1721f6c_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第三十一条（节选）　物业服务区域内业主人数较少且经全体业主一致同意，不成立业主大会的，由全体业主共同履行业主大会和业主委员会职责。
明示前提的承办核对
-/
def check_8fbd45f5ed53_31 : Rule :=
  ⟨"物业服务区域内业主人数较少且经全体业主一致同意，不成立业主大会的", .ifCase, "全体业主共同履行业主大会和业主委员会职责"⟩
theorem rule_8fbd45f5ed53_31 (e : Evidence) :
    review check_8fbd45f5ed53_31 e = .recorded ↔ e.scope check_8fbd45f5ed53_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8fbd45f5ed53_31 e = .yes ∧ e.office check_8fbd45f5ed53_31.handling = .yes ∧
      e.action check_8fbd45f5ed53_31.handling = .yes :=
  recorded_iff check_8fbd45f5ed53_31 e
example : tests check_8fbd45f5ed53_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第二十四条（节选）　股份合作企业不设董事会的，经理（厂长）为企业法定代表人，由股东会或者股东代表会选举和更换，向股东会或者股东代表会负责，行使企业章程规定的职权。
明列事项的承办核对
-/
def check_10fc39ce3a38_24 : Rule :=
  ⟨"股份合作企业不设董事会的，经理（厂长）为企业法定代表人", .matter, "股东会或者股东代表会选举和更换，向股东会或者股东代表会负责，行使企业章程规定的职权"⟩
theorem rule_10fc39ce3a38_24 (e : Evidence) :
    review check_10fc39ce3a38_24 e = .recorded ↔ e.scope check_10fc39ce3a38_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_10fc39ce3a38_24 e = .yes ∧ e.office check_10fc39ce3a38_24.handling = .yes ∧
      e.action check_10fc39ce3a38_24.handling = .yes :=
  recorded_iff check_10fc39ce3a38_24 e
example : tests check_10fc39ce3a38_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
