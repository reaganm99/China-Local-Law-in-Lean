import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第十三条（节选）　除涉及国家秘密或者法律、法规另有规定外，基础数据库的建设单位应当为国家机关提供信息共享服务。
义务事项明示除外核对
-/
def check_ad01ba2e01b0_13 : Rule :=
  ⟨"基础数据库的建设单位", .duty, "为国家机关提供信息共享服务", "涉及国家秘密或者法律、法规另有规定"⟩
theorem rule_ad01ba2e01b0_13 (e : Evidence) :
    (review check_ad01ba2e01b0_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ad01ba2e01b0_13.exception = .yes) ∧
    (review check_ad01ba2e01b0_13 e = ordinary check_ad01ba2e01b0_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ad01ba2e01b0_13.exception = .no ∧ e.happened check_ad01ba2e01b0_13.action = .yes) :=
  ⟨exception_iff check_ad01ba2e01b0_13 e, main_iff check_ad01ba2e01b0_13 e⟩
example : tests check_ad01ba2e01b0_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第十二条（节选）　负责地方志工作的机构可以对有关资料进行查阅、摘抄、复制，但涉及国家秘密、工作秘密、商业秘密和个人隐私以及不符合档案开放条件的除外。
可选事项明示除外核对
-/
def check_351b49f9a7e9_12 : Rule :=
  ⟨"负责地方志工作的机构", .option, "对有关资料进行查阅、摘抄、复制", "涉及国家秘密、工作秘密、商业秘密和个人隐私以及不符合档案开放条件的"⟩
theorem rule_351b49f9a7e9_12 (e : Evidence) :
    (review check_351b49f9a7e9_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_351b49f9a7e9_12.exception = .yes) ∧
    (review check_351b49f9a7e9_12 e = ordinary check_351b49f9a7e9_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_351b49f9a7e9_12.exception = .no ∧ e.happened check_351b49f9a7e9_12.action = .yes) :=
  ⟨exception_iff check_351b49f9a7e9_12 e, main_iff check_351b49f9a7e9_12 e⟩
example : tests check_351b49f9a7e9_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第十六条（节选）　政府批准立项的地质灾害治理工程，应当按照有关规定实行招标投标，但应急治理工程除外。
义务事项明示除外核对
-/
def check_fcf593e694bf_16 : Rule :=
  ⟨"政府批准立项的地质灾害治理工程，", .duty, "按照有关规定实行招标投标", "应急治理工程"⟩
theorem rule_fcf593e694bf_16 (e : Evidence) :
    (review check_fcf593e694bf_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_fcf593e694bf_16.exception = .yes) ∧
    (review check_fcf593e694bf_16 e = ordinary check_fcf593e694bf_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_fcf593e694bf_16.exception = .no ∧ e.happened check_fcf593e694bf_16.action = .yes) :=
  ⟨exception_iff check_fcf593e694bf_16 e, main_iff check_fcf593e694bf_16 e⟩
example : tests check_fcf593e694bf_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第十一条（节选）　具备岸电使用条件的船舶靠港应当按照国家规定使用岸电，但是使用清洁低碳能源的除外。
义务事项明示除外核对
-/
def check_0b4121f8d584_11 : Rule :=
  ⟨"具备岸电使用条件的船舶靠港", .duty, "按照国家规定使用岸电", "使用清洁低碳能源的"⟩
theorem rule_0b4121f8d584_11 (e : Evidence) :
    (review check_0b4121f8d584_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0b4121f8d584_11.exception = .yes) ∧
    (review check_0b4121f8d584_11 e = ordinary check_0b4121f8d584_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0b4121f8d584_11.exception = .no ∧ e.happened check_0b4121f8d584_11.action = .yes) :=
  ⟨exception_iff check_0b4121f8d584_11 e, main_iff check_0b4121f8d584_11 e⟩
example : tests check_0b4121f8d584_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第四十四条（节选）　经业主共同决定，物业管理委员会成员可以领取工作补贴。法律、法规和国家另有规定的除外。
可选事项明示除外核对
-/
def check_6294190bf7d2_44 : Rule :=
  ⟨"经业主共同决定，物业管理委员会成员", .option, "领取工作补贴", "法律、法规和国家另有规定的"⟩
theorem rule_6294190bf7d2_44 (e : Evidence) :
    (review check_6294190bf7d2_44 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_6294190bf7d2_44.exception = .yes) ∧
    (review check_6294190bf7d2_44 e = ordinary check_6294190bf7d2_44.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_6294190bf7d2_44.exception = .no ∧ e.happened check_6294190bf7d2_44.action = .yes) :=
  ⟨exception_iff check_6294190bf7d2_44 e, main_iff check_6294190bf7d2_44 e⟩
example : tests check_6294190bf7d2_44 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .chosen, .unused, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第十九条（节选）　个体工商户和个人提供统计资料的，应当由本人在统计报表上签字。统计调查制度规定不需要签字、盖章的除外。
义务事项明示除外核对
-/
def check_5cb2b48239ab_19 : Rule :=
  ⟨"个体工商户和个人提供统计资料的，", .duty, "由本人在统计报表上签字", "统计调查制度规定不需要签字、盖章的"⟩
theorem rule_5cb2b48239ab_19 (e : Evidence) :
    (review check_5cb2b48239ab_19 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_5cb2b48239ab_19.exception = .yes) ∧
    (review check_5cb2b48239ab_19 e = ordinary check_5cb2b48239ab_19.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_5cb2b48239ab_19.exception = .no ∧ e.happened check_5cb2b48239ab_19.action = .yes) :=
  ⟨exception_iff check_5cb2b48239ab_19 e, main_iff check_5cb2b48239ab_19 e⟩
example : tests check_5cb2b48239ab_19 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第二十二条（节选）　禁止在赤水河干流岸线一公里范围内新建、改建、扩建尾矿库。但是以提升安全、生态环境保护水平为目的的除外。
禁止事项明示除外核对
-/
def check_346715be7abf_22 : Rule :=
  ⟨"", .ban, "在赤水河干流岸线一公里范围内新建、改建、扩建尾矿库", "以提升安全、生态环境保护水平为目的的"⟩
theorem rule_346715be7abf_22 (e : Evidence) :
    (review check_346715be7abf_22 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_346715be7abf_22.exception = .yes) ∧
    (review check_346715be7abf_22 e = ordinary check_346715be7abf_22.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_346715be7abf_22.exception = .no ∧ e.happened check_346715be7abf_22.action = .yes) :=
  ⟨exception_iff check_346715be7abf_22 e, main_iff check_346715be7abf_22 e⟩
example : tests check_346715be7abf_22 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第十一条（节选）　包车客运线路的一端应当在车藉所在地，但执行道路运输管理机构下达的紧急包车任务除外。
义务事项明示除外核对
-/
def check_af7c70afe5e8_11 : Rule :=
  ⟨"包车客运线路的一端", .duty, "在车藉所在地", "执行道路运输管理机构下达的紧急包车任务"⟩
theorem rule_af7c70afe5e8_11 (e : Evidence) :
    (review check_af7c70afe5e8_11 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_af7c70afe5e8_11.exception = .yes) ∧
    (review check_af7c70afe5e8_11 e = ordinary check_af7c70afe5e8_11.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_af7c70afe5e8_11.exception = .no ∧ e.happened check_af7c70afe5e8_11.action = .yes) :=
  ⟨exception_iff check_af7c70afe5e8_11 e, main_iff check_af7c70afe5e8_11 e⟩
example : tests check_af7c70afe5e8_11 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
