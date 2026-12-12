import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
原文节选
第二十六条（节选）　法制委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_cfaec50ad22c_26 : Rule :=
  ⟨"法制委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_cfaec50ad22c_26 (e : Evidence) :
    review check_cfaec50ad22c_26 e = .matched ↔ backed check_cfaec50ad22c_26 e :=
  matched_iff check_cfaec50ad22c_26 e
example : tests check_cfaec50ad22c_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《克拉玛依市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8dbff2c5fe6
原文节选
第十二条（节选）　街道办事处办理民生实事项目情况，应当接受街道议事代表会议评议。
同一记录办理事项核对
-/
def check_896356ca6346_12 : Rule :=
  ⟨"街道办事处办理民生实事项目情况，应当", false, .actUndergo, "街道议事代表会议评议"⟩
theorem rule_896356ca6346_12 (e : Evidence) :
    review check_896356ca6346_12 e = .matched ↔ backed check_896356ca6346_12 e :=
  matched_iff check_896356ca6346_12 e
example : tests check_896356ca6346_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
原文节选
第七条（节选）　城市绿化主管部门、新闻媒体应当开展绿化宣传教育工作，
同一记录办理事项核对
-/
def check_bf6d1108ee5d_7 : Rule :=
  ⟨"城市绿化主管部门、新闻媒体应当", false, .actCarryOut, "绿化宣传教育工作"⟩
theorem rule_bf6d1108ee5d_7 (e : Evidence) :
    review check_bf6d1108ee5d_7 e = .matched ↔ backed check_bf6d1108ee5d_7 e :=
  matched_iff check_bf6d1108ee5d_7 e
example : tests check_bf6d1108ee5d_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第六条（节选）　各级人民政府及有关部门、新闻媒体应当开展道路交通安全宣传教育，
同一记录办理事项核对
-/
def check_d722b24661b9_6 : Rule :=
  ⟨"各级人民政府及有关部门、新闻媒体应当", false, .actCarryOut, "道路交通安全宣传教育"⟩
theorem rule_d722b24661b9_6 (e : Evidence) :
    review check_d722b24661b9_6 e = .matched ↔ backed check_d722b24661b9_6 e :=
  matched_iff check_d722b24661b9_6 e
example : tests check_d722b24661b9_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第二十一条（节选）　公共汽车、出租汽车、邮政、外卖配送、快递以及其他交通运输物流企业，应当落实企业安全生产主体责任，
同一记录办理事项核对
-/
def check_d722b24661b9_21 : Rule :=
  ⟨"公共汽车、出租汽车、邮政、外卖配送、快递以及其他交通运输物流企业，应当", false, .actImplement, "企业安全生产主体责任"⟩
theorem rule_d722b24661b9_21 (e : Evidence) :
    review check_d722b24661b9_21 e = .matched ↔ backed check_d722b24661b9_21 e :=
  matched_iff check_d722b24661b9_21 e
example : tests check_d722b24661b9_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第二十八条（节选）　工业和信息化主管部门可以采取文字、图片、音像等形式记录，
同一记录可选事项核对
-/
def check_14f25fe57614_28 : Rule :=
  ⟨"工业和信息化主管部门可以", true, .actTake, "文字、图片、音像等形式记录"⟩
theorem rule_14f25fe57614_28 (e : Evidence) :
    review check_14f25fe57614_28 e = .matched ↔ backed check_14f25fe57614_28 e :=
  matched_iff check_14f25fe57614_28 e
example : tests check_14f25fe57614_28 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第二十七条（节选）　市、区发展和改革部门应当建立公共信用综合评价机制，
同一记录办理事项核对
-/
def check_7d8aeb5944ad_27 : Rule :=
  ⟨"市、区发展和改革部门应当", false, .actBuild, "公共信用综合评价机制"⟩
theorem rule_7d8aeb5944ad_27 (e : Evidence) :
    review check_7d8aeb5944ad_27 e = .matched ↔ backed check_7d8aeb5944ad_27 e :=
  matched_iff check_7d8aeb5944ad_27 e
example : tests check_7d8aeb5944ad_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
