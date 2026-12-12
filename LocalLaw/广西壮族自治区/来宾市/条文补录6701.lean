import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十三条（节选）　市、北之江流域县（区）、乡（镇）人民政府根据流域水资源保护的需要，经与农村集体经济组织、个人协商一致，可以划定生态公益林，
同一记录可选事项核对
-/
def check_657404751534_23 : Rule :=
  ⟨"市、北之江流域县（区）、乡（镇）人民政府根据流域水资源保护的需要，经与农村集体经济组织、个人协商一致，可以", true, .actDemarcate, "生态公益林"⟩
theorem rule_657404751534_23 (e : Evidence) :
    review check_657404751534_23 e = .matched ↔ backed check_657404751534_23 e :=
  matched_iff check_657404751534_23 e
example : tests check_657404751534_23 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第七条（节选）　二次供水、卫生健康主管部门应当接受社会监督，
同一记录办理事项核对
-/
def check_e378c312b932_7 : Rule :=
  ⟨"二次供水、卫生健康主管部门应当", false, .actUndergo, "社会监督"⟩
theorem rule_e378c312b932_7 (e : Evidence) :
    review check_e378c312b932_7 e = .matched ↔ backed check_e378c312b932_7 e :=
  matched_iff check_e378c312b932_7 e
example : tests check_e378c312b932_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文节选
第二十六条（节选）　市、县（市、区）人民政府糖业发展主管部门或者县（市、区）人民政府确定的监督管理部门以及乡（镇）人民政府，应当组织村（居民）委员会、农业生产经营者，
同一记录办理事项核对
-/
def check_cc5b01ca839c_26 : Rule :=
  ⟨"市、县（市、区）人民政府糖业发展主管部门或者县（市、区）人民政府确定的监督管理部门以及乡（镇）人民政府，应当", false, .actOrganize, "村（居民）委员会、农业生产经营者"⟩
theorem rule_cc5b01ca839c_26 (e : Evidence) :
    review check_cc5b01ca839c_26 e = .matched ↔ backed check_cc5b01ca839c_26 e :=
  matched_iff check_cc5b01ca839c_26 e
example : tests check_cc5b01ca839c_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第四十四条（节选）　法制委员会或者有关专门委员会审议法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_7e25c278474b_44 : Rule :=
  ⟨"法制委员会或者有关专门委员会审议法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_7e25c278474b_44 (e : Evidence) :
    review check_7e25c278474b_44 e = .matched ↔ backed check_7e25c278474b_44 e :=
  matched_iff check_7e25c278474b_44 e
example : tests check_7e25c278474b_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文节选
第十六条（节选）　高层建筑消防控制室应当安排专人值班，
同一记录办理事项核对
-/
def check_414f7201db68_16 : Rule :=
  ⟨"高层建筑消防控制室应当", false, .actArrange, "专人值班"⟩
theorem rule_414f7201db68_16 (e : Evidence) :
    review check_414f7201db68_16 e = .matched ↔ backed check_414f7201db68_16 e :=
  matched_iff check_414f7201db68_16 e
example : tests check_414f7201db68_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
