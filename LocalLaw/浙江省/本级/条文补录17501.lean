import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第四十二条（节选）　开展与中医药有关的下列工作，应当设立由适当比例的中医药专家组成的评审、评估、鉴定专门组织；也可以组织有关专家进行评审、评估、鉴定，但其中中医药专家人数不得少于专家总数的百分之五十：（一）纳入基本医疗诊疗项目补充目录的中医诊疗技术评选；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_baf7d672ccde_42 : Rule :=
  ⟨"开展与中医药有关的下列工作，应当设立由适当比例的中医药专家组成的评审、评估、鉴定专门组织；也可以组织有关专家进行评审、评估、鉴定，但其中中医药专家人数不得少于专家总数的百分之五十", .includeItem, ["纳入基本医疗诊疗项目补充目录的中医诊疗技术评选"]⟩
theorem rule_baf7d672ccde_42 (e : Evidence) :
    review check_baf7d672ccde_42 1 e = positive check_baf7d672ccde_42.mode ↔
    e.scope check_baf7d672ccde_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_baf7d672ccde_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_baf7d672ccde_42 1 e
set_option maxRecDepth 4096 in
example : tests check_baf7d672ccde_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_baf7d672ccde_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第四十四条（节选）　县级以上人民政府应当按照国家和省有关规定，对发展中医药事业做出下列突出贡献的单位和个人给予褒扬、激励：（一）在中医药医疗、教育、科学研究、管理、服务贸易以及产业发展、文化传播、中西医结合等方面成绩显著的；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_baf7d672ccde_44 : Rule :=
  ⟨"县级以上人民政府应当按照国家和省有关规定，对发展中医药事业做出下列突出贡献的单位和个人给予褒扬、激励", .duty, ["在中医药医疗、教育、科学研究、管理、服务贸易以及产业发展、文化传播、中西医结合等方面成绩显著的"]⟩
theorem rule_baf7d672ccde_44 (e : Evidence) :
    review check_baf7d672ccde_44 1 e = positive check_baf7d672ccde_44.mode ↔
    e.scope check_baf7d672ccde_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_baf7d672ccde_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_baf7d672ccde_44 1 e
set_option maxRecDepth 4096 in
example : tests check_baf7d672ccde_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_baf7d672ccde_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第十九条（节选）　勤务辅警根据公安机关的安排或者人民警察的指挥，可以协助从事下列工作：（一）治安巡逻、值守、安全巡查；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_27ae4f0e088d_19 : Rule :=
  ⟨"勤务辅警根据公安机关的安排或者人民警察的指挥，可以协助从事下列工作", .option, ["治安巡逻、值守、安全巡查"]⟩
theorem rule_27ae4f0e088d_19 (e : Evidence) :
    review check_27ae4f0e088d_19 1 e = positive check_27ae4f0e088d_19.mode ↔
    e.scope check_27ae4f0e088d_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_27ae4f0e088d_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_27ae4f0e088d_19 1 e
set_option maxRecDepth 4096 in
example : tests check_27ae4f0e088d_19 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_27ae4f0e088d_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第三十一条（节选）　下列人员在户籍所在地选区登记：（一）社区矫正对象没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9ec180083ac7_31 : Rule :=
  ⟨"下列人员在户籍所在地选区登记", .includeItem, ["社区矫正对象没有附加剥夺政治权利的"]⟩
theorem rule_9ec180083ac7_31 (e : Evidence) :
    review check_9ec180083ac7_31 1 e = positive check_9ec180083ac7_31.mode ↔
    e.scope check_9ec180083ac7_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9ec180083ac7_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9ec180083ac7_31 1 e
set_option maxRecDepth 4096 in
example : tests check_9ec180083ac7_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9ec180083ac7_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第五条（节选）　市场监督管理部门应当按规定向社会提供下列信息查询服务：（一）企业的工商登记情况；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_268cbc456468_5 : Rule :=
  ⟨"市场监督管理部门应当按规定向社会提供下列信息查询服务", .duty, ["企业的工商登记情况"]⟩
theorem rule_268cbc456468_5 (e : Evidence) :
    review check_268cbc456468_5 1 e = positive check_268cbc456468_5.mode ↔
    e.scope check_268cbc456468_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_268cbc456468_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_268cbc456468_5 1 e
set_option maxRecDepth 4096 in
example : tests check_268cbc456468_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_268cbc456468_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01f72e9f0707
原文节选
第八条（节选）　父母应当预防和制止未成年人有下列行为：（一）旷课、校园欺凌、夜不归宿、离家出走、沉迷网络、吸烟、饮酒、打架斗殴、赌博、吸毒等；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_454992841977_8 : Rule :=
  ⟨"父母应当预防和制止未成年人有下列行为", .duty, ["旷课、校园欺凌、夜不归宿、离家出走、沉迷网络、吸烟、饮酒、打架斗殴、赌博、吸毒等"]⟩
theorem rule_454992841977_8 (e : Evidence) :
    review check_454992841977_8 1 e = positive check_454992841977_8.mode ↔
    e.scope check_454992841977_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_454992841977_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_454992841977_8 1 e
set_option maxRecDepth 4096 in
example : tests check_454992841977_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_454992841977_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第二十八条（节选）　设区的市、县（市、区）人民政府认为有发生房屋安全事故现实危险的，应当立即启动房屋使用安全应急处置预案，并可以根据实际情况决定采取下列措施，任何单位和个人不得阻挠：（一）对水、电供应和可燃气体、液体输送进行控制；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3386188d33d6_28 : Rule :=
  ⟨"设区的市、县（市、区）人民政府认为有发生房屋安全事故现实危险的，应当立即启动房屋使用安全应急处置预案，并可以根据实际情况决定采取下列措施，任何单位和个人不得阻挠", .includeItem, ["对水、电供应和可燃气体、液体输送进行控制"]⟩
theorem rule_3386188d33d6_28 (e : Evidence) :
    review check_3386188d33d6_28 1 e = positive check_3386188d33d6_28.mode ↔
    e.scope check_3386188d33d6_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3386188d33d6_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3386188d33d6_28 1 e
set_option maxRecDepth 4096 in
example : tests check_3386188d33d6_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3386188d33d6_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第四十条（节选）　依法承担松材线虫病防治职责的部门和单位有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由有管理权限的机关给予行政处分；构成犯罪的，依法追究刑事责任：（一）未按照本条例规定履行松材线虫病防治职责，造成严重后果的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8c7969bfd8c5_40 : Rule :=
  ⟨"依法承担松材线虫病防治职责的部门和单位有下列行为之一的，对直接负责的主管人员和其他直接责任人员，由有管理权限的机关给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["未按照本条例规定履行松材线虫病防治职责，造成严重后果的"]⟩
theorem rule_8c7969bfd8c5_40 (e : Evidence) :
    review check_8c7969bfd8c5_40 1 e = positive check_8c7969bfd8c5_40.mode ↔
    e.scope check_8c7969bfd8c5_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c7969bfd8c5_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8c7969bfd8c5_40 1 e
set_option maxRecDepth 4096 in
example : tests check_8c7969bfd8c5_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8c7969bfd8c5_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第三十一条（节选）　在气象探测环境保护范围内，禁止从事下列危害气象探测环境的行为：（一）设置超过规定高度的建（构）筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7934e130489a_31 : Rule :=
  ⟨"在气象探测环境保护范围内，禁止从事下列危害气象探测环境的行为", .ban, ["设置超过规定高度的建（构）筑物"]⟩
theorem rule_7934e130489a_31 (e : Evidence) :
    review check_7934e130489a_31 1 e = positive check_7934e130489a_31.mode ↔
    e.scope check_7934e130489a_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7934e130489a_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7934e130489a_31 1 e
set_option maxRecDepth 4096 in
example : tests check_7934e130489a_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7934e130489a_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第十九条（节选）　在海塘管理范围内，禁止从事下列行为：（一）设置阻断防汛抢险或者妨碍海塘日常管理的固定隔离设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ee22d207577_19 : Rule :=
  ⟨"在海塘管理范围内，禁止从事下列行为", .ban, ["设置阻断防汛抢险或者妨碍海塘日常管理的固定隔离设施"]⟩
theorem rule_6ee22d207577_19 (e : Evidence) :
    review check_6ee22d207577_19 1 e = positive check_6ee22d207577_19.mode ↔
    e.scope check_6ee22d207577_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ee22d207577_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ee22d207577_19 1 e
set_option maxRecDepth 4096 in
example : tests check_6ee22d207577_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ee22d207577_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第七条（节选）　县级以上人民政府应当履行下列消防工作职责：（一）建立健全消防安全委员会制度，确定成员单位工作职责，研究解决消防工作重大问题；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3c86310b273e_7 : Rule :=
  ⟨"县级以上人民政府应当履行下列消防工作职责", .duty, ["建立健全消防安全委员会制度，确定成员单位工作职责，研究解决消防工作重大问题"]⟩
theorem rule_3c86310b273e_7 (e : Evidence) :
    review check_3c86310b273e_7 1 e = positive check_3c86310b273e_7.mode ↔
    e.scope check_3c86310b273e_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3c86310b273e_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3c86310b273e_7 1 e
set_option maxRecDepth 4096 in
example : tests check_3c86310b273e_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3c86310b273e_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第六十五条（节选）　本条例下列用语的含义：（一）渔业水域，是指本省管辖水域中鱼、虾、蟹、贝类的产卵场、索饵场、越冬场、洄游通道和渔业养殖水域、滩涂。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1ff1733f35b3_65 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["渔业水域，是指本省管辖水域中鱼、虾、蟹、贝类的产卵场、索饵场、越冬场、洄游通道和渔业养殖水域、滩涂"]⟩
theorem rule_1ff1733f35b3_65 (e : Evidence) :
    review check_1ff1733f35b3_65 1 e = positive check_1ff1733f35b3_65.mode ↔
    e.scope check_1ff1733f35b3_65.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ff1733f35b3_65 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1ff1733f35b3_65 1 e
set_option maxRecDepth 4096 in
example : tests check_1ff1733f35b3_65 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1ff1733f35b3_65 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1b77809bc
原文节选
第六十六条（节选）　有下列情形之一，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为：（一）违法排放、倾倒、处置污染物、废弃物或者其他物质的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2f965052cd82_66 : Rule :=
  ⟨"有下列情形之一，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为", .includeItem, ["违法排放、倾倒、处置污染物、废弃物或者其他物质的"]⟩
theorem rule_2f965052cd82_66 (e : Evidence) :
    review check_2f965052cd82_66 1 e = positive check_2f965052cd82_66.mode ↔
    e.scope check_2f965052cd82_66.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2f965052cd82_66 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2f965052cd82_66 1 e
set_option maxRecDepth 4096 in
example : tests check_2f965052cd82_66 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2f965052cd82_66 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第五十条（节选）　本条例所称管道附属设施包括:（一）管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2076f8be197a_50 : Rule :=
  ⟨"本条例所称管道附属设施包括", .includeItem, ["管道的加压站、加热站、计量站、集油站、集气站、输油站、输气站、配气站、处理场、清管站、阀室、阀井、放空设施、油库、储气库、装卸栈桥、装卸场"]⟩
theorem rule_2076f8be197a_50 (e : Evidence) :
    review check_2076f8be197a_50 1 e = positive check_2076f8be197a_50.mode ↔
    e.scope check_2076f8be197a_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2076f8be197a_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2076f8be197a_50 1 e
set_option maxRecDepth 4096 in
example : tests check_2076f8be197a_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2076f8be197a_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第四十六条（节选）　违反本条例规定，医疗机构有下列情形之一，由卫生健康主管部门责令改正；情节严重的，给予通报批评，并由有权机关按照管理权限对直接负责的主管人员和其他责任人员依法予以处理：（一）未经调度擅自使用救护车的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eadb481e1c82_46 : Rule :=
  ⟨"违反本条例规定，医疗机构有下列情形之一，由卫生健康主管部门责令改正；情节严重的，给予通报批评，并由有权机关按照管理权限对直接负责的主管人员和其他责任人员依法予以处理", .includeItem, ["未经调度擅自使用救护车的"]⟩
theorem rule_eadb481e1c82_46 (e : Evidence) :
    review check_eadb481e1c82_46 1 e = positive check_eadb481e1c82_46.mode ↔
    e.scope check_eadb481e1c82_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eadb481e1c82_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eadb481e1c82_46 1 e
set_option maxRecDepth 4096 in
example : tests check_eadb481e1c82_46 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eadb481e1c82_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《浙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859e7641948
原文节选
第二十一条（节选）　集体协商双方签订劳动安全卫生专项集体合同的，应当包括以下内容：（一）劳动安全卫生责任制；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b368bf21137f_21 : Rule :=
  ⟨"集体协商双方签订劳动安全卫生专项集体合同的，应当包括以下内容", .duty, ["劳动安全卫生责任制"]⟩
theorem rule_b368bf21137f_21 (e : Evidence) :
    review check_b368bf21137f_21 1 e = positive check_b368bf21137f_21.mode ↔
    e.scope check_b368bf21137f_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b368bf21137f_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b368bf21137f_21 1 e
set_option maxRecDepth 4096 in
example : tests check_b368bf21137f_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b368bf21137f_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
