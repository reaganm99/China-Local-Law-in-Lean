import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a69bd00c6645
原文节选
第三十条（节选）　各级人民政府应当建立健全反家庭暴力工作机制，每年组织召开联席会议，研究反家庭暴力工作。
整句前提与履行义务
-/
def check_6f3e0f6994b1_30 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "建立健全反家庭暴力工作机制，每年组织召开联席会议，研究反家庭暴力工作", .duty⟩
theorem rule_6f3e0f6994b1_30 (e : Evidence) :
    review check_6f3e0f6994b1_30 e = outcome check_6f3e0f6994b1_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f3e0f6994b1_30.context = .yes ∧ e.party check_6f3e0f6994b1_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f3e0f6994b1_30.action = .yes ∧ qualification check_6f3e0f6994b1_30 e = .yes :=
  review_iff check_6f3e0f6994b1_30 e
example : tests check_6f3e0f6994b1_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第七条（节选）　各级人民政府应当将反家庭暴力相关法律法规的宣传纳入普法工作规划，组织相关责任部门开展法治宣传、去极端化宣传教育和家庭美德教育，反对家庭暴力。
整句前提与履行义务
-/
def check_52977c5b15ff_7 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "将反家庭暴力相关法律法规的宣传纳入普法工作规划，组织相关责任部门开展法治宣传、去极端化宣传教育和家庭美德教育，反对家庭暴力", .duty⟩
theorem rule_52977c5b15ff_7 (e : Evidence) :
    review check_52977c5b15ff_7 e = outcome check_52977c5b15ff_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_7.context = .yes ∧ e.party check_52977c5b15ff_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_7.action = .yes ∧ qualification check_52977c5b15ff_7 e = .yes :=
  review_iff check_52977c5b15ff_7 e
example : tests check_52977c5b15ff_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第十条（节选）　县级以上人民政府的公安、教育、民政、司法行政、卫生健康等有关部门，人民法院、人民检察院，妇女联合会应当将预防和制止家庭暴力纳入业务培训和统计工作。
整句前提与履行义务
-/
def check_52977c5b15ff_10 : Rule :=
  ⟨"县级以上人民政府的公安、教育、民政、司法行政、卫生健康等有关部门，人民法院、人民检察院", "妇女联合会", "", "将预防和制止家庭暴力纳入业务培训和统计工作", .duty⟩
theorem rule_52977c5b15ff_10 (e : Evidence) :
    review check_52977c5b15ff_10 e = outcome check_52977c5b15ff_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_10.context = .yes ∧ e.party check_52977c5b15ff_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_10.action = .yes ∧ qualification check_52977c5b15ff_10 e = .yes :=
  review_iff check_52977c5b15ff_10 e
example : tests check_52977c5b15ff_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十条（节选）　医疗机构应当及时救治家庭暴力受害人，做好诊疗记录。
整句前提与履行义务
-/
def check_52977c5b15ff_20 : Rule :=
  ⟨"医疗机构", "医疗机构", "及时", "救治家庭暴力受害人，做好诊疗记录", .duty⟩
theorem rule_52977c5b15ff_20 (e : Evidence) :
    review check_52977c5b15ff_20 e = outcome check_52977c5b15ff_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_20.context = .yes ∧ e.party check_52977c5b15ff_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_20.action = .yes ∧ qualification check_52977c5b15ff_20 e = .yes :=
  review_iff check_52977c5b15ff_20 e
example : tests check_52977c5b15ff_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b742e15b0072
原文节选
第二十二条（节选）　人民法院应当依法对家庭暴力受害人缓收、减收或者免收诉讼费用。
整句前提与履行义务
-/
def check_52977c5b15ff_22 : Rule :=
  ⟨"人民法院", "人民法院", "依法", "对家庭暴力受害人缓收、减收或者免收诉讼费用", .duty⟩
theorem rule_52977c5b15ff_22 (e : Evidence) :
    review check_52977c5b15ff_22 e = outcome check_52977c5b15ff_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_52977c5b15ff_22.context = .yes ∧ e.party check_52977c5b15ff_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52977c5b15ff_22.action = .yes ∧ qualification check_52977c5b15ff_22 e = .yes :=
  review_iff check_52977c5b15ff_22 e
example : tests check_52977c5b15ff_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十二条（节选）　各族公民应当坚持反暴力、讲法治、讲秩序，遵守宪法法律法规的规定，积极维护民族团结、社会稳定和谐。
整句前提与履行义务
-/
def check_8a20a2d4bd7c_32 : Rule :=
  ⟨"各族公民", "各族公民", "", "坚持反暴力、讲法治、讲秩序，遵守宪法法律法规的规定，积极维护民族团结、社会稳定和谐", .duty⟩
theorem rule_8a20a2d4bd7c_32 (e : Evidence) :
    review check_8a20a2d4bd7c_32 e = outcome check_8a20a2d4bd7c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_32.context = .yes ∧ e.party check_8a20a2d4bd7c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_32.action = .yes ∧ qualification check_8a20a2d4bd7c_32 e = .yes :=
  review_iff check_8a20a2d4bd7c_32 e
example : tests check_8a20a2d4bd7c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
