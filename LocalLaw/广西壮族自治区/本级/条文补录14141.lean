import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十六条（节选）　职工（代表）大会每年召开一次以上，每次会议应当有三分之二以上职工（代表）出席，法律、行政法规另有规定的除外。
义务分支的明文例外
-/
def check_b25e711425e5_26 : Rule :=
  ⟨"职工（代表）大会每年召开一次以上，每次会议应当有三分之二以上职工（代表）出席，法律、行政法规另有规定的除外。", "职工（代表）大会每年召开一次以上，每次会议应当有三分之二以上职工（代表）出席", "法律、行政法规另有规定的", .duty⟩
theorem rule_b25e711425e5_26 (e : Evidence) :
    (review check_b25e711425e5_26 e = .setAside ↔ e.generalCase check_b25e711425e5_26.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_b25e711425e5_26.exception = .yes) ∧
    (e.generalCase check_b25e711425e5_26.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_b25e711425e5_26.exception = .no → review check_b25e711425e5_26 e = active check_b25e711425e5_26 e) :=
  ⟨exception_iff check_b25e711425e5_26 e, ordinary check_b25e711425e5_26 e⟩
example : tests check_b25e711425e5_26 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十一条（节选）　采取普遍停产、停业等措施的，应当提前书面通知企业或者向社会公告，法律、法规另有规定的除外。
义务分支的明文例外
-/
def check_07de1756cc35_61 : Rule :=
  ⟨"采取普遍停产、停业等措施的，应当提前书面通知企业或者向社会公告，法律、法规另有规定的除外。", "采取普遍停产、停业等措施的，应当提前书面通知企业或者向社会公告", "法律、法规另有规定的", .duty⟩
theorem rule_07de1756cc35_61 (e : Evidence) :
    (review check_07de1756cc35_61 e = .setAside ↔ e.generalCase check_07de1756cc35_61.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_07de1756cc35_61.exception = .yes) ∧
    (e.generalCase check_07de1756cc35_61.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_07de1756cc35_61.exception = .no → review check_07de1756cc35_61 e = active check_07de1756cc35_61 e) :=
  ⟨exception_iff check_07de1756cc35_61 e, ordinary check_07de1756cc35_61 e⟩
example : tests check_07de1756cc35_61 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b7a725ac018e
原文节选
第六十五条（节选）　各级人民政府及其有关部门制定与市场主体生产经营活动密切相关的规章、行政规范性文件和其他政策措施，应当在公布后预留不少于三十日的适应调整期再予施行，以便市场主体做好施行相关准备工作，但涉及国家安全和公布后不立即施行将有碍施行的除外。
义务分支的明文例外
-/
def check_07de1756cc35_65 : Rule :=
  ⟨"各级人民政府及其有关部门制定与市场主体生产经营活动密切相关的规章、行政规范性文件和其他政策措施，应当在公布后预留不少于三十日的适应调整期再予施行，以便市场主体做好施行相关准备工作，但涉及国家安全和公布后不立即施行将有碍施行的除外。", "各级人民政府及其有关部门制定与市场主体生产经营活动密切相关的规章、行政规范性文件和其他政策措施，应当在公布后预留不少于三十日的适应调整期再予施行，以便市场主体做好施行相关准备工作", "涉及国家安全和公布后不立即施行将有碍施行的", .duty⟩
theorem rule_07de1756cc35_65 (e : Evidence) :
    (review check_07de1756cc35_65 e = .setAside ↔ e.generalCase check_07de1756cc35_65.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_07de1756cc35_65.exception = .yes) ∧
    (e.generalCase check_07de1756cc35_65.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_07de1756cc35_65.exception = .no → review check_07de1756cc35_65 e = active check_07de1756cc35_65 e) :=
  ⟨exception_iff check_07de1756cc35_65 e, ordinary check_07de1756cc35_65 e⟩
example : tests check_07de1756cc35_65 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十五条（节选）　城市管理综合执法人员在执法过程中不得少于两人，法律另有规定的除外。
禁止分支的明文例外
-/
def check_168518b7c9d2_15 : Rule :=
  ⟨"城市管理综合执法人员在执法过程中不得少于两人，法律另有规定的除外。", "城市管理综合执法人员在执法过程中不得少于两人", "法律另有规定的", .ban⟩
theorem rule_168518b7c9d2_15 (e : Evidence) :
    (review check_168518b7c9d2_15 e = .setAside ↔ e.generalCase check_168518b7c9d2_15.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_168518b7c9d2_15.exception = .yes) ∧
    (e.generalCase check_168518b7c9d2_15.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_168518b7c9d2_15.exception = .no → review check_168518b7c9d2_15 e = active check_168518b7c9d2_15 e) :=
  ⟨exception_iff check_168518b7c9d2_15 e, ordinary check_168518b7c9d2_15 e⟩
example : tests check_168518b7c9d2_15 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第十四条（节选）　除合同另有规定外，对建设工程中使用的建筑材料、构配件、设备，发包方不得指定其生产、销售单位。
禁止分支的明文例外
-/
def check_6dcfe50c32d3_14 : Rule :=
  ⟨"除合同另有规定外，对建设工程中使用的建筑材料、构配件、设备，发包方不得指定其生产、销售单位。", "对建设工程中使用的建筑材料、构配件、设备，发包方不得指定其生产、销售单位", "合同另有规定", .ban⟩
theorem rule_6dcfe50c32d3_14 (e : Evidence) :
    (review check_6dcfe50c32d3_14 e = .setAside ↔ e.generalCase check_6dcfe50c32d3_14.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_6dcfe50c32d3_14.exception = .yes) ∧
    (e.generalCase check_6dcfe50c32d3_14.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_6dcfe50c32d3_14.exception = .no → review check_6dcfe50c32d3_14 e = active check_6dcfe50c32d3_14 e) :=
  ⟨exception_iff check_6dcfe50c32d3_14 e, ordinary check_6dcfe50c32d3_14 e⟩
example : tests check_6dcfe50c32d3_14 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

/- 《广西壮族自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b074929b23895
原文节选
第五十九条（节选）　决定解聘原物业服务人的，应当提前六十日书面通知原物业服务人，但是合同对通知期限另有约定的除外。
义务分支的明文例外
-/
def check_d2c63f5fc350_59 : Rule :=
  ⟨"决定解聘原物业服务人的，应当提前六十日书面通知原物业服务人，但是合同对通知期限另有约定的除外。", "决定解聘原物业服务人的，应当提前六十日书面通知原物业服务人", "合同对通知期限另有约定的", .duty⟩
theorem rule_d2c63f5fc350_59 (e : Evidence) :
    (review check_d2c63f5fc350_59 e = .setAside ↔ e.generalCase check_d2c63f5fc350_59.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_d2c63f5fc350_59.exception = .yes) ∧
    (e.generalCase check_d2c63f5fc350_59.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_d2c63f5fc350_59.exception = .no → review check_d2c63f5fc350_59 e = active check_d2c63f5fc350_59 e) :=
  ⟨exception_iff check_d2c63f5fc350_59 e, ordinary check_d2c63f5fc350_59 e⟩
example : tests check_d2c63f5fc350_59 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十四条（节选）　税务机关依法实施税收检查前，可以告知被检查对象检查时间、需要准备的资料等，但预先通知有碍检查的除外。
选择分支的明文例外
-/
def check_7fee84fa050b_34 : Rule :=
  ⟨"税务机关依法实施税收检查前，可以告知被检查对象检查时间、需要准备的资料等，但预先通知有碍检查的除外。", "税务机关依法实施税收检查前，可以告知被检查对象检查时间、需要准备的资料等", "预先通知有碍检查的", .option⟩
theorem rule_7fee84fa050b_34 (e : Evidence) :
    (review check_7fee84fa050b_34 e = .setAside ↔ e.generalCase check_7fee84fa050b_34.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_7fee84fa050b_34.exception = .yes) ∧
    (e.generalCase check_7fee84fa050b_34.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_7fee84fa050b_34.exception = .no → review check_7fee84fa050b_34 e = active check_7fee84fa050b_34 e) :=
  ⟨exception_iff check_7fee84fa050b_34 e, ordinary check_7fee84fa050b_34 e⟩
example : tests check_7fee84fa050b_34 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .chosen, .notChosen, .pending] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第二十九条（节选）　除法律另有规定外，县级以上人民代表大会及其常务委员会不得为政府及其所属部门举债融资提供担保或者作出决议、决定。
禁止分支的明文例外
-/
def check_716111822760_29 : Rule :=
  ⟨"除法律另有规定外，县级以上人民代表大会及其常务委员会不得为政府及其所属部门举债融资提供担保或者作出决议、决定。", "县级以上人民代表大会及其常务委员会不得为政府及其所属部门举债融资提供担保或者作出决议、决定", "法律另有规定", .ban⟩
theorem rule_716111822760_29 (e : Evidence) :
    (review check_716111822760_29 e = .setAside ↔ e.generalCase check_716111822760_29.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_716111822760_29.exception = .yes) ∧
    (e.generalCase check_716111822760_29.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_716111822760_29.exception = .no → review check_716111822760_29 e = active check_716111822760_29 e) :=
  ⟨exception_iff check_716111822760_29 e, ordinary check_716111822760_29 e⟩
example : tests check_716111822760_29 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .prohibitedObserved, .notObserved, .pending] := by rfl

end LocalLaw.Supplement
