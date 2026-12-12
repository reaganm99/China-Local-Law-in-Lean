import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第十二条（节选）　市人才工作综合主管部门、市人民政府相关主管部门应当落实国家、省高层次人才特殊支持计划，
同一记录办理事项核对
-/
def check_cc1e4a14e134_12 : Rule :=
  ⟨"市人才工作综合主管部门、市人民政府相关主管部门应当", false, .actImplement, "国家、省高层次人才特殊支持计划"⟩
theorem rule_cc1e4a14e134_12 (e : Evidence) :
    review check_cc1e4a14e134_12 e = .matched ↔ backed check_cc1e4a14e134_12 e :=
  matched_iff check_cc1e4a14e134_12 e
example : tests check_cc1e4a14e134_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《中山市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0a92b1f88
原文节选
第十三条（节选）　新建、改建、扩建的供水设施竣工后，建设单位应当组织有关单位进行验收，
同一记录办理事项核对
-/
def check_16538e860a12_13 : Rule :=
  ⟨"新建、改建、扩建的供水设施竣工后，建设单位应当", false, .actOrganize, "有关单位进行验收"⟩
theorem rule_16538e860a12_13 (e : Evidence) :
    review check_16538e860a12_13 e = .matched ↔ backed check_16538e860a12_13 e :=
  matched_iff check_16538e860a12_13 e
example : tests check_16538e860a12_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第三条（节选）　制定地方性法规应当遵循立法法规定的基本原则，
同一记录办理事项核对
-/
def check_b88b5d80b6ad_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "立法法规定的基本原则"⟩
theorem rule_b88b5d80b6ad_3 (e : Evidence) :
    review check_b88b5d80b6ad_3 e = .matched ↔ backed check_b88b5d80b6ad_3 e :=
  matched_iff check_b88b5d80b6ad_3 e
example : tests check_b88b5d80b6ad_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第四十六条（节选）　市人民代表大会专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_b88b5d80b6ad_46 : Rule :=
  ⟨"市人民代表大会专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_b88b5d80b6ad_46 (e : Evidence) :
    review check_b88b5d80b6ad_46 e = .matched ↔ backed check_b88b5d80b6ad_46 e :=
  matched_iff check_b88b5d80b6ad_46 e
example : tests check_b88b5d80b6ad_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
