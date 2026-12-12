import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第十三条（节选）　制定水量分配方案，应当充分考虑生态环境用水需要。
办理程度核对
-/
def check_235a1e614333_13 : Rule := ⟨"制定水量分配方案，", .quality, "充分", "考虑生态环境用水需要"⟩
theorem rule_235a1e614333_13 (e : Evidence) :
    review check_235a1e614333_13 e = .met ↔ fulfilled check_235a1e614333_13 e :=
  met_iff check_235a1e614333_13 e
example : tests check_235a1e614333_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第十一条（节选）　市人民代表大会会议举行前，代表应当积极参加统一组织的视察、专题调研等活动，
办理程度核对
-/
def check_ebd26707a46a_11 : Rule := ⟨"市人民代表大会会议举行前，代表", .quality, "积极", "参加统一组织的视察、专题调研等活动"⟩
theorem rule_ebd26707a46a_11 (e : Evidence) :
    review check_ebd26707a46a_11 e = .met ↔ fulfilled check_ebd26707a46a_11 e :=
  met_iff check_ebd26707a46a_11 e
example : tests check_ebd26707a46a_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第二十六条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_ebd26707a46a_26 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_ebd26707a46a_26 (e : Evidence) :
    review check_ebd26707a46a_26 e = .met ↔ fulfilled check_ebd26707a46a_26 e :=
  met_iff check_ebd26707a46a_26 e
example : tests check_ebd26707a46a_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第六条（节选）　市、县（区）人民政府其他有关部门，应当按照各自职责做好优化营商环境相关工作。
行动与明示依据核对
-/
def check_d487ee24f5d7_6 : Rule := ⟨"市、县（区）人民政府其他有关部门，", .reference, "按照各自职责", "做好优化营商环境相关工作"⟩
theorem rule_d487ee24f5d7_6 (e : Evidence) :
    review check_d487ee24f5d7_6 e = .met ↔ fulfilled check_d487ee24f5d7_6 e :=
  met_iff check_d487ee24f5d7_6 e
example : tests check_d487ee24f5d7_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第十七条（节选）　新建、改建、扩建机场、火车站和客运站等公共交通枢纽，应当按照相关标准建设旅游停车设施，
行动与明示依据核对
-/
def check_f15b0f499e32_17 : Rule := ⟨"新建、改建、扩建机场、火车站和客运站等公共交通枢纽，", .reference, "按照相关标准", "建设旅游停车设施"⟩
theorem rule_f15b0f499e32_17 (e : Evidence) :
    review check_f15b0f499e32_17 e = .met ↔ fulfilled check_f15b0f499e32_17 e :=
  met_iff check_f15b0f499e32_17 e
example : tests check_f15b0f499e32_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第十六条（节选）　市人民代表大会有关专门委员会、市人民代表大会常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_44fe35306cd6_16 : Rule := ⟨"市人民代表大会有关专门委员会、市人民代表大会常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_44fe35306cd6_16 (e : Evidence) :
    review check_44fe35306cd6_16 e = .met ↔ fulfilled check_44fe35306cd6_16 e :=
  met_iff check_44fe35306cd6_16 e
example : tests check_44fe35306cd6_16 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第十二条（节选）　已建住宅供水设施，具备条件的应当逐步实施一户一表、计量出户改造。
办理程度核对
-/
def check_5dca7e863091_12 : Rule := ⟨"已建住宅供水设施，具备条件的", .quality, "逐步", "实施一户一表、计量出户改造"⟩
theorem rule_5dca7e863091_12 (e : Evidence) :
    review check_5dca7e863091_12 e = .met ↔ fulfilled check_5dca7e863091_12 e :=
  met_iff check_5dca7e863091_12 e
example : tests check_5dca7e863091_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第十条（节选）　县级以上人民政府城市管理执法部门及其工作人员应当依法履行监督管理职责，
行动合法性核对
-/
def check_bd5b83cfad63_10 : Rule := ⟨"县级以上人民政府城市管理执法部门及其工作人员", .lawful, "依法", "履行监督管理职责"⟩
theorem rule_bd5b83cfad63_10 (e : Evidence) :
    review check_bd5b83cfad63_10 e = .met ↔ fulfilled check_bd5b83cfad63_10 e :=
  met_iff check_bd5b83cfad63_10 e
example : tests check_bd5b83cfad63_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第十七条（节选）　市容环境卫生责任人应当按照规定的要求履行维护市容环境卫生责任。
行动与明示依据核对
-/
def check_bd5b83cfad63_17 : Rule := ⟨"市容环境卫生责任人", .reference, "按照规定的要求", "履行维护市容环境卫生责任"⟩
theorem rule_bd5b83cfad63_17 (e : Evidence) :
    review check_bd5b83cfad63_17 e = .met ↔ fulfilled check_bd5b83cfad63_17 e :=
  met_iff check_bd5b83cfad63_17 e
example : tests check_bd5b83cfad63_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第三十一条（节选）　夜景照明规划区域内的建筑物、构筑物、道路、广场、绿地等，应当按照规划要求建设夜景照明设施。
行动与明示依据核对
-/
def check_bd5b83cfad63_31 : Rule := ⟨"夜景照明规划区域内的建筑物、构筑物、道路、广场、绿地等，", .reference, "按照规划要求", "建设夜景照明设施"⟩
theorem rule_bd5b83cfad63_31 (e : Evidence) :
    review check_bd5b83cfad63_31 e = .met ↔ fulfilled check_bd5b83cfad63_31 e :=
  met_iff check_bd5b83cfad63_31 e
example : tests check_bd5b83cfad63_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第四十六条（节选）　宾馆、饭店、餐馆和机关、团体、部队、院校、企业事业单位应当按照要求设置餐厨垃圾的收集、贮存设施。
行动与明示依据核对
-/
def check_bd5b83cfad63_46 : Rule := ⟨"宾馆、饭店、餐馆和机关、团体、部队、院校、企业事业单位", .reference, "按照要求", "设置餐厨垃圾的收集、贮存设施"⟩
theorem rule_bd5b83cfad63_46 (e : Evidence) :
    review check_bd5b83cfad63_46 e = .met ↔ fulfilled check_bd5b83cfad63_46 e :=
  met_iff check_bd5b83cfad63_46 e
example : tests check_bd5b83cfad63_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ee2d3a8527507
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，
办理程度核对
-/
def check_4f8c9b50beff_7 : Rule := ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_4f8c9b50beff_7 (e : Evidence) :
    review check_4f8c9b50beff_7 e = .met ↔ fulfilled check_4f8c9b50beff_7 e :=
  met_iff check_4f8c9b50beff_7 e
example : tests check_4f8c9b50beff_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二十九条（节选）　村庄应当合理建设垃圾收集点、建筑垃圾堆放点、垃圾箱，
办理程度核对
-/
def check_b75d8a82e50c_29 : Rule := ⟨"村庄", .quality, "合理", "建设垃圾收集点、建筑垃圾堆放点、垃圾箱"⟩
theorem rule_b75d8a82e50c_29 (e : Evidence) :
    review check_b75d8a82e50c_29 e = .met ↔ fulfilled check_b75d8a82e50c_29 e :=
  met_iff check_b75d8a82e50c_29 e
example : tests check_b75d8a82e50c_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第三十条（节选）　村庄内的各项生产建设活动，应当严格遵守环境保护法律、法规的规定，
办理程度核对
-/
def check_b75d8a82e50c_30 : Rule := ⟨"村庄内的各项生产建设活动，", .quality, "严格", "遵守环境保护法律、法规的规定"⟩
theorem rule_b75d8a82e50c_30 (e : Evidence) :
    review check_b75d8a82e50c_30 e = .met ↔ fulfilled check_b75d8a82e50c_30 e :=
  met_iff check_b75d8a82e50c_30 e
example : tests check_b75d8a82e50c_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第九条（节选）　开发、利用水资源，应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_d3f1b09438f5_9 : Rule := ⟨"开发、利用水资源，", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_d3f1b09438f5_9 (e : Evidence) :
    review check_d3f1b09438f5_9 e = .met ↔ fulfilled check_d3f1b09438f5_9 e :=
  met_iff check_d3f1b09438f5_9 e
example : tests check_d3f1b09438f5_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第九条（节选）　市、县（区）人民政府应当全面推进城乡环境卫生综合整治，
办理程度核对
-/
def check_89b5bd1e1f8d_9 : Rule := ⟨"市、县（区）人民政府", .quality, "全面", "推进城乡环境卫生综合整治"⟩
theorem rule_89b5bd1e1f8d_9 (e : Evidence) :
    review check_89b5bd1e1f8d_9 e = .met ↔ fulfilled check_89b5bd1e1f8d_9 e :=
  met_iff check_89b5bd1e1f8d_9 e
example : tests check_89b5bd1e1f8d_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第十四条（节选）　市、县（区）人民政府应当按照相关规划和标准统筹建设生活垃圾处理设施，
行动与明示依据核对
-/
def check_89b5bd1e1f8d_14 : Rule := ⟨"市、县（区）人民政府", .reference, "按照相关规划和标准", "统筹建设生活垃圾处理设施"⟩
theorem rule_89b5bd1e1f8d_14 (e : Evidence) :
    review check_89b5bd1e1f8d_14 e = .met ↔ fulfilled check_89b5bd1e1f8d_14 e :=
  met_iff check_89b5bd1e1f8d_14 e
example : tests check_89b5bd1e1f8d_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十三条（节选）　建设单位应当按照批准的设计方案进行施工。
行动与明示依据核对
-/
def check_e4e2300e5ea0_13 : Rule := ⟨"建设单位", .reference, "按照批准的设计方案", "进行施工"⟩
theorem rule_e4e2300e5ea0_13 (e : Evidence) :
    review check_e4e2300e5ea0_13 e = .met ↔ fulfilled check_e4e2300e5ea0_13 e :=
  met_iff check_e4e2300e5ea0_13 e
example : tests check_e4e2300e5ea0_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十七条（节选）　城市新建、扩建道路时，应当合理设置绿化分车带，
办理程度核对
-/
def check_e4e2300e5ea0_17 : Rule := ⟨"城市新建、扩建道路时，", .quality, "合理", "设置绿化分车带"⟩
theorem rule_e4e2300e5ea0_17 (e : Evidence) :
    review check_e4e2300e5ea0_17 e = .met ↔ fulfilled check_e4e2300e5ea0_17 e :=
  met_iff check_e4e2300e5ea0_17 e
example : tests check_e4e2300e5ea0_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
