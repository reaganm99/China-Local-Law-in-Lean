import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第二十四条（节选）　电力、通信、广播电视等管线及其杆体、箱体，应当规范设置、标识产权、安全有序，
办理程度核对
-/
def check_7695cffe7983_24 : Rule := ⟨"电力、通信、广播电视等管线及其杆体、箱体，", .quality, "规范", "设置、标识产权、安全有序"⟩
theorem rule_7695cffe7983_24 (e : Evidence) :
    review check_7695cffe7983_24 e = .met ↔ fulfilled check_7695cffe7983_24 e :=
  met_iff check_7695cffe7983_24 e
example : tests check_7695cffe7983_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第十三条（节选）　市、卫河流域县级人民政府及其有关部门在编制涉及卫河流域的相关规划时，应当严格落实国家、省及流域有关规划和管控要求，
办理程度核对
-/
def check_856b8d6d6417_13 : Rule := ⟨"市、卫河流域县级人民政府及其有关部门在编制涉及卫河流域的相关规划时，", .quality, "严格", "落实国家、省及流域有关规划和管控要求"⟩
theorem rule_856b8d6d6417_13 (e : Evidence) :
    review check_856b8d6d6417_13 e = .met ↔ fulfilled check_856b8d6d6417_13 e :=
  met_iff check_856b8d6d6417_13 e
example : tests check_856b8d6d6417_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第二十六条（节选）　常务委员会会议审议地方性法规案时，应当合理安排审议时间，
办理程度核对
-/
def check_5839faa4836e_26 : Rule := ⟨"常务委员会会议审议地方性法规案时，", .quality, "合理", "安排审议时间"⟩
theorem rule_5839faa4836e_26 (e : Evidence) :
    review check_5839faa4836e_26 e = .met ↔ fulfilled check_5839faa4836e_26 e :=
  met_iff check_5839faa4836e_26 e
example : tests check_5839faa4836e_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第七条（节选）　市容环境卫生行政主管部门及其工作人员在城市市容和环境卫生管理工作中应当依法履行职责，
行动合法性核对
-/
def check_c9df224107f8_7 : Rule := ⟨"市容环境卫生行政主管部门及其工作人员在城市市容和环境卫生管理工作中", .lawful, "依法", "履行职责"⟩
theorem rule_c9df224107f8_7 (e : Evidence) :
    review check_c9df224107f8_7 e = .met ↔ fulfilled check_c9df224107f8_7 e :=
  met_iff check_c9df224107f8_7 e
example : tests check_c9df224107f8_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第七条（节选）　经城市生活垃圾分类管理专项规划确定的生活垃圾收集、转运、处理设施用地，应当依法依规进行管控；
行动合法性核对
-/
def check_2c08dbbbb647_7 : Rule := ⟨"经城市生活垃圾分类管理专项规划确定的生活垃圾收集、转运、处理设施用地，", .lawful, "依法依规", "进行管控"⟩
theorem rule_2c08dbbbb647_7 (e : Evidence) :
    review check_2c08dbbbb647_7 e = .met ↔ fulfilled check_2c08dbbbb647_7 e :=
  met_iff check_2c08dbbbb647_7 e
example : tests check_2c08dbbbb647_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十五条（节选）　市、县（区）人民政府应当优先发展绿色交通，
行动优先性核对
-/
def check_815670e9a2aa_25 : Rule := ⟨"市、县（区）人民政府", .priority, "优先", "发展绿色交通"⟩
theorem rule_815670e9a2aa_25 (e : Evidence) :
    review check_815670e9a2aa_25 e = .met ↔ fulfilled check_815670e9a2aa_25 e :=
  met_iff check_815670e9a2aa_25 e
example : tests check_815670e9a2aa_25 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第三十条（节选）　发展改革、财政、自然资源和规划、水行政、生态环境等行政主管部门应当依法履行各自职责，
行动合法性核对
-/
def check_815670e9a2aa_30 : Rule := ⟨"发展改革、财政、自然资源和规划、水行政、生态环境等行政主管部门", .lawful, "依法", "履行各自职责"⟩
theorem rule_815670e9a2aa_30 (e : Evidence) :
    review check_815670e9a2aa_30 e = .met ↔ fulfilled check_815670e9a2aa_30 e :=
  met_iff check_815670e9a2aa_30 e
example : tests check_815670e9a2aa_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《鹤壁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c
原文节选
第二十九条（节选）　市、县（区）人民政府及有关部门应当按照规定对在文明行为促进工作中作出突出贡献者予以奖励。
行动与明示依据核对
-/
def check_7ba15b4c85b7_29 : Rule := ⟨"市、县（区）人民政府及有关部门", .reference, "按照规定", "对在文明行为促进工作中作出突出贡献者予以奖励"⟩
theorem rule_7ba15b4c85b7_29 (e : Evidence) :
    review check_7ba15b4c85b7_29 e = .met ↔ fulfilled check_7ba15b4c85b7_29 e :=
  met_iff check_7ba15b4c85b7_29 e
example : tests check_7ba15b4c85b7_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
