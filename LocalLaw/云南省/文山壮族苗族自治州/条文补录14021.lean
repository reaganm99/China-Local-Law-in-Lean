import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十六条（节选）　任何单位和个人不得擅自改变养老服务设施建设用地用途或者养老服务设施使用性质，不得侵占、损坏或者拆除养老服务设施。
同句分段核对禁止与禁止
-/
def check_c051385cd0d4_16 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "擅自改变养老服务设施建设用地用途或者养老服务设施使用性质"⟩, ⟨"", .ban, "侵占、损坏或者拆除养老服务设施"⟩⟩
theorem rule_c051385cd0d4_16 (a b : Evidence) :
    review check_c051385cd0d4_16 a b =
      (interpret check_c051385cd0d4_16.first.mode .yes, interpret check_c051385cd0d4_16.second.mode .yes) ↔
      (a.applies check_c051385cd0d4_16.first = .yes ∧ a.occurrence check_c051385cd0d4_16.first = .yes) ∧
      (b.applies check_c051385cd0d4_16.second = .yes ∧ b.occurrence check_c051385cd0d4_16.second = .yes) :=
  review_iff check_c051385cd0d4_16 a b
example : tests check_c051385cd0d4_16 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十九条（节选）　县（市）人民政府应当组织开展辖区内老年人基本信息统计，民政部门应当建立居家养老巡访关爱服务制度。
同句分段核对义务与义务
-/
def check_c051385cd0d4_19 : Rule :=
  ⟨⟨"县（市）人民政府", .duty, "组织开展辖区内老年人基本信息统计"⟩, ⟨"民政部门", .duty, "建立居家养老巡访关爱服务制度"⟩⟩
theorem rule_c051385cd0d4_19 (a b : Evidence) :
    review check_c051385cd0d4_19 a b =
      (interpret check_c051385cd0d4_19.first.mode .yes, interpret check_c051385cd0d4_19.second.mode .yes) ↔
      (a.applies check_c051385cd0d4_19.first = .yes ∧ a.occurrence check_c051385cd0d4_19.first = .yes) ∧
      (b.applies check_c051385cd0d4_19.second = .yes ∧ b.occurrence check_c051385cd0d4_19.second = .yes) :=
  review_iff check_c051385cd0d4_19 a b
example : tests check_c051385cd0d4_19 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97
原文节选
第七条（节选）　对本条例施行前已经饲养的犬只，应当自本条例施行之日起30日内办理养犬登记；属于禁养犬的，养犬人应当自条例施行之日起30日内将犬只迁出或者送交犬只收容留检场所。
同句分段核对义务与义务
-/
def check_448475a3e855_7 : Rule :=
  ⟨⟨"对本条例施行前已经饲养的犬只，", .duty, "自本条例施行之日起30日内办理养犬登记"⟩, ⟨"属于禁养犬的，养犬人", .duty, "自条例施行之日起30日内将犬只迁出或者送交犬只收容留检场所"⟩⟩
theorem rule_448475a3e855_7 (a b : Evidence) :
    review check_448475a3e855_7 a b =
      (interpret check_448475a3e855_7.first.mode .yes, interpret check_448475a3e855_7.second.mode .yes) ↔
      (a.applies check_448475a3e855_7.first = .yes ∧ a.occurrence check_448475a3e855_7.first = .yes) ∧
      (b.applies check_448475a3e855_7.second = .yes ∧ b.occurrence check_448475a3e855_7.second = .yes) :=
  review_iff check_448475a3e855_7 a b
example : tests check_448475a3e855_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《文山壮族苗族自治州河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c
原文节选
第十一条（节选）　自治州、县（市）人民政府应当组织划定河道管理范围和保护范围，应当向社会公告并设立标志。
同句分段核对义务与义务
-/
def check_9f296c1890c0_11 : Rule :=
  ⟨⟨"自治州、县（市）人民政府", .duty, "组织划定河道管理范围和保护范围"⟩, ⟨"", .duty, "向社会公告并设立标志"⟩⟩
theorem rule_9f296c1890c0_11 (a b : Evidence) :
    review check_9f296c1890c0_11 a b =
      (interpret check_9f296c1890c0_11.first.mode .yes, interpret check_9f296c1890c0_11.second.mode .yes) ↔
      (a.applies check_9f296c1890c0_11.first = .yes ∧ a.occurrence check_9f296c1890c0_11.first = .yes) ∧
      (b.applies check_9f296c1890c0_11.second = .yes ∧ b.occurrence check_9f296c1890c0_11.second = .yes) :=
  review_iff check_9f296c1890c0_11 a b
example : tests check_9f296c1890c0_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
