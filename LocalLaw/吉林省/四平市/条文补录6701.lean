import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第四条（节选）　制定地方性法规应当遵循立法法确定的立法原则,坚持党的领导，
同一记录办理事项核对
-/
def check_3315e9bdf69c_4 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "立法法确定的立法原则,坚持党的领导"⟩
theorem rule_3315e9bdf69c_4 (e : Evidence) :
    review check_3315e9bdf69c_4 e = .matched ↔ backed check_3315e9bdf69c_4 e :=
  matched_iff check_3315e9bdf69c_4 e
example : tests check_3315e9bdf69c_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第十七条（节选）　养犬人应当采取有效措施制止犬吠，
同一记录办理事项核对
-/
def check_039b165116c3_17 : Rule :=
  ⟨"养犬人应当", false, .actTake, "有效措施制止犬吠"⟩
theorem rule_039b165116c3_17 (e : Evidence) :
    review check_039b165116c3_17 e = .matched ↔ backed check_039b165116c3_17 e :=
  matched_iff check_039b165116c3_17 e
example : tests check_039b165116c3_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第四条（节选）　新建住宅小区出售前，建设单位应当采取招投标方式选聘前期物业服务人，
同一记录办理事项核对
-/
def check_b7b2a3de0bfb_4 : Rule :=
  ⟨"新建住宅小区出售前，建设单位应当", false, .actTake, "招投标方式选聘前期物业服务人"⟩
theorem rule_b7b2a3de0bfb_4 (e : Evidence) :
    review check_b7b2a3de0bfb_4 e = .matched ↔ backed check_b7b2a3de0bfb_4 e :=
  matched_iff check_b7b2a3de0bfb_4 e
example : tests check_b7b2a3de0bfb_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第三条（节选）　矛盾纠纷化解工作应当建立党委领导、政府主导、社会协同、公众参与、法治保障的工作格局，
同一记录办理事项核对
-/
def check_61c55e089472_3 : Rule :=
  ⟨"矛盾纠纷化解工作应当", false, .actBuild, "党委领导、政府主导、社会协同、公众参与、法治保障的工作格局"⟩
theorem rule_61c55e089472_3 (e : Evidence) :
    review check_61c55e089472_3 e = .matched ↔ backed check_61c55e089472_3 e :=
  matched_iff check_61c55e089472_3 e
example : tests check_61c55e089472_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
原文节选
第九条（节选）　经当事人同意，也可以邀请相关组织和人员参与，
同一记录可选事项核对
-/
def check_61c55e089472_9 : Rule :=
  ⟨"经当事人同意，也可以", true, .actInvite, "相关组织和人员参与"⟩
theorem rule_61c55e089472_9 (e : Evidence) :
    review check_61c55e089472_9 e = .matched ↔ backed check_61c55e089472_9 e :=
  matched_iff check_61c55e089472_9 e
example : tests check_61c55e089472_9 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
