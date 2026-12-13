import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《东湖国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ce95767d61
原文节选
第三十八条（节选）　从事需要许可的生产经营活动的，除法律、法规规定需要前置审批事项外，可以在取得营业执照后，再向主管部门申请办理。
选择分支的明文例外
-/
def check_db4bbb9103b7_38 : Rule :=
  ⟨"从事需要许可的生产经营活动的，除法律、法规规定需要前置审批事项外，可以在取得营业执照后，再向主管部门申请办理。", "可以在取得营业执照后，再向主管部门申请办理", "法律、法规规定需要前置审批事项", .option⟩
theorem rule_db4bbb9103b7_38 (e : Evidence) :
    (review check_db4bbb9103b7_38 e = .setAside ↔ e.generalCase check_db4bbb9103b7_38.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_db4bbb9103b7_38.exception = .yes) ∧
    (e.generalCase check_db4bbb9103b7_38.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_db4bbb9103b7_38.exception = .no → review check_db4bbb9103b7_38 e = active check_db4bbb9103b7_38 e) :=
  ⟨exception_iff check_db4bbb9103b7_38 e, ordinary check_db4bbb9103b7_38 e⟩
example : tests check_db4bbb9103b7_38 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十五条（节选）　企业事业单位将其拥有的专利转让或者许可他人实施的，发明人或者设计人在同等条件下可以优先受让或者优先获得许可，法律法规另有规定的除外。
选择分支的明文例外
-/
def check_5516b293877e_15 : Rule :=
  ⟨"企业事业单位将其拥有的专利转让或者许可他人实施的，发明人或者设计人在同等条件下可以优先受让或者优先获得许可，法律法规另有规定的除外。", "企业事业单位将其拥有的专利转让或者许可他人实施的，发明人或者设计人在同等条件下可以优先受让或者优先获得许可", "法律法规另有规定的", .option⟩
theorem rule_5516b293877e_15 (e : Evidence) :
    (review check_5516b293877e_15 e = .setAside ↔ e.generalCase check_5516b293877e_15.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_5516b293877e_15.exception = .yes) ∧
    (e.generalCase check_5516b293877e_15.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_5516b293877e_15.exception = .no → review check_5516b293877e_15 e = active check_5516b293877e_15 e) :=
  ⟨exception_iff check_5516b293877e_15 e, ordinary check_5516b293877e_15 e⟩
example : tests check_5516b293877e_15 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《湖北省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185528b41a42660
原文节选
第十七条（节选）　除国家和省明确规定外，严禁各地区、各部门、社会团体、新闻单位、企业事业单位及其他组织开展对企业质量信誉、产品质量等级评价，以及带有排序、评比性质的企业和产品质量信息发布活动。
禁止分支的明文例外
-/
def check_eb8144c73feb_17 : Rule :=
  ⟨"除国家和省明确规定外，严禁各地区、各部门、社会团体、新闻单位、企业事业单位及其他组织开展对企业质量信誉、产品质量等级评价，以及带有排序、评比性质的企业和产品质量信息发布活动。", "严禁各地区、各部门、社会团体、新闻单位、企业事业单位及其他组织开展对企业质量信誉、产品质量等级评价，以及带有排序、评比性质的企业和产品质量信息发布活动", "国家和省明确规定", .ban⟩
theorem rule_eb8144c73feb_17 (e : Evidence) :
    (review check_eb8144c73feb_17 e = .setAside ↔ e.generalCase check_eb8144c73feb_17.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_eb8144c73feb_17.exception = .yes) ∧
    (e.generalCase check_eb8144c73feb_17.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_eb8144c73feb_17.exception = .no → review check_eb8144c73feb_17 e = active check_eb8144c73feb_17 e) :=
  ⟨exception_iff check_eb8144c73feb_17 e, ordinary check_eb8144c73feb_17 e⟩
example : tests check_eb8144c73feb_17 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第十八条（节选）　除取得烟草专卖生产企业许可证或者烟草专卖批发企业许可证的企业依法销售烟草专卖品外，任何单位或者个人不得通过信息网络销售烟草专卖品。
禁止分支的明文例外
-/
def check_2ebef7767791_18 : Rule :=
  ⟨"除取得烟草专卖生产企业许可证或者烟草专卖批发企业许可证的企业依法销售烟草专卖品外，任何单位或者个人不得通过信息网络销售烟草专卖品。", "任何单位或者个人不得通过信息网络销售烟草专卖品", "取得烟草专卖生产企业许可证或者烟草专卖批发企业许可证的企业依法销售烟草专卖品", .ban⟩
theorem rule_2ebef7767791_18 (e : Evidence) :
    (review check_2ebef7767791_18 e = .setAside ↔ e.generalCase check_2ebef7767791_18.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_2ebef7767791_18.exception = .yes) ∧
    (e.generalCase check_2ebef7767791_18.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_2ebef7767791_18.exception = .no → review check_2ebef7767791_18 e = active check_2ebef7767791_18 e) :=
  ⟨exception_iff check_2ebef7767791_18 e, ordinary check_2ebef7767791_18 e⟩
example : tests check_2ebef7767791_18 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第十八条（节选）　在长江、汉江上的重要桥梁和汽车渡口，宜昌葛洲坝水利枢纽工程大坝及其连接的一定路段，不得举行集会、游行、示威，经省人民政府批准的除外。
禁止分支的明文例外
-/
def check_f5ce9bba9c43_18 : Rule :=
  ⟨"在长江、汉江上的重要桥梁和汽车渡口，宜昌葛洲坝水利枢纽工程大坝及其连接的一定路段，不得举行集会、游行、示威，经省人民政府批准的除外。", "在长江、汉江上的重要桥梁和汽车渡口，宜昌葛洲坝水利枢纽工程大坝及其连接的一定路段，不得举行集会、游行、示威", "经省人民政府批准的", .ban⟩
theorem rule_f5ce9bba9c43_18 (e : Evidence) :
    (review check_f5ce9bba9c43_18 e = .setAside ↔ e.generalCase check_f5ce9bba9c43_18.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f5ce9bba9c43_18.exception = .yes) ∧
    (e.generalCase check_f5ce9bba9c43_18.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f5ce9bba9c43_18.exception = .no → review check_f5ce9bba9c43_18 e = active check_f5ce9bba9c43_18 e) :=
  ⟨exception_iff check_f5ce9bba9c43_18 e, ordinary check_f5ce9bba9c43_18 e⟩
example : tests check_f5ce9bba9c43_18 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《湖北省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a11ea4c458199a
原文节选
第十五条（节选）　设置、使用无线电台（站）应当依法取得无线电台执照，法律、行政法规规定不需要取得无线电台执照的除外。
义务分支的明文例外
-/
def check_f4f7a9a06d81_15 : Rule :=
  ⟨"设置、使用无线电台（站）应当依法取得无线电台执照，法律、行政法规规定不需要取得无线电台执照的除外。", "设置、使用无线电台（站）应当依法取得无线电台执照", "法律、行政法规规定不需要取得无线电台执照的", .duty⟩
theorem rule_f4f7a9a06d81_15 (e : Evidence) :
    (review check_f4f7a9a06d81_15 e = .setAside ↔ e.generalCase check_f4f7a9a06d81_15.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f4f7a9a06d81_15.exception = .yes) ∧
    (e.generalCase check_f4f7a9a06d81_15.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f4f7a9a06d81_15.exception = .no → review check_f4f7a9a06d81_15 e = active check_f4f7a9a06d81_15 e) :=
  ⟨exception_iff check_f4f7a9a06d81_15 e, ordinary check_f4f7a9a06d81_15 e⟩
example : tests check_f4f7a9a06d81_15 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
