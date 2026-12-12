import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确立的立法基本原则，
同一记录办理事项核对
-/
def check_ddab9aed31ca_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确立的立法基本原则"⟩
theorem rule_ddab9aed31ca_4 (e : Evidence) :
    review check_ddab9aed31ca_4 e = .matched ↔ backed check_ddab9aed31ca_4 e :=
  matched_iff check_ddab9aed31ca_4 e
example : tests check_ddab9aed31ca_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第二十九条（节选）　专门委员会审议和工作委员会审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_ddab9aed31ca_29 : Rule :=
  ⟨"专门委员会审议和工作委员会审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_ddab9aed31ca_29 (e : Evidence) :
    review check_ddab9aed31ca_29 e = .matched ↔ backed check_ddab9aed31ca_29 e :=
  matched_iff check_ddab9aed31ca_29 e
example : tests check_ddab9aed31ca_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第六十四条（节选）　市地方性法规颁布后，全市各级国家机关应当落实执法司法普法责任，
同一记录办理事项核对
-/
def check_ddab9aed31ca_64 : Rule :=
  ⟨"市地方性法规颁布后，全市各级国家机关应当", false, .actImplement, "执法司法普法责任"⟩
theorem rule_ddab9aed31ca_64 (e : Evidence) :
    review check_ddab9aed31ca_64 e = .matched ↔ backed check_ddab9aed31ca_64 e :=
  matched_iff check_ddab9aed31ca_64 e
example : tests check_ddab9aed31ca_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第七十七条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_ddab9aed31ca_77 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_ddab9aed31ca_77 (e : Evidence) :
    review check_ddab9aed31ca_77 e = .matched ↔ backed check_ddab9aed31ca_77 e :=
  matched_iff check_ddab9aed31ca_77 e
example : tests check_ddab9aed31ca_77 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
原文节选
第二十九条（节选）　机动车驾驶人应当遵守道路交通法律、法规，
同一记录办理事项核对
-/
def check_1e93dbdc540a_29 : Rule :=
  ⟨"机动车驾驶人应当", false, .actObserve, "道路交通法律、法规"⟩
theorem rule_1e93dbdc540a_29 (e : Evidence) :
    review check_1e93dbdc540a_29 e = .matched ↔ backed check_1e93dbdc540a_29 e :=
  matched_iff check_1e93dbdc540a_29 e
example : tests check_1e93dbdc540a_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
原文节选
第十三条（节选）　重点单位应当建立气象灾害预报预警信息接收终端，
同一记录办理事项核对
-/
def check_bfac67d6177d_13 : Rule :=
  ⟨"重点单位应当", false, .actBuild, "气象灾害预报预警信息接收终端"⟩
theorem rule_bfac67d6177d_13 (e : Evidence) :
    review check_bfac67d6177d_13 e = .matched ↔ backed check_bfac67d6177d_13 e :=
  matched_iff check_bfac67d6177d_13 e
example : tests check_bfac67d6177d_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第十条（节选）　市、县(市、区)人民政府应当落实水资源生态保护补偿制度，
同一记录办理事项核对
-/
def check_749cf656eb43_10 : Rule :=
  ⟨"市、县(市、区)人民政府应当", false, .actImplement, "水资源生态保护补偿制度"⟩
theorem rule_749cf656eb43_10 (e : Evidence) :
    review check_749cf656eb43_10 e = .matched ↔ backed check_749cf656eb43_10 e :=
  matched_iff check_749cf656eb43_10 e
example : tests check_749cf656eb43_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
原文节选
第三十三条（节选）　经营餐饮、宾馆、洗浴、水上娱乐等服务行业，应当采取节约用水措施。
同一记录办理事项核对
-/
def check_749cf656eb43_33 : Rule :=
  ⟨"经营餐饮、宾馆、洗浴、水上娱乐等服务行业，应当", false, .actTake, "节约用水措施"⟩
theorem rule_749cf656eb43_33 (e : Evidence) :
    review check_749cf656eb43_33 e = .matched ↔ backed check_749cf656eb43_33 e :=
  matched_iff check_749cf656eb43_33 e
example : tests check_749cf656eb43_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
