import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第二十一条（节选）　列入常务委员会会议议程的议案，提议案的机关、提议案人、有关的专门委员会、工作委员会应当提供有关的资料。
同一记录办理事项核对
-/
def check_bc010170df86_21 : Rule :=
  ⟨"列入常务委员会会议议程的议案，提议案的机关、提议案人、有关的专门委员会、工作委员会应当", false, .actSupply, "有关的资料"⟩
theorem rule_bc010170df86_21 (e : Evidence) :
    review check_bc010170df86_21 e = .matched ↔ backed check_bc010170df86_21 e :=
  matched_iff check_bc010170df86_21 e
example : tests check_bc010170df86_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第四十三条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但重大事实不清的，可以组织关于特定问题的调查委员会。
同一记录可选事项核对
-/
def check_bc010170df86_43 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但重大事实不清的，可以", true, .actOrganize, "关于特定问题的调查委员会"⟩
theorem rule_bc010170df86_43 (e : Evidence) :
    review check_bc010170df86_43 e = .matched ↔ backed check_bc010170df86_43 e :=
  matched_iff check_bc010170df86_43 e
example : tests check_bc010170df86_43 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《汕头市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e
原文节选
第四十二条（节选）　供水企业收取水费，应当执行政府依法制定的供水价格，
同一记录办理事项核对
-/
def check_1483ca679844_42 : Rule :=
  ⟨"供水企业收取水费，应当", false, .actExecute, "政府依法制定的供水价格"⟩
theorem rule_1483ca679844_42 (e : Evidence) :
    review check_1483ca679844_42 e = .matched ↔ backed check_1483ca679844_42 e :=
  matched_iff check_1483ca679844_42 e
example : tests check_1483ca679844_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕头市城市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e
原文节选
第三十六条（节选）　市容环境卫生作业服务应当遵循市容环境卫生作业服务规范，
同一记录办理事项核对
-/
def check_e05c9160648f_36 : Rule :=
  ⟨"市容环境卫生作业服务应当", false, .actFollow, "市容环境卫生作业服务规范"⟩
theorem rule_e05c9160648f_36 (e : Evidence) :
    review check_e05c9160648f_36 e = .matched ↔ backed check_e05c9160648f_36 e :=
  matched_iff check_e05c9160648f_36 e
example : tests check_e05c9160648f_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三条（节选）　立法应当遵循立法法规定的基本原则，
同一记录办理事项核对
-/
def check_93fd6904b1ab_3 : Rule :=
  ⟨"立法应当", false, .actFollow, "立法法规定的基本原则"⟩
theorem rule_93fd6904b1ab_3 (e : Evidence) :
    review check_93fd6904b1ab_3 e = .matched ↔ backed check_93fd6904b1ab_3 e :=
  matched_iff check_93fd6904b1ab_3 e
example : tests check_93fd6904b1ab_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第五条（节选）　制定汕头经济特区法规，应当遵循宪法的规定以及法律和行政法规的基本原则，
同一记录办理事项核对
-/
def check_93fd6904b1ab_5 : Rule :=
  ⟨"制定汕头经济特区法规，应当", false, .actFollow, "宪法的规定以及法律和行政法规的基本原则"⟩
theorem rule_93fd6904b1ab_5 (e : Evidence) :
    review check_93fd6904b1ab_5 e = .matched ↔ backed check_93fd6904b1ab_5 e :=
  matched_iff check_93fd6904b1ab_5 e
example : tests check_93fd6904b1ab_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第二十七条（节选）　有关单位和个人应当配合检查，
同一记录办理事项核对
-/
def check_1a86ba00de2b_27 : Rule :=
  ⟨"有关单位和个人应当", false, .actAssist, "检查"⟩
theorem rule_1a86ba00de2b_27 (e : Evidence) :
    review check_1a86ba00de2b_27 e = .matched ↔ backed check_1a86ba00de2b_27 e :=
  matched_iff check_1a86ba00de2b_27 e
example : tests check_1a86ba00de2b_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第八条（节选）　行政执法人员应当参加市人民政府行政执法监督机构统一组织的行政执法资格培训；
同一记录办理事项核对
-/
def check_b08768e9fe3f_8 : Rule :=
  ⟨"行政执法人员应当", false, .actAttend, "市人民政府行政执法监督机构统一组织的行政执法资格培训"⟩
theorem rule_b08768e9fe3f_8 (e : Evidence) :
    review check_b08768e9fe3f_8 e = .matched ↔ backed check_b08768e9fe3f_8 e :=
  matched_iff check_b08768e9fe3f_8 e
example : tests check_b08768e9fe3f_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第三条（节选）　青年志愿服务活动是一项非营利的公益性活动，应当遵循自愿、无偿、平等、诚信、合法的原则。
同一记录办理事项核对
-/
def check_5c67d4ab7ea2_3 : Rule :=
  ⟨"青年志愿服务活动是一项非营利的公益性活动，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_5c67d4ab7ea2_3 (e : Evidence) :
    review check_5c67d4ab7ea2_3 e = .matched ↔ backed check_5c67d4ab7ea2_3 e :=
  matched_iff check_5c67d4ab7ea2_3 e
example : tests check_5c67d4ab7ea2_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
