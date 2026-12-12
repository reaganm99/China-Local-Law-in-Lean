import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第十六条（节选）　市、县（市、区）人民政府、乡（镇）人民政府和街道办事处应当开展绿化建设，
同一记录办理事项核对
-/
def check_e42f7b6b9aee_16 : Rule :=
  ⟨"市、县（市、区）人民政府、乡（镇）人民政府和街道办事处应当", false, .actCarryOut, "绿化建设"⟩
theorem rule_e42f7b6b9aee_16 (e : Evidence) :
    review check_e42f7b6b9aee_16 e = .matched ↔ backed check_e42f7b6b9aee_16 e :=
  matched_iff check_e42f7b6b9aee_16 e
example : tests check_e42f7b6b9aee_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第十六条（节选）　市、县（市、区）人民政府应当划定亚高山草甸保护范围，
同一记录办理事项核对
-/
def check_a749ce24d6e2_16 : Rule :=
  ⟨"市、县（市、区）人民政府应当", false, .actDemarcate, "亚高山草甸保护范围"⟩
theorem rule_a749ce24d6e2_16 (e : Evidence) :
    review check_a749ce24d6e2_16 e = .matched ↔ backed check_a749ce24d6e2_16 e :=
  matched_iff check_a749ce24d6e2_16 e
example : tests check_a749ce24d6e2_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十七条（节选）　如果提出的问题与原质询的问题无关，应当提出新的质询案。
同一记录办理事项核对
-/
def check_7984eee300de_57 : Rule :=
  ⟨"如果提出的问题与原质询的问题无关，应当", false, .actPropose, "新的质询案"⟩
theorem rule_7984eee300de_57 (e : Evidence) :
    review check_7984eee300de_57 e = .matched ↔ backed check_7984eee300de_57 e :=
  matched_iff check_7984eee300de_57 e
example : tests check_7984eee300de_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第五十九条（节选）　代表大会可以组织关于特定问题的调查委员会。
同一记录可选事项核对
-/
def check_7984eee300de_59 : Rule :=
  ⟨"代表大会可以", true, .actOrganize, "关于特定问题的调查委员会"⟩
theorem rule_7984eee300de_59 (e : Evidence) :
    review check_7984eee300de_59 e = .matched ↔ backed check_7984eee300de_59 e :=
  matched_iff check_7984eee300de_59 e
example : tests check_7984eee300de_59 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第十二条（节选）　代县历史文化名城保护规划应当划定保护范围。
同一记录办理事项核对
-/
def check_726f3aaf580b_12 : Rule :=
  ⟨"代县历史文化名城保护规划应当", false, .actDemarcate, "保护范围"⟩
theorem rule_726f3aaf580b_12 (e : Evidence) :
    review check_726f3aaf580b_12 e = .matched ↔ backed check_726f3aaf580b_12 e :=
  matched_iff check_726f3aaf580b_12 e
example : tests check_726f3aaf580b_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第四十七条（节选）　专门委员会审议或者常务委员会工作机构研究法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_d7404f1a78c8_47 : Rule :=
  ⟨"专门委员会审议或者常务委员会工作机构研究法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_d7404f1a78c8_47 (e : Evidence) :
    review check_d7404f1a78c8_47 e = .matched ↔ backed check_d7404f1a78c8_47 e :=
  matched_iff check_d7404f1a78c8_47 e
example : tests check_d7404f1a78c8_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第六十三条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_d7404f1a78c8_63 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_d7404f1a78c8_63 (e : Evidence) :
    review check_d7404f1a78c8_63 e = .matched ↔ backed check_d7404f1a78c8_63 e :=
  matched_iff check_d7404f1a78c8_63 e
example : tests check_d7404f1a78c8_63 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《忻州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20
原文节选
第二十二条（节选）　高耗水服务业应当配备循环用水设备，
同一记录办理事项核对
-/
def check_7661bf7ace8c_22 : Rule :=
  ⟨"高耗水服务业应当", false, .actEquip, "循环用水设备"⟩
theorem rule_7661bf7ace8c_22 (e : Evidence) :
    review check_7661bf7ace8c_22 e = .matched ↔ backed check_7661bf7ace8c_22 e :=
  matched_iff check_7661bf7ace8c_22 e
example : tests check_7661bf7ace8c_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第十六条（节选）　在长城保护范围公布前，对已有的危害长城墙体安全或者影响长城风貌的建筑、墓地等，长城所在地县（市、区）人民政府应当制定相关政策，
同一记录办理事项核对
-/
def check_b2f38f12b7e2_16 : Rule :=
  ⟨"在长城保护范围公布前，对已有的危害长城墙体安全或者影响长城风貌的建筑、墓地等，长城所在地县（市、区）人民政府应当", false, .actMake, "相关政策"⟩
theorem rule_b2f38f12b7e2_16 (e : Evidence) :
    review check_b2f38f12b7e2_16 e = .matched ↔ backed check_b2f38f12b7e2_16 e :=
  matched_iff check_b2f38f12b7e2_16 e
example : tests check_b2f38f12b7e2_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
