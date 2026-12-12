import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第七十四条（节选）　市人民代表大会常务委员会对应当报送备案的政府规章及其他规范性文件进行审查，
同一记录办理事项核对
-/
def check_97292c2c5e99_74 : Rule :=
  ⟨"市人民代表大会常务委员会对应当", false, .actReportTo, "备案的政府规章及其他规范性文件进行审查"⟩
theorem rule_97292c2c5e99_74 (e : Evidence) :
    review check_97292c2c5e99_74 e = .matched ↔ backed check_97292c2c5e99_74 e :=
  matched_iff check_97292c2c5e99_74 e
example : tests check_97292c2c5e99_74 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沧州市城市公共汽车客运管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9
原文节选
第八条（节选）　城市公共汽车站点的命名应当遵循方便公众识别、同站同名，
同一记录办理事项核对
-/
def check_d18274ccfc10_8 : Rule :=
  ⟨"城市公共汽车站点的命名应当", false, .actFollow, "方便公众识别、同站同名"⟩
theorem rule_d18274ccfc10_8 (e : Evidence) :
    review check_d18274ccfc10_8 e = .matched ↔ backed check_d18274ccfc10_8 e :=
  matched_iff check_d18274ccfc10_8 e
example : tests check_d18274ccfc10_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第十二条（节选）　从事电梯安装、改造、修理的单位应当编制安全施工方案，
同一记录办理事项核对
-/
def check_729e86370a9c_12 : Rule :=
  ⟨"从事电梯安装、改造、修理的单位应当", false, .actPrepare, "安全施工方案"⟩
theorem rule_729e86370a9c_12 (e : Evidence) :
    review check_729e86370a9c_12 e = .matched ↔ backed check_729e86370a9c_12 e :=
  matched_iff check_729e86370a9c_12 e
example : tests check_729e86370a9c_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第四条（节选）　餐厨垃圾管理应当遵循政府主导、社会参与、综合利用的原则，
同一记录办理事项核对
-/
def check_5d81d5b50af1_4 : Rule :=
  ⟨"餐厨垃圾管理应当", false, .actFollow, "政府主导、社会参与、综合利用的原则"⟩
theorem rule_5d81d5b50af1_4 (e : Evidence) :
    review check_5d81d5b50af1_4 e = .matched ↔ backed check_5d81d5b50af1_4 e :=
  matched_iff check_5d81d5b50af1_4 e
example : tests check_5d81d5b50af1_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
