import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》确定的基本原则和权限范围，不得同宪法、法律、行政法规和黑龙江省地方性法规相抵触。
同案履行及禁止核对
-/
def check_e95efa563557_3 : Rule :=
  ⟨"制定地方性法规应当", "遵循《中华人民共和国立法法》确定的基本原则和权限范围", "不得", "同宪法、法律、行政法规和黑龙江省地方性法规相抵触", .mustNot⟩
theorem rule_e95efa563557_3 (e : Evidence) :
    review check_e95efa563557_3 e = .met ↔ complete check_e95efa563557_3 e :=
  met_iff check_e95efa563557_3 e
example : tests check_e95efa563557_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鸡西市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e2060570d5
原文节选
第二十四条（节选）　准许进入的车辆应当按指定地点停放，不得影响游人通行和危及人身安全。
同案履行及禁止核对
-/
def check_88088082a1b0_24 : Rule :=
  ⟨"准许进入的车辆应当", "按指定地点停放", "不得", "影响游人通行和危及人身安全", .mustNot⟩
theorem rule_88088082a1b0_24 (e : Evidence) :
    review check_88088082a1b0_24 e = .met ↔ complete check_88088082a1b0_24 e :=
  met_iff check_88088082a1b0_24 e
example : tests check_88088082a1b0_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第二十九条（节选）　居民饲养宠物应当遵守有关规定，不得影响环境卫生。
同案履行及禁止核对
-/
def check_d944cdefc289_29 : Rule :=
  ⟨"居民饲养宠物应当", "遵守有关规定", "不得", "影响环境卫生", .mustNot⟩
theorem rule_d944cdefc289_29 (e : Evidence) :
    review check_d944cdefc289_29 e = .met ↔ complete check_d944cdefc289_29 e :=
  met_iff check_d944cdefc289_29 e
example : tests check_d944cdefc289_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第三十条（节选）　因建设、维护施工作业产生渣土、淤泥、枝叶等杂物的，工程完工后，施工单位应当及时清理，不得乱堆乱放。
同案履行及禁止核对
-/
def check_d944cdefc289_30 : Rule :=
  ⟨"因建设、维护施工作业产生渣土、淤泥、枝叶等杂物的，工程完工后，施工单位应当", "及时清理", "不得", "乱堆乱放", .mustNot⟩
theorem rule_d944cdefc289_30 (e : Evidence) :
    review check_d944cdefc289_30 e = .met ↔ complete check_d944cdefc289_30 e :=
  met_iff check_d944cdefc289_30 e
example : tests check_d944cdefc289_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《鸡西市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143a189386ab8
原文节选
第九条（节选）　产生、收集、贮存、运输、利用、处置煤矸石的单位和其他生产经营者，应当采取防扬散、防滑坡、防流失、防渗漏、防燃或者其他防止污染环境的措施，不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧煤矸石。
同案履行及禁止核对
-/
def check_4ebd1e790f6a_9 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置煤矸石的单位和其他生产经营者，应当", "采取防扬散、防滑坡、防流失、防渗漏、防燃或者其他防止污染环境的措施", "不得", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧煤矸石", .mustNot⟩
theorem rule_4ebd1e790f6a_9 (e : Evidence) :
    review check_4ebd1e790f6a_9 e = .met ↔ complete check_4ebd1e790f6a_9 e :=
  met_iff check_4ebd1e790f6a_9 e
example : tests check_4ebd1e790f6a_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
