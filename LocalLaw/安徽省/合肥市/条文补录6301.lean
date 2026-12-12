import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第十四条（节选）　城市供水工程竣工验收合格之日起三个月内，建设单位应当按照有关规定将工程档案资料移交当地城乡建设档案管理机构。
明示办理依据核对
-/
def check_26073ceee461_14 : Rule :=
  ⟨"城市供水工程竣工验收合格之日起三个月内，建设单位应当", false, "按照有关规定", "将工程档案资料移交当地城乡建设档案管理机构", .rules, false⟩
theorem rule_26073ceee461_14 (e : Evidence) :
    review check_26073ceee461_14 e = .met ↔ observed check_26073ceee461_14 e :=
  met_iff check_26073ceee461_14 e
example : tests check_26073ceee461_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第三十二条（节选）　使用城市公共供水的用户，应当按照规定区分不同用水性质分别向城市供水单位申请立户、分类安装计量水表。
明示办理依据核对
-/
def check_26073ceee461_32 : Rule :=
  ⟨"使用城市公共供水的用户，应当", false, "按照规定", "区分不同用水性质分别向城市供水单位申请立户、分类安装计量水表", .rules, false⟩
theorem rule_26073ceee461_32 (e : Evidence) :
    review check_26073ceee461_32 e = .met ↔ observed check_26073ceee461_32 e :=
  met_iff check_26073ceee461_32 e
example : tests check_26073ceee461_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十条（节选）　既有用户供热设施应当按照有关要求逐步改造，
明示办理依据核对
-/
def check_ee7cbd50941c_30 : Rule :=
  ⟨"既有用户供热设施应当", false, "按照有关要求", "逐步改造", .rules, false⟩
theorem rule_ee7cbd50941c_30 (e : Evidence) :
    review check_ee7cbd50941c_30 e = .met ↔ observed check_ee7cbd50941c_30 e :=
  met_iff check_ee7cbd50941c_30 e
example : tests check_ee7cbd50941c_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十八条（节选）　责任人应当按照规定在城市道路两侧、公共场所、单位大院、住宅区设置封闭式废物箱、垃圾房（箱）。
明示办理依据核对
-/
def check_de04d8fbddfd_48 : Rule :=
  ⟨"责任人应当", false, "按照规定", "在城市道路两侧、公共场所、单位大院、住宅区设置封闭式废物箱、垃圾房（箱）", .rules, false⟩
theorem rule_de04d8fbddfd_48 (e : Evidence) :
    review check_de04d8fbddfd_48 e = .met ↔ observed check_de04d8fbddfd_48 e :=
  met_iff check_de04d8fbddfd_48 e
example : tests check_de04d8fbddfd_48 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第十七条（节选）　各部门在转任工作中，应当按照规定研究决定转任人选和职位，
明示办理依据核对
-/
def check_0f53aeecd945_17 : Rule :=
  ⟨"各部门在转任工作中，应当", false, "按照规定", "研究决定转任人选和职位", .rules, false⟩
theorem rule_0f53aeecd945_17 (e : Evidence) :
    review check_0f53aeecd945_17 e = .met ↔ observed check_0f53aeecd945_17 e :=
  met_iff check_0f53aeecd945_17 e
example : tests check_0f53aeecd945_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第三十五条（节选）　鼓励公民、法人和其他组织通过以下方式依法合理利用不可移动文物，并应当按照规定程序办理，
明示办理依据核对
-/
def check_c88ce677dfa7_35 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过以下方式依法合理利用不可移动文物，并应当", false, "按照规定程序", "办理", .process, false⟩
theorem rule_c88ce677dfa7_35 (e : Evidence) :
    review check_c88ce677dfa7_35 e = .met ↔ observed check_c88ce677dfa7_35 e :=
  met_iff check_c88ce677dfa7_35 e
example : tests check_c88ce677dfa7_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第十四条（节选）　道路测试、示范应用主体，应当按照规定将试验用机动车临时行驶车号牌放置在前后车窗醒目位置，
明示办理依据核对
-/
def check_58d4255729b2_14 : Rule :=
  ⟨"道路测试、示范应用主体，应当", false, "按照规定", "将试验用机动车临时行驶车号牌放置在前后车窗醒目位置", .rules, false⟩
theorem rule_58d4255729b2_14 (e : Evidence) :
    review check_58d4255729b2_14 e = .met ↔ observed check_58d4255729b2_14 e :=
  met_iff check_58d4255729b2_14 e
example : tests check_58d4255729b2_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十八条（节选）　生态环境、水行政、城乡建设等部门或者河流、湖泊、水库的管理单位应当按照各自职责，对饮用水水源保护区进行巡查，
明示办理依据核对
-/
def check_a377b3df02c0_28 : Rule :=
  ⟨"生态环境、水行政、城乡建设等部门或者河流、湖泊、水库的管理单位应当", false, "按照各自职责", "对饮用水水源保护区进行巡查", .division, false⟩
theorem rule_a377b3df02c0_28 (e : Evidence) :
    review check_a377b3df02c0_28 e = .met ↔ observed check_a377b3df02c0_28 e :=
  met_iff check_a377b3df02c0_28 e
example : tests check_a377b3df02c0_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
