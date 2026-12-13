import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《邵阳市乡村公路管理养护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c
原文节选
第十条（节选）　县（市、区）人民政府应当组织交通运输主管部门、乡（镇）人民政府、街道办事处，根据乡村公路的实际情况，制定乡村公路限载、限高、限宽、限长标准，并依照技术规范在乡村公路设立相关交通标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_193bcf9ccfb6_10 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "组织交通运输主管部门、乡（镇）人民政府、街道办事处，根据乡村公路的实际情况，制定乡村公路限载、限高、限宽、限长标准，并依照技术规范在乡村公路设立相关交通标志", .duty⟩
theorem rule_193bcf9ccfb6_10 (e : Evidence) :
    review check_193bcf9ccfb6_10 e = outcome check_193bcf9ccfb6_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_193bcf9ccfb6_10.context = .yes ∧ e.party check_193bcf9ccfb6_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_193bcf9ccfb6_10.action = .yes ∧ qualification check_193bcf9ccfb6_10 e = .yes :=
  review_iff check_193bcf9ccfb6_10 e
example : tests check_193bcf9ccfb6_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十一条（节选）　县（市、区）人民政府应当合理安排收购网点，支持、引导市场主体参与废塑料、废玻璃、废织物、废旧家具等低附加值可回收垃圾的回收利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0b764f00d2f_11 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "合理安排收购网点，支持、引导市场主体参与废塑料、废玻璃、废织物、废旧家具等低附加值可回收垃圾的回收利用", .duty⟩
theorem rule_c0b764f00d2f_11 (e : Evidence) :
    review check_c0b764f00d2f_11 e = outcome check_c0b764f00d2f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0b764f00d2f_11.context = .yes ∧ e.party check_c0b764f00d2f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0b764f00d2f_11.action = .yes ∧ qualification check_c0b764f00d2f_11 e = .yes :=
  review_iff check_c0b764f00d2f_11 e
example : tests check_c0b764f00d2f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第十四条（节选）　农药使用者应当妥善收集、保管并及时交回农药包装物等废弃物；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0b764f00d2f_14 : Rule :=
  ⟨"农药使用者", "农药使用者", "", "妥善收集、保管并及时交回农药包装物等废弃物", .duty⟩
theorem rule_c0b764f00d2f_14 (e : Evidence) :
    review check_c0b764f00d2f_14 e = outcome check_c0b764f00d2f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0b764f00d2f_14.context = .yes ∧ e.party check_c0b764f00d2f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0b764f00d2f_14.action = .yes ∧ qualification check_c0b764f00d2f_14 e = .yes :=
  review_iff check_c0b764f00d2f_14 e
example : tests check_c0b764f00d2f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第三十五条（节选）　本条例规定由市、县（市、区）人民政府或者其他部门制定具体办法的，应当在本条例施行之日起一年内制定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20e99a3c1324_35 : Rule :=
  ⟨"本条例规定由市、县（市、区）人民政府或者其他部门制定具体办法的，", "本分句依上下文确定的适用主体", "", "在本条例施行之日起一年内制定", .duty⟩
theorem rule_20e99a3c1324_35 (e : Evidence) :
    review check_20e99a3c1324_35 e = outcome check_20e99a3c1324_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_20e99a3c1324_35.context = .yes ∧ e.party check_20e99a3c1324_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20e99a3c1324_35.action = .yes ∧ qualification check_20e99a3c1324_35 e = .yes :=
  review_iff check_20e99a3c1324_35 e
example : tests check_20e99a3c1324_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第十三条（节选）　乘坐小型出租汽车的，应当征得驾驶人员同意。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e495f8387536_13 : Rule :=
  ⟨"乘坐小型出租汽车的，", "本分句依上下文确定的适用主体", "", "征得驾驶人员同意", .duty⟩
theorem rule_e495f8387536_13 (e : Evidence) :
    review check_e495f8387536_13 e = outcome check_e495f8387536_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_e495f8387536_13.context = .yes ∧ e.party check_e495f8387536_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e495f8387536_13.action = .yes ∧ qualification check_e495f8387536_13 e = .yes :=
  review_iff check_e495f8387536_13 e
example : tests check_e495f8387536_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十二条（节选）　市、县（市、区）人民政府应当定期开展重金属污染状况调查评估，确定本行政区域内重点防控的重金属污染地区、行业和企业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_35b2af2797c6_12 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "定期", "开展重金属污染状况调查评估，确定本行政区域内重点防控的重金属污染地区、行业和企业", .duty⟩
theorem rule_35b2af2797c6_12 (e : Evidence) :
    review check_35b2af2797c6_12 e = outcome check_35b2af2797c6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_35b2af2797c6_12.context = .yes ∧ e.party check_35b2af2797c6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35b2af2797c6_12.action = .yes ∧ qualification check_35b2af2797c6_12 e = .yes :=
  review_iff check_35b2af2797c6_12 e
example : tests check_35b2af2797c6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
