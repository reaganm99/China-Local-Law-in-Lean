import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第十四条（节选）　具体办法由市人民政府制定。
办理事项与权限核对
-/
def check_480ef3e46de0_14 : Rule :=
  ⟨"具体办法", "市人民政府", none, "制定", false⟩
theorem rule_480ef3e46de0_14 (e : Evidence) :
    review check_480ef3e46de0_14 e = seen check_480ef3e46de0_14 ↔
    e.scope check_480ef3e46de0_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_480ef3e46de0_14.principal = .yes ∧ e.competent check_480ef3e46de0_14.principal check_480ef3e46de0_14.act = .yes ∧
    partnerStatus check_480ef3e46de0_14 e = .yes ∧ e.recorded check_480ef3e46de0_14.act = .yes :=
  seen_iff check_480ef3e46de0_14 e
example : tests check_480ef3e46de0_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《济南市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022a4d30a542c
原文节选
第八条（节选）　对在城市市容工作中成绩显著的单位和个人，由人民政府给予表扬和奖励。
办理事项与权限核对
-/
def check_62465ef20e47_8 : Rule :=
  ⟨"对在城市市容工作中成绩显著的单位和个人，", "人民政府", none, "给予表扬和奖励", false⟩
theorem rule_62465ef20e47_8 (e : Evidence) :
    review check_62465ef20e47_8 e = seen check_62465ef20e47_8 ↔
    e.scope check_62465ef20e47_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_62465ef20e47_8.principal = .yes ∧ e.competent check_62465ef20e47_8.principal check_62465ef20e47_8.act = .yes ∧
    partnerStatus check_62465ef20e47_8 e = .yes ∧ e.recorded check_62465ef20e47_8.act = .yes :=
  seen_iff check_62465ef20e47_8 e
example : tests check_62465ef20e47_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《济南市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf39dc9501ab
原文节选
第四十一条（节选）　票价由市价格主管部门会同市交通运输主管部门制定和调整。
会同办理事项与权限核对
-/
def check_43b306a64e48_41 : Rule :=
  ⟨"票价", "市价格主管部门", some "市交通运输主管部门", "制定和调整", false⟩
theorem rule_43b306a64e48_41 (e : Evidence) :
    review check_43b306a64e48_41 e = seen check_43b306a64e48_41 ↔
    e.scope check_43b306a64e48_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_43b306a64e48_41.principal = .yes ∧ e.competent check_43b306a64e48_41.principal check_43b306a64e48_41.act = .yes ∧
    partnerStatus check_43b306a64e48_41 e = .yes ∧ e.recorded check_43b306a64e48_41.act = .yes :=
  seen_iff check_43b306a64e48_41 e
example : tests check_43b306a64e48_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《济南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ead511a3
原文节选
第三十三条（节选）　供用热双方对计量发生争议时，可申请技术监督部门检测鉴定，检测费用由责任方承担。
办理事项与权限核对
-/
def check_85792f03d51e_33 : Rule :=
  ⟨"供用热双方对计量发生争议时，可申请技术监督部门检测鉴定，检测费用", "责任方", none, "承担", false⟩
theorem rule_85792f03d51e_33 (e : Evidence) :
    review check_85792f03d51e_33 e = seen check_85792f03d51e_33 ↔
    e.scope check_85792f03d51e_33.context = .yes ∧ e.linked = .yes ∧
    e.actor check_85792f03d51e_33.principal = .yes ∧ e.competent check_85792f03d51e_33.principal check_85792f03d51e_33.act = .yes ∧
    partnerStatus check_85792f03d51e_33 e = .yes ∧ e.recorded check_85792f03d51e_33.act = .yes :=
  seen_iff check_85792f03d51e_33 e
example : tests check_85792f03d51e_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《济南市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d197d0bdb
原文节选
第七条（节选）　名誉会长和名誉副会长由同级红十字会理事会聘请。
办理事项与权限核对
-/
def check_f609506ae778_7 : Rule :=
  ⟨"名誉会长和名誉副会长", "同级红十字会理事会", none, "聘请", false⟩
theorem rule_f609506ae778_7 (e : Evidence) :
    review check_f609506ae778_7 e = seen check_f609506ae778_7 ↔
    e.scope check_f609506ae778_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f609506ae778_7.principal = .yes ∧ e.competent check_f609506ae778_7.principal check_f609506ae778_7.act = .yes ∧
    partnerStatus check_f609506ae778_7 e = .yes ∧ e.recorded check_f609506ae778_7.act = .yes :=
  seen_iff check_f609506ae778_7 e
example : tests check_f609506ae778_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《济南市森林资源保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856892015df
原文节选
第二十七条（节选）　铁路、公路的护路林和城镇林木的更新采伐，由其主管部门审核颁发采伐许可证。
办理事项与权限核对
-/
def check_600cb1eb0c98_27 : Rule :=
  ⟨"铁路、公路的护路林和城镇林木的更新采伐，", "其主管部门", none, "审核颁发采伐许可证", false⟩
theorem rule_600cb1eb0c98_27 (e : Evidence) :
    review check_600cb1eb0c98_27 e = seen check_600cb1eb0c98_27 ↔
    e.scope check_600cb1eb0c98_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_600cb1eb0c98_27.principal = .yes ∧ e.competent check_600cb1eb0c98_27.principal check_600cb1eb0c98_27.act = .yes ∧
    partnerStatus check_600cb1eb0c98_27 e = .yes ∧ e.recorded check_600cb1eb0c98_27.act = .yes :=
  seen_iff check_600cb1eb0c98_27 e
example : tests check_600cb1eb0c98_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二条（节选）　高新区由市人民政府统一规划和统一管理。
办理事项与权限核对
-/
def check_83f3af86cb9d_2 : Rule :=
  ⟨"高新区", "市人民政府", none, "统一规划和统一管理", false⟩
theorem rule_83f3af86cb9d_2 (e : Evidence) :
    review check_83f3af86cb9d_2 e = seen check_83f3af86cb9d_2 ↔
    e.scope check_83f3af86cb9d_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_83f3af86cb9d_2.principal = .yes ∧ e.competent check_83f3af86cb9d_2.principal check_83f3af86cb9d_2.act = .yes ∧
    partnerStatus check_83f3af86cb9d_2 e = .yes ∧ e.recorded check_83f3af86cb9d_2.act = .yes :=
  seen_iff check_83f3af86cb9d_2 e
example : tests check_83f3af86cb9d_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
