import LocalLaw.ReportRights

/- 仅对“有权”分支逐项查询，核对个人与原文明列的单位或组织、事项、行为和明示接收方。
前文与后文保留完整限定。并列的其他义务、未单列的程序、主体资格、期限和例外另核。
列举行为分别取证。未列明不等于禁止，不将任何权利当成义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReportRights

/- 《忻州市乡村人居环境治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9
原文节选
第八条（节选）　任何单位和个人均有义务维护乡村人居环境，有权对危害乡村人居环境的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_e42f7b6b9aee_8 : Rule := ⟨.unit, "任何单位和个人均有义务维护乡村人居环境，", "对危害乡村人居环境的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_e42f7b6b9aee_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_e42f7b6b9aee_8 e h a = .listed ↔ covered check_e42f7b6b9aee_8 e h a :=
  covered_iff check_e42f7b6b9aee_8 e h a
example : tests check_e42f7b6b9aee_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《忻州市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783
原文节选
第三十七条（节选）　任何组织和个人发现存在安全隐患的户外广告设施或者招牌，有权向城市管理主管部门反映、举报。
组织及个人监督权核对
-/
def check_67704c2485db_37 : Rule := ⟨.organization, "任何组织和个人发现存在安全隐患的户外广告设施或者招牌，", "向城市管理主管部门反映、举报",
    .inform, [.report], some "城市管理主管部门"⟩
theorem rule_67704c2485db_37 (e : Evidence) (h : Holder) (a : Act) :
    review check_67704c2485db_37 e h a = .listed ↔ covered check_67704c2485db_37 e h a :=
  covered_iff check_67704c2485db_37 e h a
example : tests check_67704c2485db_37 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《忻州市社区医疗服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2
原文节选
第二十三条（节选）　任何组织和个人对违反本条例规定的行为，有权向有关部门投诉、举报。
组织及个人监督权核对
-/
def check_84180c84804b_23 : Rule := ⟨.organization, "任何组织和个人对违反本条例规定的行为，", "向有关部门投诉、举报",
    .complain, [.report], some "有关部门"⟩
theorem rule_84180c84804b_23 (e : Evidence) (h : Holder) (a : Act) :
    review check_84180c84804b_23 e h a = .listed ↔ covered check_84180c84804b_23 e h a :=
  covered_iff check_84180c84804b_23 e h a
example : tests check_84180c84804b_23 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .wrongChannel, .outside, .outside, .pending, .pending] := by rfl

/- 《忻州市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848
原文节选
第八条（节选）　任何单位和个人都有保护长城的义务，有权依法对破坏长城及其保护范围和建设控制地带内环境风貌的行为进行劝阻和举报。
单位及个人监督权核对
-/
def check_b2f38f12b7e2_8 : Rule := ⟨.unit, "任何单位和个人都有保护长城的义务，", "依法对破坏长城及其保护范围和建设控制地带内环境风貌的行为进行劝阻和举报",
    .dissuade, [.report], none⟩
theorem rule_b2f38f12b7e2_8 (e : Evidence) (h : Holder) (a : Act) :
    review check_b2f38f12b7e2_8 e h a = .listed ↔ covered check_b2f38f12b7e2_8 e h a :=
  covered_iff check_b2f38f12b7e2_8 e h a
example : tests check_b2f38f12b7e2_8 =
    [.unlistedHolder, .listed, .listed, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

/- 《忻州市静乐汾河川国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d
原文节选
第七条（节选）　任何组织和个人都有保护湿地的义务，对破坏湿地的行为有权举报或者控告。
组织及个人监督权核对
-/
def check_f2c6e0804ee0_7 : Rule := ⟨.organization, "任何组织和个人都有保护湿地的义务，对破坏湿地的行为", "举报或者控告",
    .report, [.accuse], none⟩
theorem rule_f2c6e0804ee0_7 (e : Evidence) (h : Holder) (a : Act) :
    review check_f2c6e0804ee0_7 e h a = .listed ↔ covered check_f2c6e0804ee0_7 e h a :=
  covered_iff check_f2c6e0804ee0_7 e h a
example : tests check_f2c6e0804ee0_7 =
    [.listed, .unlistedHolder, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .unlistedAct,
     .listed, .unlistedAct, .unlistedAct, .unlistedAct, .unlistedAct, .listed, .outside, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
