import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第三条（节选）　工商、文化、体育、新闻出版、环保、卫生、交通、广播电视、建设、城管等部门，应按各自职责协同公安机关实施本规定。
单字义务词与主语或事项与履行记录
-/
def check_bad9d2312979_3 : Rule :=
  ⟨"工商、文化、体育、新闻出版、环保、卫生、交通、广播电视、建设、城管等部门，", .subject, "应按各自职责协同公安机关实施本规定"⟩
theorem rule_bad9d2312979_3 (e : Evidence) :
    review check_bad9d2312979_3 e = .supports ↔ e.scope check_bad9d2312979_3.lead = .yes ∧
      e.subject check_bad9d2312979_3.lead = .yes ∧ frameMatches check_bad9d2312979_3 e = .yes ∧ e.excepted = .no ∧
      found check_bad9d2312979_3 e true = true ∧ found check_bad9d2312979_3 e false = false :=
  support_iff check_bad9d2312979_3 e
example : tests check_bad9d2312979_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第四条（节选）　公民在公共场所活动，应遵守法律、法规和规章。
单字义务词与主语或事项与履行记录
-/
def check_bad9d2312979_4 : Rule :=
  ⟨"公民在公共场所活动，", .subject, "应遵守法律、法规和规章"⟩
theorem rule_bad9d2312979_4 (e : Evidence) :
    review check_bad9d2312979_4 e = .supports ↔ e.scope check_bad9d2312979_4.lead = .yes ∧
      e.subject check_bad9d2312979_4.lead = .yes ∧ frameMatches check_bad9d2312979_4 e = .yes ∧ e.excepted = .no ∧
      found check_bad9d2312979_4 e true = true ∧ found check_bad9d2312979_4 e false = false :=
  support_iff check_bad9d2312979_4 e
example : tests check_bad9d2312979_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十九条（节选）　在公园出入口、主要园路、建筑物出入口及公共厕所等处应设置无障碍设施。
单字义务词与主语或事项与履行记录
-/
def check_150ddaea0c1c_19 : Rule :=
  ⟨"在公园出入口、主要园路、建筑物出入口及公共厕所等处", .subject, "应设置无障碍设施"⟩
theorem rule_150ddaea0c1c_19 (e : Evidence) :
    review check_150ddaea0c1c_19 e = .supports ↔ e.scope check_150ddaea0c1c_19.lead = .yes ∧
      e.subject check_150ddaea0c1c_19.lead = .yes ∧ frameMatches check_150ddaea0c1c_19 e = .yes ∧ e.excepted = .no ∧
      found check_150ddaea0c1c_19 e true = true ∧ found check_150ddaea0c1c_19 e false = false :=
  support_iff check_150ddaea0c1c_19 e
example : tests check_150ddaea0c1c_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二十条（节选）　公园应根据规划和交通需要设置游人集散场地和机动车、非机动车停放场(点)。
单字义务词与主语或事项与履行记录
-/
def check_150ddaea0c1c_20 : Rule :=
  ⟨"公园", .subject, "应根据规划和交通需要设置游人集散场地和机动车、非机动车停放场(点)"⟩
theorem rule_150ddaea0c1c_20 (e : Evidence) :
    review check_150ddaea0c1c_20 e = .supports ↔ e.scope check_150ddaea0c1c_20.lead = .yes ∧
      e.subject check_150ddaea0c1c_20.lead = .yes ∧ frameMatches check_150ddaea0c1c_20 e = .yes ∧ e.excepted = .no ∧
      found check_150ddaea0c1c_20 e true = true ∧ found check_150ddaea0c1c_20 e false = false :=
  support_iff check_150ddaea0c1c_20 e
example : tests check_150ddaea0c1c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二十六条（节选）　公园入口处应设置游园导游图、公园简介、游园须知;
单字义务词与主语或事项与履行记录
-/
def check_150ddaea0c1c_26 : Rule :=
  ⟨"公园入口处", .subject, "应设置游园导游图、公园简介、游园须知"⟩
theorem rule_150ddaea0c1c_26 (e : Evidence) :
    review check_150ddaea0c1c_26 e = .supports ↔ e.scope check_150ddaea0c1c_26.lead = .yes ∧
      e.subject check_150ddaea0c1c_26.lead = .yes ∧ frameMatches check_150ddaea0c1c_26 e = .yes ∧ e.excepted = .no ∧
      found check_150ddaea0c1c_26 e true = true ∧ found check_150ddaea0c1c_26 e false = false :=
  support_iff check_150ddaea0c1c_26 e
example : tests check_150ddaea0c1c_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第三十五条（节选）　对发生地震等重大灾害需要进入公园避灾避险的，公园管理机构应及时开放已经划定的避险场所。
单字义务词与前件与履行记录
-/
def check_150ddaea0c1c_35 : Rule :=
  ⟨"对发生地震等重大灾害需要进入公园避灾避险的，公园管理机构", .condition, "应及时开放已经划定的避险场所"⟩
theorem rule_150ddaea0c1c_35 (e : Evidence) :
    review check_150ddaea0c1c_35 e = .supports ↔ e.scope check_150ddaea0c1c_35.lead = .yes ∧
      e.subject check_150ddaea0c1c_35.lead = .yes ∧ frameMatches check_150ddaea0c1c_35 e = .yes ∧ e.excepted = .no ∧
      found check_150ddaea0c1c_35 e true = true ∧ found check_150ddaea0c1c_35 e false = false :=
  support_iff check_150ddaea0c1c_35 e
example : tests check_150ddaea0c1c_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第五条（节选）　宗教活动场所合并、分立、终止或者变更登记内容，该场所的管理组织应到原登记发证机关办理变更手续。
单字义务词与主语或事项与履行记录
-/
def check_6703b884312d_5 : Rule :=
  ⟨"宗教活动场所合并、分立、终止或者变更登记内容，该场所的管理组织", .subject, "应到原登记发证机关办理变更手续"⟩
theorem rule_6703b884312d_5 (e : Evidence) :
    review check_6703b884312d_5 e = .supports ↔ e.scope check_6703b884312d_5.lead = .yes ∧
      e.subject check_6703b884312d_5.lead = .yes ∧ frameMatches check_6703b884312d_5 e = .yes ∧ e.excepted = .no ∧
      found check_6703b884312d_5 e true = true ∧ found check_6703b884312d_5 e false = false :=
  support_iff check_6703b884312d_5 e
example : tests check_6703b884312d_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第二条（节选）　凡在本市行政区域内从事食用农产品生产和销售活动，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_1c42001855f0_2 : Rule :=
  ⟨"凡在本市行政区域内从事食用农产品生产和销售活动，均", .subject, "应遵守本条例"⟩
theorem rule_1c42001855f0_2 (e : Evidence) :
    review check_1c42001855f0_2 e = .supports ↔ e.scope check_1c42001855f0_2.lead = .yes ∧
      e.subject check_1c42001855f0_2.lead = .yes ∧ frameMatches check_1c42001855f0_2 e = .yes ∧ e.excepted = .no ∧
      found check_1c42001855f0_2 e true = true ∧ found check_1c42001855f0_2 e false = false :=
  support_iff check_1c42001855f0_2 e
example : tests check_1c42001855f0_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第十三条（节选）　食用农产品生产企业、农民专业合作经济组织应建立食用农产品质量安全检测制度，设立自检机构或委托其他法定检测机构对其生产的食用农产品实行质量安全检测，并在销售产品时提供相应合格证明。
单字义务词与主语或事项与履行记录
-/
def check_1c42001855f0_13 : Rule :=
  ⟨"食用农产品生产企业、农民专业合作经济组织", .subject, "应建立食用农产品质量安全检测制度，设立自检机构或委托其他法定检测机构对其生产的食用农产品实行质量安全检测，并在销售产品时提供相应合格证明"⟩
theorem rule_1c42001855f0_13 (e : Evidence) :
    review check_1c42001855f0_13 e = .supports ↔ e.scope check_1c42001855f0_13.lead = .yes ∧
      e.subject check_1c42001855f0_13.lead = .yes ∧ frameMatches check_1c42001855f0_13 e = .yes ∧ e.excepted = .no ∧
      found check_1c42001855f0_13 e true = true ∧ found check_1c42001855f0_13 e false = false :=
  support_iff check_1c42001855f0_13 e
example : tests check_1c42001855f0_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
